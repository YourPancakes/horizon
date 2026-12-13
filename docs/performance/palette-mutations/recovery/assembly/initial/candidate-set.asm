
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000a8790 <<horizon_world::chunk::BlockSection>::set>:
   a8790:	push   rbp
   a8791:	push   r15
   a8793:	push   r14
   a8795:	push   r13
   a8797:	push   r12
   a8799:	push   rbx
   a879a:	sub    rsp,0x28
   a879e:	cmp    rdx,0xfff
   a87a5:	ja     a8abb <<horizon_world::chunk::BlockSection>::set+0x32b>
   a87ab:	mov    ebx,ecx
   a87ad:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   a87b2:	je     a87ea <<horizon_world::chunk::BlockSection>::set+0x5a>
   a87b4:	cmp    BYTE PTR [rsi+0x78],0x0
   a87b8:	je     a8809 <<horizon_world::chunk::BlockSection>::set+0x79>
   a87ba:	mov    r8,QWORD PTR [rsi+0x68]
   a87be:	test   r8,r8
   a87c1:	je     a8b48 <<horizon_world::chunk::BlockSection>::set+0x3b8>
   a87c7:	mov    rax,rdx
   a87ca:	or     rax,r8
   a87cd:	mov    rcx,rdx
   a87d0:	shr    rax,0x20
   a87d4:	je     a887e <<horizon_world::chunk::BlockSection>::set+0xee>
   a87da:	mov    rax,rdx
   a87dd:	xor    edx,edx
   a87df:	div    r8
   a87e2:	mov    r11,rdx
   a87e5:	jmp    a8888 <<horizon_world::chunk::BlockSection>::set+0xf8>
   a87ea:	cmp    QWORD PTR [rsi+0x10],0x0
   a87ef:	je     a8b37 <<horizon_world::chunk::BlockSection>::set+0x3a7>
   a87f5:	mov    rax,QWORD PTR [rsi+0x8]
   a87f9:	cmp    DWORD PTR [rax],ebx
   a87fb:	jne    a8ae4 <<horizon_world::chunk::BlockSection>::set+0x354>
   a8801:	mov    DWORD PTR [rdi+0x4],ebx
   a8804:	jmp    a8917 <<horizon_world::chunk::BlockSection>::set+0x187>
   a8809:	movzx  ecx,BYTE PTR [rsi+0x79]
   a880d:	lea    eax,[rcx-0x1]
   a8810:	mov    r8d,ecx
   a8813:	xor    r8b,al
   a8816:	cmp    r8b,al
   a8819:	jbe    a884f <<horizon_world::chunk::BlockSection>::set+0xbf>
   a881b:	or     ecx,0x100
   a8821:	tzcnt  r9d,ecx
   a8826:	mov    cl,0x6
   a8828:	sub    cl,r9b
   a882b:	mov    rax,rdx
   a882e:	shr    rax,cl
   a8831:	mov    r8d,0x40
   a8837:	mov    ecx,r9d
   a883a:	shr    r8,cl
   a883d:	add    r8d,0xfff
   a8844:	mov    r11d,edx
   a8847:	and    r11d,r8d
   a884a:	shl    r11d,cl
   a884d:	jmp    a8893 <<horizon_world::chunk::BlockSection>::set+0x103>
   a884f:	cmp    cl,0x21
   a8852:	jae    a8b55 <<horizon_world::chunk::BlockSection>::set+0x3c5>
   a8858:	lea    r8,[rip+0xfffffffffffc1c1d]        # 6a47c <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.8619102934306652551+0xaf>
   a885f:	mov    eax,DWORD PTR [r8+rcx*8]
   a8863:	imul   eax,edx
   a8866:	shr    eax,0x14
   a8869:	mov    r11d,ecx
   a886c:	imul   r11d,edx
   a8870:	mov    r9d,eax
   a8873:	imul   r9d,DWORD PTR [r8+rcx*8+0x4]
   a8879:	sub    r11d,r9d
   a887c:	jmp    a8893 <<horizon_world::chunk::BlockSection>::set+0x103>
   a887e:	mov    eax,edx
   a8880:	xor    edx,edx
   a8882:	div    r8d
   a8885:	mov    r11d,edx
   a8888:	movzx  edx,BYTE PTR [rsi+0x79]
   a888c:	imul   r11d,edx
   a8890:	mov    rdx,rcx
   a8893:	mov    rcx,QWORD PTR [rsi+0x58]
   a8897:	cmp    rax,rcx
   a889a:	jae    a8b04 <<horizon_world::chunk::BlockSection>::set+0x374>
   a88a0:	mov    rcx,QWORD PTR [rsi+0x50]
   a88a4:	mov    r14,QWORD PTR [rcx+rax*8]
   a88a8:	mov    ecx,r11d
   a88ab:	shr    r14,cl
   a88ae:	and    r14,QWORD PTR [rsi+0x70]
   a88b2:	mov    r9d,r14d
   a88b5:	mov    rcx,QWORD PTR [rsi+0x10]
   a88b9:	cmp    r9,rcx
   a88bc:	jae    a8b17 <<horizon_world::chunk::BlockSection>::set+0x387>
   a88c2:	mov    r8,QWORD PTR [rsi+0x8]
   a88c6:	mov    r13d,DWORD PTR [r8+r9*4]
   a88ca:	cmp    r13d,ebx
   a88cd:	jne    a88d4 <<horizon_world::chunk::BlockSection>::set+0x144>
   a88cf:	mov    r13d,ebx
   a88d2:	jmp    a8913 <<horizon_world::chunk::BlockSection>::set+0x183>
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
   a8913:	mov    DWORD PTR [rdi+0x4],r13d
   a8917:	mov    DWORD PTR [rdi],0x0
   a891d:	mov    rax,rdi
   a8920:	add    rsp,0x28
   a8924:	pop    rbx
   a8925:	pop    r12
   a8927:	pop    r13
   a8929:	pop    r14
   a892b:	pop    r15
   a892d:	pop    rbp
   a892e:	ret
   a892f:	cmp    rcx,0x11
   a8933:	jae    a898b <<horizon_world::chunk::BlockSection>::set+0x1fb>
   a8935:	mov    r12,QWORD PTR [rsi+0x20]
   a8939:	mov    r10,QWORD PTR [rsi+0x28]
   a893d:	cmp    rcx,r10
   a8940:	mov    rbp,r10
   a8943:	cmovb  rbp,rcx
   a8947:	test   r10,r10
   a894a:	je     a89ab <<horizon_world::chunk::BlockSection>::set+0x21b>
   a894c:	xor    r15d,r15d
   a894f:	jmp    a8968 <<horizon_world::chunk::BlockSection>::set+0x1d8>
   a8951:	data16 data16 data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   a8960:	inc    r15
   a8963:	cmp    rbp,r15
   a8966:	je     a89ab <<horizon_world::chunk::BlockSection>::set+0x21b>
   a8968:	cmp    WORD PTR [r12+r15*2],0x0
   a896e:	je     a8960 <<horizon_world::chunk::BlockSection>::set+0x1d0>
   a8970:	cmp    DWORD PTR [r8+r15*4],ebx
   a8974:	jne    a8960 <<horizon_world::chunk::BlockSection>::set+0x1d0>
   a8976:	mov    r12,rdi
   a8979:	mov    rcx,rbx
   a897c:	shl    rcx,0x20
   a8980:	add    rcx,r15
   a8983:	inc    rcx
   a8986:	jmp    a8a21 <<horizon_world::chunk::BlockSection>::set+0x291>
   a898b:	mov    r15,rdi
   a898e:	mov    rcx,rax
   a8991:	mov    r8d,r11d
   a8994:	mov    r9d,r14d
   a8997:	push   rbx
   a8998:	push   r13
   a899a:	call   a76b0 <<horizon_world::chunk::BlockSection>::set_indexed>
   a899f:	add    rsp,0x10
   a89a3:	mov    rax,r15
   a89a6:	jmp    a8920 <<horizon_world::chunk::BlockSection>::set+0x190>
   a89ab:	mov    r15,QWORD PTR [rsi+0x80]
   a89b2:	mov    ebp,ebx
   a89b4:	mov    r15,QWORD PTR [r15]
   a89b7:	cmp    QWORD PTR [r15+0x20],rbp
   a89bb:	jbe    a8af6 <<horizon_world::chunk::BlockSection>::set+0x366>
   a89c1:	cmp    r9,r10
   a89c4:	jae    a8b6a <<horizon_world::chunk::BlockSection>::set+0x3da>
   a89ca:	cmp    WORD PTR [r12+r9*2],0x1
   a89d0:	jne    a89ec <<horizon_world::chunk::BlockSection>::set+0x25c>
   a89d2:	mov    DWORD PTR [r8+r9*4],ebx
   a89d6:	shl    rbp,0x20
   a89da:	inc    r14d
   a89dd:	or     r14,rbp
   a89e0:	mov    QWORD PTR [rsi+0x88],r14
   a89e7:	jmp    a8913 <<horizon_world::chunk::BlockSection>::set+0x183>
   a89ec:	mov    r9,QWORD PTR [rsi+0x40]
   a89f0:	test   r9,r9
   a89f3:	je     a8a54 <<horizon_world::chunk::BlockSection>::set+0x2c4>
   a89f5:	lea    rdx,[r9-0x1]
   a89f9:	mov    QWORD PTR [rsi+0x40],rdx
   a89fd:	mov    rdx,QWORD PTR [rsi+0x38]
   a8a01:	mov    r15d,DWORD PTR [rdx+r9*4-0x4]
   a8a06:	cmp    rcx,r15
   a8a09:	jbe    a8b7d <<horizon_world::chunk::BlockSection>::set+0x3ed>
   a8a0f:	mov    DWORD PTR [r8+r15*4],ebx
   a8a13:	mov    r12,rdi
   a8a16:	shl    rbp,0x20
   a8a1a:	lea    ecx,[r15+0x1]
   a8a1e:	or     rcx,rbp
   a8a21:	mov    QWORD PTR [rsi+0x88],rcx
   a8a28:	mov    rdi,rsi
   a8a2b:	mov    rsi,rax
   a8a2e:	mov    edx,r11d
   a8a31:	mov    ecx,r14d
   a8a34:	mov    r8d,r15d
   a8a37:	mov    r9d,ebx
   a8a3a:	call   a8670 <<horizon_world::chunk::BlockSection>::write_resolved>
   a8a3f:	mov    rdi,r12
   a8a42:	mov    DWORD PTR [r12+0x4],r13d
   a8a47:	mov    DWORD PTR [r12],0x0
   a8a4f:	jmp    a891d <<horizon_world::chunk::BlockSection>::set+0x18d>
   a8a54:	mov    QWORD PTR [rsp+0x10],rdx
   a8a59:	mov    QWORD PTR [rsp+0x8],rdi
   a8a5e:	lea    rdi,[rsp+0x18]
   a8a63:	mov    r12,rsi
   a8a66:	mov    edx,ebx
   a8a68:	call   a7ca0 <<horizon_world::chunk::BlockSection>::append_state>
   a8a6d:	cmp    BYTE PTR [rsp+0x18],0x0
   a8a72:	je     a8a8d <<horizon_world::chunk::BlockSection>::set+0x2fd>
   a8a74:	mov    rax,QWORD PTR [rsp+0x20]
   a8a79:	mov    rdi,QWORD PTR [rsp+0x8]
   a8a7e:	mov    QWORD PTR [rdi+0x8],rax
   a8a82:	mov    DWORD PTR [rdi],0x1
   a8a88:	jmp    a891d <<horizon_world::chunk::BlockSection>::set+0x18d>
   a8a8d:	lea    rdi,[r12+0x48]
   a8a92:	cmp    QWORD PTR [rdi],0xffffffffffffffff
   a8a96:	je     a8b2a <<horizon_world::chunk::BlockSection>::set+0x39a>
   a8a9c:	mov    r15d,DWORD PTR [rsp+0x1c]
   a8aa1:	mov    rsi,QWORD PTR [rsp+0x10]
   a8aa6:	call   a72a0 <<horizon_core::storage::PackedStorage>::slot_of>
   a8aab:	mov    r11d,edx
   a8aae:	mov    rdi,QWORD PTR [rsp+0x8]
   a8ab3:	mov    rsi,r12
   a8ab6:	jmp    a8a13 <<horizon_world::chunk::BlockSection>::set+0x283>
   a8abb:	lea    rax,[rip+0xfffffffffffc1812]        # 6a2d4 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.349.llvm.13852361202624481243+0xe1>
   a8ac2:	mov    esi,0x1b
   a8ac7:	mov    rbx,rdi
   a8aca:	mov    rdi,rax
   a8acd:	call   a3f80 <horizon_world::compression::invalid::<&str>>
   a8ad2:	mov    rdi,rbx
   a8ad5:	mov    QWORD PTR [rbx+0x8],rax
   a8ad9:	mov    DWORD PTR [rbx],0x1
   a8adf:	jmp    a891d <<horizon_world::chunk::BlockSection>::set+0x18d>
   a8ae4:	mov    r14,rdi
   a8ae7:	mov    ecx,ebx
   a8ae9:	call   a8230 <<horizon_world::chunk::BlockSection>::grow_uniform>
   a8aee:	mov    rax,r14
   a8af1:	jmp    a8920 <<horizon_world::chunk::BlockSection>::set+0x190>
   a8af6:	lea    rax,[rip+0xfffffffffffc18d0]        # 6a3cd <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.8619102934306652551>
   a8afd:	mov    esi,0x19
   a8b02:	jmp    a8ac7 <<horizon_world::chunk::BlockSection>::set+0x337>
   a8b04:	lea    rdx,[rip+0x6fde5]        # 1188f0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x80>
   a8b0b:	mov    rdi,rax
   a8b0e:	mov    rsi,rcx
   a8b11:	call   QWORD PTR [rip+0x76b89]        # 11f6a0 <_DYNAMIC+0x298>
   a8b17:	lea    rdx,[rip+0x6feaa]        # 1189c8 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x158>
   a8b1e:	mov    rdi,r9
   a8b21:	mov    rsi,rcx
   a8b24:	call   QWORD PTR [rip+0x76b76]        # 11f6a0 <_DYNAMIC+0x298>
   a8b2a:	lea    rdi,[rip+0x6fc47]        # 118778 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x90>
   a8b31:	call   QWORD PTR [rip+0x76bc1]        # 11f6f8 <_DYNAMIC+0x2f0>
   a8b37:	lea    rdx,[rip+0x6fea2]        # 1189e0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x170>
   a8b3e:	xor    edi,edi
   a8b40:	xor    esi,esi
   a8b42:	call   QWORD PTR [rip+0x76b58]        # 11f6a0 <_DYNAMIC+0x298>
   a8b48:	lea    rdi,[rip+0x6fd71]        # 1188c0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x50>
   a8b4f:	call   QWORD PTR [rip+0x76cab]        # 11f800 <_DYNAMIC+0x3f8>
   a8b55:	lea    rdx,[rip+0x6ff14]        # 118a70 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x200>
   a8b5c:	mov    esi,0x21
   a8b61:	mov    rdi,rcx
   a8b64:	call   QWORD PTR [rip+0x76b36]        # 11f6a0 <_DYNAMIC+0x298>
   a8b6a:	lea    rdx,[rip+0x6fbbf]        # 118730 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x48>
   a8b71:	mov    rdi,r9
   a8b74:	mov    rsi,r10
   a8b77:	call   QWORD PTR [rip+0x76b23]        # 11f6a0 <_DYNAMIC+0x298>
   a8b7d:	lea    rdx,[rip+0x6fbdc]        # 118760 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x78>
   a8b84:	mov    rdi,r15
   a8b87:	mov    rsi,rcx
   a8b8a:	call   QWORD PTR [rip+0x76b10]        # 11f6a0 <_DYNAMIC+0x298>
