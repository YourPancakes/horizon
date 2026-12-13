# Existing binary inspection: world set, source 571ae76

Read-only inspection after the primary timing window closed. No source changes,
builds, tests or timings were performed. This identifies emitted overhead; it
does not establish its measured contribution to any regression.

## Binary fingerprints

- baseline: `a5ca58f548ab55ddc6fa3d1aac43efcdaf0d93875931ce6ae84532aa7b5a6b9e`
  - `/workspace/scratch/385da34ebe58/horizon-baseline-perf/target/fast/examples/block_section_mutation_bench`
- candidate: `1958f6aad68ae25b62ec408352dd84ada7e7391008bea667363700f8302175b7`
  - `/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench`

## Findings

1. `write_resolved` remains a separate 276-byte function. Public `set` calls it
   on both cached target writes and scalar lookup hits. Its prologue saves five
   registers; it also reloads storage/count fields and rechecks bounds. Baseline
   performs its write/count epilogue directly inside `set`.
2. The duplicate source-level `LastState` lookup does not survive in the small
   path. One packed-cache probe precedes dispatch; the scalar scan follows
   directly on a cache miss.
3. Both baseline and candidate compare a slot's count before its value in the
   scalar loop. Value-first remains a separate possible work-removal experiment,
   but it is not needed to explain the demonstrated extra helper call.
4. Candidate public `set` is 1,024 bytes and has six register saves plus a 40-byte
   local frame. Baseline public `set` is 3,812 bytes with six saves plus a 376-byte
   local frame. Cold growth outlining has therefore kept the public body small;
   the extra hot helper call is an independently observable cost.

Recommended first isolated change: force only the small shared `write_resolved`
helper inline. Keep the scalar predicate and all other source unchanged, inspect
its resulting assembly, then measure. This is a recommendation awaiting root
approval, not an applied patch or a claimed performance result.

## Compact instruction evidence

### Single cache probe and cached-write call

```asm
   a88d4:	mov    r10,QWORD PTR [rsi+0x88]
   a88db:	test   r10d,r10d
   a88de:	sete   bpl
   a88e2:	mov    r15,r10
   a88e5:	shr    r15,0x20
   a88e9:	cmp    ebx,r15d
   a88ec:	setne  r15b
   a88f0:	or     r15b,bpl
   a88f3:	jne    a892f <<horizon_world::chunk::BlockSection>::set+0x19f>
   a88f5:	lea    r8d,[r10-0x1]
   a88f9:	mov    r15,rdi
   a88fc:	mov    rdi,rsi
   a88ff:	mov    rsi,rax
   a8902:	mov    edx,r11d
   a8905:	mov    ecx,r14d
   a8908:	mov    r9d,ebx
   a890b:	call   a8670 <<horizon_world::chunk::BlockSection>::write_resolved>
   a8910:	mov    rdi,r15
```

### Candidate count-first scalar loop

```asm
   a8960:	inc    r15
   a8963:	cmp    rbp,r15
   a8966:	je     a89ab <<horizon_world::chunk::BlockSection>::set+0x21b>
   a8968:	cmp    WORD PTR [r12+r15*2],0x0
   a896e:	je     a8960 <<horizon_world::chunk::BlockSection>::set+0x1d0>
   a8970:	cmp    DWORD PTR [r8+r15*4],ebx
   a8974:	jne    a8960 <<horizon_world::chunk::BlockSection>::set+0x1d0>
```

### Scanned-hit write call

```asm
   a8a21:	mov    QWORD PTR [rsi+0x88],rcx
   a8a28:	mov    rdi,rsi
   a8a2b:	mov    rsi,rax
   a8a2e:	mov    edx,r11d
   a8a31:	mov    ecx,r14d
   a8a34:	mov    r8d,r15d
   a8a37:	mov    r9d,ebx
   a8a3a:	call   a8670 <<horizon_world::chunk::BlockSection>::write_resolved>
```

### write_resolved prologue and repeated storage checks

```asm
   a8670:	push   rbp
   a8671:	push   r15
   a8673:	push   r14
   a8675:	push   r12
   a8677:	push   rbx
   a8678:	cmp    QWORD PTR [rdi+0x48],0xffffffffffffffff
   a867d:	je     a8734 <<horizon_world::chunk::BlockSection>::write_resolved+0xc4>
   a8683:	mov    rax,QWORD PTR [rdi+0x58]
   a8687:	cmp    rsi,rax
   a868a:	jae    a8751 <<horizon_world::chunk::BlockSection>::write_resolved+0xe1>
   a8690:	mov    ebx,ecx
   a8692:	mov    ecx,edx
```

### Baseline count-first scalar loop

```asm
   a1980:	inc    rdi
   a1983:	cmp    r9,rdi
   a1986:	je     a199a <<horizon_world::chunk::BlockSection>::set+0x36a>
   a1988:	cmp    WORD PTR [r8+rdi*2],0x0
   a198e:	je     a1980 <<horizon_world::chunk::BlockSection>::set+0x350>
   a1990:	cmp    DWORD PTR [rcx+rdi*4],eax
   a1993:	jne    a1980 <<horizon_world::chunk::BlockSection>::set+0x350>
```

### Baseline inline write and count updates

```asm
   a1f42:	lea    rax,[r14+0x48]
   a1f46:	cmp    QWORD PTR [rax],0xffffffffffffffff
   a1f4a:	je     a22ed <<horizon_world::chunk::BlockSection>::set+0xcbd>
   a1f50:	mov    rsi,QWORD PTR [r14+0x58]
   a1f54:	cmp    r15,rsi
   a1f57:	jae    a23ea <<horizon_world::chunk::BlockSection>::set+0xdba>
   a1f5d:	mov    rax,QWORD PTR [r14+0x50]
   a1f61:	mov    rdx,QWORD PTR [r14+0x70]
   a1f65:	mov    ecx,r12d
   a1f68:	shl    rdx,cl
   a1f6b:	not    rdx
   a1f6e:	and    rdx,QWORD PTR [rax+r15*8]
   a1f72:	mov    edi,edi
   a1f74:	mov    rsi,rdi
   a1f77:	shl    rsi,cl
   a1f7a:	or     rsi,rdx
   a1f7d:	mov    QWORD PTR [rax+r15*8],rsi
   a1f81:	mov    rsi,QWORD PTR [r14+0x28]
   a1f85:	cmp    r13,rsi
   a1f88:	jae    a23fa <<horizon_world::chunk::BlockSection>::set+0xdca>
   a1f8e:	mov    rcx,QWORD PTR [r14+0x20]
   a1f92:	movzx  eax,WORD PTR [rcx+r13*2]
   a1f97:	dec    eax
   a1f99:	mov    WORD PTR [rcx+r13*2],ax
   a1f9e:	mov    rsi,QWORD PTR [r14+0x28]
   a1fa2:	cmp    rsi,rdi
   a1fa5:	jbe    a240a <<horizon_world::chunk::BlockSection>::set+0xdda>
   a1fab:	mov    rcx,QWORD PTR [r14+0x20]
   a1faf:	movzx  r15d,WORD PTR [rcx+rdi*2]
   a1fb4:	inc    r15d
   a1fb7:	mov    WORD PTR [rcx+rdi*2],r15w
   a1fbc:	test   ax,ax
   a1fbf:	jne    a201b <<horizon_world::chunk::BlockSection>::set+0x9eb>
```
