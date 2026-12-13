# Core read-path assembly comparison

The timed read loops execute the same instruction sequence after register renaming. Their selected `get` bodies also match after normalizing relocation addresses and the bit-width field offset. This inspection identifies no added lookup load, branch, or call on the ordinary read path. It does not explain the timing difference or classify it as noise.

## Exact binaries

| Binary | SHA256 |
| --- | --- |
| Baseline | `375bf6d2c9011aa15134fca911b4a5584cd8f10dda0c94d4e025afae1a2a4805` |
| Candidate | `1d0d528401f569a869215d7a44ff8a8719790ea0ce7a13875d4b709988bb59f0` |

Hashes were checked before and after extraction. Full commands, raw excerpts and normalized instruction lists are in [evidence.json](evidence.json).

## Concrete comparison

| Property | Baseline | Candidate |
| --- | ---: | ---: |
| Timed `get` entry | `0x33490` | `0x33be0` |
| Selected `get` size | 469 bytes | 469 bytes |
| Selected `get` instruction count, including error paths | 128 | 128 |
| Read inner loop | `0x31cc0..0x31cdb` | `0x321e0..0x321fb` |
| Inner-loop instruction count | 8 | 8 |
| Calls per cell | 1 direct call to `get` | 1 direct call to `get` |
| `sample` stack reservation | `0x288` (648 bytes) | `0x2b8` (696 bytes) |
| Template offset from that stack pointer | `0xf0` | `0x118` |
| Bit-width offset from container | `0x52` | `0x5a` |

The hot loop keeps its cursor and accumulated old-value sum in registers. The candidate exchanges `r12` and `r14` compared with the baseline; it adds no inner-loop spill. Both `get` bodies push one word and have the same local/global/single dispatch, width selection, packed load, bounds checks, shifts and palette load. Error calls are the same after relocation normalization. Neither reads the optional mutation index.

The words pointer (`+0x08`), words length (`+0x10`), palette tag/capacity (`+0x18`), palette data/uniform value (`+0x20`) and palette length (`+0x28`) retain their offsets. Only the loaded bit-width offset moves by eight bytes. The function's relative control-flow layout is unchanged, while its linked placement and the enclosing sample stack layout differ. These layout observations establish no cache, alignment or scheduling cause.

## Excerpts

- [Baseline get](baseline-get.asm) / [candidate get](candidate-get.asm)
- [Baseline complete read arm prefix and loops](baseline-read.asm) / [candidate read arm prefix and loops](candidate-read.asm)
- [Baseline inner loop](baseline-loop.asm) / [candidate inner loop](candidate-loop.asm)
- [Baseline frame](baseline-frame.asm) / [candidate frame](candidate-frame.asm)

No source, build artifacts, test outcomes or measurement data were changed. The existing performance observations must be evaluated separately from this static comparison.
