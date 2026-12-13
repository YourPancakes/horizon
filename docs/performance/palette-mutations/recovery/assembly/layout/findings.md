# Core layout candidate: build and structural verification

Only the declaration order and `repr(C)` of `PalettedContainer` changed, with a
short explanatory comment. Methods, tests and benchmark workloads are unchanged;
[layout.patch](layout.patch) records the exact change.

The authorized two-example fast build passed in 12.86 s.
Its complete output and metadata are [build.log](build.log) and
[build-result.json](build-result.json). Source hashes stayed unchanged through
the build and inspection; final fingerprints are in [freeze.json](freeze.json).

One explicitly authorized harness invocation reported **96 inline bytes**. Its
[raw stdout](layout-smoke.stdout.json), [stderr](layout-smoke.stderr.log), and
[command/result metadata](layout-smoke-result.json) are retained. The invocation
used one sample and one round only to inspect layout. Its timings are not a
performance comparison. No tests or comparative benchmarks were run.

The selected compiled `get` accesses palette tag/data/length at offsets
0/8/16, packed words data/length at 32/40, and bits at **50**. Its read fields
therefore occupy a 51-byte prefix. The constructor places strategy at 48/49,
the save-seen flag at 51, identity at 56, the saved-cache state at 80, and the
mutation-index pointer at 88. This does not guarantee a single hardware cache
line or establish a performance result.

After normalizing explicit field offsets, relocation addresses and branch
targets to instruction indices, `get` matches the preceding candidate:
**128 instructions, no additional load/branch/call**. Its machine-code
size is 468 bytes versus 469, because the palette tag now uses a zero-offset
load. The timed read inner loop retains its eight instructions. Its container pointer
and loop-end registers exchange `rbx`/`r15`; the cursor and accumulator remain
`r14`/`r12`. It matches after explicitly normalizing those roles.
[Assembly comparison](assembly-comparison.json) retains the exact normalization
and raw selected-function excerpts; [candidate get](candidate-get.asm) and
[constructor](candidate-new.asm) are separately readable.

No timing or hardware-causality claim follows from these structural checks.
The candidate is frozen for the parent's predefined comparison.
