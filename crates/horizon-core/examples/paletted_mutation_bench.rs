//! Reproducible, headless measurements of resident palette mutation.
//!
//! Run the same source against both revisions. These are storage workloads,
//! not a frame-rate or whole-server benchmark; no Minecraft resources are used.
use horizon_core::paletted::{PalettedContainer, Strategy};
use serde_json::{Value, json};
use std::{error::Error, hint::black_box, time::Instant};

const BLOCKS: Strategy = Strategy::blocks(16);
const BIOMES: Strategy = Strategy::biomes(7);
const BATCH: usize = 64;
const BASIS: u64 = 0xcbf2_9ce4_8422_2325;

#[derive(Clone, Copy)]
enum Ids {
    Dense,
    Sparse,
    Biome,
}
impl Ids {
    fn value(self, ordinal: usize) -> u32 {
        match self {
            Self::Dense => ordinal as u32 * 61 + 17,
            // Exercise the full u32 domain without allocating a table by registry id.
            Self::Sparse => (ordinal as u32).wrapping_mul(0x9e37_79b9) ^ 0xffff_ffff,
            Self::Biome => ordinal as u32,
        }
    }
    fn label(self) -> &'static str {
        match self {
            Self::Dense => "dense",
            Self::Sparse => "sparse",
            Self::Biome => "biome",
        }
    }
}

#[derive(Clone, Copy)]
enum Work {
    Writes { runs: bool },
    FirstValue,
    Growth,
    Fill,
    Clone { edit: bool },
    Read,
}
impl Work {
    fn label(self) -> &'static str {
        match self {
            Self::Writes { runs: false } => "random_writes",
            Self::Writes { runs: true } => "value_runs",
            Self::FirstValue => "first_value_writes",
            Self::Growth => "grow",
            Self::Fill => "fill",
            Self::Clone { edit: false } => "clone_warm",
            Self::Clone { edit: true } => "clone_warm_and_edit",
            Self::Read => "read",
        }
    }
    fn operation(self) -> &'static str {
        match self {
            Self::Writes { .. } | Self::FirstValue | Self::Growth => "set",
            Self::Fill => "fill_container",
            Self::Clone { edit: false } => "clone",
            Self::Clone { edit: true } => "clone_and_set",
            Self::Read => "get",
        }
    }
}

struct Case {
    name: String,
    strategy: Strategy,
    distinct: usize,
    ids: Ids,
    work: Work,
}
impl Case {
    fn new(strategy: Strategy, distinct: usize, ids: Ids, work: Work) -> Self {
        let name = format!("{}/{}/{}", work.label(), ids.label(), distinct);
        Self {
            name,
            strategy,
            distinct,
            ids,
            work,
        }
    }
    fn template(&self) -> PalettedContainer {
        let values: Vec<_> = (0..self.strategy.entries())
            .map(|i| self.ids.value((i * 73 + 19) % self.distinct))
            .collect();
        PalettedContainer::from_values(self.strategy, &values)
    }
    fn writes(&self) -> Vec<(usize, u32)> {
        let entries = self.strategy.entries();
        let mut random = 0x2545_f491_4f6c_dd1du64;
        (0..4096)
            .map(|i| {
                random = random
                    .wrapping_mul(6_364_136_223_846_793_005)
                    .wrapping_add(1);
                let at = (random >> 32) as usize % entries;
                random = random
                    .wrapping_mul(6_364_136_223_846_793_005)
                    .wrapping_add(1);
                let ordinal = if matches!(self.work, Work::FirstValue) {
                    // This is the first value encountered by template(), so a
                    // linear palette finds it in a single comparison.
                    19 % self.distinct
                } else if matches!(self.work, Work::Writes { runs: true }) {
                    i / 32 % self.distinct
                } else {
                    (random >> 32) as usize % self.distinct
                };
                (at, self.ids.value(ordinal))
            })
            .collect()
    }
}

