
/workspace/scratch/385da34ebe58/world-deferred-cache-clear/before-block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b7af0 <<horizon_world::chunk::BlockSection>::set>:
   b7af0:	push   rbp
   b7af1:	push   r15
   b7af3:	push   r14
   b7af5:	push   r13
   b7af7:	push   r12
   b7af9:	push   rbx
   b7afa:	sub    rsp,0x38
   b7afe:	cmp    rdx,0xfff
   b7b05:	ja     b7f96 <<horizon_world::chunk::BlockSection>::set+0x4a6>
   b7b0b:	mov    r15d,ecx
   b7b0e:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   b7b13:	je     b7b4b <<horizon_world::chunk::BlockSection>::set+0x5b>
   b7b15:	cmp    BYTE PTR [rsi+0x78],0x0
   b7b19:	je     b7b6c <<horizon_world::chunk::BlockSection>::set+0x7c>
   b7b1b:	mov    r8,QWORD PTR [rsi+0x68]
   b7b1f:	test   r8,r8
   b7b22:	je     b8047 <<horizon_world::chunk::BlockSection>::set+0x557>
   b7b28:	mov    rax,rdx
   b7b2b:	or     rax,r8
   b7b2e:	mov    rcx,rdx
   b7b31:	shr    rax,0x20
   b7b35:	je     b7be1 <<horizon_world::chunk::BlockSection>::set+0xf1>
   b7b3b:	mov    rax,rdx
   b7b3e:	xor    edx,edx
   b7b40:	div    r8
   b7b43:	mov    r8,rdx
   b7b46:	jmp    b7beb <<horizon_world::chunk::BlockSection>::set+0xfb>
   b7b4b:	cmp    QWORD PTR [rsi+0x10],0x0
   b7b50:	je     b8036 <<horizon_world::chunk::BlockSection>::set+0x546>
   b7b56:	mov    rax,QWORD PTR [rsi+0x8]
   b7b5a:	cmp    DWORD PTR [rax],r15d
   b7b5d:	jne    b7fbf <<horizon_world::chunk::BlockSection>::set+0x4cf>
   b7b63:	mov    DWORD PTR [rdi+0x4],r15d
   b7b67:	jmp    b7f1f <<horizon_world::chunk::BlockSection>::set+0x42f>
   b7b6c:	movzx  ecx,BYTE PTR [rsi+0x79]
   b7b70:	lea    eax,[rcx-0x1]
   b7b73:	mov    r8d,ecx
   b7b76:	xor    r8b,al
   b7b79:	cmp    r8b,al
   b7b7c:	jbe    b7bb2 <<horizon_world::chunk::BlockSection>::set+0xc2>
   b7b7e:	or     ecx,0x100
   b7b84:	tzcnt  r9d,ecx
   b7b89:	mov    cl,0x6
   b7b8b:	sub    cl,r9b
   b7b8e:	mov    rax,rdx
   b7b91:	shr    rax,cl
   b7b94:	mov    r10d,0x40
   b7b9a:	mov    ecx,r9d
   b7b9d:	shr    r10,cl
   b7ba0:	add    r10d,0xfff
   b7ba7:	mov    r8d,edx
   b7baa:	and    r8d,r10d
   b7bad:	shl    r8d,cl
   b7bb0:	jmp    b7bf6 <<horizon_world::chunk::BlockSection>::set+0x106>
   b7bb2:	cmp    cl,0x21
   b7bb5:	jae    b807a <<horizon_world::chunk::BlockSection>::set+0x58a>
   b7bbb:	lea    r9,[rip+0xfffffffffffb2afa]        # 6a6bc <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.12489435165675061240+0xaf>
   b7bc2:	mov    eax,DWORD PTR [r9+rcx*8]
   b7bc6:	imul   eax,edx
   b7bc9:	shr    eax,0x14
   b7bcc:	mov    r8d,ecx
   b7bcf:	imul   r8d,edx
   b7bd3:	mov    r10d,eax
   b7bd6:	imul   r10d,DWORD PTR [r9+rcx*8+0x4]
   b7bdc:	sub    r8d,r10d
   b7bdf:	jmp    b7bf6 <<horizon_world::chunk::BlockSection>::set+0x106>
   b7be1:	mov    eax,edx
   b7be3:	xor    edx,edx
   b7be5:	div    r8d
   b7be8:	mov    r8d,edx
   b7beb:	movzx  edx,BYTE PTR [rsi+0x79]
   b7bef:	imul   r8d,edx
   b7bf3:	mov    rdx,rcx
   b7bf6:	mov    rcx,QWORD PTR [rsi+0x58]
   b7bfa:	cmp    rax,rcx
   b7bfd:	jae    b8003 <<horizon_world::chunk::BlockSection>::set+0x513>
   b7c03:	mov    r12,QWORD PTR [rsi+0x50]
   b7c07:	mov    r13,QWORD PTR [r12+rax*8]
   b7c0b:	mov    ecx,r8d
   b7c0e:	and    ecx,0x3f
   b7c11:	mov    r14,r13
   b7c14:	shr    r14,cl
   b7c17:	mov    rbp,QWORD PTR [rsi+0x70]
   b7c1b:	and    r14,rbp
   b7c1e:	mov    ebx,r14d
   b7c21:	mov    r10,QWORD PTR [rsi+0x10]
   b7c25:	cmp    rbx,r10
   b7c28:	jae    b8016 <<horizon_world::chunk::BlockSection>::set+0x526>
   b7c2e:	mov    r11,QWORD PTR [rsi+0x8]
   b7c32:	mov    r9d,DWORD PTR [r11+rbx*4]
   b7c36:	cmp    r9d,r15d
   b7c39:	jne    b7c43 <<horizon_world::chunk::BlockSection>::set+0x153>
   b7c3b:	mov    ebx,r15d
   b7c3e:	jmp    b7f1c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b7c43:	mov    QWORD PTR [rsp+0x18],rbx
   b7c48:	mov    QWORD PTR [rsp+0x10],r9
   b7c4d:	mov    r9d,DWORD PTR [rsi+0x8c]
   b7c54:	test   r9d,r9d
   b7c57:	sete   bl
   b7c5a:	mov    QWORD PTR [rsp+0x8],r15
   b7c5f:	cmp    DWORD PTR [rsi+0x88],r15d
   b7c66:	setne  r15b
   b7c6a:	or     r15b,bl
   b7c6d:	jne    b7ce8 <<horizon_world::chunk::BlockSection>::set+0x1f8>
   b7c6f:	shl    rbp,cl
   b7c72:	dec    r9d
   b7c75:	not    rbp
   b7c78:	and    r13,rbp
   b7c7b:	mov    rdx,r9
   b7c7e:	shl    rdx,cl
   b7c81:	or     rdx,r13
   b7c84:	mov    QWORD PTR [r12+rax*8],rdx
   b7c88:	mov    rax,QWORD PTR [rsi+0x28]
   b7c8c:	mov    r8,QWORD PTR [rsp+0x18]
   b7c91:	cmp    r8,rax
   b7c94:	jae    b8054 <<horizon_world::chunk::BlockSection>::set+0x564>
   b7c9a:	mov    rax,QWORD PTR [rsi+0x20]
   b7c9e:	movzx  ecx,WORD PTR [rax+r8*2]
   b7ca3:	dec    ecx
   b7ca5:	mov    WORD PTR [rax+r8*2],cx
   b7caa:	mov    rax,QWORD PTR [rsi+0x28]
   b7cae:	cmp    rax,r9
   b7cb1:	mov    rbx,QWORD PTR [rsp+0x10]
   b7cb6:	jbe    b8067 <<horizon_world::chunk::BlockSection>::set+0x577>
   b7cbc:	mov    rax,QWORD PTR [rsi+0x20]
   b7cc0:	movzx  ebp,WORD PTR [rax+r9*2]
   b7cc5:	inc    ebp
   b7cc7:	mov    WORD PTR [rax+r9*2],bp
   b7ccc:	test   cx,cx
   b7ccf:	je     b7d78 <<horizon_world::chunk::BlockSection>::set+0x288>
   b7cd5:	movzx  eax,bp
   b7cd8:	cmp    eax,0x1000
   b7cdd:	jne    b7f1c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b7ce3:	jmp    b7db8 <<horizon_world::chunk::BlockSection>::set+0x2c8>
   b7ce8:	cmp    r10,0x11
   b7cec:	jae    b7d56 <<horizon_world::chunk::BlockSection>::set+0x266>
   b7cee:	mov    r9,QWORD PTR [rsi+0x20]
   b7cf2:	mov    rcx,QWORD PTR [rsi+0x28]
   b7cf6:	cmp    r10,rcx
   b7cf9:	mov    r13,rcx
   b7cfc:	cmovb  r13,r10
   b7d00:	test   rcx,rcx
   b7d03:	mov    r15,QWORD PTR [rsp+0x8]
   b7d08:	je     b7dc8 <<horizon_world::chunk::BlockSection>::set+0x2d8>
   b7d0e:	xor    r12d,r12d
   b7d11:	jmp    b7d2c <<horizon_world::chunk::BlockSection>::set+0x23c>
   b7d13:	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   b7d20:	inc    r12
   b7d23:	cmp    r13,r12
   b7d26:	je     b7dc8 <<horizon_world::chunk::BlockSection>::set+0x2d8>
   b7d2c:	cmp    DWORD PTR [r11+r12*4],r15d
   b7d30:	jne    b7d20 <<horizon_world::chunk::BlockSection>::set+0x230>
   b7d32:	cmp    WORD PTR [r9+r12*2],0x0
   b7d38:	je     b7d20 <<horizon_world::chunk::BlockSection>::set+0x230>
   b7d3a:	mov    DWORD PTR [rsi+0x88],r15d
   b7d41:	lea    ecx,[r12+0x1]
   b7d46:	mov    DWORD PTR [rsi+0x8c],ecx
   b7d4c:	mov    rbx,QWORD PTR [rsp+0x10]
   b7d51:	jmp    b7e61 <<horizon_world::chunk::BlockSection>::set+0x371>
   b7d56:	mov    r15,rdi
   b7d59:	mov    rcx,rax
   b7d5c:	mov    r9d,r14d
   b7d5f:	push   QWORD PTR [rsp+0x8]
   b7d63:	push   QWORD PTR [rsp+0x18]
   b7d67:	call   b6a80 <<horizon_world::chunk::BlockSection>::set_indexed>
   b7d6c:	add    rsp,0x10
   b7d70:	mov    rax,r15
   b7d73:	jmp    b7f28 <<horizon_world::chunk::BlockSection>::set+0x438>
   b7d78:	mov    r15,QWORD PTR [rsi+0x40]
   b7d7c:	cmp    r15,QWORD PTR [rsi+0x30]
   b7d80:	jne    b7d9b <<horizon_world::chunk::BlockSection>::set+0x2ab>
   b7d82:	lea    rax,[rsi+0x30]
   b7d86:	mov    r12,rdi
   b7d89:	mov    rdi,rax
   b7d8c:	mov    r13,rsi
   b7d8f:	call   QWORD PTR [rip+0x67df3]        # 11fb88 <_DYNAMIC+0x680>
   b7d95:	mov    rsi,r13
   b7d98:	mov    rdi,r12
   b7d9b:	mov    rax,QWORD PTR [rsi+0x38]
   b7d9f:	mov    DWORD PTR [rax+r15*4],r14d
   b7da3:	inc    r15
   b7da6:	mov    QWORD PTR [rsi+0x40],r15
   b7daa:	movzx  eax,bp
   b7dad:	cmp    eax,0x1000
   b7db2:	jne    b7f1c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b7db8:	mov    r14,rdi
   b7dbb:	mov    rdi,rsi
   b7dbe:	mov    rsi,QWORD PTR [rsp+0x8]
   b7dc3:	jmp    b7ff6 <<horizon_world::chunk::BlockSection>::set+0x506>
   b7dc8:	mov    rbx,QWORD PTR [rsi+0x80]
   b7dcf:	mov    r15d,r15d
   b7dd2:	mov    rbx,QWORD PTR [rbx]
   b7dd5:	cmp    QWORD PTR [rbx+0x20],r15
   b7dd9:	jbe    b7fd2 <<horizon_world::chunk::BlockSection>::set+0x4e2>
   b7ddf:	mov    r12,QWORD PTR [rsp+0x18]
   b7de4:	cmp    r12,rcx
   b7de7:	mov    rbx,QWORD PTR [rsp+0x10]
   b7dec:	jae    b808f <<horizon_world::chunk::BlockSection>::set+0x59f>
   b7df2:	cmp    WORD PTR [r9+r12*2],0x1
   b7df8:	mov    r15,QWORD PTR [rsp+0x8]
   b7dfd:	jne    b7e19 <<horizon_world::chunk::BlockSection>::set+0x329>
   b7dff:	mov    DWORD PTR [r11+r12*4],r15d
   b7e03:	inc    r14d
   b7e06:	mov    DWORD PTR [rsi+0x88],r15d
   b7e0d:	mov    DWORD PTR [rsi+0x8c],r14d
   b7e14:	jmp    b7f1c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b7e19:	mov    rcx,QWORD PTR [rsi+0x40]
   b7e1d:	test   rcx,rcx
   b7e20:	je     b7f37 <<horizon_world::chunk::BlockSection>::set+0x447>
   b7e26:	lea    rdx,[rcx-0x1]
   b7e2a:	mov    QWORD PTR [rsi+0x40],rdx
   b7e2e:	mov    rdx,QWORD PTR [rsi+0x38]
   b7e32:	mov    r12d,DWORD PTR [rdx+rcx*4-0x4]
   b7e37:	cmp    r10,r12
   b7e3a:	jbe    b80b5 <<horizon_world::chunk::BlockSection>::set+0x5c5>
   b7e40:	mov    DWORD PTR [r11+r12*4],r15d
   b7e44:	mov    DWORD PTR [rsi+0x88],r15d
   b7e4b:	lea    ecx,[r12+0x1]
   b7e50:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   b7e55:	mov    DWORD PTR [rsi+0x8c],ecx
   b7e5b:	je     b7fe0 <<horizon_world::chunk::BlockSection>::set+0x4f0>
   b7e61:	mov    rcx,QWORD PTR [rsi+0x58]
   b7e65:	cmp    rax,rcx
   b7e68:	jae    b80a2 <<horizon_world::chunk::BlockSection>::set+0x5b2>
   b7e6e:	mov    rdx,QWORD PTR [rsi+0x50]
   b7e72:	mov    r10,QWORD PTR [rsi+0x70]
   b7e76:	mov    ecx,r8d
   b7e79:	shl    r10,cl
   b7e7c:	not    r10
   b7e7f:	and    r10,QWORD PTR [rdx+rax*8]
   b7e83:	mov    r9d,r12d
   b7e86:	mov    r11,r9
   b7e89:	shl    r11,cl
   b7e8c:	or     r11,r10
   b7e8f:	mov    QWORD PTR [rdx+rax*8],r11
   b7e93:	mov    rax,QWORD PTR [rsi+0x28]
   b7e97:	mov    r8,QWORD PTR [rsp+0x18]
   b7e9c:	cmp    r8,rax
   b7e9f:	jae    b8054 <<horizon_world::chunk::BlockSection>::set+0x564>
   b7ea5:	mov    rax,QWORD PTR [rsi+0x20]
   b7ea9:	movzx  ecx,WORD PTR [rax+r8*2]
   b7eae:	dec    ecx
   b7eb0:	mov    WORD PTR [rax+r8*2],cx
   b7eb5:	mov    rax,QWORD PTR [rsi+0x28]
   b7eb9:	cmp    rax,r9
   b7ebc:	jbe    b8067 <<horizon_world::chunk::BlockSection>::set+0x577>
   b7ec2:	mov    rax,QWORD PTR [rsi+0x20]
   b7ec6:	movzx  ebp,WORD PTR [rax+r9*2]
   b7ecb:	inc    ebp
   b7ecd:	mov    WORD PTR [rax+r9*2],bp
   b7ed2:	test   cx,cx
   b7ed5:	jne    b7f0e <<horizon_world::chunk::BlockSection>::set+0x41e>
   b7ed7:	mov    r15,QWORD PTR [rsi+0x40]
   b7edb:	cmp    r15,QWORD PTR [rsi+0x30]
   b7edf:	jne    b7efa <<horizon_world::chunk::BlockSection>::set+0x40a>
   b7ee1:	lea    rax,[rsi+0x30]
   b7ee5:	mov    r12,rdi
   b7ee8:	mov    rdi,rax
   b7eeb:	mov    r13,rsi
   b7eee:	call   QWORD PTR [rip+0x67c94]        # 11fb88 <_DYNAMIC+0x680>
   b7ef4:	mov    rsi,r13
   b7ef7:	mov    rdi,r12
   b7efa:	mov    rax,QWORD PTR [rsi+0x38]
   b7efe:	mov    DWORD PTR [rax+r15*4],r14d
   b7f02:	inc    r15
   b7f05:	mov    QWORD PTR [rsi+0x40],r15
   b7f09:	mov    r15,QWORD PTR [rsp+0x8]
   b7f0e:	movzx  eax,bp
   b7f11:	cmp    eax,0x1000
   b7f16:	je     b7fed <<horizon_world::chunk::BlockSection>::set+0x4fd>
   b7f1c:	mov    DWORD PTR [rdi+0x4],ebx
   b7f1f:	mov    DWORD PTR [rdi],0x0
   b7f25:	mov    rax,rdi
   b7f28:	add    rsp,0x38
   b7f2c:	pop    rbx
   b7f2d:	pop    r12
   b7f2f:	pop    r13
   b7f31:	pop    r14
   b7f33:	pop    r15
   b7f35:	pop    rbp
   b7f36:	ret
   b7f37:	mov    QWORD PTR [rsp+0x20],rdx
   b7f3c:	mov    rbp,rdi
   b7f3f:	lea    rdi,[rsp+0x28]
   b7f44:	mov    r13,rsi
   b7f47:	mov    edx,r15d
   b7f4a:	call   b7120 <<horizon_world::chunk::BlockSection>::append_state>
   b7f4f:	cmp    DWORD PTR [rsp+0x28],0x1
   b7f54:	jne    b7f6b <<horizon_world::chunk::BlockSection>::set+0x47b>
   b7f56:	mov    rax,QWORD PTR [rsp+0x30]
   b7f5b:	mov    rdi,rbp
   b7f5e:	mov    QWORD PTR [rbp+0x8],rax
   b7f62:	mov    DWORD PTR [rbp+0x0],0x1
   b7f69:	jmp    b7f25 <<horizon_world::chunk::BlockSection>::set+0x435>
   b7f6b:	lea    rdi,[r13+0x48]
   b7f6f:	cmp    QWORD PTR [rdi],0xffffffffffffffff
   b7f73:	je     b8029 <<horizon_world::chunk::BlockSection>::set+0x539>
   b7f79:	mov    r12d,DWORD PTR [rsp+0x2c]
   b7f7e:	mov    rsi,QWORD PTR [rsp+0x20]
   b7f83:	call   b6670 <<horizon_core::storage::PackedStorage>::slot_of>
   b7f88:	mov    r8d,edx
   b7f8b:	mov    rdi,rbp
   b7f8e:	mov    rsi,r13
   b7f91:	jmp    b7e44 <<horizon_world::chunk::BlockSection>::set+0x354>
   b7f96:	lea    rax,[rip+0xfffffffffffb2577]        # 6a514 <anon.85bc80d3fcc6be2b1222006155d041a5.38.llvm.3218809443599076185+0xd4>
   b7f9d:	mov    esi,0x1b
   b7fa2:	mov    rbx,rdi
   b7fa5:	mov    rdi,rax
   b7fa8:	call   a5010 <horizon_world::compression::invalid::<&str>>
   b7fad:	mov    rdi,rbx
   b7fb0:	mov    QWORD PTR [rbx+0x8],rax
   b7fb4:	mov    DWORD PTR [rbx],0x1
   b7fba:	jmp    b7f25 <<horizon_world::chunk::BlockSection>::set+0x435>
   b7fbf:	mov    r14,rdi
   b7fc2:	mov    ecx,r15d
   b7fc5:	call   b76b0 <<horizon_world::chunk::BlockSection>::grow_uniform>
   b7fca:	mov    rax,r14
   b7fcd:	jmp    b7f28 <<horizon_world::chunk::BlockSection>::set+0x438>
   b7fd2:	lea    rax,[rip+0xfffffffffffb2634]        # 6a60d <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.12489435165675061240>
   b7fd9:	mov    esi,0x19
   b7fde:	jmp    b7fa2 <<horizon_world::chunk::BlockSection>::set+0x4b2>
   b7fe0:	lea    rdi,[rip+0x60dc1]        # 118da8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x110>
   b7fe7:	call   QWORD PTR [rip+0x6780b]        # 11f7f8 <_DYNAMIC+0x2f0>
   b7fed:	mov    r14,rdi
   b7ff0:	mov    rdi,rsi
   b7ff3:	mov    esi,r15d
   b7ff6:	call   b85a0 <<horizon_world::chunk::BlockSection>::collapse>
   b7ffb:	mov    rdi,r14
   b7ffe:	jmp    b7f1c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b8003:	lea    rdx,[rip+0x60d0e]        # 118d18 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x80>
   b800a:	mov    rdi,rax
   b800d:	mov    rsi,rcx
   b8010:	call   QWORD PTR [rip+0x6778a]        # 11f7a0 <_DYNAMIC+0x298>
   b8016:	lea    rdx,[rip+0x60dd3]        # 118df0 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x158>
   b801d:	mov    rdi,rbx
   b8020:	mov    rsi,r10
   b8023:	call   QWORD PTR [rip+0x67777]        # 11f7a0 <_DYNAMIC+0x298>
   b8029:	lea    rdi,[rip+0x60b70]        # 118ba0 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x90>
   b8030:	call   QWORD PTR [rip+0x677c2]        # 11f7f8 <_DYNAMIC+0x2f0>
   b8036:	lea    rdx,[rip+0x60dcb]        # 118e08 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x170>
   b803d:	xor    edi,edi
   b803f:	xor    esi,esi
   b8041:	call   QWORD PTR [rip+0x67759]        # 11f7a0 <_DYNAMIC+0x298>
   b8047:	lea    rdi,[rip+0x60c9a]        # 118ce8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x50>
   b804e:	call   QWORD PTR [rip+0x678ac]        # 11f900 <_DYNAMIC+0x3f8>
   b8054:	lea    rdx,[rip+0x60d65]        # 118dc0 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x128>
   b805b:	mov    rdi,r8
   b805e:	mov    rsi,rax
   b8061:	call   QWORD PTR [rip+0x67739]        # 11f7a0 <_DYNAMIC+0x298>
   b8067:	lea    rdx,[rip+0x60d6a]        # 118dd8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x140>
   b806e:	mov    rdi,r9
   b8071:	mov    rsi,rax
   b8074:	call   QWORD PTR [rip+0x67726]        # 11f7a0 <_DYNAMIC+0x298>
   b807a:	lea    rdx,[rip+0x60e17]        # 118e98 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x200>
   b8081:	mov    esi,0x21
   b8086:	mov    rdi,rcx
   b8089:	call   QWORD PTR [rip+0x67711]        # 11f7a0 <_DYNAMIC+0x298>
   b808f:	lea    rdx,[rip+0x60ac2]        # 118b58 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x48>
   b8096:	mov    rdi,r12
   b8099:	mov    rsi,rcx
   b809c:	call   QWORD PTR [rip+0x676fe]        # 11f7a0 <_DYNAMIC+0x298>
   b80a2:	lea    rdx,[rip+0x60c9f]        # 118d48 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0xb0>
   b80a9:	mov    rdi,rax
   b80ac:	mov    rsi,rcx
   b80af:	call   QWORD PTR [rip+0x676eb]        # 11f7a0 <_DYNAMIC+0x298>
   b80b5:	lea    rdx,[rip+0x60acc]        # 118b88 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x78>
   b80bc:	mov    rdi,r12
   b80bf:	mov    rsi,r10
   b80c2:	call   QWORD PTR [rip+0x676d8]        # 11f7a0 <_DYNAMIC+0x298>
