
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b3d00 <<horizon_world::chunk::BlockSection>::fill_run>:
   b3d00:	push   rbp
   b3d01:	push   r15
   b3d03:	push   r14
   b3d05:	push   r13
   b3d07:	push   r12
   b3d09:	push   rbx
   b3d0a:	sub    rsp,0xa8
   b3d11:	mov    rbx,rdi
   b3d14:	cmp    edx,0xf
   b3d17:	ja     b3d32 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b3d19:	test   ecx,ecx
   b3d1b:	js     b3d32 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b3d1d:	cmp    r8d,0xf
   b3d21:	ja     b3d32 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b3d23:	test   r9d,r9d
   b3d26:	jle    b3d32 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b3d28:	lea    r14d,[r9+rcx*1]
   b3d2c:	cmp    r14d,0x10
   b3d30:	jle    b3dab <<horizon_world::chunk::BlockSection>::fill_run+0xab>
   b3d32:	call   QWORD PTR [rip+0x6bd18]        # 11fa50 <_DYNAMIC+0x248>
   b3d38:	mov    edi,0x1f
   b3d3d:	mov    esi,0x1
   b3d42:	call   QWORD PTR [rip+0x6bd10]        # 11fa58 <_DYNAMIC+0x250>
   b3d48:	test   rax,rax
   b3d4b:	je     b4272 <<horizon_world::chunk::BlockSection>::fill_run+0x572>
   b3d51:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffb6a7e]        # 6a7d6 <anon.4281791d274b0db3590e93bca06d0650.421.llvm.6047069545291018806+0x42>
   b3d58:	movups XMMWORD PTR [rax+0xf],xmm0
   b3d5c:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffb6a64]        # 6a7c7 <anon.4281791d274b0db3590e93bca06d0650.421.llvm.6047069545291018806+0x33>
   b3d63:	movups XMMWORD PTR [rax],xmm0
   b3d66:	mov    QWORD PTR [rsp+0x50],0x1f
   b3d6f:	mov    QWORD PTR [rsp+0x58],rax
   b3d74:	mov    QWORD PTR [rsp+0x60],0x1f
   b3d7d:	lea    rsi,[rsp+0x50]
   b3d82:	mov    edi,0x15
   b3d87:	call   QWORD PTR [rip+0x6c023]        # 11fdb0 <_DYNAMIC+0x5a8>
   b3d8d:	mov    QWORD PTR [rbx+0x8],rax
   b3d91:	mov    WORD PTR [rbx],0x1
   b3d96:	mov    rax,rbx
   b3d99:	add    rsp,0xa8
   b3da0:	pop    rbx
   b3da1:	pop    r12
   b3da3:	pop    r13
   b3da5:	pop    r14
   b3da7:	pop    r15
   b3da9:	pop    rbp
   b3daa:	ret
   b3dab:	mov    QWORD PTR [rsp+0x20],rcx
   b3db0:	mov    r15,r9
   b3db3:	mov    ecx,DWORD PTR [rsp+0xe0]
   b3dba:	dec    r14d
   b3dbd:	movsxd r13,r14d
   b3dc0:	shl    r13,0x8
   b3dc4:	shl    r8d,0x4
   b3dc8:	mov    QWORD PTR [rsp+0x28],r8
   b3dcd:	lea    r12,[r8+r13*1]
   b3dd1:	mov    ebp,edx
   b3dd3:	or     r12,rbp
   b3dd6:	lea    rdi,[rsp+0x50]
   b3ddb:	mov    QWORD PTR [rsp+0x18],rsi
   b3de0:	mov    rdx,r12
   b3de3:	call   QWORD PTR [rip+0x6bdf7]        # 11fbe0 <_DYNAMIC+0x3d8>
   b3de9:	cmp    DWORD PTR [rsp+0x50],0x1
   b3dee:	jne    b3df7 <<horizon_world::chunk::BlockSection>::fill_run+0xf7>
   b3df0:	mov    rax,QWORD PTR [rsp+0x58]
   b3df5:	jmp    b3d8d <<horizon_world::chunk::BlockSection>::fill_run+0x8d>
   b3df7:	mov    QWORD PTR [rsp+0x38],rbp
   b3dfc:	mov    eax,DWORD PTR [rsp+0xe8]
   b3e03:	xor    ebp,ebp
   b3e05:	cmp    DWORD PTR [rsp+0x54],eax
   b3e09:	sete   bpl
   b3e0d:	mov    rax,r15
   b3e10:	cmp    eax,0x1
   b3e13:	je     b423d <<horizon_world::chunk::BlockSection>::fill_run+0x53d>
   b3e19:	mov    rax,QWORD PTR [rsp+0x18]
   b3e1e:	cmp    QWORD PTR [rax+0x48],0xffffffffffffffff
   b3e23:	je     b423d <<horizon_world::chunk::BlockSection>::fill_run+0x53d>
   b3e29:	mov    esi,DWORD PTR [rax+0x8c]
   b3e2f:	add    esi,0xffffffff
   b3e32:	setb   cl
   b3e35:	mov    edx,DWORD PTR [rsp+0xe0]
   b3e3c:	cmp    DWORD PTR [rax+0x88],edx
   b3e42:	lea    rdx,[rax+0x48]
   b3e46:	sete   al
   b3e49:	and    al,cl
   b3e4b:	movzx  edi,al
   b3e4e:	mov    QWORD PTR [rsp+0x30],rdx
   b3e53:	mov    rcx,r12
   b3e56:	call   aee70 <<core::option::Option<u32>>::unwrap_or_else::<<horizon_world::chunk::BlockSection>::fill_run::{closure#1}>>
   b3e5b:	mov    r11,QWORD PTR [rsp+0x18]
   b3e60:	mov    ecx,eax
   b3e62:	mov    rsi,QWORD PTR [r11+0x68]
   b3e66:	test   rsi,rsi
   b3e69:	je     b3e98 <<horizon_world::chunk::BlockSection>::fill_run+0x198>
   b3e6b:	mov    edx,0x100
   b3e70:	cmp    rsi,0x100
   b3e77:	mov    r8,QWORD PTR [rsp+0x20]
   b3e7c:	mov    rdi,QWORD PTR [rsp+0x28]
   b3e81:	ja     b3e8c <<horizon_world::chunk::BlockSection>::fill_run+0x18c>
   b3e83:	mov    eax,0x100
   b3e88:	xor    edx,edx
   b3e8a:	div    esi
   b3e8c:	test   rdx,rdx
   b3e8f:	sete   r10b
   b3e93:	mov    rsi,r15
   b3e96:	jmp    b3ea8 <<horizon_world::chunk::BlockSection>::fill_run+0x1a8>
   b3e98:	xor    r10d,r10d
   b3e9b:	mov    rsi,r15
   b3e9e:	mov    r8,QWORD PTR [rsp+0x20]
   b3ea3:	mov    rdi,QWORD PTR [rsp+0x28]
   b3ea8:	mov    r9d,DWORD PTR [r11+0x8c]
   b3eaf:	add    r9d,0xffffffff
   b3eb3:	setb   al
   b3eb6:	mov    edx,DWORD PTR [rsp+0xe8]
   b3ebd:	cmp    DWORD PTR [r11+0x88],edx
   b3ec4:	sete   dl
   b3ec7:	test   dl,al
   b3ec9:	jne    b3f8d <<horizon_world::chunk::BlockSection>::fill_run+0x28d>
   b3ecf:	mov    rdx,QWORD PTR [r11+0x10]
   b3ed3:	cmp    rdx,0x11
   b3ed7:	jae    b3f40 <<horizon_world::chunk::BlockSection>::fill_run+0x240>
   b3ed9:	mov    rax,QWORD PTR [r11+0x28]
   b3edd:	cmp    rdx,rax
   b3ee0:	cmovb  rax,rdx
   b3ee4:	mov    r9d,0xffffffff
   b3eea:	test   rax,rax
   b3eed:	je     b3f8d <<horizon_world::chunk::BlockSection>::fill_run+0x28d>
   b3ef3:	mov    DWORD PTR [rsp+0xc],r10d
   b3ef8:	mov    r9,QWORD PTR [r11+0x8]
   b3efc:	mov    r10,QWORD PTR [r11+0x20]
   b3f00:	xor    edx,edx
   b3f02:	jmp    b3f0c <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   b3f04:	inc    rdx
   b3f07:	cmp    rax,rdx
   b3f0a:	je     b3f82 <<horizon_world::chunk::BlockSection>::fill_run+0x282>
   b3f0c:	mov    r15d,DWORD PTR [rsp+0xe8]
   b3f14:	cmp    DWORD PTR [r9+rdx*4],r15d
   b3f18:	jne    b3f04 <<horizon_world::chunk::BlockSection>::fill_run+0x204>
   b3f1a:	cmp    WORD PTR [r10+rdx*2],0x0
   b3f20:	je     b3f04 <<horizon_world::chunk::BlockSection>::fill_run+0x204>
   b3f22:	lea    eax,[rdx+0x1]
   b3f25:	mov    r9d,DWORD PTR [rsp+0xe8]
   b3f2d:	mov    DWORD PTR [r11+0x88],r9d
   b3f34:	mov    DWORD PTR [r11+0x8c],eax
   b3f3b:	mov    r9d,edx
   b3f3e:	jmp    b3f88 <<horizon_world::chunk::BlockSection>::fill_run+0x288>
   b3f40:	mov    rdi,r11
   b3f43:	mov    esi,DWORD PTR [rsp+0xe8]
   b3f4a:	mov    DWORD PTR [rsp+0x14],ecx
   b3f4e:	mov    DWORD PTR [rsp+0xc],r10d
   b3f53:	call   b1a70 <<horizon_world::chunk::BlockSection>::indexed_id>
   b3f58:	mov    r10d,DWORD PTR [rsp+0xc]
   b3f5d:	mov    ecx,DWORD PTR [rsp+0x14]
   b3f61:	mov    rdi,QWORD PTR [rsp+0x28]
   b3f66:	mov    r8,QWORD PTR [rsp+0x20]
   b3f6b:	mov    rsi,r15
   b3f6e:	mov    r11,QWORD PTR [rsp+0x18]
   b3f73:	and    al,0x1
   b3f75:	xor    r9d,r9d
   b3f78:	cmp    al,0x1
   b3f7a:	sbb    r9d,r9d
   b3f7d:	or     r9d,edx
   b3f80:	jmp    b3f8d <<horizon_world::chunk::BlockSection>::fill_run+0x28d>
   b3f82:	mov    r9d,0xffffffff
   b3f88:	mov    r10d,DWORD PTR [rsp+0xc]
   b3f8d:	test   r10b,r10b
   b3f90:	je     b413b <<horizon_world::chunk::BlockSection>::fill_run+0x43b>
   b3f96:	mov    DWORD PTR [rsp+0xc],r9d
   b3f9b:	cmp    QWORD PTR [r11+0x48],0xffffffffffffffff
   b3fa0:	je     b424b <<horizon_world::chunk::BlockSection>::fill_run+0x54b>
   b3fa6:	lea    rdi,[rsp+0x50]
   b3fab:	mov    rsi,QWORD PTR [rsp+0x30]
   b3fb0:	mov    rdx,r12
   b3fb3:	mov    DWORD PTR [rsp+0x14],ecx
   b3fb7:	call   b18b0 <<horizon_core::storage::PackedStorage>::word_run>
   b3fbc:	sub    r14d,DWORD PTR [rsp+0x20]
   b3fc1:	test   r14d,r14d
   b3fc4:	jle    b41bb <<horizon_world::chunk::BlockSection>::fill_run+0x4bb>
   b3fca:	mov    rdi,QWORD PTR [rsp+0x18]
   b3fcf:	lea    rax,[rdi+0x30]
   b3fd3:	mov    QWORD PTR [rsp+0x98],rax
   b3fdb:	mov    rsi,QWORD PTR [rsp+0x68]
   b3fe0:	mov    r15,QWORD PTR [rsp+0x50]
   b3fe5:	mov    r10,QWORD PTR [rsp+0x58]
   b3fea:	mov    rax,QWORD PTR [rsp+0x70]
   b3fef:	mov    QWORD PTR [rsp+0x20],rax
   b3ff4:	not    rax
   b3ff7:	mov    QWORD PTR [rsp+0x28],rax
   b3ffc:	mov    eax,DWORD PTR [rsp+0x80]
   b4003:	and    eax,0x3f
   b4006:	mov    QWORD PTR [rsp+0x38],rax
   b400b:	mov    rax,QWORD PTR [rsp+0x78]
   b4010:	mov    QWORD PTR [rsp+0x30],rax
   b4015:	mov    r12,QWORD PTR [rsp+0x60]
   b401a:	mov    rax,rsi
   b401d:	neg    rax
   b4020:	xor    r9d,r9d
   b4023:	mov    edx,DWORD PTR [rsp+0x14]
   b4027:	mov    r8d,DWORD PTR [rsp+0xc]
   b402c:	mov    QWORD PTR [rsp+0xa0],rax
   b4034:	add    r12,rax
   b4037:	mov    r13d,r14d
   b403a:	cmp    r12,r10
   b403d:	jae    b4282 <<horizon_world::chunk::BlockSection>::fill_run+0x582>
   b4043:	mov    rax,QWORD PTR [r15+r12*8]
   b4047:	mov    r14,rax
   b404a:	and    r14,QWORD PTR [rsp+0x28]
   b404f:	mov    rcx,QWORD PTR [rsp+0x38]
   b4054:	shr    r14,cl
   b4057:	and    rax,QWORD PTR [rsp+0x20]
   b405c:	or     rax,QWORD PTR [rsp+0x30]
   b4061:	mov    QWORD PTR [r15+r12*8],rax
   b4065:	cmp    edx,r14d
   b4068:	jne    b4077 <<horizon_world::chunk::BlockSection>::fill_run+0x377>
   b406a:	sub    r12,rsi
   b406d:	dec    r13d
   b4070:	jg     b403a <<horizon_world::chunk::BlockSection>::fill_run+0x33a>
   b4072:	jmp    b41c7 <<horizon_world::chunk::BlockSection>::fill_run+0x4c7>
   b4077:	mov    QWORD PTR [rsp+0x48],rsi
   b407c:	mov    eax,r14d
   b407f:	mov    rsi,QWORD PTR [rdi+0x28]
   b4083:	cmp    rax,rsi
   b4086:	jae    b42c5 <<horizon_world::chunk::BlockSection>::fill_run+0x5c5>
   b408c:	mov    rcx,QWORD PTR [rdi+0x20]
   b4090:	xor    r11d,r11d
   b4093:	cmp    r8d,r14d
   b4096:	sete   r8b
   b409a:	dec    WORD PTR [rcx+rax*2]
   b409e:	mov    rsi,QWORD PTR [rsp+0x48]
   b40a3:	jne    b4112 <<horizon_world::chunk::BlockSection>::fill_run+0x412>
   b40a5:	mov    BYTE PTR [rsp+0x13],r8b
   b40aa:	mov    rcx,QWORD PTR [rdi+0x40]
   b40ae:	cmp    rcx,QWORD PTR [rdi+0x30]
   b40b2:	jne    b40fa <<horizon_world::chunk::BlockSection>::fill_run+0x3fa>
   b40b4:	mov    rdi,QWORD PTR [rsp+0x98]
   b40bc:	mov    DWORD PTR [rsp+0x44],r9d
   b40c1:	mov    QWORD PTR [rsp+0x90],r10
   b40c9:	mov    QWORD PTR [rsp+0x88],rcx
   b40d1:	call   QWORD PTR [rip+0x6be69]        # 11ff40 <_DYNAMIC+0x738>
   b40d7:	mov    rcx,QWORD PTR [rsp+0x88]
   b40df:	mov    rsi,QWORD PTR [rsp+0x48]
   b40e4:	mov    r10,QWORD PTR [rsp+0x90]
   b40ec:	mov    r9d,DWORD PTR [rsp+0x44]
   b40f1:	mov    edx,DWORD PTR [rsp+0x14]
   b40f5:	mov    rdi,QWORD PTR [rsp+0x18]
   b40fa:	mov    rax,QWORD PTR [rdi+0x38]
   b40fe:	mov    DWORD PTR [rax+rcx*4],r14d
   b4102:	inc    rcx
   b4105:	mov    QWORD PTR [rdi+0x40],rcx
   b4109:	xor    r11d,r11d
   b410c:	movzx  r8d,BYTE PTR [rsp+0x13]
   b4112:	inc    r9d
   b4115:	lea    r14d,[r13-0x1]
   b4119:	mov    r11b,r8b
   b411c:	add    ebp,r11d
   b411f:	cmp    r13d,0x1
   b4123:	mov    rax,QWORD PTR [rsp+0xa0]
   b412b:	mov    r8d,DWORD PTR [rsp+0xc]
   b4130:	jg     b4034 <<horizon_world::chunk::BlockSection>::fill_run+0x334>
   b4136:	jmp    b41c7 <<horizon_world::chunk::BlockSection>::fill_run+0x4c7>
   b413b:	sub    r14d,r8d
   b413e:	test   r14d,r14d
   b4141:	jle    b423d <<horizon_world::chunk::BlockSection>::fill_run+0x53d>
   b4147:	add    r13,QWORD PTR [rsp+0x38]
   b414c:	lea    r14,[rdi+r13*1]
   b4150:	add    r14,0xffffffffffffff00
   b4157:	mov    r15,QWORD PTR [rip+0x6ba82]        # 11fbe0 <_DYNAMIC+0x3d8>
   b415e:	mov    r12d,DWORD PTR [rsp+0xe0]
   b4166:	mov    r13,rsi
   b4169:	lea    rdi,[rsp+0x50]
   b416e:	mov    rsi,r11
   b4171:	mov    rdx,r14
   b4174:	mov    ecx,r12d
   b4177:	call   r15
   b417a:	cmp    DWORD PTR [rsp+0x50],0x1
   b417f:	je     b3df0 <<horizon_world::chunk::BlockSection>::fill_run+0xf0>
   b4185:	mov    ecx,DWORD PTR [rsp+0xe8]
   b418c:	cmp    r12d,ecx
   b418f:	setne  al
   b4192:	cmp    DWORD PTR [rsp+0x54],ecx
   b4196:	sete   cl
   b4199:	and    cl,al
   b419b:	movzx  eax,cl
   b419e:	add    ebp,eax
   b41a0:	add    r14,0xffffffffffffff00
   b41a7:	mov    rsi,r13
   b41aa:	dec    esi
   b41ac:	cmp    esi,0x1
   b41af:	mov    r11,QWORD PTR [rsp+0x18]
   b41b4:	jg     b4166 <<horizon_world::chunk::BlockSection>::fill_run+0x466>
   b41b6:	jmp    b423d <<horizon_world::chunk::BlockSection>::fill_run+0x53d>
   b41bb:	xor    r9d,r9d
   b41be:	mov    rdi,QWORD PTR [rsp+0x18]
   b41c3:	mov    edx,DWORD PTR [rsp+0x14]
   b41c7:	mov    eax,edx
   b41c9:	mov    rsi,QWORD PTR [rdi+0x28]
   b41cd:	cmp    rsi,rax
   b41d0:	jbe    b4295 <<horizon_world::chunk::BlockSection>::fill_run+0x595>
   b41d6:	mov    rcx,QWORD PTR [rdi+0x20]
   b41da:	add    WORD PTR [rcx+rax*2],r9w
   b41df:	mov    ecx,DWORD PTR [rdi+0x8c]
   b41e5:	mov    rsi,QWORD PTR [rdi+0x28]
   b41e9:	test   ecx,ecx
   b41eb:	je     b422c <<horizon_world::chunk::BlockSection>::fill_run+0x52c>
   b41ed:	dec    ecx
   b41ef:	cmp    rsi,rcx
   b41f2:	jbe    b42b5 <<horizon_world::chunk::BlockSection>::fill_run+0x5b5>
   b41f8:	mov    rdx,QWORD PTR [rdi+0x20]
   b41fc:	cmp    WORD PTR [rdx+rcx*2],0x0
   b4201:	jne    b422c <<horizon_world::chunk::BlockSection>::fill_run+0x52c>
   b4203:	mov    r8,QWORD PTR [rdi+0x10]
   b4207:	cmp    r8,rcx
   b420a:	jbe    b42d5 <<horizon_world::chunk::BlockSection>::fill_run+0x5d5>
   b4210:	mov    rdx,QWORD PTR [rdi+0x8]
   b4214:	mov    r8d,DWORD PTR [rdi+0x88]
   b421b:	cmp    r8d,DWORD PTR [rdx+rcx*4]
   b421f:	jne    b422c <<horizon_world::chunk::BlockSection>::fill_run+0x52c>
   b4221:	mov    QWORD PTR [rdi+0x88],0x0
   b422c:	cmp    rsi,rax
   b422f:	jbe    b42a5 <<horizon_world::chunk::BlockSection>::fill_run+0x5a5>
   b4231:	mov    rcx,QWORD PTR [rdi+0x20]
   b4235:	cmp    WORD PTR [rcx+rax*2],0x1000
   b423b:	je     b4264 <<horizon_world::chunk::BlockSection>::fill_run+0x564>
   b423d:	mov    WORD PTR [rbx+0x2],bp
   b4241:	mov    WORD PTR [rbx],0x0
   b4246:	jmp    b3d96 <<horizon_world::chunk::BlockSection>::fill_run+0x96>
   b424b:	lea    rdi,[rip+0xfffffffffffb655b]        # 6a7ad <anon.4281791d274b0db3590e93bca06d0650.421.llvm.6047069545291018806+0x19>
   b4252:	lea    rdx,[rip+0x64d77]        # 118fd0 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x188>
   b4259:	mov    esi,0x1a
   b425e:	call   QWORD PTR [rip+0x6bc24]        # 11fe88 <_DYNAMIC+0x680>
   b4264:	mov    esi,DWORD PTR [rsp+0xe0]
   b426b:	call   b3ba0 <<horizon_world::chunk::BlockSection>::collapse>
   b4270:	jmp    b423d <<horizon_world::chunk::BlockSection>::fill_run+0x53d>
   b4272:	mov    edi,0x1
   b4277:	mov    esi,0x1f
   b427c:	call   QWORD PTR [rip+0x6b7c6]        # 11fa48 <_DYNAMIC+0x240>
   b4282:	lea    rdx,[rip+0x64bdf]        # 118e68 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x20>
   b4289:	mov    rdi,r12
   b428c:	mov    rsi,r10
   b428f:	call   QWORD PTR [rip+0x6b80b]        # 11faa0 <_DYNAMIC+0x298>
   b4295:	lea    rdx,[rip+0x64d4c]        # 118fe8 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x1a0>
   b429c:	mov    rdi,rax
   b429f:	call   QWORD PTR [rip+0x6b7fb]        # 11faa0 <_DYNAMIC+0x298>
   b42a5:	lea    rdx,[rip+0x64d84]        # 119030 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x1e8>
   b42ac:	mov    rdi,rax
   b42af:	call   QWORD PTR [rip+0x6b7eb]        # 11faa0 <_DYNAMIC+0x298>
   b42b5:	lea    rdx,[rip+0x64d44]        # 119000 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x1b8>
   b42bc:	mov    rdi,rcx
   b42bf:	call   QWORD PTR [rip+0x6b7db]        # 11faa0 <_DYNAMIC+0x298>
   b42c5:	lea    rdx,[rip+0x64d7c]        # 119048 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x200>
   b42cc:	mov    rdi,rax
   b42cf:	call   QWORD PTR [rip+0x6b7cb]        # 11faa0 <_DYNAMIC+0x298>
   b42d5:	lea    rdx,[rip+0x64d3c]        # 119018 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x1d0>
   b42dc:	mov    rdi,rcx
   b42df:	mov    rsi,r8
   b42e2:	call   QWORD PTR [rip+0x6b7b8]        # 11faa0 <_DYNAMIC+0x298>