fn cases() -> Vec<Case> {
    let mut cases = Vec::new();
    for distinct in [1, 4, 16, 32, 64, 128, 256, 512] {
        cases.push(Case::new(
            BLOCKS,
            distinct,
            Ids::Dense,
            Work::Writes { runs: false },
        ));
    }
    for distinct in [16, 64, 256] {
        cases.push(Case::new(
            BLOCKS,
            distinct,
            Ids::Dense,
            Work::Writes { runs: true },
        ));
        cases.push(Case::new(BLOCKS, distinct, Ids::Dense, Work::FirstValue));
    }
    for distinct in [32, 128, 256, 512] {
        cases.push(Case::new(
            Strategy::blocks(32),
            distinct,
            Ids::Sparse,
            Work::Writes { runs: false },
        ));
    }
    for distinct in [1, 16, 32, 64, 128, 256] {
        cases.push(Case::new(BLOCKS, distinct, Ids::Dense, Work::Growth));
    }
    cases.push(Case::new(
        Strategy::blocks(32),
        128,
        Ids::Sparse,
        Work::Growth,
    ));
    for distinct in [64, 256, 1024] {
        cases.push(Case::new(BLOCKS, distinct, Ids::Dense, Work::Fill));
    }
    cases.push(Case::new(
        Strategy::blocks(32),
        256,
        Ids::Sparse,
        Work::Fill,
    ));
    for distinct in [16, 64, 256] {
        cases.push(Case::new(
            BLOCKS,
            distinct,
            Ids::Dense,
            Work::Clone { edit: false },
        ));
        cases.push(Case::new(
            BLOCKS,
            distinct,
            Ids::Dense,
            Work::Clone { edit: true },
        ));
        cases.push(Case::new(BLOCKS, distinct, Ids::Dense, Work::Read));
    }
    for distinct in [1, 4, 8, 16] {
        cases.push(Case::new(
            BIOMES,
            distinct,
            Ids::Biome,
            Work::Writes { runs: false },
        ));
    }
    for distinct in [1, 2, 4, 8] {
        cases.push(Case::new(BIOMES, distinct, Ids::Biome, Work::Growth));
    }
    cases
}

fn hash(mut h: u64, bytes: impl IntoIterator<Item = u8>) -> u64 {
    for b in bytes {
        h = (h ^ u64::from(b)).wrapping_mul(0x100_0000_01b3);
    }
    h
}

/// Hash actual cells and the complete resident wire representation separately.
/// Cross-revision comparisons must match both, not just the timing.
fn digests(container: &PalettedContainer) -> (String, String) {
    let values = (0..container.strategy().entries())
        .fold(BASIS, |h, i| hash(h, container.get(i).to_le_bytes()));
    let (bits, palette, words) = container.to_wire();
    let wire = hash(BASIS, [bits]);
    let wire = hash(wire, (palette.len() as u64).to_le_bytes());
    let wire = palette
        .iter()
        .fold(wire, |h, value| hash(h, value.to_le_bytes()));
    let wire = words
        .iter()
        .fold(wire, |h, word| hash(h, word.to_le_bytes()));
    (format!("{values:016x}"), format!("{wire:016x}"))
}

/// Build a mutation lookup, if the implementation has one, without changing
/// the template's palette order or cell contents. Clone timings include any
/// work that cloning an already-edited resident section requires.
fn warm(container: &mut PalettedContainer, case: &Case) {
    if case.distinct > 1 {
        let old = container.get(0);
        let alternate = case.ids.value(usize::from(old == case.ids.value(0)));
        // Include repeated edits: an implementation may admit a lookup only
        // after a resident section has demonstrated that it is being edited.
        for _ in 0..32 {
            container.set(0, alternate);
            container.set(0, old);
        }
    }
}

struct Sample {
    ns: f64,
    operations: usize,
    old_sum: u64,
    values: String,
    wire: String,
    initial_heap: usize,
    warm_heap: usize,
    final_heap: usize,
}

