
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b7af0 <<horizon_world::chunk::BlockSection>::set>:
   b7af0:	push   rbp
   b7af1:	push   r15
   b7af3:	push   r14
   b7af5:	push   r13
   b7af7:	push   r12
   b7af9:	push   rbx
   b7afa:	sub    rsp,0x38
   b7afe:	mov    rbx,rdi
   b7b01:	cmp    rdx,0xfff
   b7b08:	ja     b7f68 <<horizon_world::chunk::BlockSection>::set+0x478>
   b7b0e:	mov    r11d,ecx
   b7b11:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   b7b16:	je     b7b4e <<horizon_world::chunk::BlockSection>::set+0x5e>
   b7b18:	cmp    BYTE PTR [rsi+0x78],0x0
   b7b1c:	je     b7b6f <<horizon_world::chunk::BlockSection>::set+0x7f>
   b7b1e:	mov    r8,QWORD PTR [rsi+0x68]
   b7b22:	test   r8,r8
   b7b25:	je     b8020 <<horizon_world::chunk::BlockSection>::set+0x530>
   b7b2b:	mov    rax,rdx
   b7b2e:	or     rax,r8
   b7b31:	mov    rcx,rdx
   b7b34:	shr    rax,0x20
   b7b38:	je     b7be4 <<horizon_world::chunk::BlockSection>::set+0xf4>
   b7b3e:	mov    rax,rdx
   b7b41:	xor    edx,edx
   b7b43:	div    r8
   b7b46:	mov    r8,rdx
   b7b49:	jmp    b7bee <<horizon_world::chunk::BlockSection>::set+0xfe>
   b7b4e:	cmp    QWORD PTR [rsi+0x10],0x0
   b7b53:	je     b800f <<horizon_world::chunk::BlockSection>::set+0x51f>
   b7b59:	mov    rax,QWORD PTR [rsi+0x8]
   b7b5d:	cmp    DWORD PTR [rax],r11d
   b7b60:	jne    b7f88 <<horizon_world::chunk::BlockSection>::set+0x498>
   b7b66:	mov    DWORD PTR [rbx+0x4],r11d
   b7b6a:	jmp    b7efb <<horizon_world::chunk::BlockSection>::set+0x40b>
   b7b6f:	movzx  ecx,BYTE PTR [rsi+0x79]
   b7b73:	lea    eax,[rcx-0x1]
   b7b76:	mov    r8d,ecx
   b7b79:	xor    r8b,al
   b7b7c:	cmp    r8b,al
   b7b7f:	jbe    b7bb5 <<horizon_world::chunk::BlockSection>::set+0xc5>
   b7b81:	or     ecx,0x100
   b7b87:	tzcnt  r9d,ecx
   b7b8c:	mov    cl,0x6
   b7b8e:	sub    cl,r9b
   b7b91:	mov    rax,rdx
   b7b94:	shr    rax,cl
   b7b97:	mov    r10d,0x40
   b7b9d:	mov    ecx,r9d
   b7ba0:	shr    r10,cl
   b7ba3:	add    r10d,0xfff
   b7baa:	mov    r8d,edx
   b7bad:	and    r8d,r10d
   b7bb0:	shl    r8d,cl
   b7bb3:	jmp    b7bf9 <<horizon_world::chunk::BlockSection>::set+0x109>
   b7bb5:	cmp    cl,0x21
   b7bb8:	jae    b802d <<horizon_world::chunk::BlockSection>::set+0x53d>
   b7bbe:	lea    r9,[rip+0xfffffffffffb2af7]        # 6a6bc <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.4612351100330651979+0xaf>
   b7bc5:	mov    eax,DWORD PTR [r9+rcx*8]
   b7bc9:	imul   eax,edx
   b7bcc:	shr    eax,0x14
   b7bcf:	mov    r8d,ecx
   b7bd2:	imul   r8d,edx
   b7bd6:	mov    r10d,eax
   b7bd9:	imul   r10d,DWORD PTR [r9+rcx*8+0x4]
   b7bdf:	sub    r8d,r10d
   b7be2:	jmp    b7bf9 <<horizon_world::chunk::BlockSection>::set+0x109>
   b7be4:	mov    eax,edx
   b7be6:	xor    edx,edx
   b7be8:	div    r8d
   b7beb:	mov    r8d,edx
   b7bee:	movzx  edx,BYTE PTR [rsi+0x79]
   b7bf2:	imul   r8d,edx
   b7bf6:	mov    rdx,rcx
   b7bf9:	mov    QWORD PTR [rsp+0x8],r11
   b7bfe:	mov    rcx,QWORD PTR [rsi+0x58]
   b7c02:	cmp    rax,rcx
   b7c05:	jae    b7fdf <<horizon_world::chunk::BlockSection>::set+0x4ef>
   b7c0b:	mov    r12,QWORD PTR [rsi+0x50]
   b7c0f:	mov    r13,QWORD PTR [r12+rax*8]
   b7c13:	mov    ecx,r8d
   b7c16:	and    ecx,0x3f
   b7c19:	mov    r14,r13
   b7c1c:	shr    r14,cl
   b7c1f:	mov    rbp,QWORD PTR [rsi+0x70]
   b7c23:	and    r14,rbp
   b7c26:	mov    edi,r14d
   b7c29:	mov    r10,QWORD PTR [rsi+0x10]
   b7c2d:	cmp    rdi,r10
   b7c30:	jae    b7ff2 <<horizon_world::chunk::BlockSection>::set+0x502>
   b7c36:	mov    r11,QWORD PTR [rsi+0x8]
   b7c3a:	mov    r9d,DWORD PTR [r11+rdi*4]
   b7c3e:	mov    r15,QWORD PTR [rsp+0x8]
   b7c43:	cmp    r9d,r15d
   b7c46:	jne    b7c53 <<horizon_world::chunk::BlockSection>::set+0x163>
   b7c48:	mov    edx,r15d
   b7c4b:	mov    DWORD PTR [rbx+0x4],edx
   b7c4e:	jmp    b7efb <<horizon_world::chunk::BlockSection>::set+0x40b>
   b7c53:	mov    QWORD PTR [rsp+0x18],rdi
   b7c58:	mov    QWORD PTR [rsp],r9
   b7c5c:	mov    QWORD PTR [rsp+0x10],rbx
   b7c61:	mov    rdi,QWORD PTR [rsi+0x88]
   b7c68:	test   edi,edi
   b7c6a:	sete   bl
   b7c6d:	mov    r9,rdi
   b7c70:	shr    r9,0x20
   b7c74:	cmp    r15d,r9d
   b7c77:	setne  r9b
   b7c7b:	or     r9b,bl
   b7c7e:	jne    b7d2a <<horizon_world::chunk::BlockSection>::set+0x23a>
   b7c84:	shl    rbp,cl
   b7c87:	dec    edi
   b7c89:	not    rbp
   b7c8c:	and    r13,rbp
   b7c8f:	mov    rdx,rdi
   b7c92:	shl    rdx,cl
   b7c95:	or     rdx,r13
   b7c98:	mov    QWORD PTR [r12+rax*8],rdx
   b7c9c:	mov    rax,QWORD PTR [rsi+0x28]
   b7ca0:	mov    r8,QWORD PTR [rsp+0x18]
   b7ca5:	cmp    r8,rax
   b7ca8:	mov    rbx,QWORD PTR [rsp+0x10]
   b7cad:	jae    b8042 <<horizon_world::chunk::BlockSection>::set+0x552>
   b7cb3:	mov    rax,QWORD PTR [rsi+0x20]
   b7cb7:	movzx  ecx,WORD PTR [rax+r8*2]
   b7cbc:	dec    ecx
   b7cbe:	mov    WORD PTR [rax+r8*2],cx
   b7cc3:	mov    rax,QWORD PTR [rsi+0x28]
   b7cc7:	cmp    rdi,rax
   b7cca:	mov    rdx,QWORD PTR [rsp]
   b7cce:	jae    b8055 <<horizon_world::chunk::BlockSection>::set+0x565>
   b7cd4:	mov    rax,QWORD PTR [rsi+0x20]
   b7cd8:	movzx  ebp,WORD PTR [rax+rdi*2]
   b7cdc:	inc    ebp
   b7cde:	mov    WORD PTR [rax+rdi*2],bp
   b7ce2:	test   cx,cx
   b7ce5:	jne    b7d14 <<horizon_world::chunk::BlockSection>::set+0x224>
   b7ce7:	mov    r15,QWORD PTR [rsi+0x40]
   b7ceb:	cmp    r15,QWORD PTR [rsi+0x30]
   b7cef:	jne    b7d05 <<horizon_world::chunk::BlockSection>::set+0x215>
   b7cf1:	lea    rdi,[rsi+0x30]
   b7cf5:	mov    r13,rsi
   b7cf8:	call   QWORD PTR [rip+0x67e4a]        # 11fb48 <_DYNAMIC+0x680>
   b7cfe:	mov    rdx,QWORD PTR [rsp]
   b7d02:	mov    rsi,r13
   b7d05:	mov    rax,QWORD PTR [rsi+0x38]
   b7d09:	mov    DWORD PTR [rax+r15*4],r14d
   b7d0d:	inc    r15
   b7d10:	mov    QWORD PTR [rsi+0x40],r15
   b7d14:	movzx  eax,bp
   b7d17:	cmp    eax,0x1000
   b7d1c:	je     b7f98 <<horizon_world::chunk::BlockSection>::set+0x4a8>
   b7d22:	mov    DWORD PTR [rbx+0x4],edx
   b7d25:	jmp    b7efb <<horizon_world::chunk::BlockSection>::set+0x40b>
   b7d2a:	cmp    r10,0x11
   b7d2e:	mov    rbx,QWORD PTR [rsp+0x10]
   b7d33:	jae    b7d8f <<horizon_world::chunk::BlockSection>::set+0x29f>
   b7d35:	mov    r9,QWORD PTR [rsi+0x20]
   b7d39:	mov    rcx,QWORD PTR [rsi+0x28]
   b7d3d:	cmp    r10,rcx
   b7d40:	mov    r13,rcx
   b7d43:	cmovb  r13,r10
   b7d47:	test   rcx,rcx
   b7d4a:	mov    rbp,QWORD PTR [rsp+0x8]
   b7d4f:	je     b7dae <<horizon_world::chunk::BlockSection>::set+0x2be>
   b7d51:	xor    r12d,r12d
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
   b7d8f:	mov    rdi,rbx
   b7d92:	mov    rcx,rax
   b7d95:	mov    r9d,r14d
   b7d98:	push   QWORD PTR [rsp+0x8]
   b7d9c:	push   QWORD PTR [rsp+0x8]
   b7da0:	call   b6a80 <<horizon_world::chunk::BlockSection>::set_indexed>
   b7da5:	add    rsp,0x10
   b7da9:	jmp    b7f01 <<horizon_world::chunk::BlockSection>::set+0x411>
   b7dae:	mov    rdi,QWORD PTR [rsi+0x80]
   b7db5:	mov    r13d,ebp
   b7db8:	mov    rdi,QWORD PTR [rdi]
   b7dbb:	cmp    QWORD PTR [rdi+0x20],r13
   b7dbf:	jbe    b7fae <<horizon_world::chunk::BlockSection>::set+0x4be>
   b7dc5:	mov    rdi,QWORD PTR [rsp+0x18]
   b7dca:	cmp    rdi,rcx
   b7dcd:	jae    b8065 <<horizon_world::chunk::BlockSection>::set+0x575>
   b7dd3:	cmp    WORD PTR [r9+rdi*2],0x1
   b7dd9:	jne    b7dfc <<horizon_world::chunk::BlockSection>::set+0x30c>
   b7ddb:	mov    DWORD PTR [r11+rdi*4],ebp
   b7ddf:	shl    r13,0x20
   b7de3:	inc    r14d
   b7de6:	or     r14,r13
   b7de9:	mov    QWORD PTR [rsi+0x88],r14
   b7df0:	mov    rax,QWORD PTR [rsp]
   b7df4:	mov    DWORD PTR [rbx+0x4],eax
   b7df7:	jmp    b7efb <<horizon_world::chunk::BlockSection>::set+0x40b>
   b7dfc:	mov    rcx,QWORD PTR [rsi+0x40]
   b7e00:	test   rcx,rcx
   b7e03:	je     b7f13 <<horizon_world::chunk::BlockSection>::set+0x423>
   b7e09:	lea    rdx,[rcx-0x1]
   b7e0d:	mov    QWORD PTR [rsi+0x40],rdx
   b7e11:	mov    rdx,QWORD PTR [rsi+0x38]
   b7e15:	mov    r12d,DWORD PTR [rdx+rcx*4-0x4]
   b7e1a:	cmp    r10,r12
   b7e1d:	jbe    b80ab <<horizon_world::chunk::BlockSection>::set+0x5bb>
   b7e23:	mov    DWORD PTR [r11+r12*4],ebp
   b7e27:	shl    r13,0x20
   b7e2b:	lea    ecx,[r12+0x1]
   b7e30:	or     rcx,r13
   b7e33:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   b7e38:	mov    QWORD PTR [rsi+0x88],rcx
   b7e3f:	je     b7fbc <<horizon_world::chunk::BlockSection>::set+0x4cc>
   b7e45:	mov    rcx,QWORD PTR [rsi+0x58]
   b7e49:	cmp    rax,rcx
   b7e4c:	jae    b8075 <<horizon_world::chunk::BlockSection>::set+0x585>
   b7e52:	mov    rdx,QWORD PTR [rsi+0x50]
   b7e56:	mov    rdi,QWORD PTR [rsi+0x70]
   b7e5a:	mov    ecx,r8d
   b7e5d:	shl    rdi,cl
   b7e60:	not    rdi
   b7e63:	and    rdi,QWORD PTR [rdx+rax*8]
   b7e67:	mov    r9d,r12d
   b7e6a:	mov    r10,r9
   b7e6d:	shl    r10,cl
   b7e70:	or     r10,rdi
   b7e73:	mov    QWORD PTR [rdx+rax*8],r10
   b7e77:	mov    rax,QWORD PTR [rsi+0x28]
   b7e7b:	mov    rdi,QWORD PTR [rsp+0x18]
   b7e80:	cmp    rdi,rax
   b7e83:	jae    b8088 <<horizon_world::chunk::BlockSection>::set+0x598>
   b7e89:	mov    rax,QWORD PTR [rsi+0x20]
   b7e8d:	movzx  ecx,WORD PTR [rax+rdi*2]
   b7e91:	dec    ecx
   b7e93:	mov    WORD PTR [rax+rdi*2],cx
   b7e97:	mov    rax,QWORD PTR [rsi+0x28]
   b7e9b:	cmp    rax,r9
   b7e9e:	jbe    b8098 <<horizon_world::chunk::BlockSection>::set+0x5a8>
   b7ea4:	mov    rax,QWORD PTR [rsi+0x20]
   b7ea8:	movzx  ebp,WORD PTR [rax+r9*2]
   b7ead:	inc    ebp
   b7eaf:	mov    WORD PTR [rax+r9*2],bp
   b7eb4:	test   cx,cx
   b7eb7:	mov    rcx,QWORD PTR [rsp]
   b7ebb:	jne    b7eea <<horizon_world::chunk::BlockSection>::set+0x3fa>
   b7ebd:	mov    r15,QWORD PTR [rsi+0x40]
   b7ec1:	cmp    r15,QWORD PTR [rsi+0x30]
   b7ec5:	jne    b7edb <<horizon_world::chunk::BlockSection>::set+0x3eb>
   b7ec7:	lea    rdi,[rsi+0x30]
   b7ecb:	mov    r13,rsi
   b7ece:	call   QWORD PTR [rip+0x67c74]        # 11fb48 <_DYNAMIC+0x680>
   b7ed4:	mov    rcx,QWORD PTR [rsp]
   b7ed8:	mov    rsi,r13
   b7edb:	mov    rax,QWORD PTR [rsi+0x38]
   b7edf:	mov    DWORD PTR [rax+r15*4],r14d
   b7ee3:	inc    r15
   b7ee6:	mov    QWORD PTR [rsi+0x40],r15
   b7eea:	movzx  eax,bp
   b7eed:	cmp    eax,0x1000
   b7ef2:	je     b7fc9 <<horizon_world::chunk::BlockSection>::set+0x4d9>
   b7ef8:	mov    DWORD PTR [rbx+0x4],ecx
   b7efb:	mov    DWORD PTR [rbx],0x0
   b7f01:	mov    rax,rbx
   b7f04:	add    rsp,0x38
   b7f08:	pop    rbx
   b7f09:	pop    r12
   b7f0b:	pop    r13
   b7f0d:	pop    r14
   b7f0f:	pop    r15
   b7f11:	pop    rbp
   b7f12:	ret
   b7f13:	mov    QWORD PTR [rsp+0x20],rdx
   b7f18:	lea    rdi,[rsp+0x28]
   b7f1d:	mov    rdx,rbp
   b7f20:	mov    rbp,rsi
   b7f23:	call   b7120 <<horizon_world::chunk::BlockSection>::append_state>
   b7f28:	cmp    DWORD PTR [rsp+0x28],0x1
   b7f2d:	jne    b7f3b <<horizon_world::chunk::BlockSection>::set+0x44b>
   b7f2f:	mov    rax,QWORD PTR [rsp+0x30]
   b7f34:	mov    rbx,QWORD PTR [rsp+0x10]
   b7f39:	jmp    b7f79 <<horizon_world::chunk::BlockSection>::set+0x489>
   b7f3b:	lea    rdi,[rbp+0x48]
   b7f3f:	cmp    QWORD PTR [rdi],0xffffffffffffffff
   b7f43:	je     b8002 <<horizon_world::chunk::BlockSection>::set+0x512>
   b7f49:	mov    r12d,DWORD PTR [rsp+0x2c]
   b7f4e:	mov    rsi,QWORD PTR [rsp+0x20]
   b7f53:	call   b6670 <<horizon_core::storage::PackedStorage>::slot_of>
   b7f58:	mov    r8d,edx
   b7f5b:	mov    rbx,QWORD PTR [rsp+0x10]
   b7f60:	mov    rsi,rbp
   b7f63:	jmp    b7e27 <<horizon_world::chunk::BlockSection>::set+0x337>
   b7f68:	lea    rdi,[rip+0xfffffffffffb25a5]        # 6a514 <anon.85bc80d3fcc6be2b1222006155d041a5.38.llvm.3218809443599076185+0xd4>
   b7f6f:	mov    esi,0x1b
   b7f74:	call   a5010 <horizon_world::compression::invalid::<&str>>
   b7f79:	mov    QWORD PTR [rbx+0x8],rax
   b7f7d:	mov    DWORD PTR [rbx],0x1
   b7f83:	jmp    b7f01 <<horizon_world::chunk::BlockSection>::set+0x411>
   b7f88:	mov    rdi,rbx
   b7f8b:	mov    ecx,r11d
   b7f8e:	call   b76b0 <<horizon_world::chunk::BlockSection>::grow_uniform>
   b7f93:	jmp    b7f01 <<horizon_world::chunk::BlockSection>::set+0x411>
   b7f98:	mov    rdi,rsi
   b7f9b:	mov    rsi,QWORD PTR [rsp+0x8]
   b7fa0:	call   b85a0 <<horizon_world::chunk::BlockSection>::collapse>
   b7fa5:	mov    rdx,QWORD PTR [rsp]
   b7fa9:	jmp    b7d22 <<horizon_world::chunk::BlockSection>::set+0x232>
   b7fae:	lea    rdi,[rip+0xfffffffffffb2658]        # 6a60d <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.4612351100330651979>
   b7fb5:	mov    esi,0x19
   b7fba:	jmp    b7f74 <<horizon_world::chunk::BlockSection>::set+0x484>
   b7fbc:	lea    rdi,[rip+0x60da5]        # 118d68 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x110>
   b7fc3:	call   QWORD PTR [rip+0x677ef]        # 11f7b8 <_DYNAMIC+0x2f0>
   b7fc9:	mov    rdi,rsi
   b7fcc:	mov    rsi,QWORD PTR [rsp+0x8]
   b7fd1:	call   b85a0 <<horizon_world::chunk::BlockSection>::collapse>
   b7fd6:	mov    rcx,QWORD PTR [rsp]
   b7fda:	jmp    b7ef8 <<horizon_world::chunk::BlockSection>::set+0x408>
   b7fdf:	lea    rdx,[rip+0x60cf2]        # 118cd8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x80>
   b7fe6:	mov    rdi,rax
   b7fe9:	mov    rsi,rcx
   b7fec:	call   QWORD PTR [rip+0x6776e]        # 11f760 <_DYNAMIC+0x298>
   b7ff2:	lea    rdx,[rip+0x60db7]        # 118db0 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x158>
   b7ff9:	mov    rsi,r10
   b7ffc:	call   QWORD PTR [rip+0x6775e]        # 11f760 <_DYNAMIC+0x298>
   b8002:	lea    rdi,[rip+0x60b57]        # 118b60 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x90>
   b8009:	call   QWORD PTR [rip+0x677a9]        # 11f7b8 <_DYNAMIC+0x2f0>
   b800f:	lea    rdx,[rip+0x60db2]        # 118dc8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x170>
   b8016:	xor    edi,edi
   b8018:	xor    esi,esi
   b801a:	call   QWORD PTR [rip+0x67740]        # 11f760 <_DYNAMIC+0x298>
   b8020:	lea    rdi,[rip+0x60c81]        # 118ca8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x50>
   b8027:	call   QWORD PTR [rip+0x67893]        # 11f8c0 <_DYNAMIC+0x3f8>
   b802d:	lea    rdx,[rip+0x60e24]        # 118e58 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x200>
   b8034:	mov    esi,0x21
   b8039:	mov    rdi,rcx
   b803c:	call   QWORD PTR [rip+0x6771e]        # 11f760 <_DYNAMIC+0x298>
   b8042:	lea    rdx,[rip+0x60d37]        # 118d80 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x128>
   b8049:	mov    rdi,r8
   b804c:	mov    rsi,rax
   b804f:	call   QWORD PTR [rip+0x6770b]        # 11f760 <_DYNAMIC+0x298>
   b8055:	lea    rdx,[rip+0x60d3c]        # 118d98 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x140>
   b805c:	mov    rsi,rax
   b805f:	call   QWORD PTR [rip+0x676fb]        # 11f760 <_DYNAMIC+0x298>
   b8065:	lea    rdx,[rip+0x60aac]        # 118b18 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x48>
   b806c:	mov    rsi,rcx
   b806f:	call   QWORD PTR [rip+0x676eb]        # 11f760 <_DYNAMIC+0x298>
   b8075:	lea    rdx,[rip+0x60c8c]        # 118d08 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0xb0>
   b807c:	mov    rdi,rax
   b807f:	mov    rsi,rcx
   b8082:	call   QWORD PTR [rip+0x676d8]        # 11f760 <_DYNAMIC+0x298>
   b8088:	lea    rdx,[rip+0x60cf1]        # 118d80 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x128>
   b808f:	mov    rsi,rax
   b8092:	call   QWORD PTR [rip+0x676c8]        # 11f760 <_DYNAMIC+0x298>
   b8098:	lea    rdx,[rip+0x60cf9]        # 118d98 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x140>
   b809f:	mov    rdi,r9
   b80a2:	mov    rsi,rax
   b80a5:	call   QWORD PTR [rip+0x676b5]        # 11f760 <_DYNAMIC+0x298>
   b80ab:	lea    rdx,[rip+0x60a96]        # 118b48 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x78>
   b80b2:	mov    rdi,r12
   b80b5:	mov    rsi,r10
   b80b8:	call   QWORD PTR [rip+0x676a2]        # 11f760 <_DYNAMIC+0x298>
