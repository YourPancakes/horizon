
/workspace/scratch/385da34ebe58/world-deferred-cache-clear/before-block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b6a80 <<horizon_world::chunk::BlockSection>::set_indexed>:
   b6a80:	push   rbp
   b6a81:	push   r15
   b6a83:	push   r14
   b6a85:	push   r13
   b6a87:	push   r12
   b6a89:	push   rbx
   b6a8a:	sub    rsp,0x38
   b6a8e:	mov    r13d,r9d
   b6a91:	mov    r10,rcx
   b6a94:	mov    r14,rsi
   b6a97:	mov    r12,rdi
   b6a9a:	mov    r11d,DWORD PTR [rsp+0x78]
   b6a9f:	mov    rdi,QWORD PTR [rsi+0x90]
   b6aa6:	test   rdi,rdi
   b6aa9:	jne    b6ac2 <<horizon_world::chunk::BlockSection>::set_indexed+0x42>
   b6aab:	mov    rax,QWORD PTR [r14+0x80]
   b6ab2:	mov    ecx,r11d
   b6ab5:	mov    rax,QWORD PTR [rax]
   b6ab8:	cmp    QWORD PTR [rax+0x20],rcx
   b6abc:	jbe    b6ff8 <<horizon_world::chunk::BlockSection>::set_indexed+0x578>
   b6ac2:	mov    r15d,DWORD PTR [r14+0x8c]
   b6ac9:	add    r15d,0xffffffff
   b6acd:	setb   al
   b6ad0:	cmp    DWORD PTR [r14+0x88],r11d
   b6ad7:	mov    ebp,DWORD PTR [rsp+0x70]
   b6adb:	sete   cl
   b6ade:	mov    r9d,r13d
   b6ae1:	test   cl,al
   b6ae3:	jne    b6e69 <<horizon_world::chunk::BlockSection>::set_indexed+0x3e9>
   b6ae9:	mov    QWORD PTR [rsp+0x20],rdx
   b6aee:	mov    DWORD PTR [rsp+0x10],r8d
   b6af3:	mov    DWORD PTR [rsp+0x4],r13d
   b6af8:	mov    QWORD PTR [rsp+0x8],r12
   b6afd:	mov    rbp,QWORD PTR [r14+0x8]
   b6b01:	mov    r12,QWORD PTR [r14+0x10]
   b6b05:	mov    rax,QWORD PTR [r14+0x20]
   b6b09:	mov    QWORD PTR [rsp+0x18],rax
   b6b0e:	mov    rcx,QWORD PTR [r14+0x28]
   b6b12:	test   rdi,rdi
   b6b15:	je     b6f4a <<horizon_world::chunk::BlockSection>::set_indexed+0x4ca>
   b6b1b:	mov    rsi,QWORD PTR [rdi+0x8]
   b6b1f:	mov    r13d,r11d
   b6b22:	movabs rbx,0xf1357aea2e62a9c5
   b6b2c:	mov    rax,r13
   b6b2f:	imul   rax,rbx
   b6b33:	rol    rax,0x1a
   b6b37:	lea    rdx,[rsi-0x1]
   b6b3b:	and    rax,rdx
   b6b3e:	mov    r8,rsi
   b6b41:	sub    r8,0x1
   b6b45:	jb     b707b <<horizon_world::chunk::BlockSection>::set_indexed+0x5fb>
   b6b4b:	mov    rdx,QWORD PTR [rdi]
   b6b4e:	movzx  r15d,WORD PTR [rdx+rax*2]
   b6b53:	test   r15w,r15w
   b6b57:	je     b6b88 <<horizon_world::chunk::BlockSection>::set_indexed+0x108>
   b6b59:	nop    DWORD PTR [rax+0x0]
   b6b60:	dec    r15d
   b6b63:	movzx  r15d,r15w
   b6b67:	cmp    r12,r15
   b6b6a:	jbe    b701e <<horizon_world::chunk::BlockSection>::set_indexed+0x59e>
   b6b70:	cmp    DWORD PTR [rbp+r15*4+0x0],r11d
   b6b75:	je     b6b88 <<horizon_world::chunk::BlockSection>::set_indexed+0x108>
   b6b77:	inc    rax
   b6b7a:	and    rax,r8
   b6b7d:	movzx  r15d,WORD PTR [rdx+rax*2]
   b6b82:	test   r15w,r15w
   b6b86:	jne    b6b60 <<horizon_world::chunk::BlockSection>::set_indexed+0xe0>
   b6b88:	cmp    rax,rsi
   b6b8b:	jae    b708d <<horizon_world::chunk::BlockSection>::set_indexed+0x60d>
   b6b91:	movzx  eax,WORD PTR [rdx+rax*2]
   b6b95:	mov    edx,eax
   b6b97:	sub    dx,0x1
   b6b9b:	jb     b6bfd <<horizon_world::chunk::BlockSection>::set_indexed+0x17d>
   b6b9d:	movzx  r15d,dx
   b6ba1:	cmp    rcx,r15
   b6ba4:	jbe    b70ad <<horizon_world::chunk::BlockSection>::set_indexed+0x62d>
   b6baa:	mov    rcx,QWORD PTR [rsp+0x18]
   b6baf:	cmp    WORD PTR [rcx+r15*2],0x0
   b6bb5:	je     b6bdd <<horizon_world::chunk::BlockSection>::set_indexed+0x15d>
   b6bb7:	mov    DWORD PTR [r14+0x88],r11d
   b6bbe:	mov    DWORD PTR [r14+0x8c],eax
   b6bc5:	mov    r12,QWORD PTR [rsp+0x8]
   b6bca:	mov    r13d,DWORD PTR [rsp+0x4]
   b6bcf:	mov    ebp,DWORD PTR [rsp+0x70]
   b6bd3:	mov    r8d,DWORD PTR [rsp+0x10]
   b6bd8:	jmp    b6e69 <<horizon_world::chunk::BlockSection>::set_indexed+0x3e9>
   b6bdd:	mov    esi,r11d
   b6be0:	mov    rdx,rbp
   b6be3:	mov    rcx,r12
   b6be6:	mov    ebp,r11d
   b6be9:	mov    r15,r9
   b6bec:	mov    r12,r10
   b6bef:	call   aa9b0 <<horizon_core::paletted::index::PaletteIndex>::remove::<horizon_world::chunk::id_in<true>::{closure#2}>>
   b6bf4:	mov    r10,r12
   b6bf7:	mov    r9,r15
   b6bfa:	mov    r11d,ebp
   b6bfd:	mov    rax,QWORD PTR [r14+0x80]
   b6c04:	mov    rax,QWORD PTR [rax]
   b6c07:	cmp    QWORD PTR [rax+0x20],r13
   b6c0b:	jbe    b700b <<horizon_world::chunk::BlockSection>::set_indexed+0x58b>
   b6c11:	mov    rsi,QWORD PTR [r14+0x28]
   b6c15:	cmp    rsi,r9
   b6c18:	mov    r12,QWORD PTR [rsp+0x8]
   b6c1d:	jbe    b709d <<horizon_world::chunk::BlockSection>::set_indexed+0x61d>
   b6c23:	mov    rax,QWORD PTR [r14+0x20]
   b6c27:	cmp    WORD PTR [rax+r9*2],0x1
   b6c2d:	mov    r13d,DWORD PTR [rsp+0x4]
   b6c32:	mov    ebp,DWORD PTR [rsp+0x70]
   b6c36:	jne    b6ca5 <<horizon_world::chunk::BlockSection>::set_indexed+0x225>
   b6c38:	mov    rdi,QWORD PTR [r14+0x90]
   b6c3f:	test   rdi,rdi
   b6c42:	je     b6c5a <<horizon_world::chunk::BlockSection>::set_indexed+0x1da>
   b6c44:	mov    esi,ebp
   b6c46:	mov    rdx,r14
   b6c49:	mov    ebx,r11d
   b6c4c:	mov    r15,r9
   b6c4f:	call   aa690 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#0}>>
   b6c54:	mov    r9,r15
   b6c57:	mov    r11d,ebx
   b6c5a:	mov    rsi,QWORD PTR [r14+0x10]
   b6c5e:	cmp    rsi,r9
   b6c61:	jbe    b70c0 <<horizon_world::chunk::BlockSection>::set_indexed+0x640>
   b6c67:	mov    rax,QWORD PTR [r14+0x8]
   b6c6b:	mov    DWORD PTR [rax+r9*4],r11d
   b6c6f:	mov    rdi,QWORD PTR [r14+0x90]
   b6c76:	test   rdi,rdi
   b6c79:	je     b6c8f <<horizon_world::chunk::BlockSection>::set_indexed+0x20f>
   b6c7b:	mov    rsi,r9
   b6c7e:	mov    edx,r11d
   b6c81:	mov    rcx,r14
   b6c84:	mov    ebx,r11d
   b6c87:	call   aa430 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#1}>>
   b6c8c:	mov    r11d,ebx
   b6c8f:	inc    r13d
   b6c92:	mov    DWORD PTR [r14+0x88],r11d
   b6c99:	mov    DWORD PTR [r14+0x8c],r13d
   b6ca0:	jmp    b6f30 <<horizon_world::chunk::BlockSection>::set_indexed+0x4b0>
   b6ca5:	mov    rax,QWORD PTR [r14+0x40]
   b6ca9:	test   rax,rax
   b6cac:	je     b6f80 <<horizon_world::chunk::BlockSection>::set_indexed+0x500>
   b6cb2:	lea    rcx,[rax-0x1]
   b6cb6:	mov    QWORD PTR [r14+0x40],rcx
   b6cba:	mov    rsi,QWORD PTR [r14+0x10]
   b6cbe:	mov    rcx,QWORD PTR [r14+0x38]
   b6cc2:	mov    r15d,DWORD PTR [rcx+rax*4-0x4]
   b6cc7:	mov    rdi,QWORD PTR [r14+0x90]
   b6cce:	test   rdi,rdi
   b6cd1:	je     b6d7f <<horizon_world::chunk::BlockSection>::set_indexed+0x2ff>
   b6cd7:	cmp    rsi,r15
   b6cda:	jbe    b70e0 <<horizon_world::chunk::BlockSection>::set_indexed+0x660>
   b6ce0:	mov    r13,r10
   b6ce3:	mov    rdx,QWORD PTR [r14+0x8]
   b6ce7:	mov    eax,DWORD PTR [rdx+r15*4]
   b6ceb:	mov    rcx,QWORD PTR [rdi+0x8]
   b6cef:	imul   rbx,rax
   b6cf3:	rol    rbx,0x1a
   b6cf7:	lea    r8,[rcx-0x1]
   b6cfb:	and    rbx,r8
   b6cfe:	mov    r10,rcx
   b6d01:	sub    r10,0x1
   b6d05:	jb     b70f0 <<horizon_world::chunk::BlockSection>::set_indexed+0x670>
   b6d0b:	mov    r12,r9
   b6d0e:	mov    r9,QWORD PTR [rdi]
   b6d11:	movzx  r8d,WORD PTR [r9+rbx*2]
   b6d16:	test   r8w,r8w
   b6d1a:	je     b6d47 <<horizon_world::chunk::BlockSection>::set_indexed+0x2c7>
   b6d1c:	nop    DWORD PTR [rax+0x0]
   b6d20:	dec    r8d
   b6d23:	movzx  r8d,r8w
   b6d27:	cmp    rsi,r8
   b6d2a:	jbe    b703e <<horizon_world::chunk::BlockSection>::set_indexed+0x5be>
   b6d30:	cmp    DWORD PTR [rdx+r8*4],eax
   b6d34:	je     b6d47 <<horizon_world::chunk::BlockSection>::set_indexed+0x2c7>
   b6d36:	inc    rbx
   b6d39:	and    rbx,r10
   b6d3c:	movzx  r8d,WORD PTR [r9+rbx*2]
   b6d41:	test   r8w,r8w
   b6d45:	jne    b6d20 <<horizon_world::chunk::BlockSection>::set_indexed+0x2a0>
   b6d47:	cmp    rbx,rcx
   b6d4a:	jae    b7102 <<horizon_world::chunk::BlockSection>::set_indexed+0x682>
   b6d50:	movzx  ecx,WORD PTR [r9+rbx*2]
   b6d55:	add    cx,0xffff
   b6d59:	mov    r10,r13
   b6d5c:	jae    b6d82 <<horizon_world::chunk::BlockSection>::set_indexed+0x302>
   b6d5e:	movzx  ecx,cx
   b6d61:	cmp    r15d,ecx
   b6d64:	jne    b6d82 <<horizon_world::chunk::BlockSection>::set_indexed+0x302>
   b6d66:	mov    esi,eax
   b6d68:	mov    rdx,r14
   b6d6b:	mov    ebx,r11d
   b6d6e:	call   aa820 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#3}>>
   b6d73:	mov    r10,r13
   b6d76:	mov    r11d,ebx
   b6d79:	mov    rsi,QWORD PTR [r14+0x10]
   b6d7d:	jmp    b6d82 <<horizon_world::chunk::BlockSection>::set_indexed+0x302>
   b6d7f:	mov    r12,r9
   b6d82:	cmp    rsi,r15
   b6d85:	jbe    b70d0 <<horizon_world::chunk::BlockSection>::set_indexed+0x650>
   b6d8b:	mov    rax,QWORD PTR [r14+0x8]
   b6d8f:	mov    DWORD PTR [rax+r15*4],r11d
   b6d93:	mov    r8d,DWORD PTR [rsp+0x10]
   b6d98:	mov    r13d,DWORD PTR [rsp+0x4]
   b6d9d:	lea    eax,[r15+0x1]
   b6da1:	mov    DWORD PTR [r14+0x88],r11d
   b6da8:	mov    DWORD PTR [r14+0x8c],eax
   b6daf:	mov    rdi,QWORD PTR [r14+0x90]
   b6db6:	test   rdi,rdi
   b6db9:	je     b6e31 <<horizon_world::chunk::BlockSection>::set_indexed+0x3b1>
   b6dbb:	mov    r13d,r8d
   b6dbe:	mov    QWORD PTR [rsp+0x10],r10
   b6dc3:	mov    ebp,r11d
   b6dc6:	mov    rbx,QWORD PTR [r14+0x10]
   b6dca:	call   QWORD PTR [rip+0x68eb8]        # 11fc88 <_DYNAMIC+0x780>
   b6dd0:	mov    rdi,QWORD PTR [r14+0x90]
   b6dd7:	cmp    rbx,rax
   b6dda:	jbe    b6e3b <<horizon_world::chunk::BlockSection>::set_indexed+0x3bb>
   b6ddc:	test   rdi,rdi
   b6ddf:	mov    r9,r12
   b6de2:	je     b6e1d <<horizon_world::chunk::BlockSection>::set_indexed+0x39d>
   b6de4:	mov    r12,r9
   b6de7:	mov    rsi,QWORD PTR [rdi+0x8]
   b6deb:	test   rsi,rsi
   b6dee:	je     b6e0a <<horizon_world::chunk::BlockSection>::set_indexed+0x38a>
   b6df0:	mov    rax,QWORD PTR [rdi]
   b6df3:	add    rsi,rsi
   b6df6:	mov    edx,0x2
   b6dfb:	mov    rbx,rdi
   b6dfe:	mov    rdi,rax
   b6e01:	call   QWORD PTR [rip+0x68931]        # 11f738 <_DYNAMIC+0x230>
   b6e07:	mov    rdi,rbx
   b6e0a:	mov    esi,0x18
   b6e0f:	mov    edx,0x8
   b6e14:	call   QWORD PTR [rip+0x6891e]        # 11f738 <_DYNAMIC+0x230>
   b6e1a:	mov    r9,r12
   b6e1d:	mov    QWORD PTR [r14+0x90],0x0
   b6e28:	mov    r11d,ebp
   b6e2b:	mov    ebp,DWORD PTR [rsp+0x70]
   b6e2f:	jmp    b6e57 <<horizon_world::chunk::BlockSection>::set_indexed+0x3d7>
   b6e31:	mov    r9,r12
   b6e34:	mov    r12,QWORD PTR [rsp+0x8]
   b6e39:	jmp    b6e69 <<horizon_world::chunk::BlockSection>::set_indexed+0x3e9>
   b6e3b:	test   rdi,rdi
   b6e3e:	je     b6e4d <<horizon_world::chunk::BlockSection>::set_indexed+0x3cd>
   b6e40:	mov    esi,r15d
   b6e43:	mov    edx,ebp
   b6e45:	mov    rcx,r14
   b6e48:	call   aa300 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#5}>>
   b6e4d:	mov    r11d,ebp
   b6e50:	mov    ebp,DWORD PTR [rsp+0x70]
   b6e54:	mov    r9,r12
   b6e57:	mov    r12,QWORD PTR [rsp+0x8]
   b6e5c:	mov    r10,QWORD PTR [rsp+0x10]
   b6e61:	mov    r8d,r13d
   b6e64:	mov    r13d,DWORD PTR [rsp+0x4]
   b6e69:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   b6e6e:	je     b6fdb <<horizon_world::chunk::BlockSection>::set_indexed+0x55b>
   b6e74:	mov    rsi,QWORD PTR [r14+0x58]
   b6e78:	cmp    r10,rsi
   b6e7b:	jae    b704e <<horizon_world::chunk::BlockSection>::set_indexed+0x5ce>
   b6e81:	mov    rax,QWORD PTR [r14+0x50]
   b6e85:	mov    rdx,QWORD PTR [r14+0x70]
   b6e89:	mov    ecx,r8d
   b6e8c:	shl    rdx,cl
   b6e8f:	not    rdx
   b6e92:	and    rdx,QWORD PTR [rax+r10*8]
   b6e96:	mov    edi,r15d
   b6e99:	mov    rsi,rdi
   b6e9c:	shl    rsi,cl
   b6e9f:	or     rsi,rdx
   b6ea2:	mov    QWORD PTR [rax+r10*8],rsi
   b6ea6:	mov    rsi,QWORD PTR [r14+0x28]
   b6eaa:	cmp    rsi,r9
   b6ead:	jbe    b705e <<horizon_world::chunk::BlockSection>::set_indexed+0x5de>
   b6eb3:	mov    rcx,QWORD PTR [r14+0x20]
   b6eb7:	movzx  eax,WORD PTR [rcx+r9*2]
   b6ebc:	dec    eax
   b6ebe:	mov    WORD PTR [rcx+r9*2],ax
   b6ec3:	mov    rsi,QWORD PTR [r14+0x28]
   b6ec7:	cmp    rsi,rdi
   b6eca:	jbe    b706e <<horizon_world::chunk::BlockSection>::set_indexed+0x5ee>
   b6ed0:	mov    rcx,QWORD PTR [r14+0x20]
   b6ed4:	movzx  ebx,WORD PTR [rcx+rdi*2]
   b6ed8:	inc    ebx
   b6eda:	mov    WORD PTR [rcx+rdi*2],bx
   b6ede:	test   ax,ax
   b6ee1:	jne    b6f22 <<horizon_world::chunk::BlockSection>::set_indexed+0x4a2>
   b6ee3:	mov    r15,QWORD PTR [r14+0x40]
   b6ee7:	cmp    r15,QWORD PTR [r14+0x30]
   b6eeb:	jne    b6f13 <<horizon_world::chunk::BlockSection>::set_indexed+0x493>
   b6eed:	lea    rdi,[r14+0x30]
   b6ef1:	mov    DWORD PTR [rsp+0x4],r13d
   b6ef6:	mov    r13,r12
   b6ef9:	mov    r12d,ebp
   b6efc:	mov    ebp,r11d
   b6eff:	call   QWORD PTR [rip+0x68c83]        # 11fb88 <_DYNAMIC+0x680>
   b6f05:	mov    r11d,ebp
   b6f08:	mov    ebp,r12d
   b6f0b:	mov    r12,r13
   b6f0e:	mov    r13d,DWORD PTR [rsp+0x4]
   b6f13:	mov    rax,QWORD PTR [r14+0x38]
   b6f17:	mov    DWORD PTR [rax+r15*4],r13d
   b6f1b:	inc    r15
   b6f1e:	mov    QWORD PTR [r14+0x40],r15
   b6f22:	movzx  eax,bx
   b6f25:	cmp    eax,0x1000
   b6f2a:	je     b6fe8 <<horizon_world::chunk::BlockSection>::set_indexed+0x568>
   b6f30:	mov    DWORD PTR [r12+0x4],ebp
   b6f35:	xor    eax,eax
   b6f37:	mov    DWORD PTR [r12],eax
   b6f3b:	add    rsp,0x38
   b6f3f:	pop    rbx
   b6f40:	pop    r12
   b6f42:	pop    r13
   b6f44:	pop    r14
   b6f46:	pop    r15
   b6f48:	pop    rbp
   b6f49:	ret
   b6f4a:	mov    rdi,rbp
   b6f4d:	mov    rsi,r12
   b6f50:	mov    rdx,QWORD PTR [rsp+0x18]
   b6f55:	mov    rbx,rcx
   b6f58:	mov    r15,r9
   b6f5b:	mov    r13,r10
   b6f5e:	call   bb190 <horizon_world::chunk::build_palette_index>
   b6f63:	mov    r10,r13
   b6f66:	mov    r9,r15
   b6f69:	mov    rcx,rbx
   b6f6c:	mov    r11d,DWORD PTR [rsp+0x78]
   b6f71:	mov    rdi,rax
   b6f74:	mov    QWORD PTR [r14+0x90],rax
   b6f7b:	jmp    b6b1b <<horizon_world::chunk::BlockSection>::set_indexed+0x9b>
   b6f80:	mov    r12,r9
   b6f83:	lea    rdi,[rsp+0x28]
   b6f88:	mov    rsi,r14
   b6f8b:	mov    ebx,r11d
   b6f8e:	mov    edx,r11d
   b6f91:	call   b7120 <<horizon_world::chunk::BlockSection>::append_state>
   b6f96:	cmp    BYTE PTR [rsp+0x28],0x0
   b6f9b:	je     b6fb3 <<horizon_world::chunk::BlockSection>::set_indexed+0x533>
   b6f9d:	mov    rax,QWORD PTR [rsp+0x30]
   b6fa2:	mov    r12,QWORD PTR [rsp+0x8]
   b6fa7:	mov    QWORD PTR [r12+0x8],rax
   b6fac:	mov    eax,0x1
   b6fb1:	jmp    b6f37 <<horizon_world::chunk::BlockSection>::set_indexed+0x4b7>
   b6fb3:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   b6fb8:	je     b7031 <<horizon_world::chunk::BlockSection>::set_indexed+0x5b1>
   b6fba:	mov    r15d,DWORD PTR [rsp+0x2c]
   b6fbf:	lea    rdi,[r14+0x48]
   b6fc3:	mov    rsi,QWORD PTR [rsp+0x20]
   b6fc8:	call   b6670 <<horizon_core::storage::PackedStorage>::slot_of>
   b6fcd:	mov    r10,rax
   b6fd0:	mov    r8d,edx
   b6fd3:	mov    r11d,ebx
   b6fd6:	jmp    b6d9d <<horizon_world::chunk::BlockSection>::set_indexed+0x31d>
   b6fdb:	lea    rdi,[rip+0x61dc6]        # 118da8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x110>
   b6fe2:	call   QWORD PTR [rip+0x68810]        # 11f7f8 <_DYNAMIC+0x2f0>
   b6fe8:	mov    rdi,r14
   b6feb:	mov    esi,r11d
   b6fee:	call   b85a0 <<horizon_world::chunk::BlockSection>::collapse>
   b6ff3:	jmp    b6f30 <<horizon_world::chunk::BlockSection>::set_indexed+0x4b0>
   b6ff8:	lea    rdi,[rip+0xfffffffffffb360e]        # 6a60d <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.12489435165675061240>
   b6fff:	mov    esi,0x19
   b7004:	call   a5010 <horizon_world::compression::invalid::<&str>>
   b7009:	jmp    b6fa7 <<horizon_world::chunk::BlockSection>::set_indexed+0x527>
   b700b:	lea    rdi,[rip+0xfffffffffffb35fb]        # 6a60d <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.12489435165675061240>
   b7012:	mov    esi,0x19
   b7017:	call   a5010 <horizon_world::compression::invalid::<&str>>
   b701c:	jmp    b6fa2 <<horizon_world::chunk::BlockSection>::set_indexed+0x522>
   b701e:	lea    rdx,[rip+0x61c23]        # 118c48 <anon.0b784fbe224dac33946d733abab70e4a.80.llvm.12489435165675061240+0x18>
   b7025:	mov    rdi,r15
   b7028:	mov    rsi,r12
   b702b:	call   QWORD PTR [rip+0x6876f]        # 11f7a0 <_DYNAMIC+0x298>
   b7031:	lea    rdi,[rip+0x61b68]        # 118ba0 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x90>
   b7038:	call   QWORD PTR [rip+0x687ba]        # 11f7f8 <_DYNAMIC+0x2f0>
   b703e:	lea    rdx,[rip+0x61bd3]        # 118c18 <anon.0b784fbe224dac33946d733abab70e4a.54.llvm.12489435165675061240+0x48>
   b7045:	mov    rdi,r8
   b7048:	call   QWORD PTR [rip+0x68752]        # 11f7a0 <_DYNAMIC+0x298>
   b704e:	lea    rdx,[rip+0x61cf3]        # 118d48 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0xb0>
   b7055:	mov    rdi,r10
   b7058:	call   QWORD PTR [rip+0x68742]        # 11f7a0 <_DYNAMIC+0x298>
   b705e:	lea    rdx,[rip+0x61d5b]        # 118dc0 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x128>
   b7065:	mov    rdi,r9
   b7068:	call   QWORD PTR [rip+0x68732]        # 11f7a0 <_DYNAMIC+0x298>
   b706e:	lea    rdx,[rip+0x61d63]        # 118dd8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x140>
   b7075:	call   QWORD PTR [rip+0x68725]        # 11f7a0 <_DYNAMIC+0x298>
   b707b:	lea    rdx,[rip+0x61abe]        # 118b40 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x30>
   b7082:	mov    rdi,rax
   b7085:	xor    esi,esi
   b7087:	call   QWORD PTR [rip+0x68713]        # 11f7a0 <_DYNAMIC+0x298>
   b708d:	lea    rdx,[rip+0x61a94]        # 118b28 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x18>
   b7094:	mov    rdi,rax
   b7097:	call   QWORD PTR [rip+0x68703]        # 11f7a0 <_DYNAMIC+0x298>
   b709d:	lea    rdx,[rip+0x61ab4]        # 118b58 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x48>
   b70a4:	mov    rdi,r9
   b70a7:	call   QWORD PTR [rip+0x686f3]        # 11f7a0 <_DYNAMIC+0x298>
   b70ad:	mov    rsi,rcx
   b70b0:	lea    rdx,[rip+0x61b31]        # 118be8 <anon.0b784fbe224dac33946d733abab70e4a.54.llvm.12489435165675061240+0x18>
   b70b7:	mov    rdi,r15
   b70ba:	call   QWORD PTR [rip+0x686e0]        # 11f7a0 <_DYNAMIC+0x298>
   b70c0:	lea    rdx,[rip+0x61aa9]        # 118b70 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x60>
   b70c7:	mov    rdi,r9
   b70ca:	call   QWORD PTR [rip+0x686d0]        # 11f7a0 <_DYNAMIC+0x298>
   b70d0:	lea    rdx,[rip+0x61ab1]        # 118b88 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x78>
   b70d7:	mov    rdi,r15
   b70da:	call   QWORD PTR [rip+0x686c0]        # 11f7a0 <_DYNAMIC+0x298>
   b70e0:	lea    rdx,[rip+0x61ad1]        # 118bb8 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0xa8>
   b70e7:	mov    rdi,r15
   b70ea:	call   QWORD PTR [rip+0x686b0]        # 11f7a0 <_DYNAMIC+0x298>
   b70f0:	lea    rdx,[rip+0x61a49]        # 118b40 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x30>
   b70f7:	mov    rdi,rbx
   b70fa:	xor    esi,esi
   b70fc:	call   QWORD PTR [rip+0x6869e]        # 11f7a0 <_DYNAMIC+0x298>
   b7102:	lea    rdx,[rip+0x61a1f]        # 118b28 <anon.85bc80d3fcc6be2b1222006155d041a5.40.llvm.3218809443599076185+0x18>
   b7109:	mov    rdi,rbx
   b710c:	mov    rsi,rcx
   b710f:	call   QWORD PTR [rip+0x6868b]        # 11f7a0 <_DYNAMIC+0x298>
