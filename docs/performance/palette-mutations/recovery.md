# Palette regression follow-up recovery

The small-palette follow-up is being validated again after the execution environment was replaced before its commit was published. The uncommitted source, raw measurements and validation logs from that environment were lost. Historical summaries are not measurements of the reconstructed source.

This checkpoint restores the intended implementation:

- Direct uniform and small-palette write paths, fused packed replacement, and a grouped scan for cold large clones.
- Separate scalar and indexed world paths, cached-target writes, and validation before invalid writes can mutate storage or allocate an index.
- Deferred retired-index cleanup with guarded slot reuse and one-pass probe-cluster deletion.
- A full-width, eight-byte world cache and the existing vertical-fill count/order semantics.

Independent model, wire/NBT, alias, padding, invalid-write, cache and recycling coverage accompanies the code. Fresh compilation, tests and a predefined 95-case paired benchmark comparison are in progress. Results will identify the measured source and executables and retain every sample.

The [original optimization report](../palette-mutations.md) and its data describe the earlier published implementation, not this checkpoint.
