
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

0000000000033be0 <<horizon_core::paletted::PalettedContainer>::get>:
   33be0:	push   %rax
   33be1:	mov    0x18(%rdi),%rax
   33be5:	movabs $0x8000000000000000,%rcx
   33bef:	xor    %rax,%rcx
   33bf2:	test   %rax,%rax
   33bf5:	mov    $0x1,%eax
   33bfa:	cmovs  %rcx,%rax
   33bfe:	test   %rax,%rax
   33c01:	je     33c49 <<horizon_core::paletted::PalettedContainer>::get+0x69>
   33c03:	cmp    $0x1,%rax
   33c07:	jne    33c4e <<horizon_core::paletted::PalettedContainer>::get+0x6e>
   33c09:	movzbl 0x5a(%rdi),%eax
   33c0d:	lea    -0x1(%rax),%ecx
   33c10:	mov    %eax,%edx
   33c12:	xor    %cl,%dl
   33c14:	cmp    %cl,%dl
   33c16:	jbe    33c95 <<horizon_core::paletted::PalettedContainer>::get+0xb5>
   33c18:	lea    0x100(%rax),%ecx
   33c1e:	tzcnt  %ecx,%r8d
   33c23:	mov    $0x6,%cl
   33c25:	sub    %r8b,%cl
   33c28:	mov    %rsi,%r9
   33c2b:	shr    %cl,%r9
   33c2e:	mov    $0x40,%edx
   33c33:	mov    %r8d,%ecx
   33c36:	shr    %cl,%rdx
   33c39:	mov    $0xffffffff,%ecx
   33c3e:	add    %edx,%ecx
   33c40:	and    %ecx,%esi
   33c42:	mov    %r8d,%ecx
   33c45:	shl    %cl,%esi
   33c47:	jmp    33cbd <<horizon_core::paletted::PalettedContainer>::get+0xdd>
   33c49:	mov    0x20(%rdi),%eax
   33c4c:	pop    %rcx
   33c4d:	ret
   33c4e:	movzbl 0x5a(%rdi),%r8d
   33c53:	lea    -0x1(%r8),%eax
   33c57:	mov    %r8d,%ecx
   33c5a:	xor    %al,%cl
   33c5c:	cmp    %al,%cl
   33c5e:	jbe    33d00 <<horizon_core::paletted::PalettedContainer>::get+0x120>
   33c64:	lea    0x100(%r8),%eax
   33c6b:	tzcnt  %eax,%eax
   33c6f:	mov    $0x6,%cl
   33c71:	sub    %al,%cl
   33c73:	mov    %rsi,%r9
   33c76:	shr    %cl,%r9
   33c79:	mov    $0x40,%edx
   33c7e:	mov    %eax,%ecx
   33c80:	shr    %cl,%rdx
   33c83:	mov    $0xffffffff,%ecx
   33c88:	add    %edx,%ecx
   33c8a:	and    %ecx,%esi
   33c8c:	mov    %eax,%ecx
   33c8e:	shl    %cl,%esi
   33c90:	jmp    33d2c <<horizon_core::paletted::PalettedContainer>::get+0x14c>
   33c95:	cmp    $0x21,%al
   33c97:	jae    33d8b <<horizon_core::paletted::PalettedContainer>::get+0x1ab>
   33c9d:	lea    -0x20f88(%rip),%rcx        # 12d1c <anon.24a5a6c0ba4891b70d8c6a6ff345635a.1.llvm.14883691188796083047+0x43c>
   33ca4:	mov    (%rcx,%rax,8),%r9d
   33ca8:	imul   %esi,%r9d
   33cac:	shr    $0x14,%r9d
   33cb0:	imul   %eax,%esi
   33cb3:	mov    %r9d,%edx
   33cb6:	imul   0x4(%rcx,%rax,8),%edx
   33cbb:	sub    %edx,%esi
   33cbd:	mov    0x10(%rdi),%rcx
   33cc1:	cmp    %rcx,%r9
   33cc4:	jae    33d55 <<horizon_core::paletted::PalettedContainer>::get+0x175>
   33cca:	mov    0x8(%rdi),%rcx
   33cce:	mov    (%rcx,%r9,8),%rdx
   33cd2:	mov    %esi,%ecx
   33cd4:	shr    %cl,%rdx
   33cd7:	mov    $0xffffffffffffffff,%r8
   33cde:	mov    %eax,%ecx
   33ce0:	shl    %cl,%r8
   33ce3:	mov    0x28(%rdi),%rsi
   33ce7:	not    %r8
   33cea:	and    %rdx,%r8
   33ced:	cmp    %rsi,%r8
   33cf0:	jae    33d7b <<horizon_core::paletted::PalettedContainer>::get+0x19b>
   33cf6:	mov    0x20(%rdi),%rax
   33cfa:	mov    (%rax,%r8,4),%eax
   33cfe:	pop    %rcx
   33cff:	ret
   33d00:	cmp    $0x21,%r8b
   33d04:	jae    33da0 <<horizon_core::paletted::PalettedContainer>::get+0x1c0>
   33d0a:	lea    -0x20ff5(%rip),%rax        # 12d1c <anon.24a5a6c0ba4891b70d8c6a6ff345635a.1.llvm.14883691188796083047+0x43c>
   33d11:	mov    (%rax,%r8,8),%r9d
   33d15:	imul   %esi,%r9d
   33d19:	shr    $0x14,%r9d
   33d1d:	imul   %r8d,%esi
   33d21:	mov    %r9d,%ecx
   33d24:	imul   0x4(%rax,%r8,8),%ecx
   33d2a:	sub    %ecx,%esi
   33d2c:	mov    0x10(%rdi),%rax
   33d30:	cmp    %rax,%r9
   33d33:	jae    33d68 <<horizon_core::paletted::PalettedContainer>::get+0x188>
   33d35:	mov    0x8(%rdi),%rax
   33d39:	mov    (%rax,%r9,8),%rax
   33d3d:	mov    %esi,%ecx
   33d3f:	shr    %cl,%rax
   33d42:	mov    $0xffffffffffffffff,%rdx
   33d49:	mov    %r8d,%ecx
   33d4c:	shl    %cl,%rdx
   33d4f:	not    %edx
   33d51:	and    %edx,%eax
   33d53:	pop    %rcx
   33d54:	ret
   33d55:	lea    0x5166c(%rip),%rdx        # 853c8 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x288>
   33d5c:	mov    %r9,%rdi
   33d5f:	mov    %rcx,%rsi
   33d62:	call   *0x544b0(%rip)        # 88218 <_DYNAMIC+0x338>
   33d68:	lea    0x51659(%rip),%rdx        # 853c8 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x288>
   33d6f:	mov    %r9,%rdi
   33d72:	mov    %rax,%rsi
   33d75:	call   *0x5449d(%rip)        # 88218 <_DYNAMIC+0x338>
   33d7b:	lea    0x5162e(%rip),%rdx        # 853b0 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x270>
   33d82:	mov    %r8,%rdi
   33d85:	call   *0x5448d(%rip)        # 88218 <_DYNAMIC+0x338>
   33d8b:	lea    0x5164e(%rip),%rdx        # 853e0 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x2a0>
   33d92:	mov    $0x21,%esi
   33d97:	mov    %rax,%rdi
   33d9a:	call   *0x54478(%rip)        # 88218 <_DYNAMIC+0x338>
   33da0:	lea    0x51639(%rip),%rdx        # 853e0 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x2a0>
   33da7:	mov    $0x21,%esi
   33dac:	mov    %r8,%rdi
   33daf:	call   *0x54463(%rip)        # 88218 <_DYNAMIC+0x338>
