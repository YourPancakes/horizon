# Two-field compact state cache

## Isolated source change

`LastState(u64)` was replaced with `LastState { state: BlockStateId,
encoded_id: u32 }`. Both fields are 32 bits. The encoded id remains id + 1,
zero remains empty, subtraction is guarded by nonzero, and clearing requires
both the state and id to match. The private constructor/lookup/clear API is
unchanged. No callsite or test changes were needed.

The source diff is limited to the cache definition/implementation and its
comment. All 9,010 recorded source fingerprints were checked; only
`chunk.rs` changed. Scalar scanning, write helper inlining, indexed mutation,
validation, counts/free lists and vertical filling are unchanged.

## Build and layout smoke

The exact world-only build used restored Rust 1.100.1:

`CARGO_BUILD_JOBS=2 cargo build --profile fast --locked -j 2 -p horizon-world --example block_section_mutation_bench`

Exit 0 after 59.826 seconds. Full logs/start/exit metadata are retained.
One authorized `read/16 --repeats 1 --rounds 1 --json` smoke reports
**176 bytes per BlockSection**, unchanged. Its raw output is kept in
`layout-smoke.json`; the recorded timing is not performance evidence.
No comparative timing or tests ran.

## Actual generated cache operations

The new probe directly loads the 32-bit encoded id and compares the 32-bit state
field. The old cached-state copy and right shift by 32 are absent. The cache
update now stores state, computes id + 1 with LEA, and stores encoded_id: three
instructions, replacing the old move/shift/add/increment/64-bit-store sequence.
The fields occupy offsets 0x88 and 0x8c in public set; the cache remains within
the same eight-byte area used by the old packed word.

`write_resolved` remains fully inlined. Method sizes before/after:
`set` 1486/1496 bytes; `fill_run` 1465/1473; `set_indexed` 1693/1685.
No performance improvement is claimed from these code-generation observations.

## Hashes and preserved evidence

- Source before: `6d047f55285d4ad2276e716f59f212bfc5c52f0d007f579b8311149a5f35db82`
- Source after: `b831b12399e19e7418d8eebf2432d8d07f12d1c587cc80f4c7c1b910a5dd45d1`
- Actual 4b3 world binary before: `f8a8bed7eb9f5281c8a9bd0f405f58c284980d3109580581d6a339e2ffa79af2`
- Verified before copy: `/workspace/scratch/385da34ebe58/world-cache-fields/before-block_section_mutation_bench`
- World binary after: `e713c362cd2d0772dfcd47fa86428095d17bbb3a427674e1192f7f36d8e13fe1`
- Core binary before and after, unchanged: `75a7b977520888c4acbb3fb9e8c7335a3ef7546755f907ec52482f4e0cec4dd3`

### Before: packed cache probe

```asm
   b7c61:	mov    rdi,QWORD PTR [rsi+0x88]
   b7c68:	test   edi,edi
   b7c6a:	sete   bl
   b7c6d:	mov    r9,rdi
   b7c70:	shr    r9,0x20
   b7c74:	cmp    r15d,r9d
   b7c77:	setne  r9b
   b7c7b:	or     r9b,bl
   b7c7e:	jne    b7d2a <<horizon_world::chunk::BlockSection>::set+0x23a>
```

### After: direct field probe

```asm
   b7c4d:	mov    r9d,DWORD PTR [rsi+0x8c]
   b7c54:	test   r9d,r9d
   b7c57:	sete   bl
   b7c5a:	mov    QWORD PTR [rsp+0x8],r15
   b7c5f:	cmp    DWORD PTR [rsi+0x88],r15d
   b7c66:	setne  r15b
   b7c6a:	or     r15b,bl
   b7c6d:	jne    b7ce8 <<horizon_world::chunk::BlockSection>::set+0x1f8>
```

### Before: packed cache update

```asm
   b7d76:	mov    rcx,rbp
   b7d79:	shl    rcx,0x20
   b7d7d:	add    rcx,r12
   b7d80:	inc    rcx
   b7d83:	mov    QWORD PTR [rsi+0x88],rcx
```

### After: direct field update

```asm
   b7d3a:	mov    DWORD PTR [rsi+0x88],r15d
   b7d41:	lea    ecx,[r12+0x1]
   b7d46:	mov    DWORD PTR [rsi+0x8c],ecx
```
