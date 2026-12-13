//! Mutation compatibility against an unpacked, deliberately simple model.
use super::*;

/// No production palette, packing, or lookup helpers: keep the original
/// observable first-match / first-resident-use rules over an array of cells.
struct Model {
    strategy: Strategy,
    bits: u8,
    palette: Vec<u32>,
    cells: Vec<u32>,
}

impl Model {
    fn new(strategy: Strategy, value: u32) -> Self {
        Self {
            strategy,
            bits: 0,
            palette: vec![value],
            cells: vec![value; strategy.entries()],
        }
    }

    fn from_wire(strategy: Strategy, bits: u8, palette: Vec<u32>, ids: &[u32]) -> Self {
        Self {
            strategy,
            bits,
            cells: ids.iter().map(|&id| palette[id as usize]).collect(),
            palette,
        }
    }

    fn set(&mut self, index: usize, value: u32) -> u32 {
        let old = self.cells[index];
        if !self.palette.is_empty() && !self.palette.contains(&value) {
            if self.palette.len() == 1 << self.bits {
                self.bits = match (self.strategy.kind, self.bits) {
                    (Kind::Blocks, 0) => 4,
                    (Kind::Blocks, 8) | (Kind::Biomes, 3) => self.strategy.global_bits,
                    (_, bits) => bits + 1,
                };
                self.palette.clear();
                let max_local_bits = match self.strategy.kind {
                    Kind::Blocks => 8,
                    Kind::Biomes => 3,
                };
                if self.bits <= max_local_bits {
                    for &cell in &self.cells {
                        if !self.palette.contains(&cell) {
                            self.palette.push(cell);
                        }
                    }
                }
            }
            if !self.palette.is_empty() && !self.palette.contains(&value) {
                self.palette.push(value);
            }
        }
        self.cells[index] = value;
        old
    }

    fn assert_matches(&self, actual: &PalettedContainer) {
        let (bits, palette, words) = actual.to_wire();
        assert_eq!(bits, self.bits);
        assert_eq!(palette, self.palette);
        let ids: Vec<_> = self
            .cells
            .iter()
            .map(|&value| {
                if self.palette.is_empty() {
                    value
                } else {
                    self.palette.iter().position(|&v| v == value).unwrap() as u32
                }
            })
            .collect();
        assert_eq!(words, encode(self.bits, &ids));
        let mut values = vec![0; self.cells.len()];
        actual.unpack(&mut values);
        assert_eq!(values, self.cells);
    }
}

fn encode(bits: u8, ids: &[u32]) -> Vec<u64> {
    if bits == 0 {
        return Vec::new();
    }
    let bits = usize::from(bits);
    ids.chunks(64 / bits)
        .map(|chunk| {
            chunk.iter().enumerate().fold(0, |word, (slot, &id)| {
                word | (u64::from(id) << (slot * bits))
            })
        })
        .collect()
}

#[test]
fn edits_keep_exact_wire_order_through_every_growth_threshold() {
    for strategy in [Strategy::blocks(32), Strategy::biomes(32)] {
        let mut actual = PalettedContainer::new(strategy, u32::MAX);
        let mut model = Model::new(strategy, u32::MAX);
        // Uniform writes still count as writes, including at counter wrap.
        // The first real edit must retain the original value in every other
        // cell and grow to the strategy's first resident width.
        actual.identity.edits = u32::MAX;
        let uid = actual.stamp().0;
        assert_eq!(actual.set(0, u32::MAX), model.set(0, u32::MAX));
        assert_eq!(actual.stamp(), (uid, 0));
        model.assert_matches(&actual);
        let mut random = 0xb5ad_4ece_da1c_e2a9;
        let mut edits = Vec::new();
        // Keep every introduced value alive, crossing every local width.
        let distinct = match strategy.kind {
            Kind::Blocks => 280,
            Kind::Biomes => 20,
        };
        for id in 0..distinct {
            edits.push((id, (id as u32).wrapping_mul(0x9e37_79b9)));
        }
        for _ in 0..4_000 {
            let r = rng(&mut random);
            edits.push((
                r as usize % strategy.entries(),
                ((r >> 32) as u32 % distinct as u32).wrapping_mul(0x9e37_79b9),
            ));
        }
        for (step, (index, value)) in edits.into_iter().enumerate() {
            let before = actual.bits();
            assert_eq!(actual.set(index, value), model.set(index, value));
            if actual.bits() != before || step % 127 == 0 {
                model.assert_matches(&actual);
                let (bits, palette, words) = actual.to_wire();
                actual =
                    PalettedContainer::from_wire(strategy, bits, palette, words.to_vec()).unwrap();
            }
        }
        model.assert_matches(&actual);
    }
}

#[test]
fn growth_deduplicates_and_discards_unused_entries_in_resident_cell_order() {
    for (strategy, widths) in [
        (Strategy::blocks(32), &[4u8, 5, 6, 7, 8][..]),
        (Strategy::biomes(32), &[1u8, 2, 3][..]),
    ] {
        for &bits in widths {
            let capacity = 1usize << bits;
            // Even slots duplicate their preceding slot. The final pair is
            // unused; neither aliases nor dead entries may survive a resize.
            let palette: Vec<u32> = (0..capacity)
                .map(|id| ((id / 2) as u32).wrapping_mul(0x9e37_79b9))
                .collect();
            let used = capacity.saturating_sub(2).max(1);
            let ids: Vec<u32> = (0..strategy.entries())
                .map(|i| (used - 1 - i % used) as u32)
                .collect();
            let words = encode(bits, &ids);
            let mut actual =
                PalettedContainer::from_wire(strategy, bits, palette.clone(), words).unwrap();
            let mut model = Model::from_wire(strategy, bits, palette, &ids);
            let last = strategy.entries() - 1;
            assert_eq!(actual.set(last, u32::MAX), model.set(last, u32::MAX));
            model.assert_matches(&actual);
        }
    }
}

