# Palette regression follow-up recovery

The small-palette follow-up is being validated again after the execution environment was replaced before its commit was published. The uncommitted source, raw measurements and validation logs from that environment were lost. Historical summaries are not measurements of the reconstructed source.

This checkpoint restores the intended implementation:

- Direct uniform and small-palette write paths, fused packed replacement, and a grouped scan for cold large clones.
- Separate scalar and indexed world paths, cached-target writes, and validation before invalid writes can mutate storage or allocate an index.
- Deferred retired-index cleanup with guarded slot reuse and one-pass probe-cluster deletion.
- A full-width, eight-byte world cache and the existing vertical-fill count/order semantics.

Independent model, wire/NBT, alias, padding, invalid-write, cache and recycling coverage accompanies the code. Both optimized benchmark builds pass. The first fresh [95-case paired comparison](fresh-followup/summary.md) completed with all content and fingerprint checks passing, but it found remaining small-world mutation regressions, including 15–16-state writes, fills, recycling and clearing. The complete raw archive is retained. These findings require another code change before this work can be considered regression-free; functional tests and the final repository gate remain pending.

The [original optimization report](../palette-mutations.md) and its data describe the earlier published implementation, not this checkpoint.

## First measured correction

Assembly inspection found that the shared write helper was still called on cached and scalar writes, adding its own five-register save/restore sequence. A single attribute change forces that helper to be inlined. The optimized rebuild passes and confirms the calls are gone; `set` grows from 1,024 to 1,486 bytes. [Build and assembly evidence](recovery/assembly/inline/findings.md) is retained. A second complete 95-case comparison and functional validation are pending.