fn sample(case: &Case, rounds: usize) -> Sample {
    let mut template = case.template();
    let initial_heap = template.heap_bytes();
    let before_reads = digests(&template);
    assert_eq!(
        template.heap_bytes(),
        initial_heap,
        "read-only storage grew"
    );
    if !matches!(case.work, Work::Read) {
        warm(&mut template, case);
        assert_eq!(digests(&template), before_reads, "warmup changed storage");
    }
    let warm_heap = template.heap_bytes();
    let writes = case.writes();
    let mut old_sum = 0u64;
    let mut elapsed = 0.0;
    let operations;
    let final_container;
    match case.work {
        Work::Writes { .. } | Work::FirstValue => {
            // One resident container across all rounds: setup, the first lookup
            // construction and final verification are outside the measured loop.
            let start = Instant::now();
            for _ in 0..rounds {
                for &(at, value) in black_box(&writes) {
                    old_sum = old_sum.wrapping_add(u64::from(template.set(at, value)));
                }
            }
            elapsed = start.elapsed().as_secs_f64() * 1e9;
            operations = rounds * writes.len();
            final_container = template;
        }
        Work::Read => {
            let start = Instant::now();
            for _ in 0..rounds {
                for &(at, _) in black_box(&writes) {
                    old_sum = old_sum.wrapping_add(u64::from(template.get(at)));
                }
            }
            elapsed = start.elapsed().as_secs_f64() * 1e9;
            assert_eq!(
                template.heap_bytes(),
                initial_heap,
                "reads allocated a lookup"
            );
            operations = rounds * writes.len();
            final_container = template;
        }
        Work::Growth => {
            // Clone outside each timed batch so this measures only insertion
            // across a bit-width boundary, including the complete repack.
            let mut last = None;
            let new_value = case.ids.value(case.distinct);
            for _ in 0..rounds {
                let mut containers: Vec<_> = (0..BATCH).map(|_| template.clone()).collect();
                let start = Instant::now();
                for container in black_box(&mut containers) {
                    old_sum = old_sum.wrapping_add(u64::from(container.set(37, new_value)));
                }
                elapsed += start.elapsed().as_secs_f64() * 1e9;
                last = containers.pop();
                black_box(containers);
            }
            operations = rounds * BATCH;
            final_container = last.unwrap();
        }
        Work::Fill => {
            // Populate whole new sections through production set(), including
            // every resize. This is a storage workload, not terrain generation.
            let values: Vec<_> = (0..case.strategy.entries())
                .map(|i| case.ids.value((i * 73 + 19) % case.distinct))
                .collect();
            let mut last = None;
            for _ in 0..rounds {
                let mut containers: Vec<_> = (0..8)
                    .map(|_| PalettedContainer::new(case.strategy, case.ids.value(0)))
                    .collect();
                let start = Instant::now();
                for container in black_box(&mut containers) {
                    for (at, &value) in black_box(&values).iter().enumerate() {
                        old_sum = old_sum.wrapping_add(u64::from(container.set(at, value)));
                    }
                }
                elapsed += start.elapsed().as_secs_f64() * 1e9;
                last = containers.pop();
                black_box(containers);
            }
            operations = rounds * 8;
            final_container = last.unwrap();
        }
        Work::Clone { edit } => {
            let mut last = None;
            let new_value = case.ids.value(0);
            for _ in 0..rounds {
                // Releasing prior snapshots is outside the clone timer.
                let mut containers = Vec::with_capacity(BATCH);
                let start = Instant::now();
                for _ in 0..BATCH {
                    let mut container = black_box(&template).clone();
                    if edit {
                        old_sum = old_sum.wrapping_add(u64::from(container.set(0, new_value)));
                    }
                    containers.push(container);
                }
                elapsed += start.elapsed().as_secs_f64() * 1e9;
                last = containers.pop();
                black_box(containers);
            }
            operations = rounds * BATCH;
            final_container = last.unwrap();
        }
    }
    black_box(old_sum);
    let (values, wire) = digests(&final_container);
    Sample {
        ns: elapsed / operations as f64,
        operations,
        old_sum,
        values,
        wire,
        initial_heap,
        warm_heap,
        final_heap: final_container.heap_bytes(),
    }
}

fn median(values: &mut [f64]) -> f64 {
    values.sort_unstable_by(f64::total_cmp);
    let high = values.len() / 2;
    if values.len().is_multiple_of(2) {
        values[high - 1].midpoint(values[high])
    } else {
        values[high]
    }
}

