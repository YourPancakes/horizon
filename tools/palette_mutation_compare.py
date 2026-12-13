#!/usr/bin/env python3
"""Compare identical palette harnesses with paired ABBA processes and retain all samples.

Build both checkouts first. Example (Linux, CPU 0 available):
  python3 tools/palette_mutation_compare.py --baseline ../horizon-baseline-perf \
      --candidate . --output ../palette-results
Select exact qualified cases with repeated --case core/read/dense/16 or
--case world/fill_run/4. --verify PATH checks an existing completed archive.
"""

import argparse
from datetime import datetime, timezone
import hashlib
import json
import math
import os
from pathlib import Path
import platform
import re
import resource
import shutil
import statistics
import subprocess
import sys
import time


SUITES = {
    "core": ("paletted_mutation_bench", "container_inline_bytes", "old_value_sum", "wire_digest", 46),
    "world": ("block_section_mutation_bench", "section_inline_bytes", "returned_sum", "nbt_digest", 49),
}
ORDER = ("baseline", "candidate", "candidate", "baseline")
HARNESSES = (
    "crates/horizon-core/examples/paletted_mutation_bench.rs",
    "crates/horizon-world/examples/block_section_mutation_bench.rs",
    "crates/horizon-world/examples/support/bench_support.rs",
)
SOURCES = (
    "Cargo.toml", "Cargo.lock", "rust-toolchain.toml", ".cargo/config.toml",
    "crates/horizon-core/src/paletted.rs", "crates/horizon-core/src/paletted/index.rs",
    "crates/horizon-core/src/paletted/mutation_tests.rs", "crates/horizon-core/src/storage.rs",
    "crates/horizon-world/src/chunk.rs", "crates/horizon-world/src/chunk/tests.rs",
) + HARNESSES
MAX_ROUNDS = 1_048_576
MAX_FILE_BYTES = 100_000
SCHEMA = "horizon-palette-comparison-v2"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def utc():
    return datetime.now(timezone.utc).isoformat()


def digest(data):
    return hashlib.sha256(data).hexdigest()


def file_hash(path):
    return digest(path.read_bytes()) if path.is_file() else None


def encoded(value):
    return (json.dumps(value, ensure_ascii=False, allow_nan=False, separators=(",", ":")) + "\n").encode()


def atomic_write(path, data):
    require(len(data) < MAX_FILE_BYTES, f"artifact exceeds {MAX_FILE_BYTES} bytes: {path}")
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + ".tmp")
    with temporary.open("wb") as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)


class Archive:
    """Small artifacts and hash pages; completed processes survive interruption."""

    def __init__(self, root):
        self.root = root
        require(not root.exists() or not any(root.iterdir()), f"output is not empty: {root}")
        root.mkdir(parents=True, exist_ok=True)
        self.files = {}
        self.status = "running"

    def save(self, name, value, *, text=False):
        data = value.encode() if text else encoded(value)
        atomic_write(self.root / name, data)
        self.files[name] = {"bytes": len(data), "sha256": digest(data)}
        self.flush()

    def flush(self):
        entries = sorted(self.files.items())
        pages = []
        for start in range(0, len(entries), 256):
            name = f"manifest-files-{start // 256:03}.json"
            data = encoded({"files": dict(entries[start:start + 256])})
            atomic_write(self.root / name, data)
            pages.append({"path": name, "bytes": len(data), "sha256": digest(data)})
        atomic_write(self.root / "manifest.json", encoded({
            "schema": SCHEMA, "status": self.status, "pages": pages,
            "note": "The root manifest hashes its pages; each page hashes every listed artifact.",
        }))


def checked_file(root, name, expected):
    path = root / name
    require(path.resolve().is_relative_to(root.resolve()), f"archive path escapes output: {name}")
    raw = path.read_bytes()
    require(len(raw) == expected["bytes"] and digest(raw) == expected["sha256"], f"hash mismatch: {name}")
    return raw


