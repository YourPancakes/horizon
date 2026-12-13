#!/usr/bin/env python3
"""Verify every ABBA fixture and summarize all timing samples without filtering."""

import argparse
import json
import pathlib
import statistics

ROOT = pathlib.Path(__file__).parent
CASES = (
    ("paletted_mutation_bench", "container_inline_bytes", "old_value_sum", "wire_digest"),
    ("block_section_mutation_bench", "section_inline_bytes", "returned_sum", "nbt_digest"),
)


def statistics_for(values):
    middle = statistics.median(values)
    return {
        "median_ns": middle,
        "mad_ns": statistics.median(abs(value - middle) for value in values),
        "samples_ns": values,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--controls", action="store_true", help="summarize the longer supplemental core controls")
    controls = parser.parse_args().controls
    title = "Palette mutation longer controls" if controls else "Palette mutation ABBA measurements"
    suites = [(CASES[0], group) for group in ("read", "clone", "biome")] if controls else [(case, None) for case in CASES]
    summary = {"suite": "controls" if controls else "primary", "order": ["baseline-a", "candidate-a", "candidate-b", "baseline-b"], "benchmarks": []}
    markdown = [f"# {title}", "", "All cases are retained. Speedup is baseline median divided by candidate median; values below one are regressions. These are storage microbenchmarks, not whole-game measurements.", "", "Affinity was pinned, but an exclusive CPU reservation was not established. Some primary pass medians varied substantially; the raw samples, per-pass medians and longer supplementary control suite are retained so those cases can be assessed without discarding data.", ""]
    for (benchmark, inline, returned, serialized), group in suites:
        runs = []
        for label in summary["order"]:
            name = f"control-{label}-{group}-{benchmark}.json" if controls else f"final-{label}-{benchmark}.json"
            path = ROOT / name
            data = json.loads(path.read_text())
            runs.append((label, path, data, {case["case"]: case for case in data["modes"]}))
        reference = runs[0][2]
        cases = runs[0][3]
        for label, _, data, modes in runs[1:]:
            assert data["benchmark"] == benchmark
            assert data["repeats"] == reference["repeats"]
            assert data["rounds"] == reference["rounds"]
            assert list(modes) == list(cases), (benchmark, label, "case order changed")
            for name in cases:
                for field in (returned, "values_digest", serialized, "operation", "operations_per_sample", "distinct_values"):
                    assert cases[name][field] == modes[name][field], (benchmark, label, name, field)
        result = {
            "benchmark": benchmark,
            "filter": group,
            "rounds": reference["rounds"],
            "samples_per_revision": 2 * reference["repeats"],
            "raw_files": [path.name for _, path, _, _ in runs],
            "inline_bytes": {revision: next(data[inline] for label, _, data, _ in runs if label.startswith(revision)) for revision in ("baseline", "candidate")},
            "verified_fields": [returned, "values_digest", serialized],
            "cases": [],
        }
        heading = f"{benchmark} / {group}" if group else benchmark
        markdown += [f"## {heading}", "", f"{len(cases)} cases, {result['samples_per_revision']} samples per revision; {reference['rounds']} rounds per sample. All return, values and serialization digests match across all four passes.", "", "| Case | Baseline ns | Candidate ns | Speedup | Baseline MAD | Candidate MAD |", "| --- | ---: | ---: | ---: | ---: | ---: |"]
        for name, first in cases.items():
            row = {"case": name, "operation": first["operation"], "operations_per_sample": first["operations_per_sample"], "verification": {field: first[field] for field in (returned, "values_digest", serialized)}}
            for revision in ("baseline", "candidate"):
                sources = [modes[name] for label, _, _, modes in runs if label.startswith(revision)]
                assert sources[0]["heap_bytes"] == sources[1]["heap_bytes"], (benchmark, name, revision, "memory changed between passes")
                row[revision] = statistics_for([sample for source in sources for sample in source["ns_per_operation"]["samples"]])
                row[revision]["heap_bytes"] = sources[0]["heap_bytes"]
                row[revision]["pass_medians_ns"] = [source["ns_per_operation"]["median"] for source in sources]
            row["speedup"] = row["baseline"]["median_ns"] / row["candidate"]["median_ns"]
            row["cross_pass_speedup_range"] = [min(row["baseline"]["pass_medians_ns"]) / max(row["candidate"]["pass_medians_ns"]), max(row["baseline"]["pass_medians_ns"]) / min(row["candidate"]["pass_medians_ns"])]
            result["cases"].append(row)
            a, b = row["baseline"], row["candidate"]
            markdown.append(f"| {name} | {a['median_ns']:.3f} | {b['median_ns']:.3f} | {row['speedup']:.3f}× | {a['mad_ns']:.3f} | {b['mad_ns']:.3f} |")
        markdown += [""]
        summary["benchmarks"].append(result)
    stem = "controls-summary" if controls else "palette-mutations-abba-summary"
    json_path = ROOT / f"{stem}.json"
    markdown_path = ROOT / f"{stem}.md"
    json_path.write_text(json.dumps(summary, separators=(",", ":")) + "\n")
    markdown_path.write_text("\n".join(markdown))
    print(markdown_path.read_text())
    print(f"Summary JSON: {json_path}")


if __name__ == "__main__":
    main()
