#!/usr/bin/env python3
"""Run the predefined live-air-cache world full/14-control pair."""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time

CONTROLS = [
    "world/random_writes/2", "world/random_writes/8", "world/random_writes/16",
    "world/fill/4", "world/fill/8", "world/fill_run/4", "world/recycle/4",
    "world/read/16", "world/read/64", "world/read/256",
    "world/fill_run/8", "world/fill_run/16",
    "world/collapse_runs/16", "world/collapse_runs/256",
]
CORE_SOURCE = "6f57faa54a563fb216507fc6616f8d38e4ce4a33b214862786ef91ace2f44d3c"
CORE_BINARY = "75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3"
RUNNER_SHA = "1f0480d51802f3c02c30be17708c33cfee44bf029052e3e2be3b82a7f4a340d5"
BASELINE_HEAD = "e25c1ce0419077fbf96cf33d0b7d2299fbb455d4"
BASELINE_WORLD = "a5ca58f548ab55ddc6fa3d1aac43efcdaf0d93875931ce6ae84532aa7b5a6b9e"
ENV_ALLOWLIST = (
    "PATH", "RUSTUP_TOOLCHAIN", "LD_LIBRARY_PATH", "LD_PRELOAD", "MALLOC_CONF",
    "MALLOC_ARENA_MAX", "GLIBC_TUNABLES", "LANG", "LC_ALL", "TZ", "PWD", "SHLVL", "_",
)