def read_archive(root):
    manifest = json.loads((root / "manifest.json").read_text())
    require(manifest["schema"] == SCHEMA, "unsupported archive schema")
    require(manifest["status"] == "complete", "archive is not a completed comparison")
    files = {}
    for page in manifest["pages"]:
        entries = json.loads(checked_file(root, page["path"], page))["files"]
        require(not (files.keys() & entries.keys()), "duplicate manifest path")
        for name, expected in entries.items():
            checked_file(root, name, expected)
        files.update(entries)
    return files


def git(tree, *arguments):
    return subprocess.check_output(
        ["git", "-C", str(tree), *arguments], text=True,
        env={**os.environ, "GIT_OPTIONAL_LOCKS": "0"},
    ).strip()


def snapshot(tree, binary_dir, suites):
    return {
        "path": str(tree), "head": git(tree, "rev-parse", "HEAD"),
        "status": git(tree, "status", "--porcelain", "--untracked-files=no"),
        "sources": {name: file_hash(tree / name) for name in SOURCES},
        "binaries": {suite: {"path": str(binary_dir / SUITES[suite][0]),
                              "sha256": file_hash(binary_dir / SUITES[suite][0])}
                     for suite in suites},
    }


def host_info(cpu):
    rustc = shutil.which("rustc")
    version = subprocess.check_output([rustc, "--version", "--verbose"], text=True) if rustc else None
    cpuinfo = Path("/proc/cpuinfo")
    model = next((line.split(":", 1)[1].strip() for line in cpuinfo.read_text().splitlines()
                  if line.startswith("model name")), None) if cpuinfo.exists() else None
    aslr = Path("/proc/sys/kernel/randomize_va_space")
    personality = Path("/proc/self/personality")
    return {
        "platform": platform.platform(), "machine": platform.machine(), "cpu_model": model,
        "affinity_before": sorted(os.sched_getaffinity(0)), "pinned_cpu": cpu,
        "rustc": version, "python": sys.version,
        "aslr": aslr.read_text().strip() if aslr.exists() else None,
        "personality": personality.read_text().strip() if personality.exists() else None,
        "environment_sha256": digest(encoded(dict(sorted(os.environ.items())))),
        "note": "CPU affinity is not an exclusive reservation; no host exclusivity is asserted.",
    }


def invoke(binary, suite, revision, cpu, cwd, repeats, rounds, case=None):
    command = ["taskset", "-c", str(cpu), str(binary), "--json", "--repeats", str(repeats), "--rounds", str(rounds)]
    if case is not None:
        command += ["--case", case]
    started = utc()
    usage_before = resource.getrusage(resource.RUSAGE_CHILDREN)
    start = time.monotonic()
    process = subprocess.run(command, cwd=cwd, capture_output=True, check=False)
    wall = time.monotonic() - start
    usage_after = resource.getrusage(resource.RUSAGE_CHILDREN)
    return {
        "suite": suite, "revision": revision, "case": case,
        "command": command, "cwd": str(cwd), "started_utc": started, "finished_utc": utc(),
        "wall_seconds": wall,
        "cpu_user_seconds": usage_after.ru_utime - usage_before.ru_utime,
        "cpu_system_seconds": usage_after.ru_stime - usage_before.ru_stime,
        "exit_code": process.returncode,
        "stdout": process.stdout.decode(), "stdout_sha256": digest(process.stdout),
        "stderr": process.stderr.decode(), "stderr_sha256": digest(process.stderr),
    }


def middle_and_mad(values):
    middle = statistics.median(values)
    return middle, statistics.median(abs(value - middle) for value in values)


