# Isolated value-first small-palette scan

The only source change is the `id_in::<false>` predicate:
`count != 0 && v == state` becomes `v == state && count != 0`.
Both conditions, slot order and dead-slot rejection remain intact.

## Source and build provenance

- Source before: `66ac319ea8392041f975daec989f1c16c769c4365a88bbd07b565edaadc3597c`
- Source after: `6d047f55285d4ad2276e716f59f212bfc5c52f0d007f579b8311149a5f35db82`
- Binary before: `ba90f46b8adc0cd1d8707e677e847b14639ccf2bbcd4ecf4e40506084b8b295b`
- Binary after: `cf59022e69be9609ebb8798a2d9e5c3a65921376c83d0683bb8d540b9f23a4e1`
- All 9,010 protected source fingerprints were rechecked.
  Only the exact predicate replacement in `chunk.rs` changed.
- Build: `CARGO_BUILD_JOBS=2 cargo build --profile fast --locked -j 2 -p horizon-world --example block_section_mutation_bench`.
- Restored Rust 1.100.1 and the same native dependency environment; exit
  0 after 55.925 seconds. Full log and start/exit
  metadata are preserved beside this report.
- No tests or timing runs were performed. No git, docs or archive writes occurred.

## Confirmed generated control flow

In both public `set` and the small air lookup inside `fill_run`, the generated
value comparison now precedes the count comparison. A mismatching value branches
directly to the next slot, skipping the count probe in the emitted control flow.
The original binaries did the count probe first on every visited slot.

`write_resolved` remains fully inlined: no separate symbol and no calls from
public `set` or `set_indexed`. Function sizes are unchanged from the prior
candidate: `set` 1,486 bytes, `fill_run` 1,465 bytes, `set_indexed` 1,693 bytes.
These establish the intended code-generation change, not a performance result.

## set: before

```asm
   a8910:	inc    r12
   a8913:	cmp    r13,r12
   a8916:	je     a895e <<horizon_world::chunk::BlockSection>::set+0x2be>
   a8918:	cmp    WORD PTR [r9+r12*2],0x0
   a891e:	je     a8910 <<horizon_world::chunk::BlockSection>::set+0x270>
   a8920:	cmp    DWORD PTR [r11+r12*4],ebp
   a8924:	jne    a8910 <<horizon_world::chunk::BlockSection>::set+0x270>
   a8926:	mov    rcx,rbp
   a8929:	shl    rcx,0x20
   a892d:	add    rcx,r12
```

## set: after

```asm
   b7d54:	jmp    b7d68 <<horizon_world::chunk::BlockSection>::set+0x278>
   b7d56:	cs nop WORD PTR [rax+rax*1+0x0]
   b7d60:	inc    r12
   b7d63:	cmp    r13,r12
   b7d66:	je     b7dae <<horizon_world::chunk::BlockSection>::set+0x2be>
   b7d68:	cmp    DWORD PTR [r11+r12*4],ebp
   b7d6c:	jne    b7d60 <<horizon_world::chunk::BlockSection>::set+0x270>
   b7d6e:	cmp    WORD PTR [r9+r12*2],0x0
   b7d74:	je     b7d60 <<horizon_world::chunk::BlockSection>::set+0x270>
   b7d76:	mov    rcx,rbp
   b7d79:	shl    rcx,0x20
   b7d7d:	add    rcx,r12
   b7d80:	inc    rcx
   b7d83:	mov    QWORD PTR [rsi+0x88],rcx
   b7d8a:	jmp    b7e45 <<horizon_world::chunk::BlockSection>::set+0x355>
```

## fill_run: before

```asm
   a94bc:	inc    rdx
   a94bf:	cmp    rax,rdx
   a94c2:	je     a952f <<horizon_world::chunk::BlockSection>::fill_run+0x27f>
   a94c4:	cmp    WORD PTR [r10+rdx*2],0x0
   a94ca:	je     a94bc <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   a94cc:	mov    r15d,DWORD PTR [rsp+0xe8]
   a94d4:	cmp    DWORD PTR [r9+rdx*4],r15d
   a94d8:	jne    a94bc <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   a94da:	mov    eax,DWORD PTR [rsp+0xe8]
   a94e1:	shl    rax,0x20
```

## fill_run: after

```asm
   b890a:	jmp    b8914 <<horizon_world::chunk::BlockSection>::fill_run+0x214>
   b890c:	inc    rdx
   b890f:	cmp    rax,rdx
   b8912:	je     b897f <<horizon_world::chunk::BlockSection>::fill_run+0x27f>
   b8914:	mov    r15d,DWORD PTR [rsp+0xe8]
   b891c:	cmp    DWORD PTR [r9+rdx*4],r15d
   b8920:	jne    b890c <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   b8922:	cmp    WORD PTR [r10+rdx*2],0x0
   b8928:	je     b890c <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   b892a:	mov    eax,DWORD PTR [rsp+0xe8]
   b8931:	shl    rax,0x20
   b8935:	add    rax,rdx
   b8938:	inc    rax
   b893b:	mov    QWORD PTR [r11+0x88],rax
   b8942:	mov    r9d,edx
```
