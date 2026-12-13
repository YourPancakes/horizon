
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b1c10 <<horizon_world::chunk::BlockSection>::set_indexed>:
   b1c10:	push   rbp
   b1c11:	push   r15
   b1c13:	push   r14
   b1c15:	push   r13
   b1c17:	push   r12
   b1c19:	push   rbx
   b1c1a:	sub    rsp,0x48
   b1c1e:	mov    r13d,r9d
   b1c21:	mov    ebx,r8d
   b1c24:	mov    r8,rcx
   b1c27:	mov    r14,rsi
   b1c2a:	mov    r11,rdi
   b1c2d:	mov    r9d,DWORD PTR [rsp+0x88]
   b1c35:	mov    rdi,QWORD PTR [rsi+0x90]
   b1c3c:	test   rdi,rdi
   b1c3f:	jne    b1c58 <<horizon_world::chunk::BlockSection>::set_indexed+0x48>
   b1c41:	mov    rax,QWORD PTR [r14+0x80]
   b1c48:	mov    ecx,r9d
   b1c4b:	mov    rax,QWORD PTR [rax]
   b1c4e:	cmp    QWORD PTR [rax+0x20],rcx
   b1c52:	jbe    b2509 <<horizon_world::chunk::BlockSection>::set_indexed+0x8f9>
   b1c58:	mov    r15d,DWORD PTR [r14+0x8c]
   b1c5f:	add    r15d,0xffffffff
   b1c63:	setb   al
   b1c66:	cmp    DWORD PTR [r14+0x88],r9d
   b1c6d:	sete   cl
   b1c70:	mov    r10d,r13d
   b1c73:	test   cl,al
   b1c75:	jne    b2288 <<horizon_world::chunk::BlockSection>::set_indexed+0x678>
   b1c7b:	mov    QWORD PTR [rsp+0x30],rdx
   b1c80:	mov    DWORD PTR [rsp+0x4],ebx
   b1c84:	mov    QWORD PTR [rsp+0x18],r8
   b1c89:	mov    QWORD PTR [rsp+0x8],r13
   b1c8e:	mov    rbp,QWORD PTR [r14+0x8]
   b1c92:	mov    rbx,QWORD PTR [r14+0x10]
   b1c96:	mov    r12,QWORD PTR [r14+0x20]
   b1c9a:	mov    rcx,QWORD PTR [r14+0x28]
   b1c9e:	test   rdi,rdi
   b1ca1:	je     b243d <<horizon_world::chunk::BlockSection>::set_indexed+0x82d>
   b1ca7:	mov    rsi,QWORD PTR [rdi+0x8]
   b1cab:	mov    r13d,r9d
   b1cae:	movabs rax,0xf1357aea2e62a9c5
   b1cb8:	mov    rdx,r13
   b1cbb:	imul   rdx,rax
   b1cbf:	rol    rdx,0x1a
   b1cc3:	lea    rax,[rsi-0x1]
   b1cc7:	mov    QWORD PTR [rsp+0x20],rdx
   b1ccc:	and    rax,rdx
   b1ccf:	mov    r8,rsi
   b1cd2:	sub    r8,0x1
   b1cd6:	jb     b25d7 <<horizon_world::chunk::BlockSection>::set_indexed+0x9c7>
   b1cdc:	mov    rdx,QWORD PTR [rdi]
   b1cdf:	movzx  r15d,WORD PTR [rdx+rax*2]
   b1ce4:	test   r15w,r15w
   b1ce8:	je     b1d18 <<horizon_world::chunk::BlockSection>::set_indexed+0x108>
   b1cea:	nop    WORD PTR [rax+rax*1+0x0]
   b1cf0:	dec    r15d
   b1cf3:	movzx  r15d,r15w
   b1cf7:	cmp    rbx,r15
   b1cfa:	jbe    b2547 <<horizon_world::chunk::BlockSection>::set_indexed+0x937>
   b1d00:	cmp    DWORD PTR [rbp+r15*4+0x0],r9d
   b1d05:	je     b1d18 <<horizon_world::chunk::BlockSection>::set_indexed+0x108>
   b1d07:	inc    rax
   b1d0a:	and    rax,r8
   b1d0d:	movzx  r15d,WORD PTR [rdx+rax*2]
   b1d12:	test   r15w,r15w
   b1d16:	jne    b1cf0 <<horizon_world::chunk::BlockSection>::set_indexed+0xe0>
   b1d18:	cmp    rax,rsi
   b1d1b:	jae    b25e9 <<horizon_world::chunk::BlockSection>::set_indexed+0x9d9>
   b1d21:	movzx  eax,WORD PTR [rdx+rax*2]
   b1d25:	mov    edx,eax
   b1d27:	sub    dx,0x1
   b1d2b:	jb     b1d7a <<horizon_world::chunk::BlockSection>::set_indexed+0x16a>
   b1d2d:	movzx  r15d,dx
   b1d31:	cmp    rcx,r15
   b1d34:	jbe    b2619 <<horizon_world::chunk::BlockSection>::set_indexed+0xa09>
   b1d3a:	cmp    WORD PTR [r12+r15*2],0x0
   b1d40:	je     b1d5a <<horizon_world::chunk::BlockSection>::set_indexed+0x14a>
   b1d42:	mov    DWORD PTR [r14+0x88],r9d
   b1d49:	mov    DWORD PTR [r14+0x8c],eax
   b1d50:	mov    r13,QWORD PTR [rsp+0x8]
   b1d55:	jmp    b227f <<horizon_world::chunk::BlockSection>::set_indexed+0x66f>
   b1d5a:	mov    esi,r9d
   b1d5d:	mov    rdx,rbp
   b1d60:	mov    rcx,rbx
   b1d63:	mov    rbx,r11
   b1d66:	mov    ebp,r9d
   b1d69:	mov    r15,r10
   b1d6c:	call   aef70 <<horizon_core::paletted::index::PaletteIndex>::remove::<horizon_world::chunk::id_in<true>::{closure#2}>>
   b1d71:	mov    r10,r15
   b1d74:	mov    r9d,ebp
   b1d77:	mov    r11,rbx
   b1d7a:	mov    rax,QWORD PTR [r14+0x80]
   b1d81:	mov    rax,QWORD PTR [rax]
   b1d84:	cmp    QWORD PTR [rax+0x20],r13
   b1d88:	jbe    b2509 <<horizon_world::chunk::BlockSection>::set_indexed+0x8f9>
   b1d8e:	mov    rsi,QWORD PTR [r14+0x28]
   b1d92:	cmp    rsi,r10
   b1d95:	jbe    b25f9 <<horizon_world::chunk::BlockSection>::set_indexed+0x9e9>
   b1d9b:	mov    rax,QWORD PTR [r14+0x20]
   b1d9f:	cmp    WORD PTR [rax+r10*2],0x1
   b1da5:	mov    rbp,QWORD PTR [rsp+0x8]
   b1daa:	jne    b1eed <<horizon_world::chunk::BlockSection>::set_indexed+0x2dd>
   b1db0:	mov    rdx,QWORD PTR [r14+0x90]
   b1db7:	test   rdx,rdx
   b1dba:	je     b20ac <<horizon_world::chunk::BlockSection>::set_indexed+0x49c>
   b1dc0:	mov    rsi,QWORD PTR [rdx+0x8]
   b1dc4:	mov    edi,DWORD PTR [rsp+0x80]
   b1dcb:	movabs rax,0xf1357aea2e62a9c5
   b1dd5:	imul   rdi,rax
   b1dd9:	rol    rdi,0x1a
   b1ddd:	lea    rax,[rsi-0x1]
   b1de1:	and    rdi,rax
   b1de4:	mov    r9,rsi
   b1de7:	sub    r9,0x1
   b1deb:	jb     b262c <<horizon_world::chunk::BlockSection>::set_indexed+0xa1c>
   b1df1:	mov    r13,r10
   b1df4:	mov    r8,QWORD PTR [rdx]
   b1df7:	movzx  ecx,WORD PTR [r8+rdi*2]
   b1dfc:	test   cx,cx
   b1dff:	je     b1e3b <<horizon_world::chunk::BlockSection>::set_indexed+0x22b>
   b1e01:	mov    r10,QWORD PTR [r14+0x8]
   b1e05:	mov    rax,QWORD PTR [r14+0x10]
   b1e09:	nop    DWORD PTR [rax+0x0]
   b1e10:	dec    ecx
   b1e12:	movzx  ecx,cx
   b1e15:	cmp    rax,rcx
   b1e18:	jbe    b2567 <<horizon_world::chunk::BlockSection>::set_indexed+0x957>
   b1e1e:	mov    ebx,DWORD PTR [rsp+0x80]
   b1e25:	cmp    DWORD PTR [r10+rcx*4],ebx
   b1e29:	je     b1e3b <<horizon_world::chunk::BlockSection>::set_indexed+0x22b>
   b1e2b:	inc    rdi
   b1e2e:	and    rdi,r9
   b1e31:	movzx  ecx,WORD PTR [r8+rdi*2]
   b1e36:	test   cx,cx
   b1e39:	jne    b1e10 <<horizon_world::chunk::BlockSection>::set_indexed+0x200>
   b1e3b:	cmp    rdi,rsi
   b1e3e:	jae    b265b <<horizon_world::chunk::BlockSection>::set_indexed+0xa4b>
   b1e44:	cmp    WORD PTR [r8+rdi*2],0x0
   b1e4a:	mov    r10,r13
   b1e4d:	je     b20ac <<horizon_world::chunk::BlockSection>::set_indexed+0x49c>
   b1e53:	lea    r10,[rdi+0x1]
   b1e57:	and    r10,r9
   b1e5a:	movzx  ebx,WORD PTR [r8+r10*2]
   b1e5f:	test   bx,bx
   b1e62:	mov    QWORD PTR [rsp+0x10],r11
   b1e67:	je     b2090 <<horizon_world::chunk::BlockSection>::set_indexed+0x480>
   b1e6d:	mov    r11,QWORD PTR [r14+0x8]
   b1e71:	mov    rax,QWORD PTR [r14+0x10]
   b1e75:	jmp    b1e9c <<horizon_world::chunk::BlockSection>::set_indexed+0x28c>
   b1e77:	nop    WORD PTR [rax+rax*1+0x0]
   b1e80:	mov    WORD PTR [r8+rdi*2],bx
   b1e85:	mov    rdi,r10
   b1e88:	inc    r10
   b1e8b:	and    r10,r9
   b1e8e:	movzx  ebx,WORD PTR [r8+r10*2]
   b1e93:	test   bx,bx
   b1e96:	je     b2090 <<horizon_world::chunk::BlockSection>::set_indexed+0x480>
   b1e9c:	lea    ecx,[rbx-0x1]
   b1e9f:	movzx  ecx,cx
   b1ea2:	cmp    rax,rcx
   b1ea5:	jbe    b2567 <<horizon_world::chunk::BlockSection>::set_indexed+0x957>
   b1eab:	mov    ecx,DWORD PTR [r11+rcx*4]
   b1eaf:	movabs r15,0xf1357aea2e62a9c5
   b1eb9:	imul   rcx,r15
   b1ebd:	rol    rcx,0x1a
   b1ec1:	and    rcx,r9
   b1ec4:	mov    r15,rdi
   b1ec7:	sub    r15,rcx
   b1eca:	and    r15,r9
   b1ecd:	mov    r12,r10
   b1ed0:	sub    r12,rcx
   b1ed3:	and    r12,r9
   b1ed6:	cmp    r15,r12
   b1ed9:	jae    b1e88 <<horizon_world::chunk::BlockSection>::set_indexed+0x278>
   b1edb:	cmp    rdi,rsi
   b1ede:	jb     b1e80 <<horizon_world::chunk::BlockSection>::set_indexed+0x270>
   b1ee0:	lea    rdx,[rip+0x66d61]        # 118c48 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0xf0>
   b1ee7:	call   QWORD PTR [rip+0x6dbb3]        # 11faa0 <_DYNAMIC+0x298>
   b1eed:	mov    rax,QWORD PTR [r14+0x40]
   b1ef1:	test   rax,rax
   b1ef4:	mov    QWORD PTR [rsp+0x10],r11
   b1ef9:	mov    QWORD PTR [rsp+0x28],r10
   b1efe:	je     b2485 <<horizon_world::chunk::BlockSection>::set_indexed+0x875>
   b1f04:	lea    rcx,[rax-0x1]
   b1f08:	mov    QWORD PTR [r14+0x40],rcx
   b1f0c:	mov    rsi,QWORD PTR [r14+0x10]
   b1f10:	mov    rcx,QWORD PTR [r14+0x38]
   b1f14:	mov    r15d,DWORD PTR [rcx+rax*4-0x4]
   b1f19:	mov    rdx,QWORD PTR [r14+0x90]
   b1f20:	test   rdx,rdx
   b1f23:	je     b21c5 <<horizon_world::chunk::BlockSection>::set_indexed+0x5b5>
   b1f29:	cmp    rsi,r15
   b1f2c:	jbe    b268a <<horizon_world::chunk::BlockSection>::set_indexed+0xa7a>
   b1f32:	mov    r9,QWORD PTR [r14+0x8]
   b1f36:	mov    ebx,DWORD PTR [r9+r15*4]
   b1f3a:	mov    rax,QWORD PTR [rdx+0x8]
   b1f3e:	mov    rdi,rbx
   b1f41:	movabs rcx,0xf1357aea2e62a9c5
   b1f4b:	imul   rdi,rcx
   b1f4f:	rol    rdi,0x1a
   b1f53:	lea    rcx,[rax-0x1]
   b1f57:	and    rdi,rcx
   b1f5a:	mov    r11,rax
   b1f5d:	sub    r11,0x1
   b1f61:	jb     b262c <<horizon_world::chunk::BlockSection>::set_indexed+0xa1c>
   b1f67:	mov    r10,QWORD PTR [rdx]
   b1f6a:	movzx  ebp,WORD PTR [r10+rdi*2]
   b1f6f:	mov    rcx,rdi
   b1f72:	test   bp,bp
   b1f75:	je     b1fa7 <<horizon_world::chunk::BlockSection>::set_indexed+0x397>
   b1f77:	mov    r8d,ebp
   b1f7a:	mov    rcx,rdi
   b1f7d:	nop    DWORD PTR [rax]
   b1f80:	dec    r8d
   b1f83:	movzx  r8d,r8w
   b1f87:	cmp    rsi,r8
   b1f8a:	jbe    b259a <<horizon_world::chunk::BlockSection>::set_indexed+0x98a>
   b1f90:	cmp    DWORD PTR [r9+r8*4],ebx
   b1f94:	je     b1fa7 <<horizon_world::chunk::BlockSection>::set_indexed+0x397>
   b1f96:	inc    rcx
   b1f99:	and    rcx,r11
   b1f9c:	movzx  r8d,WORD PTR [r10+rcx*2]
   b1fa1:	test   r8w,r8w
   b1fa5:	jne    b1f80 <<horizon_world::chunk::BlockSection>::set_indexed+0x370>
   b1fa7:	cmp    rcx,rax
   b1faa:	jae    b269a <<horizon_world::chunk::BlockSection>::set_indexed+0xa8a>
   b1fb0:	movzx  ecx,WORD PTR [r10+rcx*2]
   b1fb5:	add    cx,0xffff
   b1fb9:	jae    b21bd <<horizon_world::chunk::BlockSection>::set_indexed+0x5ad>
   b1fbf:	movzx  ecx,cx
   b1fc2:	cmp    r15d,ecx
   b1fc5:	jne    b21bd <<horizon_world::chunk::BlockSection>::set_indexed+0x5ad>
   b1fcb:	nop    DWORD PTR [rax+rax*1+0x0]
   b1fd0:	test   bp,bp
   b1fd3:	je     b1ff9 <<horizon_world::chunk::BlockSection>::set_indexed+0x3e9>
   b1fd5:	dec    ebp
   b1fd7:	movzx  ecx,bp
   b1fda:	cmp    rsi,rcx
   b1fdd:	jbe    b257a <<horizon_world::chunk::BlockSection>::set_indexed+0x96a>
   b1fe3:	cmp    DWORD PTR [r9+rcx*4],ebx
   b1fe7:	je     b1ff9 <<horizon_world::chunk::BlockSection>::set_indexed+0x3e9>
   b1fe9:	inc    rdi
   b1fec:	and    rdi,r11
   b1fef:	movzx  ebp,WORD PTR [r10+rdi*2]
   b1ff4:	test   bp,bp
   b1ff7:	jne    b1fd5 <<horizon_world::chunk::BlockSection>::set_indexed+0x3c5>
   b1ff9:	cmp    rdi,rax
   b1ffc:	jae    b26d3 <<horizon_world::chunk::BlockSection>::set_indexed+0xac3>
   b2002:	cmp    WORD PTR [r10+rdi*2],0x0
   b2008:	je     b21bd <<horizon_world::chunk::BlockSection>::set_indexed+0x5ad>
   b200e:	lea    r8,[rdi+0x1]
   b2012:	jmp    b202b <<horizon_world::chunk::BlockSection>::set_indexed+0x41b>
   b2014:	data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   b2020:	mov    WORD PTR [r10+rdi*2],bx
   b2025:	mov    rdi,r8
   b2028:	inc    r8
   b202b:	and    r8,r11
   b202e:	movzx  ebx,WORD PTR [r10+r8*2]
   b2033:	test   bx,bx
   b2036:	je     b21a5 <<horizon_world::chunk::BlockSection>::set_indexed+0x595>
   b203c:	lea    ecx,[rbx-0x1]
   b203f:	movzx  ecx,cx
   b2042:	cmp    rsi,rcx
   b2045:	jbe    b257a <<horizon_world::chunk::BlockSection>::set_indexed+0x96a>
   b204b:	mov    ecx,DWORD PTR [r9+rcx*4]
   b204f:	movabs r12,0xf1357aea2e62a9c5
   b2059:	imul   rcx,r12
   b205d:	rol    rcx,0x1a
   b2061:	and    rcx,r11
   b2064:	mov    r12,rdi
   b2067:	sub    r12,rcx
   b206a:	and    r12,r11
   b206d:	mov    r13,r8
   b2070:	sub    r13,rcx
   b2073:	and    r13,r11
   b2076:	cmp    r12,r13
   b2079:	jae    b2028 <<horizon_world::chunk::BlockSection>::set_indexed+0x418>
   b207b:	cmp    rdi,rax
   b207e:	jb     b2020 <<horizon_world::chunk::BlockSection>::set_indexed+0x410>
   b2080:	lea    rdx,[rip+0x66bc1]        # 118c48 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0xf0>
   b2087:	mov    rsi,rax
   b208a:	call   QWORD PTR [rip+0x6da10]        # 11faa0 <_DYNAMIC+0x298>
   b2090:	cmp    rdi,rsi
   b2093:	mov    r11,QWORD PTR [rsp+0x10]
   b2098:	jae    b26ad <<horizon_world::chunk::BlockSection>::set_indexed+0xa9d>
   b209e:	mov    WORD PTR [r8+rdi*2],0x0
   b20a5:	dec    QWORD PTR [rdx+0x10]
   b20a9:	mov    r10,r13
   b20ac:	mov    rsi,QWORD PTR [r14+0x10]
   b20b0:	cmp    rsi,r10
   b20b3:	jbe    b263b <<horizon_world::chunk::BlockSection>::set_indexed+0xa2b>
   b20b9:	mov    rax,QWORD PTR [r14+0x8]
   b20bd:	mov    r8d,DWORD PTR [rsp+0x88]
   b20c5:	mov    DWORD PTR [rax+r10*4],r8d
   b20c9:	mov    rbx,QWORD PTR [r14+0x90]
   b20d0:	test   rbx,rbx
   b20d3:	je     b2190 <<horizon_world::chunk::BlockSection>::set_indexed+0x580>
   b20d9:	cmp    ebp,0xffff
   b20df:	jae    b252e <<horizon_world::chunk::BlockSection>::set_indexed+0x91e>
   b20e5:	mov    rsi,QWORD PTR [rbx+0x8]
   b20e9:	lea    r15,[rsi-0x1]
   b20ed:	and    r15,QWORD PTR [rsp+0x20]
   b20f2:	mov    rcx,rsi
   b20f5:	sub    rcx,0x1
   b20f9:	jb     b2668 <<horizon_world::chunk::BlockSection>::set_indexed+0xa58>
   b20ff:	mov    r12,QWORD PTR [rbx]
   b2102:	movzx  edi,WORD PTR [r12+r15*2]
   b2107:	test   di,di
   b210a:	je     b2144 <<horizon_world::chunk::BlockSection>::set_indexed+0x534>
   b210c:	mov    rdx,QWORD PTR [r14+0x8]
   b2110:	mov    rax,QWORD PTR [r14+0x10]
   b2114:	data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   b2120:	dec    edi
   b2122:	movzx  edi,di
   b2125:	cmp    rax,rdi
   b2128:	jbe    b258a <<horizon_world::chunk::BlockSection>::set_indexed+0x97a>
   b212e:	cmp    DWORD PTR [rdx+rdi*4],r8d
   b2132:	je     b2144 <<horizon_world::chunk::BlockSection>::set_indexed+0x534>
   b2134:	inc    r15
   b2137:	and    r15,rcx
   b213a:	movzx  edi,WORD PTR [r12+r15*2]
   b213f:	test   di,di
   b2142:	jne    b2120 <<horizon_world::chunk::BlockSection>::set_indexed+0x510>
   b2144:	cmp    r15,rsi
   b2147:	jae    b267a <<horizon_world::chunk::BlockSection>::set_indexed+0xa6a>
   b214d:	cmp    WORD PTR [r12+r15*2],0x0
   b2153:	jne    b2190 <<horizon_world::chunk::BlockSection>::set_indexed+0x580>
   b2155:	mov    rbp,r11
   b2158:	mov    r13,QWORD PTR [rbx+0x10]
   b215c:	mov    rdi,rbx
   b215f:	call   QWORD PTR [rip+0x6de93]        # 11fff8 <_DYNAMIC+0x7f0>
   b2165:	cmp    r13,rax
   b2168:	jae    b26ba <<horizon_world::chunk::BlockSection>::set_indexed+0xaaa>
   b216e:	mov    rcx,QWORD PTR [rsp+0x8]
   b2173:	lea    eax,[rcx+0x1]
   b2176:	mov    WORD PTR [r12+r15*2],ax
   b217b:	inc    r13
   b217e:	mov    QWORD PTR [rbx+0x10],r13
   b2182:	mov    r11,rbp
   b2185:	mov    rbp,rcx
   b2188:	mov    r8d,DWORD PTR [rsp+0x88]
   b2190:	inc    ebp
   b2192:	mov    DWORD PTR [r14+0x88],r8d
   b2199:	mov    DWORD PTR [r14+0x8c],ebp
   b21a0:	jmp    b233e <<horizon_world::chunk::BlockSection>::set_indexed+0x72e>
   b21a5:	cmp    rdi,rax
   b21a8:	jae    b2705 <<horizon_world::chunk::BlockSection>::set_indexed+0xaf5>
   b21ae:	mov    WORD PTR [r10+rdi*2],0x0
   b21b5:	dec    QWORD PTR [rdx+0x10]
   b21b9:	mov    rsi,QWORD PTR [r14+0x10]
   b21bd:	mov    r9d,DWORD PTR [rsp+0x88]
   b21c5:	cmp    rsi,r15
   b21c8:	jbe    b264b <<horizon_world::chunk::BlockSection>::set_indexed+0xa3b>
   b21ce:	mov    rax,QWORD PTR [r14+0x8]
   b21d2:	mov    DWORD PTR [rax+r15*4],r9d
   b21d6:	lea    ebp,[r15+0x1]
   b21da:	mov    DWORD PTR [r14+0x88],r9d
   b21e1:	mov    DWORD PTR [r14+0x8c],ebp
   b21e8:	mov    rdi,QWORD PTR [r14+0x90]
   b21ef:	test   rdi,rdi
   b21f2:	je     b2270 <<horizon_world::chunk::BlockSection>::set_indexed+0x660>
   b21f4:	mov    r12,QWORD PTR [r14+0x10]
   b21f8:	call   QWORD PTR [rip+0x6ddfa]        # 11fff8 <_DYNAMIC+0x7f0>
   b21fe:	mov    rbx,QWORD PTR [r14+0x90]
   b2205:	cmp    r12,rax
   b2208:	jbe    b235d <<horizon_world::chunk::BlockSection>::set_indexed+0x74d>
   b220e:	test   rbx,rbx
   b2211:	mov    r11,QWORD PTR [rsp+0x10]
   b2216:	mov    r13,QWORD PTR [rsp+0x8]
   b221b:	mov    r10,QWORD PTR [rsp+0x28]
   b2220:	je     b225b <<horizon_world::chunk::BlockSection>::set_indexed+0x64b>
   b2222:	mov    rbp,r10
   b2225:	mov    r12,r11
   b2228:	mov    rsi,QWORD PTR [rbx+0x8]
   b222c:	test   rsi,rsi
   b222f:	je     b2242 <<horizon_world::chunk::BlockSection>::set_indexed+0x632>
   b2231:	mov    rdi,QWORD PTR [rbx]
   b2234:	add    rsi,rsi
   b2237:	mov    edx,0x2
   b223c:	call   QWORD PTR [rip+0x6d7f6]        # 11fa38 <_DYNAMIC+0x230>
   b2242:	mov    esi,0x18
   b2247:	mov    edx,0x8
   b224c:	mov    rdi,rbx
   b224f:	call   QWORD PTR [rip+0x6d7e3]        # 11fa38 <_DYNAMIC+0x230>
   b2255:	mov    r11,r12
   b2258:	mov    r10,rbp
   b225b:	mov    QWORD PTR [r14+0x90],0x0
   b2266:	mov    r9d,DWORD PTR [rsp+0x88]
   b226e:	jmp    b227f <<horizon_world::chunk::BlockSection>::set_indexed+0x66f>
   b2270:	mov    r11,QWORD PTR [rsp+0x10]
   b2275:	mov    r13,QWORD PTR [rsp+0x8]
   b227a:	mov    r10,QWORD PTR [rsp+0x28]
   b227f:	mov    r8,QWORD PTR [rsp+0x18]
   b2284:	mov    ebx,DWORD PTR [rsp+0x4]
   b2288:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   b228d:	je     b24e6 <<horizon_world::chunk::BlockSection>::set_indexed+0x8d6>
   b2293:	mov    rsi,QWORD PTR [r14+0x58]
   b2297:	cmp    r8,rsi
   b229a:	jae    b25aa <<horizon_world::chunk::BlockSection>::set_indexed+0x99a>
   b22a0:	mov    rax,QWORD PTR [r14+0x50]
   b22a4:	mov    rdx,QWORD PTR [r14+0x70]
   b22a8:	mov    ecx,ebx
   b22aa:	shl    rdx,cl
   b22ad:	not    rdx
   b22b0:	and    rdx,QWORD PTR [rax+r8*8]
   b22b4:	mov    edi,r15d
   b22b7:	mov    rsi,rdi
   b22ba:	shl    rsi,cl
   b22bd:	or     rsi,rdx
   b22c0:	mov    QWORD PTR [rax+r8*8],rsi
   b22c4:	mov    rsi,QWORD PTR [r14+0x28]
   b22c8:	cmp    rsi,r10
   b22cb:	jbe    b25ba <<horizon_world::chunk::BlockSection>::set_indexed+0x9aa>
   b22d1:	mov    rcx,QWORD PTR [r14+0x20]
   b22d5:	movzx  eax,WORD PTR [rcx+r10*2]
   b22da:	dec    eax
   b22dc:	mov    WORD PTR [rcx+r10*2],ax
   b22e1:	mov    rsi,QWORD PTR [r14+0x28]
   b22e5:	cmp    rsi,rdi
   b22e8:	jbe    b25ca <<horizon_world::chunk::BlockSection>::set_indexed+0x9ba>
   b22ee:	mov    rcx,QWORD PTR [r14+0x20]
   b22f2:	movzx  ebx,WORD PTR [rcx+rdi*2]
   b22f6:	inc    ebx
   b22f8:	mov    WORD PTR [rcx+rdi*2],bx
   b22fc:	test   ax,ax
   b22ff:	jne    b2330 <<horizon_world::chunk::BlockSection>::set_indexed+0x720>
   b2301:	mov    r15,QWORD PTR [r14+0x40]
   b2305:	cmp    r15,QWORD PTR [r14+0x30]
   b2309:	jne    b2321 <<horizon_world::chunk::BlockSection>::set_indexed+0x711>
   b230b:	lea    rdi,[r14+0x30]
   b230f:	mov    r12,r11
   b2312:	mov    ebp,r9d
   b2315:	call   QWORD PTR [rip+0x6dc25]        # 11ff40 <_DYNAMIC+0x738>
   b231b:	mov    r9d,ebp
   b231e:	mov    r11,r12
   b2321:	mov    rax,QWORD PTR [r14+0x38]
   b2325:	mov    DWORD PTR [rax+r15*4],r13d
   b2329:	inc    r15
   b232c:	mov    QWORD PTR [r14+0x40],r15
   b2330:	movzx  eax,bx
   b2333:	cmp    eax,0x1000
   b2338:	je     b24f3 <<horizon_world::chunk::BlockSection>::set_indexed+0x8e3>
   b233e:	mov    eax,DWORD PTR [rsp+0x80]
   b2345:	mov    DWORD PTR [r11+0x4],eax
   b2349:	xor    eax,eax
   b234b:	mov    DWORD PTR [r11],eax
   b234e:	add    rsp,0x48
   b2352:	pop    rbx
   b2353:	pop    r12
   b2355:	pop    r13
   b2357:	pop    r14
   b2359:	pop    r15
   b235b:	pop    rbp
   b235c:	ret
   b235d:	test   rbx,rbx
   b2360:	mov    r11,QWORD PTR [rsp+0x10]
   b2365:	mov    r10,QWORD PTR [rsp+0x28]
   b236a:	je     b2478 <<horizon_world::chunk::BlockSection>::set_indexed+0x868>
   b2370:	cmp    r15d,0xffff
   b2377:	mov    r9d,DWORD PTR [rsp+0x88]
   b237f:	jae    b252e <<horizon_world::chunk::BlockSection>::set_indexed+0x91e>
   b2385:	mov    rsi,QWORD PTR [rbx+0x8]
   b2389:	lea    r12,[rsi-0x1]
   b238d:	and    r12,QWORD PTR [rsp+0x20]
   b2392:	mov    rcx,rsi
   b2395:	sub    rcx,0x1
   b2399:	jb     b26e3 <<horizon_world::chunk::BlockSection>::set_indexed+0xad3>
   b239f:	mov    r13,QWORD PTR [rbx]
   b23a2:	movzx  edi,WORD PTR [r13+r12*2+0x0]
   b23a8:	test   di,di
   b23ab:	je     b23e5 <<horizon_world::chunk::BlockSection>::set_indexed+0x7d5>
   b23ad:	mov    rdx,QWORD PTR [r14+0x8]
   b23b1:	mov    rax,QWORD PTR [r14+0x10]
   b23b5:	data16 cs nop WORD PTR [rax+rax*1+0x0]
   b23c0:	dec    edi
   b23c2:	movzx  edi,di
   b23c5:	cmp    rax,rdi
   b23c8:	jbe    b2609 <<horizon_world::chunk::BlockSection>::set_indexed+0x9f9>
   b23ce:	cmp    DWORD PTR [rdx+rdi*4],r9d
   b23d2:	je     b23e5 <<horizon_world::chunk::BlockSection>::set_indexed+0x7d5>
   b23d4:	inc    r12
   b23d7:	and    r12,rcx
   b23da:	movzx  edi,WORD PTR [r13+r12*2+0x0]
   b23e0:	test   di,di
   b23e3:	jne    b23c0 <<horizon_world::chunk::BlockSection>::set_indexed+0x7b0>
   b23e5:	cmp    r12,rsi
   b23e8:	jae    b26f5 <<horizon_world::chunk::BlockSection>::set_indexed+0xae5>
   b23ee:	cmp    WORD PTR [r13+r12*2+0x0],0x0
   b23f5:	jne    b1d50 <<horizon_world::chunk::BlockSection>::set_indexed+0x140>
   b23fb:	mov    rax,QWORD PTR [rbx+0x10]
   b23ff:	mov    QWORD PTR [rsp+0x20],rax
   b2404:	mov    rdi,rbx
   b2407:	call   QWORD PTR [rip+0x6dbeb]        # 11fff8 <_DYNAMIC+0x7f0>
   b240d:	mov    rcx,QWORD PTR [rsp+0x20]
   b2412:	cmp    rcx,rax
   b2415:	jae    b26ba <<horizon_world::chunk::BlockSection>::set_indexed+0xaaa>
   b241b:	mov    rax,rcx
   b241e:	mov    WORD PTR [r13+r12*2+0x0],bp
   b2424:	inc    rax
   b2427:	mov    QWORD PTR [rbx+0x10],rax
   b242b:	mov    r11,QWORD PTR [rsp+0x10]
   b2430:	mov    r9d,DWORD PTR [rsp+0x88]
   b2438:	jmp    b2275 <<horizon_world::chunk::BlockSection>::set_indexed+0x665>
   b243d:	mov    rdi,rbp
   b2440:	mov    rsi,rbx
   b2443:	mov    rdx,r12
   b2446:	mov    QWORD PTR [rsp+0x20],rcx
   b244b:	mov    r15,r11
   b244e:	mov    r13,r10
   b2451:	call   b67a0 <horizon_world::chunk::build_palette_index>
   b2456:	mov    r10,r13
   b2459:	mov    r9d,DWORD PTR [rsp+0x88]
   b2461:	mov    r11,r15
   b2464:	mov    rcx,QWORD PTR [rsp+0x20]
   b2469:	mov    rdi,rax
   b246c:	mov    QWORD PTR [r14+0x90],rax
   b2473:	jmp    b1ca7 <<horizon_world::chunk::BlockSection>::set_indexed+0x97>
   b2478:	mov    r9d,DWORD PTR [rsp+0x88]
   b2480:	jmp    b1d50 <<horizon_world::chunk::BlockSection>::set_indexed+0x140>
   b2485:	lea    rdi,[rsp+0x38]
   b248a:	mov    rsi,r14
   b248d:	mov    ebx,r9d
   b2490:	mov    edx,r9d
   b2493:	call   b2720 <<horizon_world::chunk::BlockSection>::append_state>
   b2498:	cmp    BYTE PTR [rsp+0x38],0x0
   b249d:	je     b24b7 <<horizon_world::chunk::BlockSection>::set_indexed+0x8a7>
   b249f:	mov    rax,QWORD PTR [rsp+0x40]
   b24a4:	mov    r11,QWORD PTR [rsp+0x10]
   b24a9:	mov    QWORD PTR [r11+0x8],rax
   b24ad:	mov    eax,0x1
   b24b2:	jmp    b234b <<horizon_world::chunk::BlockSection>::set_indexed+0x73b>
   b24b7:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   b24bc:	je     b255a <<horizon_world::chunk::BlockSection>::set_indexed+0x94a>
   b24c2:	mov    r15d,DWORD PTR [rsp+0x3c]
   b24c7:	lea    rdi,[r14+0x48]
   b24cb:	mov    rsi,QWORD PTR [rsp+0x30]
   b24d0:	call   b1800 <<horizon_core::storage::PackedStorage>::slot_of>
   b24d5:	mov    QWORD PTR [rsp+0x18],rax
   b24da:	mov    DWORD PTR [rsp+0x4],edx
   b24de:	mov    r9d,ebx
   b24e1:	jmp    b21d6 <<horizon_world::chunk::BlockSection>::set_indexed+0x5c6>
   b24e6:	lea    rdi,[rip+0x66a6b]        # 118f58 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x110>
   b24ed:	call   QWORD PTR [rip+0x6d605]        # 11faf8 <_DYNAMIC+0x2f0>
   b24f3:	mov    rdi,r14
   b24f6:	mov    esi,r9d
   b24f9:	mov    rbx,r11
   b24fc:	call   b3ba0 <<horizon_world::chunk::BlockSection>::collapse>
   b2501:	mov    r11,rbx
   b2504:	jmp    b233e <<horizon_world::chunk::BlockSection>::set_indexed+0x72e>
   b2509:	lea    rdi,[rip+0xfffffffffffb8284]        # 6a794 <anon.4281791d274b0db3590e93bca06d0650.421.llvm.6047069545291018806>
   b2510:	mov    esi,0x19
   b2515:	mov    rbx,r11
   b2518:	call   aaab0 <horizon_world::compression::invalid::<&str>>
   b251d:	mov    r11,rbx
   b2520:	mov    QWORD PTR [rbx+0x8],rax
   b2524:	mov    eax,0x1
   b2529:	jmp    b234b <<horizon_world::chunk::BlockSection>::set_indexed+0x73b>
   b252e:	lea    rdi,[rip+0xfffffffffffb810f]        # 6a644 <anon.168136369d37efc87b110eef494b157f.349.llvm.6543910341074406923+0x198>
   b2535:	lea    rdx,[rip+0x66694]        # 118bd0 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x78>
   b253c:	mov    esi,0x2c
   b2541:	call   QWORD PTR [rip+0x6d5a9]        # 11faf0 <_DYNAMIC+0x2e8>
   b2547:	lea    rdx,[rip+0x6687a]        # 118dc8 <anon.4281791d274b0db3590e93bca06d0650.72.llvm.6047069545291018806+0x30>
   b254e:	mov    rdi,r15
   b2551:	mov    rsi,rbx
   b2554:	call   QWORD PTR [rip+0x6d546]        # 11faa0 <_DYNAMIC+0x298>
   b255a:	lea    rdi,[rip+0x66747]        # 118ca8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x150>
   b2561:	call   QWORD PTR [rip+0x6d591]        # 11faf8 <_DYNAMIC+0x2f0>
   b2567:	lea    rdx,[rip+0x667b2]        # 118d20 <anon.4281791d274b0db3590e93bca06d0650.44.llvm.6047069545291018806+0x48>
   b256e:	mov    rdi,rcx
   b2571:	mov    rsi,rax
   b2574:	call   QWORD PTR [rip+0x6d526]        # 11faa0 <_DYNAMIC+0x298>
   b257a:	lea    rdx,[rip+0x667cf]        # 118d50 <anon.4281791d274b0db3590e93bca06d0650.44.llvm.6047069545291018806+0x78>
   b2581:	mov    rdi,rcx
   b2584:	call   QWORD PTR [rip+0x6d516]        # 11faa0 <_DYNAMIC+0x298>
   b258a:	lea    rdx,[rip+0x667ef]        # 118d80 <anon.4281791d274b0db3590e93bca06d0650.44.llvm.6047069545291018806+0xa8>
   b2591:	mov    rsi,rax
   b2594:	call   QWORD PTR [rip+0x6d506]        # 11faa0 <_DYNAMIC+0x298>
   b259a:	lea    rdx,[rip+0x66797]        # 118d38 <anon.4281791d274b0db3590e93bca06d0650.44.llvm.6047069545291018806+0x60>
   b25a1:	mov    rdi,r8
   b25a4:	call   QWORD PTR [rip+0x6d4f6]        # 11faa0 <_DYNAMIC+0x298>
   b25aa:	lea    rdx,[rip+0x66947]        # 118ef8 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0xb0>
   b25b1:	mov    rdi,r8
   b25b4:	call   QWORD PTR [rip+0x6d4e6]        # 11faa0 <_DYNAMIC+0x298>
   b25ba:	lea    rdx,[rip+0x669af]        # 118f70 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x128>
   b25c1:	mov    rdi,r10
   b25c4:	call   QWORD PTR [rip+0x6d4d6]        # 11faa0 <_DYNAMIC+0x298>
   b25ca:	lea    rdx,[rip+0x669b7]        # 118f88 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x140>
   b25d1:	call   QWORD PTR [rip+0x6d4c9]        # 11faa0 <_DYNAMIC+0x298>
   b25d7:	lea    rdx,[rip+0x665da]        # 118bb8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x60>
   b25de:	mov    rdi,rax
   b25e1:	xor    esi,esi
   b25e3:	call   QWORD PTR [rip+0x6d4b7]        # 11faa0 <_DYNAMIC+0x298>
   b25e9:	lea    rdx,[rip+0x665b0]        # 118ba0 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x48>
   b25f0:	mov    rdi,rax
   b25f3:	call   QWORD PTR [rip+0x6d4a7]        # 11faa0 <_DYNAMIC+0x298>
   b25f9:	lea    rdx,[rip+0x66660]        # 118c60 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x108>
   b2600:	mov    rdi,r10
   b2603:	call   QWORD PTR [rip+0x6d497]        # 11faa0 <_DYNAMIC+0x298>
   b2609:	lea    rdx,[rip+0x66758]        # 118d68 <anon.4281791d274b0db3590e93bca06d0650.44.llvm.6047069545291018806+0x90>
   b2610:	mov    rsi,rax
   b2613:	call   QWORD PTR [rip+0x6d487]        # 11faa0 <_DYNAMIC+0x298>
   b2619:	mov    rsi,rcx
   b261c:	lea    rdx,[rip+0x666cd]        # 118cf0 <anon.4281791d274b0db3590e93bca06d0650.44.llvm.6047069545291018806+0x18>
   b2623:	mov    rdi,r15
   b2626:	call   QWORD PTR [rip+0x6d474]        # 11faa0 <_DYNAMIC+0x298>
   b262c:	lea    rdx,[rip+0x66585]        # 118bb8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x60>
   b2633:	xor    esi,esi
   b2635:	call   QWORD PTR [rip+0x6d465]        # 11faa0 <_DYNAMIC+0x298>
   b263b:	lea    rdx,[rip+0x66636]        # 118c78 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x120>
   b2642:	mov    rdi,r10
   b2645:	call   QWORD PTR [rip+0x6d455]        # 11faa0 <_DYNAMIC+0x298>
   b264b:	lea    rdx,[rip+0x6663e]        # 118c90 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x138>
   b2652:	mov    rdi,r15
   b2655:	call   QWORD PTR [rip+0x6d445]        # 11faa0 <_DYNAMIC+0x298>
   b265b:	lea    rdx,[rip+0x665b6]        # 118c18 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0xc0>
   b2662:	call   QWORD PTR [rip+0x6d438]        # 11faa0 <_DYNAMIC+0x298>
   b2668:	lea    rdx,[rip+0x66549]        # 118bb8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x60>
   b266f:	mov    rdi,r15
   b2672:	xor    esi,esi
   b2674:	call   QWORD PTR [rip+0x6d426]        # 11faa0 <_DYNAMIC+0x298>
   b267a:	lea    rdx,[rip+0x66567]        # 118be8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x90>
   b2681:	mov    rdi,r15
   b2684:	call   QWORD PTR [rip+0x6d416]        # 11faa0 <_DYNAMIC+0x298>
   b268a:	lea    rdx,[rip+0x6662f]        # 118cc0 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x168>
   b2691:	mov    rdi,r15
   b2694:	call   QWORD PTR [rip+0x6d406]        # 11faa0 <_DYNAMIC+0x298>
   b269a:	lea    rdx,[rip+0x664ff]        # 118ba0 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x48>
   b26a1:	mov    rdi,rcx
   b26a4:	mov    rsi,rax
   b26a7:	call   QWORD PTR [rip+0x6d3f3]        # 11faa0 <_DYNAMIC+0x298>
   b26ad:	lea    rdx,[rip+0x6657c]        # 118c30 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0xd8>
   b26b4:	call   QWORD PTR [rip+0x6d3e6]        # 11faa0 <_DYNAMIC+0x298>
   b26ba:	lea    rdi,[rip+0xfffffffffffb7faf]        # 6a670 <anon.168136369d37efc87b110eef494b157f.349.llvm.6543910341074406923+0x1c4>
   b26c1:	lea    rdx,[rip+0x66538]        # 118c00 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0xa8>
   b26c8:	mov    esi,0x3f
   b26cd:	call   QWORD PTR [rip+0x6d3ad]        # 11fa80 <_DYNAMIC+0x278>
   b26d3:	lea    rdx,[rip+0x6653e]        # 118c18 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0xc0>
   b26da:	mov    rsi,rax
   b26dd:	call   QWORD PTR [rip+0x6d3bd]        # 11faa0 <_DYNAMIC+0x298>
   b26e3:	lea    rdx,[rip+0x664ce]        # 118bb8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x60>
   b26ea:	mov    rdi,r12
   b26ed:	xor    esi,esi
   b26ef:	call   QWORD PTR [rip+0x6d3ab]        # 11faa0 <_DYNAMIC+0x298>
   b26f5:	lea    rdx,[rip+0x664ec]        # 118be8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x90>
   b26fc:	mov    rdi,r12
   b26ff:	call   QWORD PTR [rip+0x6d39b]        # 11faa0 <_DYNAMIC+0x298>
   b2705:	lea    rdx,[rip+0x66524]        # 118c30 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0xd8>
   b270c:	mov    rsi,rax
   b270f:	call   QWORD PTR [rip+0x6d38b]        # 11faa0 <_DYNAMIC+0x298>