def parse_record(record, repeats, rounds):
    for stream in ("stdout", "stderr"):
        require(digest(record[stream].encode()) == record[f"{stream}_sha256"], f"{stream} hash mismatch")
    require(record["exit_code"] == 0, f"benchmark failed: {record['command']}; raw output retained")
    data = json.loads(record["stdout"])
    benchmark, inline, returned, serialized, _ = SUITES[record["suite"]]
    require(data["benchmark"] == benchmark and data["repeats"] == repeats and data["rounds"] == rounds,
            "benchmark header mismatch")
    if record["suite"] == "world":
        require(data["entries"] == 4096, "world section size changed")
    require(isinstance(data[inline], int) and data[inline] > 0, "invalid inline size")
    modes = {}
    for mode in data["modes"]:
        name = mode["case"]
        require(name not in modes, f"duplicate case: {name}")
        require(record["case"] is None or name == record["case"], f"exact selector returned {name}")
        require(isinstance(mode["operations_per_sample"], int) and mode["operations_per_sample"] > 0,
                f"invalid operation count: {name}")
        times = mode["ns_per_operation"]["samples"]
        require(len(times) == repeats and all(math.isfinite(v) and v > 0 for v in times), f"invalid timings: {name}")
        median, mad = middle_and_mad(times)
        require(math.isclose(median, mode["ns_per_operation"]["median"], rel_tol=1e-12) and
                math.isclose(mad, mode["ns_per_operation"]["mad"], rel_tol=1e-12, abs_tol=1e-12),
                f"inconsistent benchmark statistics: {name}")
        for field in (returned, "values_digest", serialized):
            require(re.fullmatch(r"[0-9a-f]{16}", mode[field]) is not None, f"invalid {field}: {name}")
        require(all(isinstance(value, int) and value >= 0 for value in mode["heap_bytes"].values()),
                f"invalid memory accounting: {name}")
        expected = mode.get("independent_clear_expectation")
        if expected is not None:
            require(mode["operation"] == "clear_section", f"unexpected clear oracle: {name}")
            require(int(mode[returned], 16) == expected["returned_per_section"] * mode["operations_per_sample"],
                    f"independent clear return mismatch: {name}")
            require(all(mode[field] == expected[field] for field in ("values_digest", "nbt_digest")),
                    f"independent clear content mismatch: {name}")
        elif record["suite"] == "world" and name.startswith(("collapse/", "collapse_runs/")):
            raise ValueError(f"missing independent clear expectation: {name}")
        modes[name] = mode
    require(bool(modes) and (record["case"] is None or len(modes) == 1), "wrong number of benchmark cases")
    return data, modes


def fixture(mode, suite):
    _, _, returned, serialized, _ = SUITES[suite]
    keys = ("case", "operation", "distinct_values", "operations_per_sample", returned,
            "values_digest", serialized, "entries", "global_bits", "independent_clear_expectation")
    return {key: mode[key] for key in keys if key in mode}


def compare_calibration(records, suite):
    a, b = [parse_record(record, 1, 1)[1] for record in records]
    require(list(a) == list(b) and len(a) == SUITES[suite][4], f"{suite} inventory changed")
    for name in a:
        require(fixture(a[name], suite) == fixture(b[name], suite), f"calibration content mismatch: {suite}/{name}")
    return a, b


