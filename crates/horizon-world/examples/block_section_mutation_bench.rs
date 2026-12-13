//! Headless measurements of the block-section storage used by world generation
//! and server simulation. Synthetic states, no game resources or gameplay ticks.
//! Use this identical source on both revisions and compare the output digests.
use horizon_core::nbt::{JavaString, Limits, Tag, write_network};
use horizon_world::{
    DATA_VERSION,
    chunk::BlockSection,
    registry::{BlockRegistry, BlockStateId},
};
use serde_json::{Value, json};
use std::{error::Error, hint::black_box, time::Instant};

#[path = "support/bench_support.rs"]
mod bench_support;

const ENTRIES: usize = 4096;
const BASIS: u64 = 0xcbf2_9ce4_8422_2325;

fn registry() -> BlockRegistry {
    let states = 2048;
    let list = (0..states)
        .map(|i| {
            Tag::compound([(
                "id",
                Tag::String(format!("bench:block_{i}").as_str().into()),
            )])
        })
        .collect();
    let defaults = (0..states)
        .map(|i| {
            (
                JavaString::from(format!("bench:block_{i}").as_str()),
                Tag::Int(i),
            )
        })
        .collect();
    BlockRegistry::from_nbt(&Tag::compound([
        ("DataVersion", Tag::Int(DATA_VERSION)),
        ("states", Tag::List(list)),
        ("defaults", Tag::Compound(defaults)),
    ]))
    .unwrap()
}

#[derive(Clone, Copy)]
enum Work {
    Writes { runs: bool },
    FirstValue,
    Fill,
    Runs,
    Recycle,
    Collapse { runs: bool },
    Read,
}
impl Work {
    fn label(self) -> &'static str {
        match self {
            Self::Writes { runs: false } => "random_writes",
            Self::Writes { runs: true } => "value_runs",
            Self::FirstValue => "first_value_writes",
            Self::Fill => "fill",
            Self::Runs => "fill_run",
            Self::Recycle => "recycle",
            Self::Collapse { runs: false } => "collapse",
            Self::Collapse { runs: true } => "collapse_runs",
            Self::Read => "read",
        }
    }
    fn operation(self) -> &'static str {
        match self {
            Self::Writes { .. } | Self::FirstValue | Self::Recycle => "set",
            Self::Fill => "fill_section",
            Self::Runs => "fill_run_8",
            Self::Collapse { .. } => "clear_section",
            Self::Read => "get",
        }
    }
}
struct Case {
    name: String,
    distinct: usize,
    work: Work,
}
impl Case {
    fn new(distinct: usize, work: Work) -> Self {
        Self {
            name: format!("{}/{}", work.label(), distinct),
            distinct,
            work,
        }
    }
    fn initial(&self) -> Vec<BlockStateId> {
        (0..ENTRIES)
            .map(|i| {
                // Stable representatives in the first `distinct` cells make
                // random writes exercise a palette of exactly that size.
                let id = if i < self.distinct {
                    i
                } else if matches!(self.work, Work::Recycle) {
                    0
                } else {
                    (i * 73 + 19) % self.distinct
                };
                BlockStateId(id as u32)
            })
            .collect()
    }
    fn template<'r>(&self, registry: &'r BlockRegistry) -> BlockSection<'r> {
        let mut section = BlockSection::uniform(BlockStateId(0), registry).unwrap();
        for (i, state) in self.initial().into_iter().enumerate() {
            section.set(i, state).unwrap();
        }
        section
    }
    fn writes(&self) -> Vec<(usize, BlockStateId)> {
        if matches!(self.work, Work::Recycle) {
            return (1..self.distinct)
                .flat_map(|i| {
                    [
                        (i, BlockStateId(0)), // retire a singleton and free its slot
                        (i, BlockStateId((self.distinct + i) as u32)), // reuse that slot
                        (i, BlockStateId(0)), // retire the replacement
                        (i, BlockStateId(i as u32)), // reintroduce the old state
                    ]
                })
                .collect();
        }
        let mut random = 0x2545_f491_4f6c_dd1du64;
        (0..4096)
            .map(|i| {
                random = random
                    .wrapping_mul(6_364_136_223_846_793_005)
                    .wrapping_add(1);
                let at = self.distinct + (random >> 32) as usize % (ENTRIES - self.distinct);
                random = random
                    .wrapping_mul(6_364_136_223_846_793_005)
                    .wrapping_add(1);
                let ordinal = if matches!(self.work, Work::FirstValue) {
                    0
                } else if matches!(self.work, Work::Writes { runs: true }) {
                    i / 32 % self.distinct
                } else {
                    (random >> 32) as usize % self.distinct
                };
                (at, BlockStateId(ordinal as u32))
            })
            .collect()
    }

    fn clear_return_per_section(&self) -> Option<u64> {
        match self.work {
            Work::Collapse { runs: false } => {
                Some(self.initial().iter().map(|value| u64::from(value.0)).sum())
            }
            Work::Collapse { runs: true } => {
                // Filling air over air counts the top cell only. Each column
                // is visited once, so its top still has its initial value.
                Some(
                    self.initial()[15 * 256..]
                        .iter()
                        .filter(|v| v.0 == 0)
                        .count() as u64,
                )
            }
            _ => None,
        }
    }
}

