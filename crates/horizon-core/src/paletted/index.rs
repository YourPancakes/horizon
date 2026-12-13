//! Compact inverse lookup for local palettes. Slots hold palette ids plus one;
//! values remain in the palette owned by the caller.

/// A bounded inverse palette with no duplicated state values. Each slot is two
/// bytes, and at most half the slots are occupied. Palette ids must be less
/// than `u16::MAX` and values returned by `value_at` must remain unchanged until
/// their entry is removed. Repeated values keep the first inserted id.
#[derive(Debug)]
pub struct PaletteIndex {
    slots: Box<[u16]>,
    len: usize,
}

impl PaletteIndex {
    /// Space for at least `capacity` distinct values, rounded up to a power of
    /// two. Panics when capacity is zero or exceeds `u16::MAX`.
    pub fn new(capacity: usize) -> Self {
        assert!((1..=usize::from(u16::MAX)).contains(&capacity));
        Self {
            slots: vec![0; capacity.next_power_of_two() * 2].into_boxed_slice(),
            len: 0,
        }
    }

    /// The number of distinct values this table can hold while remaining at
    /// most half full. Palette growth past this capacity needs a new index.
    pub fn capacity(&self) -> usize {
        self.slots.len() / 2
    }

    /// Bytes in the slot allocation, excluding this index's own header.
    pub fn heap_bytes(&self) -> usize {
        self.slots.len() * std::mem::size_of::<u16>()
    }

    #[inline]
    fn home(&self, value: u32) -> usize {
        // Fx's integer mix keeps nearby and widely spaced state ids apart.
        let hash = u64::from(value)
            .wrapping_mul(0xf135_7aea_2e62_a9c5)
            .rotate_left(26);
        hash as usize & (self.slots.len() - 1)
    }

    #[inline]
    fn slot(&self, value: u32, value_at: &impl Fn(usize) -> u32) -> usize {
        let mask = self.slots.len() - 1;
        let mut slot = self.home(value);
        loop {
            let entry = self.slots[slot];
            if entry == 0 || value_at(usize::from(entry - 1)) == value {
                return slot;
            }
            slot = (slot + 1) & mask;
        }
    }

    #[inline]
    pub fn get(&self, value: u32, value_at: impl Fn(usize) -> u32) -> Option<usize> {
        let entry = self.slots[self.slot(value, &value_at)];
        (entry != 0).then(|| usize::from(entry - 1))
    }

    /// Inserts an id whose palette entry is already `value`. An existing
    /// value keeps its original id. Panics if a new entry would exceed the
    /// table's capacity or the id cannot fit in a slot.
    pub fn insert(&mut self, id: usize, value: u32, value_at: impl Fn(usize) -> u32) {
        assert!(id < usize::from(u16::MAX));
        let slot = self.slot(value, &value_at);
        if self.slots[slot] == 0 {
            assert!(
                self.len < self.capacity(),
                "palette index capacity exceeded"
            );
            self.slots[slot] = (id + 1) as u16;
            self.len += 1;
        }
    }

    /// Removes `value` before the caller overwrites or reuses its palette slot.
    /// Entries whose probe path crosses the hole move back into it. The scan
    /// continues to an empty slot, including past entries already at home.
    /// There are no tombstones to accumulate during repeated replacements.
    pub fn remove(&mut self, value: u32, value_at: impl Fn(usize) -> u32) -> Option<usize> {
        let mut hole = self.slot(value, &value_at);
        let removed = self.slots[hole];
        if removed == 0 {
            return None;
        }
        let mask = self.slots.len() - 1;
        let mut slot = hole;
        loop {
            slot = (slot + 1) & mask;
            let entry = self.slots[slot];
            if entry == 0 {
                break;
            }
            let home = self.home(value_at(usize::from(entry - 1)));
            if (hole.wrapping_sub(home) & mask) < (slot.wrapping_sub(home) & mask) {
                self.slots[hole] = entry;
                hole = slot;
            }
        }
        self.slots[hole] = 0;
        self.len -= 1;
        Some(usize::from(removed - 1))
    }
}