def summarize_case(plan, cycles, repeats):
    suite, name = plan["suite"], plan["case"]
    by_revision = {revision: [] for revision in ("baseline", "candidate")}
    paired = []
    reference = None
    for cycle, records in enumerate(cycles):
        require(len(records) == 4 and tuple(r["revision"] for r in records) == ORDER, "incomplete ABBA cycle")
        medians = []
        for record in records:
            require(record["suite"] == suite and record["case"] == name, "wrong case in ABBA cycle")
            data, modes = parse_record(record, repeats, plan["rounds"])
            mode = modes[name]
            current = fixture(mode, suite)
            if reference is None:
                reference = current
            require(current == reference, f"return/cell/serialization mismatch: {suite}/{name}")
            require(mode["operations_per_sample"] == plan["operations_per_round"] * plan["rounds"],
                    f"operation count changed: {suite}/{name}")
            by_revision[record["revision"]].append((data, mode))
            medians.append(statistics.median(mode["ns_per_operation"]["samples"]))
        for a, b in ((0, 1), (3, 2)):
            paired.append({"cycle": cycle + 1, "baseline_slot": a, "candidate_slot": b,
                           "baseline_ns": medians[a], "candidate_ns": medians[b],
                           "ratio": medians[a] / medians[b]})
    result = {"case": plan["qualified_case"], "operation": reference["operation"],
              "rounds": plan["rounds"], "verification": reference, "paired": paired}
    for revision, sources in by_revision.items():
        first, first_mode = sources[0]
        inline = SUITES[suite][1]
        require(all(data[inline] == first[inline] and mode["heap_bytes"] == first_mode["heap_bytes"]
                    for data, mode in sources), f"memory varied within {revision}: {suite}/{name}")
        times = [t for _, mode in sources for t in mode["ns_per_operation"]["samples"]]
        median, mad = middle_and_mad(times)
        durations = [t * first_mode["operations_per_sample"] / 1e6 for t in times]
        result[revision] = {
            "median_ns": median, "mad_ns": mad, "samples": len(times),
            "pass_medians_ns": [statistics.median(m["ns_per_operation"]["samples"]) for _, m in sources],
            "sample_duration_ms": {"min": min(durations), "median": statistics.median(durations), "max": max(durations)},
            "inline_bytes": first[inline], "heap_bytes": first_mode["heap_bytes"],
        }
    a, b = result["baseline"], result["candidate"]
    result["ratio"] = a["median_ns"] / b["median_ns"]
    result["time_change_percent"] = (b["median_ns"] / a["median_ns"] - 1) * 100
    result["slower_pairs"] = sum(pair["ratio"] < 1 for pair in paired)
    result["cross_pass_ratio_range"] = [min(a["pass_medians_ns"]) / max(b["pass_medians_ns"]),
                                        max(a["pass_medians_ns"]) / min(b["pass_medians_ns"])]
    return result


def short_row(result, summary_path):
    return {"case": result["case"], "operation": result["operation"], "rounds": result["rounds"],
            "baseline_ns": result["baseline"]["median_ns"], "candidate_ns": result["candidate"]["median_ns"],
            "ratio": result["ratio"], "time_change_percent": result["time_change_percent"],
            "slower_pairs": result["slower_pairs"], "pairs": len(result["paired"]), "detail": summary_path}


def cycle_paths(item, cycles):
    return [f"{item['raw_prefix']}/cycle-{cycle + 1:02}.json" for cycle in range(cycles)]


def markdown(rows, repeats, cycles):
    lines = ["# Palette mutation comparison", "",
             f"{len(rows)} cases; {2 * cycles * repeats} samples per revision and case. Every sample is retained.", "",
             "Times are ns per listed operation. Ratios are baseline / candidate; below one is slower.",
             "Adjacent ABBA pairs and process medians are descriptive, without a statistical equivalence claim.",
             "These component workloads do not establish a whole-game FPS or tick-time change.", "",
             "| Case | Operation | Baseline ns | Candidate ns | Ratio | Time change | Slower pairs |",
             "| --- | --- | ---: | ---: | ---: | ---: | ---: |"]
    for row in rows:
        lines.append(f"| [{row['case']}]({row['detail']}) | {row['operation']} | {row['baseline_ns']:.3f} | "
                     f"{row['candidate_ns']:.3f} | {row['ratio']:.4f} | {row['time_change_percent']:+.3f}% | "
                     f"{row['slower_pairs']}/{row['pairs']} |")
    return "\n".join(lines) + "\n"