fn cases() -> Vec<Case> {
    let mut cases = Vec::new();
    for distinct in [1, 2, 3, 4, 8, 15, 16, 32, 33, 64, 128, 256, 1024] {
        cases.push(Case::new(distinct, Work::Writes { runs: false }));
    }
    for distinct in [16, 256] {
        cases.push(Case::new(distinct, Work::FirstValue));
        cases.push(Case::new(distinct, Work::Writes { runs: true }));
    }
    for distinct in [2, 4, 8, 16, 64, 256, 1024] {
        cases.push(Case::new(distinct, Work::Fill));
    }
    for distinct in [2, 4, 8, 16, 32, 33, 64, 128, 256, 1024] {
        cases.push(Case::new(distinct, Work::Runs));
    }
    for distinct in [4, 8, 16, 64, 256, 1024] {
        cases.push(Case::new(distinct, Work::Recycle));
    }
    for distinct in [16, 256, 1024] {
        cases.push(Case::new(distinct, Work::Collapse { runs: false }));
        cases.push(Case::new(distinct, Work::Collapse { runs: true }));
    }
    for distinct in [16, 64, 256] {
        cases.push(Case::new(distinct, Work::Read));
    }
    cases
}

fn hash(mut h: u64, bytes: impl IntoIterator<Item = u8>) -> u64 {
    for b in bytes {
        h = (h ^ u64::from(b)).wrapping_mul(0x100_0000_01b3);
    }
    h
}
fn digests(section: &BlockSection<'_>) -> (String, String) {
    let values = (0..ENTRIES).fold(BASIS, |h, i| {
        hash(h, section.get(i).unwrap().0.to_le_bytes())
    });
    let nbt = write_network(&section.to_nbt().unwrap(), Limits::default()).unwrap();
    (
        format!("{values:016x}"),
        format!("{:016x}", hash(BASIS, nbt)),
    )
}

fn uniform_zero_nbt() -> Tag {
    // Literal expected saved representation, independent of BlockSection.
    Tag::compound([(
        "palette",
        Tag::List(vec![Tag::compound([(
            "id",
            Tag::String("bench:block_0".into()),
        )])]),
    )])
}

fn verify_clear(section: &BlockSection<'_>, expected_nbt: &Tag) {
    for at in 0..ENTRIES {
        assert_eq!(section.get(at).unwrap(), BlockStateId(0), "clear cell {at}");
    }
    assert_eq!(
        &section.to_nbt().unwrap(),
        expected_nbt,
        "complete uniform NBT"
    );
}

