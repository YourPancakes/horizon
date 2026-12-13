# Unbuilt core hot-field layout candidate

No source has been edited and no layout candidate has been compiled or measured.

The recorded binary has words at 0..23, palette at 24..47, identity at 48..63,
saved-cache storage at 64..79, mutation-index pointer at 80..87, strategy at
88..89, bits at 90, and the save-seen flag at 91. The
[constructor excerpt](candidate-new.asm), read excerpt, and mutation prefix
establish the accessed offsets; 96 bytes is the existing reported container
size. The small field sizes and alignment below are a layout calculation for
this x86-64 build and require verification after compilation.

A concrete candidate is `#[repr(C)]` on `PalettedContainer` with these private
fields in declaration order:

| Field | Predicted offset | Predicted size |
| --- | ---: | ---: |
| palette | 0 | 24 |
| words | 24 | 24 |
| strategy | 48 | 2 |
| bits | 50 | 1 |
| packed_once | 51 | 1 |
| identity | 56 | 16 |
| saved_nbt | 72 | 16 |
| lookup | 88 | 8 |

This calculation retains 96 bytes while placing the read fields within the
first 51 bytes. It does not guarantee one hardware cache line: the object is
only aligned to eight bytes. Keeping palette before words also preserves their
current declaration order for clone allocation and destruction.

All fields remain private; constructors and algorithms use named fields, and
wire/NBT encoding is explicit. No on-disk format or public method signature
needs to change. The nested types retain their existing Rust representations;
this is not a new claim that the whole type is a stable FFI layout. Derived
Debug field ordering would change with declaration order.

Before accepting the candidate, verify its actual size and read-field offsets
in the freshly compiled binary. Use the existing semantic suites for words,
padding, aliases, stamps, clone/save behavior, and cache invalidation. Compare
the predefined read 16/64/256 cases with mutation, growth, clone and clone-edit
controls, using the same harness and process-order protocol. Retain every
negative result. The hypothesis is reduced separation between frequently read
fields, not a proven explanation of the existing timing difference; frame and
instruction placement may change too. No alignment padding or benchmark-specific
palette cutoff is proposed.