def verify(root):
    files = read_archive(root)
    require({"metadata.json", "plan.json", "summary.json", "summary.md"} <= files.keys(), "unhashed report artifact")
    metadata = json.loads((root / "metadata.json").read_text())
    plan = json.loads((root / "plan.json").read_text())
    require(metadata["status"] == "complete" and metadata["fingerprints_unchanged"], "incomplete source verification")
    require(all(metadata["before"][r][key] == metadata["after"][r][key]
                for r in ORDER[:2] for key in ("head", "sources", "binaries")), "source or executable changed")
    require(metadata["runner_sha256"] == metadata["runner_sha256_after"], "measurement runner changed")
    for suite in metadata["suites"]:
        paths = [f"calibration/{suite}-{revision}.json" for revision in ORDER[:2]]
        require(set(paths) <= files.keys(), "unhashed calibration artifact")
        records = [json.loads((root / name).read_text()) for name in paths]
        compare_calibration(records, suite)
    rows = []
    for item in plan:
        paths = cycle_paths(item, metadata["protocol"]["cycles"])
        require(set(paths + [item["summary_file"]]) <= files.keys(), "unhashed case artifact")
        cycles = [json.loads((root / name).read_text())["passes"] for name in paths]
        result = summarize_case(item, cycles, metadata["protocol"]["repeats"])
        stored = json.loads((root / item["summary_file"]).read_text())
        require(result == stored, f"summary mismatch: {item['qualified_case']}")
        rows.append(short_row(result, item["summary_file"]))
    require(json.loads((root / "summary.json").read_text()) == rows, "summary index mismatch")
    require((root / "summary.md").read_text() == markdown(rows, metadata["protocol"]["repeats"], metadata["protocol"]["cycles"]),
            "Markdown summary mismatch")
    print(f"Verified {len(plan)} cases and {len(files)} hashed artifacts; all retained samples and checks match.")