struct Sample {
    ns: f64,
    operations: usize,
    returned_sum: u64,
    values: String,
    nbt: String,
    before_heap: [usize; 2],
    after_heap: [usize; 2],
}
fn sample(case: &Case, registry: &BlockRegistry, rounds: usize) -> Sample {
    let mut section = case.template(registry);
    let before_heap = section.heap_bytes();
    let writes = case.writes();
    let mut returned_sum = 0u64;
    let mut elapsed = 0.0;
    let operations;
    match case.work {
        Work::Writes { .. } | Work::FirstValue | Work::Recycle => {
            let start = Instant::now();
            for _ in 0..rounds {
                for &(at, value) in black_box(&writes) {
                    returned_sum =
                        returned_sum.wrapping_add(u64::from(section.set(at, value).unwrap().0));
                }
            }
            elapsed = start.elapsed().as_secs_f64() * 1e9;
            operations = rounds * writes.len();
        }
        Work::Read => {
            let start = Instant::now();
            for _ in 0..rounds {
                for &(at, _) in black_box(&writes) {
                    returned_sum = returned_sum.wrapping_add(u64::from(section.get(at).unwrap().0));
                }
            }
            elapsed = start.elapsed().as_secs_f64() * 1e9;
            assert_eq!(section.heap_bytes(), before_heap, "read-only storage grew");
            operations = rounds * writes.len();
        }
        Work::Runs => {
            let mut random = 0x2545_f491_4f6c_dd1du64;
            let runs: Vec<_> = (0..4096)
                .map(|i| {
                    random = random
                        .wrapping_mul(6_364_136_223_846_793_005)
                        .wrapping_add(1);
                    let column = i * 73 % 256;
                    (
                        column % 16,
                        column / 16,
                        BlockStateId(((random >> 32) as usize % case.distinct) as u32),
                    )
                })
                .collect();
            let start = Instant::now();
            for _ in 0..rounds {
                for &(x, z, value) in black_box(&runs) {
                    // The pinned representative cells lie below this run.
                    returned_sum = returned_sum.wrapping_add(u64::from(
                        section
                            .fill_run(x, 8, z, 8, value, BlockStateId(0))
                            .unwrap(),
                    ));
                }
            }
            elapsed = start.elapsed().as_secs_f64() * 1e9;
            operations = rounds * runs.len();
        }
        Work::Fill => {
            let values = case.initial();
            for _ in 0..rounds {
                let mut sections: Vec<_> = (0..8)
                    .map(|_| BlockSection::uniform(BlockStateId(0), registry).unwrap())
                    .collect();
                let start = Instant::now();
                for container in black_box(&mut sections) {
                    for (at, &value) in black_box(&values).iter().enumerate() {
                        returned_sum = returned_sum
                            .wrapping_add(u64::from(container.set(at, value).unwrap().0));
                    }
                }
                elapsed += start.elapsed().as_secs_f64() * 1e9;
                section = sections.pop().unwrap();
                black_box(sections);
            }
            operations = rounds * 8;
        }
        Work::Collapse { runs } => {
            let expected_nbt = uniform_zero_nbt();
            for _ in 0..rounds {
                // Fresh mixed fixtures and their validation stay outside the
                // timer. Every measured clear retires states and storage.
                let mut sections: Vec<_> = (0..8).map(|_| case.template(registry)).collect();
                let start = Instant::now();
                for container in black_box(&mut sections) {
                    if runs {
                        for column in 0..256 {
                            returned_sum = returned_sum.wrapping_add(u64::from(
                                container
                                    .fill_run(
                                        column % 16,
                                        0,
                                        column / 16,
                                        16,
                                        BlockStateId(0),
                                        BlockStateId(0),
                                    )
                                    .unwrap(),
                            ));
                        }
                    } else {
                        for at in 0..ENTRIES {
                            returned_sum = returned_sum.wrapping_add(u64::from(
                                container.set(at, BlockStateId(0)).unwrap().0,
                            ));
                        }
                    }
                }
                elapsed += start.elapsed().as_secs_f64() * 1e9;
                for cleared in &sections {
                    verify_clear(cleared, &expected_nbt);
                }
                section = sections.pop().unwrap();
                black_box(sections);
            }
            operations = rounds * 8;
            assert_eq!(
                returned_sum,
                case.clear_return_per_section().unwrap() * operations as u64,
                "{} independent clear return sum",
                case.name,
            );
        }
    }
    black_box(returned_sum);
    let (values, nbt) = digests(&section);
    Sample {
        ns: elapsed / operations as f64,
        operations,
        returned_sum,
        values,
        nbt,
        before_heap,
        after_heap: section.heap_bytes(),
    }
}