#[test]
fn repeated_alias_writes_choose_first_id_and_preserve_padding() {
    let strategy = Strategy::blocks(32);
    for bits in 5u8..=8 {
        let capacity = 1usize << bits;
        let palette: Vec<_> = (0..capacity)
            .map(|id| match id % 4 {
                0 => 0,
                1 => u32::MAX,
                _ => (id / 2) as u32 * 65_536,
            })
            .collect();
        let ids: Vec<_> = (0..strategy.entries())
            .map(|i| (i % capacity) as u32)
            .collect();
        let mut expected = encode(bits, &ids);
        let per = 64 / usize::from(bits);
        // All unused bits, including the final word's unused fields, are
        // deliberately nonzero. An ordinary edit must not re-encode them.
        for (word, chunk) in expected.iter_mut().zip(ids.chunks(per)) {
            let used = chunk.len() * usize::from(bits);
            if used < 64 {
                *word |= u64::MAX << used;
            }
        }
        let mut actual =
            PalettedContainer::from_wire(strategy, bits, palette.clone(), expected.clone())
                .unwrap();
        let stamp = actual.stamp();
        for step in 0..512 {
            let index = (step * 127 + 11) % strategy.entries();
            let value = palette[step % capacity];
            let first_id = palette.iter().position(|&v| v == value).unwrap();
            let shift = index % per * usize::from(bits);
            let mask = (1u64 << bits) - 1;
            let previous = ((expected[index / per] >> shift) & mask) as usize;
            assert_eq!(actual.set(index, value), palette[previous]);
            expected[index / per] =
                (expected[index / per] & !(mask << shift)) | ((first_id as u64) << shift);
        }
        let (actual_bits, actual_palette, actual_words) = actual.to_wire();
        assert_eq!(actual_bits, bits);
        assert_eq!(actual_palette, palette);
        assert_eq!(actual_words, expected);
        assert_eq!(actual.stamp(), (stamp.0, stamp.1.wrapping_add(512)));
    }
}

#[test]
fn edited_large_palette_clones_are_independent_and_keep_save_results() {
    let strategy = Strategy::blocks(16);
    let values: Vec<_> = (0..4096).map(|i| (i % 200) as u32).collect();
    let mut original = PalettedContainer::from_values(strategy, &values);
    // Warm any write index, then form a worker/save snapshot.
    for _ in 0..64 {
        original.set(4095, 133);
    }
    original.identity.edits = u32::MAX;
    let uid = original.stamp().0;
    assert_eq!(original.set(4095, 133), 133);
    assert_eq!(original.stamp(), (uid, 0));
    let snapshot = original.clone();
    let before = snapshot.pack();
    let mut edited = snapshot.clone();
    for i in 0..4096 {
        assert_eq!(edited.set(i, 600), snapshot.get(i));
    }
    assert_eq!(snapshot.pack(), before);
    assert_eq!(original.pack(), before);
    assert_eq!(edited.uniform(), Some(600));
    let packed = edited.pack();
    assert_eq!(packed.palette, vec![600]);
    assert_eq!(packed.data, None);
    // Each clone owns its edit identity, independent of copied write state.
    assert_ne!(snapshot.stamp().0, original.stamp().0);
    assert_ne!(edited.stamp().0, snapshot.stamp().0);

    // Every edit below starts from a fresh clone. Duplicate aliases straddle
    // four-entry boundaries, and lengths 17..=23 include tails of all sizes.
    // Check raw IDs as well as values: untouched aliases must stay untouched.
    let strategy = Strategy::blocks(32);
    for len in 17..=23 {
        let mut palette: Vec<_> = (0..len)
            .map(|id| (id as u32).wrapping_mul(0x9e37_79b9))
            .collect();
        palette[4] = palette[3];
        palette[16] = palette[15];
        let ids: Vec<_> = (0..strategy.entries()).map(|i| (i % len) as u32).collect();
        let words = encode(5, &ids);
        let mut original =
            PalettedContainer::from_wire(strategy, 5, palette.clone(), words.clone()).unwrap();
        for _ in 0..64 {
            assert_eq!(original.set(1, palette[1]), palette[1]);
        }
        let original_stamp = original.stamp();
        let before = original.pack();
        for value in palette.iter().copied().chain(std::iter::once(u32::MAX)) {
            let mut edited = original.clone();
            let stamp = edited.stamp();
            assert_ne!(stamp.0, original_stamp.0);
            assert_eq!(stamp.1, 0);
            let mut expected_palette = palette.clone();
            let expected_id = match palette.iter().position(|&entry| entry == value) {
                Some(id) => id,
                None => {
                    expected_palette.push(value);
                    palette.len()
                }
            };
            let mut expected_ids = ids.clone();
            let cell = strategy.entries() - 1;
            assert_eq!(edited.set(cell, value), palette[ids[cell] as usize]);
            expected_ids[cell] = expected_id as u32;
            let (bits, actual_palette, actual_words) = edited.to_wire();
            assert_eq!(bits, 5);
            assert_eq!(actual_palette, expected_palette);
            assert_eq!(actual_words, encode(5, &expected_ids));
            assert_eq!(edited.stamp(), (stamp.0, 1));
        }
        assert_eq!(original.to_wire(), (5, palette, words.as_slice()));
        assert_eq!(original.stamp(), original_stamp);
        assert_eq!(original.pack(), before);
    }
}
