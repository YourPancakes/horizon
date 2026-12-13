
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b6a80 <<horizon_world::chunk::BlockSection>::set_indexed>:
   b6a80:	push   rbp
   b6a81:	push   r15
   b6a83:	push   r14
   b6a85:	push   r13
   b6a87:	push   r12
   b6a89:	push   rbx
   b6a8a:	sub    rsp,0x48
   b6a8e:	mov    ebp,r9d
   b6a91:	mov    r10d,r8d
   b6a94:	mov    r9,rcx
   b6a97:	mov    r14,rsi
   b6a9a:	mov    r12,rdi
   b6a9d:	mov    r11d,DWORD PTR [rsp+0x88]
   b6aa5:	mov    rdi,QWORD PTR [rsi+0x90]
   b6aac:	test   rdi,rdi
   b6aaf:	jne    b6ac8 <<horizon_world::chunk::BlockSection>::set_indexed+0x48>
   b6ab1:	mov    rax,QWORD PTR [r14+0x80]
   b6ab8:	mov    ecx,r11d
   b6abb:	mov    rax,QWORD PTR [rax]
   b6abe:	cmp    QWORD PTR [rax+0x20],rcx
   b6ac2:	jbe    b700e <<horizon_world::chunk::BlockSection>::set_indexed+0x58e>
   b6ac8:	mov    rax,QWORD PTR [r14+0x88]
   b6acf:	mov    r15d,eax
   b6ad2:	add    r15d,0xffffffff
   b6ad6:	setb   cl
   b6ad9:	shr    rax,0x20
   b6add:	cmp    r11d,eax
   b6ae0:	sete   al
   b6ae3:	mov    r13d,ebp
   b6ae6:	test   cl,al
   b6ae8:	jne    b6e75 <<horizon_world::chunk::BlockSection>::set_indexed+0x3f5>
   b6aee:	mov    QWORD PTR [rsp+0x30],rdx
   b6af3:	mov    QWORD PTR [rsp+0x20],rbp
   b6af8:	mov    QWORD PTR [rsp+0x10],r12
   b6afd:	mov    r12,QWORD PTR [r14+0x8]
   b6b01:	mov    rbp,QWORD PTR [r14+0x10]
   b6b05:	mov    rax,QWORD PTR [r14+0x20]
   b6b09:	mov    QWORD PTR [rsp],rax
   b6b0d:	mov    rax,QWORD PTR [r14+0x28]
   b6b11:	mov    QWORD PTR [rsp+0x8],rax
   b6b16:	test   rdi,rdi
   b6b19:	je     b6f47 <<horizon_world::chunk::BlockSection>::set_indexed+0x4c7>
   b6b1f:	mov    rsi,QWORD PTR [rdi+0x8]
   b6b23:	mov    r15d,r11d
   b6b26:	movabs rbx,0xf1357aea2e62a9c5
   b6b30:	mov    rax,r15
   b6b33:	imul   rax,rbx
   b6b37:	rol    rax,0x1a
   b6b3b:	lea    rcx,[rsi-0x1]
   b6b3f:	and    rax,rcx
   b6b42:	mov    r8,rsi
   b6b45:	sub    r8,0x1
   b6b49:	jb     b7096 <<horizon_world::chunk::BlockSection>::set_indexed+0x616>
   b6b4f:	mov    rdx,QWORD PTR [rdi]
   b6b52:	movzx  ecx,WORD PTR [rdx+rax*2]
   b6b56:	test   cx,cx
   b6b59:	je     b6b83 <<horizon_world::chunk::BlockSection>::set_indexed+0x103>
   b6b5b:	nop    DWORD PTR [rax+rax*1+0x0]
   b6b60:	dec    ecx
   b6b62:	movzx  ecx,cx
   b6b65:	cmp    rbp,rcx
   b6b68:	jbe    b7039 <<horizon_world::chunk::BlockSection>::set_indexed+0x5b9>
   b6b6e:	cmp    DWORD PTR [r12+rcx*4],r11d
   b6b72:	je     b6b83 <<horizon_world::chunk::BlockSection>::set_indexed+0x103>
   b6b74:	inc    rax
   b6b77:	and    rax,r8
   b6b7a:	movzx  ecx,WORD PTR [rdx+rax*2]
   b6b7e:	test   cx,cx
   b6b81:	jne    b6b60 <<horizon_world::chunk::BlockSection>::set_indexed+0xe0>
   b6b83:	cmp    rax,rsi
   b6b86:	jae    b70a8 <<horizon_world::chunk::BlockSection>::set_indexed+0x628>
   b6b8c:	movzx  eax,WORD PTR [rdx+rax*2]
   b6b90:	mov    ecx,eax
   b6b92:	sub    cx,0x1
   b6b96:	jb     b6c08 <<horizon_world::chunk::BlockSection>::set_indexed+0x188>
   b6b98:	mov    QWORD PTR [rsp+0x18],r13
   b6b9d:	mov    r13,r15
   b6ba0:	movzx  r15d,cx
   b6ba4:	mov    rsi,QWORD PTR [rsp+0x8]
   b6ba9:	cmp    rsi,r15
   b6bac:	jbe    b70c8 <<horizon_world::chunk::BlockSection>::set_indexed+0x648>
   b6bb2:	mov    rcx,QWORD PTR [rsp]
   b6bb6:	cmp    WORD PTR [rcx+r15*2],0x0
   b6bbc:	je     b6be0 <<horizon_world::chunk::BlockSection>::set_indexed+0x160>
   b6bbe:	shl    r13,0x20
   b6bc2:	or     r13,rax
   b6bc5:	mov    QWORD PTR [r14+0x88],r13
   b6bcc:	mov    r12,QWORD PTR [rsp+0x10]
   b6bd1:	mov    rbp,QWORD PTR [rsp+0x20]
   b6bd6:	mov    r13,QWORD PTR [rsp+0x18]
   b6bdb:	jmp    b6e75 <<horizon_world::chunk::BlockSection>::set_indexed+0x3f5>
   b6be0:	mov    esi,r11d
   b6be3:	mov    rdx,r12
   b6be6:	mov    rcx,rbp
   b6be9:	mov    ebp,r11d
   b6bec:	mov    r15,r9
   b6bef:	mov    r12d,r10d
   b6bf2:	call   aa9b0 <<horizon_core::paletted::index::PaletteIndex>::remove::<horizon_world::chunk::id_in<true>::{closure#2}>>
   b6bf7:	mov    r10d,r12d
   b6bfa:	mov    r9,r15
   b6bfd:	mov    r11d,ebp
   b6c00:	mov    r15,r13
   b6c03:	mov    r13,QWORD PTR [rsp+0x18]
   b6c08:	mov    rax,QWORD PTR [r14+0x80]
   b6c0f:	mov    rax,QWORD PTR [rax]
   b6c12:	cmp    QWORD PTR [rax+0x20],r15
   b6c16:	jbe    b7021 <<horizon_world::chunk::BlockSection>::set_indexed+0x5a1>
   b6c1c:	mov    rsi,QWORD PTR [r14+0x28]
   b6c20:	cmp    rsi,r13
   b6c23:	mov    r12,QWORD PTR [rsp+0x10]
   b6c28:	jbe    b70b8 <<horizon_world::chunk::BlockSection>::set_indexed+0x638>
   b6c2e:	mov    rax,QWORD PTR [r14+0x20]
   b6c32:	cmp    WORD PTR [rax+r13*2],0x1
   b6c38:	mov    rbp,QWORD PTR [rsp+0x20]
   b6c3d:	jne    b6ca4 <<horizon_world::chunk::BlockSection>::set_indexed+0x224>
   b6c3f:	mov    rdi,QWORD PTR [r14+0x90]
   b6c46:	test   rdi,rdi
   b6c49:	je     b6c60 <<horizon_world::chunk::BlockSection>::set_indexed+0x1e0>
   b6c4b:	mov    esi,DWORD PTR [rsp+0x80]
   b6c52:	mov    rdx,r14
   b6c55:	mov    ebx,r11d
   b6c58:	call   aa690 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#0}>>
   b6c5d:	mov    r11d,ebx
   b6c60:	mov    rsi,QWORD PTR [r14+0x10]
   b6c64:	cmp    rsi,r13
   b6c67:	jbe    b70d8 <<horizon_world::chunk::BlockSection>::set_indexed+0x658>
   b6c6d:	mov    rax,QWORD PTR [r14+0x8]
   b6c71:	mov    DWORD PTR [rax+r13*4],r11d
   b6c75:	mov    rdi,QWORD PTR [r14+0x90]
   b6c7c:	test   rdi,rdi
   b6c7f:	je     b6c8f <<horizon_world::chunk::BlockSection>::set_indexed+0x20f>
   b6c81:	mov    rsi,r13
   b6c84:	mov    edx,r11d
   b6c87:	mov    rcx,r14
   b6c8a:	call   aa430 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#1}>>
   b6c8f:	shl    r15,0x20
   b6c93:	inc    ebp
   b6c95:	or     rbp,r15
   b6c98:	mov    QWORD PTR [r14+0x88],rbp
   b6c9f:	jmp    b6f26 <<horizon_world::chunk::BlockSection>::set_indexed+0x4a6>
   b6ca4:	mov    rax,QWORD PTR [r14+0x40]
   b6ca8:	test   rax,rax
   b6cab:	mov    QWORD PTR [rsp+0x28],r15
   b6cb0:	je     b6f9b <<horizon_world::chunk::BlockSection>::set_indexed+0x51b>
   b6cb6:	lea    rcx,[rax-0x1]
   b6cba:	mov    QWORD PTR [r14+0x40],rcx
   b6cbe:	mov    rsi,QWORD PTR [r14+0x10]
   b6cc2:	mov    rcx,QWORD PTR [r14+0x38]
   b6cc6:	mov    r15d,DWORD PTR [rcx+rax*4-0x4]
   b6ccb:	mov    rdi,QWORD PTR [r14+0x90]
   b6cd2:	test   rdi,rdi
   b6cd5:	je     b6d9d <<horizon_world::chunk::BlockSection>::set_indexed+0x31d>
   b6cdb:	mov    DWORD PTR [rsp+0x8],r10d
   b6ce0:	cmp    rsi,r15
   b6ce3:	jbe    b70e8 <<horizon_world::chunk::BlockSection>::set_indexed+0x668>
   b6ce9:	mov    QWORD PTR [rsp],r9
   b6ced:	mov    rdx,QWORD PTR [r14+0x8]
   b6cf1:	mov    eax,DWORD PTR [rdx+r15*4]
   b6cf5:	mov    rcx,QWORD PTR [rdi+0x8]
   b6cf9:	imul   rbx,rax
   b6cfd:	rol    rbx,0x1a
   b6d01:	lea    r8,[rcx-0x1]
   b6d05:	and    rbx,r8
   b6d08:	mov    r10,rcx
   b6d0b:	sub    r10,0x1
   b6d0f:	jb     b70f8 <<horizon_world::chunk::BlockSection>::set_indexed+0x678>
   b6d15:	mov    r9,QWORD PTR [rdi]
   b6d18:	movzx  r8d,WORD PTR [r9+rbx*2]
   b6d1d:	test   r8w,r8w
   b6d21:	je     b6d57 <<horizon_world::chunk::BlockSection>::set_indexed+0x2d7>
   b6d23:	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   b6d30:	dec    r8d
   b6d33:	movzx  r8d,r8w
   b6d37:	cmp    rsi,r8
   b6d3a:	jbe    b7059 <<horizon_world::chunk::BlockSection>::set_indexed+0x5d9>
   b6d40:	cmp    DWORD PTR [rdx+r8*4],eax
   b6d44:	je     b6d57 <<horizon_world::chunk::BlockSection>::set_indexed+0x2d7>
   b6d46:	inc    rbx
   b6d49:	and    rbx,r10
   b6d4c:	movzx  r8d,WORD PTR [r9+rbx*2]
   b6d51:	test   r8w,r8w
   b6d55:	jne    b6d30 <<horizon_world::chunk::BlockSection>::set_indexed+0x2b0>
   b6d57:	cmp    rbx,rcx
   b6d5a:	jae    b710a <<horizon_world::chunk::BlockSection>::set_indexed+0x68a>
   b6d60:	movzx  ecx,WORD PTR [r9+rbx*2]
   b6d65:	add    cx,0xffff
   b6d69:	mov    r10d,DWORD PTR [rsp+0x8]
   b6d6e:	jae    b6f7e <<horizon_world::chunk::BlockSection>::set_indexed+0x4fe>
   b6d74:	movzx  ecx,cx
   b6d77:	cmp    r15d,ecx
   b6d7a:	mov    r9,QWORD PTR [rsp]
   b6d7e:	jne    b6d9d <<horizon_world::chunk::BlockSection>::set_indexed+0x31d>
   b6d80:	mov    esi,eax
   b6d82:	mov    rdx,r14
   b6d85:	mov    ebx,r11d
   b6d88:	call   aa820 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#3}>>
   b6d8d:	mov    r10d,DWORD PTR [rsp+0x8]
   b6d92:	mov    r9,QWORD PTR [rsp]
   b6d96:	mov    r11d,ebx
   b6d99:	mov    rsi,QWORD PTR [r14+0x10]
   b6d9d:	cmp    rsi,r15
   b6da0:	jbe    b6f8b <<horizon_world::chunk::BlockSection>::set_indexed+0x50b>
   b6da6:	mov    rax,QWORD PTR [r14+0x8]
   b6daa:	mov    DWORD PTR [rax+r15*4],r11d
   b6dae:	mov    rcx,QWORD PTR [rsp+0x28]
   b6db3:	shl    rcx,0x20
   b6db7:	lea    eax,[r15+0x1]
   b6dbb:	or     rax,rcx
   b6dbe:	mov    QWORD PTR [r14+0x88],rax
   b6dc5:	mov    rdi,QWORD PTR [r14+0x90]
   b6dcc:	test   rdi,rdi
   b6dcf:	je     b6e75 <<horizon_world::chunk::BlockSection>::set_indexed+0x3f5>
   b6dd5:	mov    DWORD PTR [rsp+0x8],r10d
   b6dda:	mov    QWORD PTR [rsp],r9
   b6dde:	mov    rbx,QWORD PTR [r14+0x10]
   b6de2:	call   QWORD PTR [rip+0x68e60]        # 11fc48 <_DYNAMIC+0x780>
   b6de8:	mov    rdi,QWORD PTR [r14+0x90]
   b6def:	cmp    rbx,rax
   b6df2:	jbe    b6e49 <<horizon_world::chunk::BlockSection>::set_indexed+0x3c9>
   b6df4:	test   rdi,rdi
   b6df7:	mov    r11d,DWORD PTR [rsp+0x88]
   b6dff:	je     b6e3c <<horizon_world::chunk::BlockSection>::set_indexed+0x3bc>
   b6e01:	mov    rsi,QWORD PTR [rdi+0x8]
   b6e05:	test   rsi,rsi
   b6e08:	je     b6e24 <<horizon_world::chunk::BlockSection>::set_indexed+0x3a4>
   b6e0a:	mov    rax,QWORD PTR [rdi]
   b6e0d:	add    rsi,rsi
   b6e10:	mov    edx,0x2
   b6e15:	mov    rbx,rdi
   b6e18:	mov    rdi,rax
   b6e1b:	call   QWORD PTR [rip+0x688d7]        # 11f6f8 <_DYNAMIC+0x230>
   b6e21:	mov    rdi,rbx
   b6e24:	mov    esi,0x18
   b6e29:	mov    edx,0x8
   b6e2e:	call   QWORD PTR [rip+0x688c4]        # 11f6f8 <_DYNAMIC+0x230>
   b6e34:	mov    r11d,DWORD PTR [rsp+0x88]
   b6e3c:	mov    QWORD PTR [r14+0x90],0x0
   b6e47:	jmp    b6e6c <<horizon_world::chunk::BlockSection>::set_indexed+0x3ec>
   b6e49:	test   rdi,rdi
   b6e4c:	mov    r11d,DWORD PTR [rsp+0x88]
   b6e54:	je     b6e6c <<horizon_world::chunk::BlockSection>::set_indexed+0x3ec>
   b6e56:	mov    esi,r15d
   b6e59:	mov    edx,r11d
   b6e5c:	mov    rcx,r14
   b6e5f:	call   aa300 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#5}>>
   b6e64:	mov    r11d,DWORD PTR [rsp+0x88]
   b6e6c:	mov    r9,QWORD PTR [rsp]
   b6e70:	mov    r10d,DWORD PTR [rsp+0x8]
   b6e75:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   b6e7a:	je     b6ff1 <<horizon_world::chunk::BlockSection>::set_indexed+0x571>
   b6e80:	mov    rsi,QWORD PTR [r14+0x58]
   b6e84:	cmp    r9,rsi
   b6e87:	jae    b7069 <<horizon_world::chunk::BlockSection>::set_indexed+0x5e9>
   b6e8d:	mov    rax,QWORD PTR [r14+0x50]
   b6e91:	mov    rdx,QWORD PTR [r14+0x70]
   b6e95:	mov    ecx,r10d
   b6e98:	shl    rdx,cl
   b6e9b:	not    rdx
   b6e9e:	and    rdx,QWORD PTR [rax+r9*8]
   b6ea2:	mov    edi,r15d
   b6ea5:	mov    rsi,rdi
   b6ea8:	shl    rsi,cl
   b6eab:	or     rsi,rdx
   b6eae:	mov    QWORD PTR [rax+r9*8],rsi
   b6eb2:	mov    rsi,QWORD PTR [r14+0x28]
   b6eb6:	cmp    rsi,r13
   b6eb9:	jbe    b7079 <<horizon_world::chunk::BlockSection>::set_indexed+0x5f9>
   b6ebf:	mov    rcx,QWORD PTR [r14+0x20]
   b6ec3:	movzx  eax,WORD PTR [rcx+r13*2]
   b6ec8:	dec    eax
   b6eca:	mov    WORD PTR [rcx+r13*2],ax
   b6ecf:	mov    rsi,QWORD PTR [r14+0x28]
   b6ed3:	cmp    rsi,rdi
   b6ed6:	jbe    b7089 <<horizon_world::chunk::BlockSection>::set_indexed+0x609>
   b6edc:	mov    rcx,QWORD PTR [r14+0x20]
   b6ee0:	movzx  ebx,WORD PTR [rcx+rdi*2]
   b6ee4:	inc    ebx
   b6ee6:	mov    WORD PTR [rcx+rdi*2],bx
   b6eea:	test   ax,ax
   b6eed:	jne    b6f18 <<horizon_world::chunk::BlockSection>::set_indexed+0x498>
   b6eef:	mov    r15,QWORD PTR [r14+0x40]
   b6ef3:	cmp    r15,QWORD PTR [r14+0x30]
   b6ef7:	jne    b6f09 <<horizon_world::chunk::BlockSection>::set_indexed+0x489>
   b6ef9:	lea    rdi,[r14+0x30]
   b6efd:	mov    r13d,r11d
   b6f00:	call   QWORD PTR [rip+0x68c42]        # 11fb48 <_DYNAMIC+0x680>
   b6f06:	mov    r11d,r13d
   b6f09:	mov    rax,QWORD PTR [r14+0x38]
   b6f0d:	mov    DWORD PTR [rax+r15*4],ebp
   b6f11:	inc    r15
   b6f14:	mov    QWORD PTR [r14+0x40],r15
   b6f18:	movzx  eax,bx
   b6f1b:	cmp    eax,0x1000
   b6f20:	je     b6ffe <<horizon_world::chunk::BlockSection>::set_indexed+0x57e>
   b6f26:	mov    eax,DWORD PTR [rsp+0x80]
   b6f2d:	mov    DWORD PTR [r12+0x4],eax
   b6f32:	xor    eax,eax
   b6f34:	mov    DWORD PTR [r12],eax
   b6f38:	add    rsp,0x48
   b6f3c:	pop    rbx
   b6f3d:	pop    r12
   b6f3f:	pop    r13
   b6f41:	pop    r14
   b6f43:	pop    r15
   b6f45:	pop    rbp
   b6f46:	ret
   b6f47:	mov    rdi,r12
   b6f4a:	mov    rsi,rbp
   b6f4d:	mov    rdx,QWORD PTR [rsp]
   b6f51:	mov    rcx,QWORD PTR [rsp+0x8]
   b6f56:	mov    r15,r9
   b6f59:	mov    ebx,r10d
   b6f5c:	call   bb180 <horizon_world::chunk::build_palette_index>
   b6f61:	mov    r10d,ebx
   b6f64:	mov    r9,r15
   b6f67:	mov    r11d,DWORD PTR [rsp+0x88]
   b6f6f:	mov    rdi,rax
   b6f72:	mov    QWORD PTR [r14+0x90],rax
   b6f79:	jmp    b6b1f <<horizon_world::chunk::BlockSection>::set_indexed+0x9f>
   b6f7e:	mov    r9,QWORD PTR [rsp]
   b6f82:	cmp    rsi,r15
   b6f85:	ja     b6da6 <<horizon_world::chunk::BlockSection>::set_indexed+0x326>
   b6f8b:	lea    rdx,[rip+0x61bb6]        # 118b48 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x78>
   b6f92:	mov    rdi,r15
   b6f95:	call   QWORD PTR [rip+0x687c5]        # 11f760 <_DYNAMIC+0x298>
   b6f9b:	lea    rdi,[rsp+0x38]
   b6fa0:	mov    rsi,r14
   b6fa3:	mov    ebx,r11d
   b6fa6:	mov    edx,r11d
   b6fa9:	call   b7120 <<horizon_world::chunk::BlockSection>::append_state>
   b6fae:	cmp    BYTE PTR [rsp+0x38],0x0
   b6fb3:	je     b6fc9 <<horizon_world::chunk::BlockSection>::set_indexed+0x549>
   b6fb5:	mov    rax,QWORD PTR [rsp+0x40]
   b6fba:	mov    QWORD PTR [r12+0x8],rax
   b6fbf:	mov    eax,0x1
   b6fc4:	jmp    b6f34 <<horizon_world::chunk::BlockSection>::set_indexed+0x4b4>
   b6fc9:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   b6fce:	je     b704c <<horizon_world::chunk::BlockSection>::set_indexed+0x5cc>
   b6fd0:	mov    r15d,DWORD PTR [rsp+0x3c]
   b6fd5:	lea    rdi,[r14+0x48]
   b6fd9:	mov    rsi,QWORD PTR [rsp+0x30]
   b6fde:	call   b6670 <<horizon_core::storage::PackedStorage>::slot_of>
   b6fe3:	mov    r9,rax
   b6fe6:	mov    r10d,edx
   b6fe9:	mov    r11d,ebx
   b6fec:	jmp    b6dae <<horizon_world::chunk::BlockSection>::set_indexed+0x32e>
   b6ff1:	lea    rdi,[rip+0x61d70]        # 118d68 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x110>
   b6ff8:	call   QWORD PTR [rip+0x687ba]        # 11f7b8 <_DYNAMIC+0x2f0>
   b6ffe:	mov    rdi,r14
   b7001:	mov    esi,r11d
   b7004:	call   b85a0 <<horizon_world::chunk::BlockSection>::collapse>
   b7009:	jmp    b6f26 <<horizon_world::chunk::BlockSection>::set_indexed+0x4a6>
   b700e:	lea    rdi,[rip+0xfffffffffffb35f8]        # 6a60d <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.4612351100330651979>
   b7015:	mov    esi,0x19
   b701a:	call   a5010 <horizon_world::compression::invalid::<&str>>
   b701f:	jmp    b6fba <<horizon_world::chunk::BlockSection>::set_indexed+0x53a>
   b7021:	lea    rdi,[rip+0xfffffffffffb35e5]        # 6a60d <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.4612351100330651979>
   b7028:	mov    esi,0x19
   b702d:	call   a5010 <horizon_world::compression::invalid::<&str>>
   b7032:	mov    r12,QWORD PTR [rsp+0x10]
   b7037:	jmp    b6fba <<horizon_world::chunk::BlockSection>::set_indexed+0x53a>
   b7039:	lea    rdx,[rip+0x61bc8]        # 118c08 <anon.0b784fbe224dac33946d733abab70e4a.80.llvm.4612351100330651979+0x18>
   b7040:	mov    rdi,rcx
   b7043:	mov    rsi,rbp
   b7046:	call   QWORD PTR [rip+0x68714]        # 11f760 <_DYNAMIC+0x298>
   b704c:	lea    rdi,[rip+0x61b0d]        # 118b60 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x90>
   b7053:	call   QWORD PTR [rip+0x6875f]        # 11f7b8 <_DYNAMIC+0x2f0>
   b7059:	lea    rdx,[rip+0x61b78]        # 118bd8 <anon.0b784fbe224dac33946d733abab70e4a.54.llvm.4612351100330651979+0x48>
   b7060:	mov    rdi,r8
   b7063:	call   QWORD PTR [rip+0x686f7]        # 11f760 <_DYNAMIC+0x298>
   b7069:	lea    rdx,[rip+0x61c98]        # 118d08 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0xb0>
   b7070:	mov    rdi,r9
   b7073:	call   QWORD PTR [rip+0x686e7]        # 11f760 <_DYNAMIC+0x298>
   b7079:	lea    rdx,[rip+0x61d00]        # 118d80 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x128>
   b7080:	mov    rdi,r13
   b7083:	call   QWORD PTR [rip+0x686d7]        # 11f760 <_DYNAMIC+0x298>
   b7089:	lea    rdx,[rip+0x61d08]        # 118d98 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x140>
   b7090:	call   QWORD PTR [rip+0x686ca]        # 11f760 <_DYNAMIC+0x298>
   b7096:	lea    rdx,[rip+0x61a63]        # 118b00 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x30>
   b709d:	mov    rdi,rax
   b70a0:	xor    esi,esi
   b70a2:	call   QWORD PTR [rip+0x686b8]        # 11f760 <_DYNAMIC+0x298>
   b70a8:	lea    rdx,[rip+0x61a39]        # 118ae8 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x18>
   b70af:	mov    rdi,rax
   b70b2:	call   QWORD PTR [rip+0x686a8]        # 11f760 <_DYNAMIC+0x298>
   b70b8:	lea    rdx,[rip+0x61a59]        # 118b18 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x48>
   b70bf:	mov    rdi,r13
   b70c2:	call   QWORD PTR [rip+0x68698]        # 11f760 <_DYNAMIC+0x298>
   b70c8:	lea    rdx,[rip+0x61ad9]        # 118ba8 <anon.0b784fbe224dac33946d733abab70e4a.54.llvm.4612351100330651979+0x18>
   b70cf:	mov    rdi,r15
   b70d2:	call   QWORD PTR [rip+0x68688]        # 11f760 <_DYNAMIC+0x298>
   b70d8:	lea    rdx,[rip+0x61a51]        # 118b30 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x60>
   b70df:	mov    rdi,r13
   b70e2:	call   QWORD PTR [rip+0x68678]        # 11f760 <_DYNAMIC+0x298>
   b70e8:	lea    rdx,[rip+0x61a89]        # 118b78 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0xa8>
   b70ef:	mov    rdi,r15
   b70f2:	call   QWORD PTR [rip+0x68668]        # 11f760 <_DYNAMIC+0x298>
   b70f8:	lea    rdx,[rip+0x61a01]        # 118b00 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x30>
   b70ff:	mov    rdi,rbx
   b7102:	xor    esi,esi
   b7104:	call   QWORD PTR [rip+0x68656]        # 11f760 <_DYNAMIC+0x298>
   b710a:	lea    rdx,[rip+0x619d7]        # 118ae8 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x18>
   b7111:	mov    rdi,rbx
   b7114:	mov    rsi,rcx
   b7117:	call   QWORD PTR [rip+0x68643]        # 11f760 <_DYNAMIC+0x298>