fn run(case: &Case, registry: &BlockRegistry, repeats: usize, rounds: usize) -> Value {
    black_box(sample(case, registry, 1));
    let samples: Vec<_> = (0..repeats)
        .map(|_| sample(case, registry, rounds))
        .collect();
    let first = &samples[0];
    for actual in &samples[1..] {
        assert_eq!(
            actual.returned_sum, first.returned_sum,
            "{} return values",
            case.name
        );
        assert_eq!(actual.values, first.values, "{} final cells", case.name);
        assert_eq!(actual.nbt, first.nbt, "{} complete NBT", case.name);
        assert_eq!(
            actual.before_heap, first.before_heap,
            "{} initial heap",
            case.name
        );
        assert_eq!(
            actual.after_heap, first.after_heap,
            "{} final heap",
            case.name
        );
    }
    let times: Vec<_> = samples.iter().map(|sample| sample.ns).collect();
    json!({
        "case": case.name,
        "distinct_values": case.distinct,
        "operation": case.work.operation(),
        "operations_per_sample": first.operations,
        "ns_per_operation": bench_support::stats(&times),
        "returned_sum": format!("{:016x}", first.returned_sum),
        "values_digest": first.values,
        "nbt_digest": first.nbt,
        "independent_clear_expectation": case.clear_return_per_section().map(|returned| {
            let values = (0..ENTRIES).fold(BASIS, |h, _| hash(h, 0u32.to_le_bytes()));
            let nbt = write_network(&uniform_zero_nbt(), Limits::default()).unwrap();
            json!({
                "returned_per_section": returned,
                "values_digest": format!("{values:016x}"),
                "nbt_digest": format!("{:016x}", hash(BASIS, nbt)),
            })
        }),
        "heap_bytes": {
            "storage_before": first.before_heap[0],
            "palette_before": first.before_heap[1],
            "storage_after": first.after_heap[0],
            "palette_after": first.after_heap[1],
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
                    "Usage: block_section_mutation_bench [--json] [--repeats 1..101] [--rounds 1..1048576] [--filter TEXT] [--case NAME]"
                );
                return Ok(());
            }
            _ => return Err(format!("unknown argument: {arg}").into()),
        }
    }
    if !(1..=101).contains(&repeats) || !(1..=1_048_576).contains(&rounds) {
        return Err("repeats must be in 1..=101 and rounds in 1..=1048576".into());
    }
    let registry = registry();
    let modes: Vec<_> = cases()
        .iter()
        .filter(|case| case.name.contains(&filter))
        .filter(|case| exact.as_ref().is_none_or(|name| case.name == *name))
        .map(|case| run(case, &registry, repeats, rounds))
        .collect();
    if modes.is_empty() {
        return Err("filter matched no benchmark cases".into());
    }
    if as_json {
        println!(
            "{}",
            serde_json::to_string_pretty(&json!({
                "benchmark": "block_section_mutation_bench",
                "repeats": repeats,
                "rounds": rounds,
                "entries": ENTRIES,
                "section_inline_bytes": std::mem::size_of::<BlockSection<'_>>(),
                "modes": modes,
            }))?
        );
    } else {
        println!("Block-section storage; {repeats} samples, {rounds} rounds per sample.");
        for mode in modes {
            println!(
                "{}: median {:.2} ns/{}, MAD {:.2}; values {} NBT {} returns {}",
                mode["case"].as_str().unwrap(),
                mode["ns_per_operation"]["median"].as_f64().unwrap(),
                mode["operation"].as_str().unwrap(),
                mode["ns_per_operation"]["mad"].as_f64().unwrap(),
                mode["values_digest"].as_str().unwrap(),
                mode["nbt_digest"].as_str().unwrap(),
                mode["returned_sum"].as_str().unwrap(),
            );
        }
    }
    Ok(())
}
