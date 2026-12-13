
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

0000000000033bb0 <<horizon_core::paletted::PalettedContainer>::get>:
   33bb0:	push   %rax
   33bb1:	mov    (%rdi),%rax
   33bb4:	movabs $0x8000000000000000,%rcx
   33bbe:	xor    %rax,%rcx
   33bc1:	test   %rax,%rax
   33bc4:	mov    $0x1,%eax
   33bc9:	cmovs  %rcx,%rax
   33bcd:	test   %rax,%rax
   33bd0:	je     33c18 <<horizon_core::paletted::PalettedContainer>::get+0x68>
   33bd2:	cmp    $0x1,%rax
   33bd6:	jne    33c1d <<horizon_core::paletted::PalettedContainer>::get+0x6d>
   33bd8:	movzbl 0x32(%rdi),%eax
   33bdc:	lea    -0x1(%rax),%ecx
   33bdf:	mov    %eax,%edx
   33be1:	xor    %cl,%dl
   33be3:	cmp    %cl,%dl
   33be5:	jbe    33c64 <<horizon_core::paletted::PalettedContainer>::get+0xb4>
   33be7:	lea    0x100(%rax),%ecx
   33bed:	tzcnt  %ecx,%r8d
   33bf2:	mov    $0x6,%cl
   33bf4:	sub    %r8b,%cl
   33bf7:	mov    %rsi,%r9
   33bfa:	shr    %cl,%r9
   33bfd:	mov    $0x40,%edx
   33c02:	mov    %r8d,%ecx
   33c05:	shr    %cl,%rdx
   33c08:	mov    $0xffffffff,%ecx
   33c0d:	add    %edx,%ecx
   33c0f:	and    %ecx,%esi
   33c11:	mov    %r8d,%ecx
   33c14:	shl    %cl,%esi
   33c16:	jmp    33c8c <<horizon_core::paletted::PalettedContainer>::get+0xdc>
   33c18:	mov    0x8(%rdi),%eax
   33c1b:	pop    %rcx
   33c1c:	ret
   33c1d:	movzbl 0x32(%rdi),%r8d
   33c22:	lea    -0x1(%r8),%eax
   33c26:	mov    %r8d,%ecx
   33c29:	xor    %al,%cl
   33c2b:	cmp    %al,%cl
   33c2d:	jbe    33ccf <<horizon_core::paletted::PalettedContainer>::get+0x11f>
   33c33:	lea    0x100(%r8),%eax
   33c3a:	tzcnt  %eax,%eax
   33c3e:	mov    $0x6,%cl
   33c40:	sub    %al,%cl
   33c42:	mov    %rsi,%r9
   33c45:	shr    %cl,%r9
   33c48:	mov    $0x40,%edx
   33c4d:	mov    %eax,%ecx
   33c4f:	shr    %cl,%rdx
   33c52:	mov    $0xffffffff,%ecx
   33c57:	add    %edx,%ecx
   33c59:	and    %ecx,%esi
   33c5b:	mov    %eax,%ecx
   33c5d:	shl    %cl,%esi
   33c5f:	jmp    33cfb <<horizon_core::paletted::PalettedContainer>::get+0x14b>
   33c64:	cmp    $0x21,%al
   33c66:	jae    33d5a <<horizon_core::paletted::PalettedContainer>::get+0x1aa>
   33c6c:	lea    -0x20f57(%rip),%rcx        # 12d1c <anon.24a5a6c0ba4891b70d8c6a6ff345635a.1.llvm.14883691188796083047+0x43c>
   33c73:	mov    (%rcx,%rax,8),%r9d
   33c77:	imul   %esi,%r9d
   33c7b:	shr    $0x14,%r9d
   33c7f:	imul   %eax,%esi
   33c82:	mov    %r9d,%edx
   33c85:	imul   0x4(%rcx,%rax,8),%edx
   33c8a:	sub    %edx,%esi
   33c8c:	mov    0x28(%rdi),%rcx
   33c90:	cmp    %rcx,%r9
   33c93:	jae    33d24 <<horizon_core::paletted::PalettedContainer>::get+0x174>
   33c99:	mov    0x20(%rdi),%rcx
   33c9d:	mov    (%rcx,%r9,8),%rdx
   33ca1:	mov    %esi,%ecx
   33ca3:	shr    %cl,%rdx
   33ca6:	mov    $0xffffffffffffffff,%r8
   33cad:	mov    %eax,%ecx
   33caf:	shl    %cl,%r8
   33cb2:	mov    0x10(%rdi),%rsi
   33cb6:	not    %r8
   33cb9:	and    %rdx,%r8
   33cbc:	cmp    %rsi,%r8
   33cbf:	jae    33d4a <<horizon_core::paletted::PalettedContainer>::get+0x19a>
   33cc5:	mov    0x8(%rdi),%rax
   33cc9:	mov    (%rax,%r8,4),%eax
   33ccd:	pop    %rcx
   33cce:	ret
   33ccf:	cmp    $0x21,%r8b
   33cd3:	jae    33d6f <<horizon_core::paletted::PalettedContainer>::get+0x1bf>
   33cd9:	lea    -0x20fc4(%rip),%rax        # 12d1c <anon.24a5a6c0ba4891b70d8c6a6ff345635a.1.llvm.14883691188796083047+0x43c>
   33ce0:	mov    (%rax,%r8,8),%r9d
   33ce4:	imul   %esi,%r9d
   33ce8:	shr    $0x14,%r9d
   33cec:	imul   %r8d,%esi
   33cf0:	mov    %r9d,%ecx
   33cf3:	imul   0x4(%rax,%r8,8),%ecx
   33cf9:	sub    %ecx,%esi
   33cfb:	mov    0x28(%rdi),%rax
   33cff:	cmp    %rax,%r9
   33d02:	jae    33d37 <<horizon_core::paletted::PalettedContainer>::get+0x187>
   33d04:	mov    0x20(%rdi),%rax
   33d08:	mov    (%rax,%r9,8),%rax
   33d0c:	mov    %esi,%ecx
   33d0e:	shr    %cl,%rax
   33d11:	mov    $0xffffffffffffffff,%rdx
   33d18:	mov    %r8d,%ecx
   33d1b:	shl    %cl,%rdx
   33d1e:	not    %edx
   33d20:	and    %edx,%eax
   33d22:	pop    %rcx
   33d23:	ret
   33d24:	lea    0x5165d(%rip),%rdx        # 85388 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x288>
   33d2b:	mov    %r9,%rdi
   33d2e:	mov    %rcx,%rsi
   33d31:	call   *0x544a1(%rip)        # 881d8 <_DYNAMIC+0x338>
   33d37:	lea    0x5164a(%rip),%rdx        # 85388 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x288>
   33d3e:	mov    %r9,%rdi
   33d41:	mov    %rax,%rsi
   33d44:	call   *0x5448e(%rip)        # 881d8 <_DYNAMIC+0x338>
   33d4a:	lea    0x5161f(%rip),%rdx        # 85370 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x270>
   33d51:	mov    %r8,%rdi
   33d54:	call   *0x5447e(%rip)        # 881d8 <_DYNAMIC+0x338>
   33d5a:	lea    0x5163f(%rip),%rdx        # 853a0 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x2a0>
   33d61:	mov    $0x21,%esi
   33d66:	mov    %rax,%rdi
   33d69:	call   *0x54469(%rip)        # 881d8 <_DYNAMIC+0x338>
   33d6f:	lea    0x5162a(%rip),%rdx        # 853a0 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x2a0>
   33d76:	mov    $0x21,%esi
   33d7b:	mov    %r8,%rdi
   33d7e:	call   *0x54454(%rip)        # 881d8 <_DYNAMIC+0x338>