fn run(case: &Case, repeats: usize, rounds: usize) -> Value {
    // Warm process code/data caches with the same case; each sample owns its
    // own reproducible fixture, so iterations do not change the workload.
    black_box(sample(case, 1));
    let samples: Vec<_> = (0..repeats).map(|_| sample(case, rounds)).collect();
    let first = &samples[0];
    for actual in &samples[1..] {
        assert_eq!(actual.old_sum, first.old_sum, "{} return values", case.name);
        assert_eq!(actual.values, first.values, "{} final cells", case.name);
        assert_eq!(actual.wire, first.wire, "{} resident wire", case.name);
        assert_eq!(
            (actual.initial_heap, actual.warm_heap, actual.final_heap),
            (first.initial_heap, first.warm_heap, first.final_heap),
            "{} heap use changed between samples",
            case.name
        );
    }
    let times: Vec<_> = samples.iter().map(|sample| sample.ns).collect();
    let middle = median(&mut times.clone());
    let mad = median(&mut times.iter().map(|t| (t - middle).abs()).collect::<Vec<_>>());
    json!({
        "case": case.name,
        "entries": case.strategy.entries(),
        "distinct_values": case.distinct,
        "global_bits": case.strategy.global_bits,
        "operation": case.work.operation(),
        "operations_per_sample": first.operations,
        "ns_per_operation": { "median": middle, "mad": mad, "samples": times },
        "old_value_sum": format!("{:016x}", first.old_sum),
        "values_digest": first.values,
        "wire_digest": first.wire,
        "heap_bytes": {
            "read_only": first.initial_heap,
            "warm": first.warm_heap,
            "after": first.final_heap,
        },
    })
}

fn main() -> Result<(), Box<dyn Error>> {
    let (mut as_json, mut repeats, mut rounds) = (false, 7usize, 16usize);
    let mut filter = String::new();
    let mut exact = None;
    let mut args = std::env::args().skip(1);
    while let Some(arg) = args.next() {
        match arg.as_str() {
            "--json" => as_json = true,
            "--repeats" => repeats = args.next().ok_or("--repeats needs a count")?.parse()?,
            "--rounds" => rounds = args.next().ok_or("--rounds needs a count")?.parse()?,
            "--filter" => filter = args.next().ok_or("--filter needs a substring")?,
            "--case" => exact = Some(args.next().ok_or("--case needs an exact case name")?),
            "--help" | "-h" => {
                println!(
                    "Usage: paletted_mutation_bench [--json] [--repeats 1..101] [--rounds 1..1048576] [--filter TEXT] [--case NAME]"
                );
                return Ok(());
            }
            _ => return Err(format!("unknown argument: {arg}").into()),
        }
    }
    if !(1..=101).contains(&repeats) || !(1..=1_048_576).contains(&rounds) {
        return Err("repeats must be in 1..=101 and rounds in 1..=1048576".into());
    }
    let modes: Vec<_> = cases()
        .iter()
        .filter(|case| case.name.contains(&filter))
        .filter(|case| exact.as_ref().is_none_or(|name| case.name == *name))
        .map(|case| run(case, repeats, rounds))
        .collect();
    if modes.is_empty() {
        return Err("filter matched no benchmark cases".into());
    }
    if as_json {
        println!(
            "{}",
            serde_json::to_string_pretty(&json!({
                "benchmark": "paletted_mutation_bench",
                "repeats": repeats,
                "rounds": rounds,
                "container_inline_bytes": std::mem::size_of::<PalettedContainer>(),
                "modes": modes,
            }))?
        );
    } else {
        println!("Resident palette storage; {repeats} samples, {rounds} rounds per sample.");
        for mode in modes {
            println!(
                "{}: median {:.2} ns/{}, MAD {:.2}; heap read/warm/after {}/{}/{}; values {} wire {} returns {}",
                mode["case"].as_str().unwrap(),
                mode["ns_per_operation"]["median"].as_f64().unwrap(),
                mode["operation"].as_str().unwrap(),
                mode["ns_per_operation"]["mad"].as_f64().unwrap(),
                mode["heap_bytes"]["read_only"],
                mode["heap_bytes"]["warm"],
                mode["heap_bytes"]["after"],
                mode["values_digest"].as_str().unwrap(),
                mode["wire_digest"].as_str().unwrap(),
                mode["old_value_sum"].as_str().unwrap(),
            );
        }
    }
    Ok(())
}