def encoded(value):
    return (json.dumps(value, ensure_ascii=False, allow_nan=False, separators=(",", ":")) + "\n").encode()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def now():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def save(path, value):
    temporary = path.with_suffix(path.suffix + ".tmp")
    with temporary.open("wb") as stream:
        stream.write(encoded(value))
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--baseline", type=Path, required=True)
    parser.add_argument("--candidate", type=Path, required=True)
    parser.add_argument("--output-root", type=Path, required=True)
    parser.add_argument("--driver-prefix", type=Path, required=True)
    parser.add_argument("--checkpoint", required=True)
    parser.add_argument("--world-source-sha", required=True)
    parser.add_argument("--world-binary-sha", required=True)
    args = parser.parse_args()
    args.baseline = args.baseline.resolve()
    args.candidate = args.candidate.resolve()
    args.output_root = args.output_root.resolve()
    args.driver_prefix = args.driver_prefix.resolve()
    captured_environment = os.environ.copy()
    environment_sha = hashlib.sha256(encoded(dict(sorted(captured_environment.items())))).hexdigest()
    performance_environment = {name: captured_environment.get(name) for name in ENV_ALLOWLIST}
    for name, value in sorted(captured_environment.items()):
        if name.startswith("MIMALLOC_") and not any(word in name.upper() for word in ("SECRET", "TOKEN", "PASSWORD", "CREDENTIAL", "PRIVATE_KEY")):
            performance_environment[name] = value
    expected = {
        "crates/horizon-core/src/paletted.rs": CORE_SOURCE,
        "crates/horizon-world/src/chunk.rs": args.world_source_sha,
        "target/fast/examples/paletted_mutation_bench": CORE_BINARY,
        "target/fast/examples/block_section_mutation_bench": args.world_binary_sha,
        "tools/palette_mutation_compare.py": RUNNER_SHA,
    }

    def fingerprints():
        for checkout, expected_head in ((args.candidate, args.checkpoint), (args.baseline, BASELINE_HEAD)):
            head = subprocess.check_output(["git", "-C", str(checkout), "rev-parse", "HEAD"], env=captured_environment, text=True).strip()
            if head != expected_head:
                raise RuntimeError(f"Unexpected HEAD: {checkout}: {head}")
        observed = {name: sha(args.candidate / name) for name in expected}
        if observed != expected:
            raise RuntimeError("Candidate source, runner, or executable fingerprint changed")
        if sha(args.baseline / "target/fast/examples/block_section_mutation_bench") != BASELINE_WORLD:
            raise RuntimeError("Baseline executable fingerprint changed")
        return observed

    if 0 not in os.sched_getaffinity(0):
        raise RuntimeError("CPU 0 is unavailable")
    for campaign in ("full", "controls"):
        output = args.output_root / campaign
        if output.exists() and any(output.iterdir()):
            raise RuntimeError(f"Output is not empty: {output}")
        for suffix in (".json", ".stdout.log", ".stderr.log"):
            if Path(str(args.driver_prefix) + "-" + campaign + suffix).exists():
                raise RuntimeError("Driver log path already exists")
    verified = fingerprints()
    for campaign, target, repeats, cycles, cases in (
        ("full", 20, 7, 2, []), ("controls", 50, 5, 8, CONTROLS),
    ):
        fingerprints()
        output = args.output_root / campaign
        prefix = Path(str(args.driver_prefix) + "-" + campaign)
        metadata_path = Path(str(prefix) + ".json")
        stdout_path = Path(str(prefix) + ".stdout.log")
        stderr_path = Path(str(prefix) + ".stderr.log")
        command = [sys.executable, "tools/palette_mutation_compare.py", "--baseline", str(args.baseline),
                   "--candidate", str(args.candidate), "--suite", "world", "--target-ms", str(target),
                   "--repeats", str(repeats), "--cycles", str(cycles), "--cpu", "0", "--output", str(output)]
        for case in cases:
            command += ["--case", case]
        metadata = {
            "status": "running", "started_utc": now(), "campaign": campaign,
            "command": command, "cwd": str(args.candidate), "checkpoint": args.checkpoint,
            "predefined_cases": cases or "all 49 predefined world cases",
            "verified_before_start": verified, "driver_sha256": sha(Path(__file__)),
            "captured_environment_sha256": environment_sha,
            "performance_environment_allowlist": performance_environment,
            "environment_policy": "One unchanged os.environ copy is passed to both runner children. Only the allowlist is serialized; the complete environment is hashed, never published.",
            "stdout_path": str(stdout_path), "stderr_path": str(stderr_path),
        }
        save(metadata_path, metadata)
        print(f"START {campaign} checkpoint={args.checkpoint} environment_sha256={environment_sha}", flush=True)
        start = time.monotonic()
        with stdout_path.open("wb") as stdout_log, stderr_path.open("wb") as stderr_log:
            child = subprocess.Popen(command, cwd=args.candidate, env=captured_environment, stdout=subprocess.PIPE, stderr=stderr_log)
            for line in iter(child.stdout.readline, b""):
                stdout_log.write(line)
                stdout_log.flush()
                sys.stdout.buffer.write(line)
                sys.stdout.buffer.flush()
            exit_code = child.wait()
            stdout_log.flush()
            stderr_log.flush()
            os.fsync(stdout_log.fileno())
            os.fsync(stderr_log.fileno())
        metadata.update(status="complete" if exit_code == 0 else "failed", finished_utc=now(),
                        exit_code=exit_code, duration_seconds=time.monotonic() - start)
        for stream, path in (("stdout", stdout_path), ("stderr", stderr_path)):
            metadata.update({stream + "_sha256": sha(path), stream + "_bytes": path.stat().st_size})
        save(metadata_path, metadata)
        if exit_code:
            raise RuntimeError(f"{campaign} exited {exit_code}; preserved driver output: {stdout_path}")
        fingerprints()
        runner_metadata = json.loads((output / "metadata.json").read_text())
        recorded = runner_metadata["host"]["environment_sha256"]
        metadata.update(runner_environment_sha256=recorded, environment_verified=recorded == environment_sha)
        save(metadata_path, metadata)
        if recorded != environment_sha:
            raise RuntimeError("Runner environment differs from captured environment")
        selected = runner_metadata["selected_cases"]
        if (cases and set(selected) != set(cases)) or len(selected) != (14 if cases else 49):
            raise RuntimeError("Case selection differs from predefined campaign")
        print(f"COMPLETE {campaign} environment_verified=true", flush=True)


if __name__ == "__main__":
    main()