#[cfg(test)]
mod tests {
    use super::PaletteIndex;
    use std::collections::HashMap;

    #[test]
    fn duplicate_values_keep_first_inserted_ids_including_extremes() {
        let last = usize::from(u16::MAX) - 1;
        let mut palette = vec![0; last + 1];
        palette[last] = u32::MAX;
        palette[17] = u32::MAX;
        let value_at = |id| palette[id];
        let mut index = PaletteIndex::new(2);
        index.insert(last, u32::MAX, value_at);
        index.insert(17, u32::MAX, value_at);
        index.insert(0, 0, value_at);
        assert_eq!(index.get(u32::MAX, value_at), Some(last));
        assert_eq!(index.get(0, value_at), Some(0));
        assert_eq!(index.get(1, value_at), None);

        assert_eq!(index.remove(u32::MAX, value_at), Some(last));
        assert_eq!(index.get(u32::MAX, value_at), None);
        assert_eq!(index.get(0, value_at), Some(0));
        index.insert(17, u32::MAX, value_at);
        assert_eq!(index.get(u32::MAX, value_at), Some(17));
    }

    #[test]
    fn deletion_and_slot_reuse_match_an_independent_map() {
        // These values collide in the final bucket of a 16-slot table, so
        // deleting the head or middle has to preserve a wrapped probe chain.
        let palette = [26, 37, 48, 59, 85, 96, 107, 118];
        let mut expected = HashMap::new();
        let mut index = PaletteIndex::new(palette.len());
        for (id, &value) in palette.iter().enumerate() {
            expected.insert(value, id);
            index.insert(id, value, |id| palette[id]);
        }
        for removed in [26, 59, 118, 37, 85, 107, 48, 96] {
            assert_eq!(
                index.remove(removed, |id| palette[id]),
                expected.remove(&removed)
            );
            for value in palette {
                assert_eq!(
                    index.get(value, |id| palette[id]),
                    expected.get(&value).copied()
                );
            }
        }

        // Zero is at its home bucket between two colliding entries. Deletion
        // must scan past it to retain the entry displaced across the wrap.
        let palette = [26, 0, 37];
        let mut index = PaletteIndex::new(8);
        for (id, &value) in palette.iter().enumerate() {
            index.insert(id, value, |id| palette[id]);
        }
        assert_eq!(index.remove(26, |id| palette[id]), Some(0));
        assert_eq!(index.get(26, |id| palette[id]), None);
        assert_eq!(index.get(0, |id| palette[id]), Some(1));
        assert_eq!(index.get(37, |id| palette[id]), Some(2));

        let mut random = 0x7f4a_7c15_9e37_79b9u64;
        let mut next = || {
            random ^= random << 13;
            random ^= random >> 7;
            random ^= random << 17;
            random as u32
        };
        for capacity in [1, 8, 64, 256, 4096] {
            let mut palette: Vec<u32> = (0..capacity as u32).collect();
            let mut live = vec![false; capacity];
            let mut expected = HashMap::new();
            let mut index = PaletteIndex::new(capacity);
            for _ in 0..10_000 {
                let id = next() as usize % capacity;
                if live[id] {
                    let value = palette[id];
                    assert_eq!(index.remove(value, |i| palette[i]), expected.remove(&value));
                    live[id] = false;
                    assert_eq!(index.get(value, |i| palette[i]), None);
                }
                if !next().is_multiple_of(3) {
                    let mut value = next();
                    while expected.contains_key(&value) {
                        value = value.wrapping_add(1);
                    }
                    palette[id] = value;
                    live[id] = true;
                    expected.insert(value, id);
                    index.insert(id, value, |i| palette[i]);
                }
                for _ in 0..4 {
                    let probe = palette[next() as usize % capacity];
                    assert_eq!(
                        index.get(probe, |i| palette[i]),
                        expected.get(&probe).copied()
                    );
                }
                let absent = next();
                assert_eq!(
                    index.get(absent, |i| palette[i]),
                    expected.get(&absent).copied()
                );
            }
            for (value, id) in expected {
                assert_eq!(index.get(value, |i| palette[i]), Some(id));
            }
        }
    }
}