def measure(args):
    require(shutil.which("taskset") is not None, "Linux taskset is required")
    require(args.cpu in os.sched_getaffinity(0), f"CPU {args.cpu} is outside the current affinity")
    require(1 <= args.repeats <= 101 and 1 <= args.cycles <= 64, "repeats must be 1..101; cycles 1..64")
    require(math.isfinite(args.target_ms) and args.target_ms > 0, "target-ms must be finite and positive")
    suites = list(SUITES) if args.suite == "all" else [args.suite]
    trees = {"baseline": args.baseline.resolve(), "candidate": args.candidate.resolve()}
    binary_dirs = {revision: (getattr(args, f"{revision}_bin_dir") or tree / "target/fast/examples").resolve()
                   for revision, tree in trees.items()}
    before = {r: snapshot(tree, binary_dirs[r], suites) for r, tree in trees.items()}
    for name in HARNESSES:
        require(before["baseline"]["sources"][name] is not None and
                before["baseline"]["sources"][name] == before["candidate"]["sources"][name], f"harness mismatch: {name}")
    require(all(b["sha256"] is not None for s in before.values() for b in s["binaries"].values()), "build both optimized harnesses first")
    archive = Archive(args.output.resolve())
    script_hash = file_hash(Path(__file__).resolve())
    metadata = {
        "schema": SCHEMA, "status": "running", "started_utc": utc(), "invocation": sys.argv,
        "runner_sha256": script_hash, "host": host_info(args.cpu), "suites": suites,
        "protocol": {"target_ms": args.target_ms, "repeats": args.repeats, "cycles": args.cycles,
                     "order": ORDER, "cpu": args.cpu, "round_cap": MAX_ROUNDS,
                     "calibration": "One sample at one round per revision; shared rounds use the faster median.",
                     "selection": {"case": args.case, "filter": args.filter},
                     "note": "The duration target is estimated, not a minimum; actual durations are retained. No samples are filtered."},
        "before": before,
    }
    archive.save("metadata.json", metadata)
    try:
        plan = []
        inventory = []
        for suite in suites:
            calibration = []
            for revision in ORDER[:2]:
                record = invoke(binary_dirs[revision] / SUITES[suite][0], suite, revision, args.cpu, archive.root.parent, 1, 1)
                archive.save(f"calibration/{suite}-{revision}.json", record)
                calibration.append(record)
            a, b = compare_calibration(calibration, suite)
            for name, mode in a.items():
                qualified = f"{suite}/{name}"
                inventory.append(qualified)
                if (args.case and qualified not in args.case) or args.filter not in qualified:
                    continue
                elapsed_ns = min(mode["ns_per_operation"]["median"], b[name]["ns_per_operation"]["median"]) * mode["operations_per_sample"]
                rounds = max(1, min(MAX_ROUNDS, math.ceil(args.target_ms * 1e6 / elapsed_ns)))
                stem = f"{len(plan):03}-{suite}-{name.replace('/', '-')}"
                plan.append({"qualified_case": qualified, "suite": suite, "case": name, "rounds": rounds,
                             "operations_per_round": mode["operations_per_sample"], "calibration_faster_round_ns": elapsed_ns,
                             "raw_prefix": f"raw/{stem}",
                             "summary_file": f"cases/{stem}.json"})
        require(not (set(args.case) - set(inventory)), f"unknown exact cases: {sorted(set(args.case) - set(inventory))}")
        require(bool(plan), "selection matched no cases")
        metadata["inventory"] = inventory
        metadata["selected_cases"] = [item["qualified_case"] for item in plan]
        archive.save("metadata.json", metadata)
        archive.save("plan.json", plan)
        rows = []
        for number, item in enumerate(plan, 1):
            cycles = []
            for cycle, name in enumerate(cycle_paths(item, args.cycles)):
                records = []
                for revision in ORDER:
                    records.append(invoke(binary_dirs[revision] / SUITES[item["suite"]][0], item["suite"], revision,
                                          args.cpu, archive.root.parent, args.repeats, item["rounds"], item["case"]))
                    archive.save(name, {"case": item["qualified_case"], "cycle": cycle + 1, "passes": records})
                    parse_record(records[-1], args.repeats, item["rounds"])
                cycles.append(records)
            result = summarize_case(item, cycles, args.repeats)
            archive.save(item["summary_file"], result)
            rows.append(short_row(result, item["summary_file"]))
            print(f"{number}/{len(plan)} {item['qualified_case']}: {result['ratio']:.4f}x; "
                  f"slower pairs {result['slower_pairs']}/{len(result['paired'])}; rounds {item['rounds']}", flush=True)
        after = {r: snapshot(tree, binary_dirs[r], suites) for r, tree in trees.items()}
        metadata["after"] = after
        metadata["runner_sha256_after"] = file_hash(Path(__file__).resolve())
        metadata["fingerprints_unchanged"] = all(before[r][key] == after[r][key]
                                                  for r in trees for key in ("head", "sources", "binaries")) and script_hash == metadata["runner_sha256_after"]
        require(metadata["fingerprints_unchanged"], "source, executable or runner changed during measurement")
        archive.save("summary.json", rows)
        archive.save("summary.md", markdown(rows, args.repeats, args.cycles), text=True)
        metadata.update(status="complete", finished_utc=utc(), measured_samples=len(plan) * 4 * args.cycles * args.repeats)
        archive.save("metadata.json", metadata)
        archive.status = "complete"
        archive.flush()
    except BaseException as error:
        metadata.update(status="interrupted", finished_utc=utc(), error=f"{type(error).__name__}: {error}")
        archive.save("metadata.json", metadata)
        archive.status = "interrupted"
        archive.flush()
        raise
    verify(archive.root)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--baseline", type=Path)
    parser.add_argument("--candidate", type=Path, default=Path.cwd())
    parser.add_argument("--baseline-bin-dir", type=Path)
    parser.add_argument("--candidate-bin-dir", type=Path)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--suite", choices=("all", *SUITES), default="all")
    parser.add_argument("--case", action="append", default=[], help="exact qualified name, e.g. world/fill_run/4; repeatable")
    parser.add_argument("--filter", default="", help="substring of qualified names, combined with --case")
    parser.add_argument("--target-ms", type=float, default=20)
    parser.add_argument("--repeats", type=int, default=7)
    parser.add_argument("--cycles", type=int, default=2)
    parser.add_argument("--cpu", type=int, default=0)
    parser.add_argument("--verify", type=Path, metavar="ARCHIVE", help="verify stored hashes, checks and summaries without measuring")
    args = parser.parse_args()
    if args.verify:
        verify(args.verify.resolve())
    else:
        if args.baseline is None or args.output is None:
            parser.error("measurement requires --baseline and --output")
        measure(args)


if __name__ == "__main__":
    main()
