
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000a86a0 <<horizon_world::chunk::BlockSection>::set>:
   a86a0:	push   rbp
   a86a1:	push   r15
   a86a3:	push   r14
   a86a5:	push   r13
   a86a7:	push   r12
   a86a9:	push   rbx
   a86aa:	sub    rsp,0x38
   a86ae:	mov    rbx,rdi
   a86b1:	cmp    rdx,0xfff
   a86b8:	ja     a8b18 <<horizon_world::chunk::BlockSection>::set+0x478>
   a86be:	mov    r11d,ecx
   a86c1:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   a86c6:	je     a86fe <<horizon_world::chunk::BlockSection>::set+0x5e>
   a86c8:	cmp    BYTE PTR [rsi+0x78],0x0
   a86cc:	je     a871f <<horizon_world::chunk::BlockSection>::set+0x7f>
   a86ce:	mov    r8,QWORD PTR [rsi+0x68]
   a86d2:	test   r8,r8
   a86d5:	je     a8bd0 <<horizon_world::chunk::BlockSection>::set+0x530>
   a86db:	mov    rax,rdx
   a86de:	or     rax,r8
   a86e1:	mov    rcx,rdx
   a86e4:	shr    rax,0x20
   a86e8:	je     a8794 <<horizon_world::chunk::BlockSection>::set+0xf4>
   a86ee:	mov    rax,rdx
   a86f1:	xor    edx,edx
   a86f3:	div    r8
   a86f6:	mov    r8,rdx
   a86f9:	jmp    a879e <<horizon_world::chunk::BlockSection>::set+0xfe>
   a86fe:	cmp    QWORD PTR [rsi+0x10],0x0
   a8703:	je     a8bbf <<horizon_world::chunk::BlockSection>::set+0x51f>
   a8709:	mov    rax,QWORD PTR [rsi+0x8]
   a870d:	cmp    DWORD PTR [rax],r11d
   a8710:	jne    a8b38 <<horizon_world::chunk::BlockSection>::set+0x498>
   a8716:	mov    DWORD PTR [rbx+0x4],r11d
   a871a:	jmp    a8aab <<horizon_world::chunk::BlockSection>::set+0x40b>
   a871f:	movzx  ecx,BYTE PTR [rsi+0x79]
   a8723:	lea    eax,[rcx-0x1]
   a8726:	mov    r8d,ecx
   a8729:	xor    r8b,al
   a872c:	cmp    r8b,al
   a872f:	jbe    a8765 <<horizon_world::chunk::BlockSection>::set+0xc5>
   a8731:	or     ecx,0x100
   a8737:	tzcnt  r9d,ecx
   a873c:	mov    cl,0x6
   a873e:	sub    cl,r9b
   a8741:	mov    rax,rdx
   a8744:	shr    rax,cl
   a8747:	mov    r10d,0x40
   a874d:	mov    ecx,r9d
   a8750:	shr    r10,cl
   a8753:	add    r10d,0xfff
   a875a:	mov    r8d,edx
   a875d:	and    r8d,r10d
   a8760:	shl    r8d,cl
   a8763:	jmp    a87a9 <<horizon_world::chunk::BlockSection>::set+0x109>
   a8765:	cmp    cl,0x21
   a8768:	jae    a8bdd <<horizon_world::chunk::BlockSection>::set+0x53d>
   a876e:	lea    r9,[rip+0xfffffffffffc1d07]        # 6a47c <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.4050793086170955592+0xaf>
   a8775:	mov    eax,DWORD PTR [r9+rcx*8]
   a8779:	imul   eax,edx
   a877c:	shr    eax,0x14
   a877f:	mov    r8d,ecx
   a8782:	imul   r8d,edx
   a8786:	mov    r10d,eax
   a8789:	imul   r10d,DWORD PTR [r9+rcx*8+0x4]
   a878f:	sub    r8d,r10d
   a8792:	jmp    a87a9 <<horizon_world::chunk::BlockSection>::set+0x109>
   a8794:	mov    eax,edx
   a8796:	xor    edx,edx
   a8798:	div    r8d
   a879b:	mov    r8d,edx
   a879e:	movzx  edx,BYTE PTR [rsi+0x79]
   a87a2:	imul   r8d,edx
   a87a6:	mov    rdx,rcx
   a87a9:	mov    QWORD PTR [rsp+0x8],r11
   a87ae:	mov    rcx,QWORD PTR [rsi+0x58]
   a87b2:	cmp    rax,rcx
   a87b5:	jae    a8b8f <<horizon_world::chunk::BlockSection>::set+0x4ef>
   a87bb:	mov    r12,QWORD PTR [rsi+0x50]
   a87bf:	mov    r13,QWORD PTR [r12+rax*8]
   a87c3:	mov    ecx,r8d
   a87c6:	and    ecx,0x3f
   a87c9:	mov    r14,r13
   a87cc:	shr    r14,cl
   a87cf:	mov    rbp,QWORD PTR [rsi+0x70]
   a87d3:	and    r14,rbp
   a87d6:	mov    edi,r14d
   a87d9:	mov    r10,QWORD PTR [rsi+0x10]
   a87dd:	cmp    rdi,r10
   a87e0:	jae    a8ba2 <<horizon_world::chunk::BlockSection>::set+0x502>
   a87e6:	mov    r11,QWORD PTR [rsi+0x8]
   a87ea:	mov    r9d,DWORD PTR [r11+rdi*4]
   a87ee:	mov    r15,QWORD PTR [rsp+0x8]
   a87f3:	cmp    r9d,r15d
   a87f6:	jne    a8803 <<horizon_world::chunk::BlockSection>::set+0x163>
   a87f8:	mov    edx,r15d
   a87fb:	mov    DWORD PTR [rbx+0x4],edx
   a87fe:	jmp    a8aab <<horizon_world::chunk::BlockSection>::set+0x40b>
   a8803:	mov    QWORD PTR [rsp+0x18],rdi
   a8808:	mov    QWORD PTR [rsp],r9
   a880c:	mov    QWORD PTR [rsp+0x10],rbx
   a8811:	mov    rdi,QWORD PTR [rsi+0x88]
   a8818:	test   edi,edi
   a881a:	sete   bl
   a881d:	mov    r9,rdi
   a8820:	shr    r9,0x20
   a8824:	cmp    r15d,r9d
   a8827:	setne  r9b
   a882b:	or     r9b,bl
   a882e:	jne    a88da <<horizon_world::chunk::BlockSection>::set+0x23a>
   a8834:	shl    rbp,cl
   a8837:	dec    edi
   a8839:	not    rbp
   a883c:	and    r13,rbp
   a883f:	mov    rdx,rdi
   a8842:	shl    rdx,cl
   a8845:	or     rdx,r13
   a8848:	mov    QWORD PTR [r12+rax*8],rdx
   a884c:	mov    rax,QWORD PTR [rsi+0x28]
   a8850:	mov    r8,QWORD PTR [rsp+0x18]
   a8855:	cmp    r8,rax
   a8858:	mov    rbx,QWORD PTR [rsp+0x10]
   a885d:	jae    a8bf2 <<horizon_world::chunk::BlockSection>::set+0x552>
   a8863:	mov    rax,QWORD PTR [rsi+0x20]
   a8867:	movzx  ecx,WORD PTR [rax+r8*2]
   a886c:	dec    ecx
   a886e:	mov    WORD PTR [rax+r8*2],cx
   a8873:	mov    rax,QWORD PTR [rsi+0x28]
   a8877:	cmp    rdi,rax
   a887a:	mov    rdx,QWORD PTR [rsp]
   a887e:	jae    a8c05 <<horizon_world::chunk::BlockSection>::set+0x565>
   a8884:	mov    rax,QWORD PTR [rsi+0x20]
   a8888:	movzx  ebp,WORD PTR [rax+rdi*2]
   a888c:	inc    ebp
   a888e:	mov    WORD PTR [rax+rdi*2],bp
   a8892:	test   cx,cx
   a8895:	jne    a88c4 <<horizon_world::chunk::BlockSection>::set+0x224>
   a8897:	mov    r15,QWORD PTR [rsi+0x40]
   a889b:	cmp    r15,QWORD PTR [rsi+0x30]
   a889f:	jne    a88b5 <<horizon_world::chunk::BlockSection>::set+0x215>
   a88a1:	lea    rdi,[rsi+0x30]
   a88a5:	mov    r13,rsi
   a88a8:	call   QWORD PTR [rip+0x7733a]        # 11fbe8 <_DYNAMIC+0x720>
   a88ae:	mov    rdx,QWORD PTR [rsp]
   a88b2:	mov    rsi,r13
   a88b5:	mov    rax,QWORD PTR [rsi+0x38]
   a88b9:	mov    DWORD PTR [rax+r15*4],r14d
   a88bd:	inc    r15
   a88c0:	mov    QWORD PTR [rsi+0x40],r15
   a88c4:	movzx  eax,bp
   a88c7:	cmp    eax,0x1000
   a88cc:	je     a8b48 <<horizon_world::chunk::BlockSection>::set+0x4a8>
   a88d2:	mov    DWORD PTR [rbx+0x4],edx
   a88d5:	jmp    a8aab <<horizon_world::chunk::BlockSection>::set+0x40b>
   a88da:	cmp    r10,0x11
   a88de:	mov    rbx,QWORD PTR [rsp+0x10]
   a88e3:	jae    a893f <<horizon_world::chunk::BlockSection>::set+0x29f>
   a88e5:	mov    r9,QWORD PTR [rsi+0x20]
   a88e9:	mov    rcx,QWORD PTR [rsi+0x28]
   a88ed:	cmp    r10,rcx
   a88f0:	mov    r13,rcx
   a88f3:	cmovb  r13,r10
   a88f7:	test   rcx,rcx
   a88fa:	mov    rbp,QWORD PTR [rsp+0x8]
   a88ff:	je     a895e <<horizon_world::chunk::BlockSection>::set+0x2be>
   a8901:	xor    r12d,r12d
   a8904:	jmp    a8918 <<horizon_world::chunk::BlockSection>::set+0x278>
   a8906:	cs nop WORD PTR [rax+rax*1+0x0]
   a8910:	inc    r12
   a8913:	cmp    r13,r12
   a8916:	je     a895e <<horizon_world::chunk::BlockSection>::set+0x2be>
   a8918:	cmp    WORD PTR [r9+r12*2],0x0
   a891e:	je     a8910 <<horizon_world::chunk::BlockSection>::set+0x270>
   a8920:	cmp    DWORD PTR [r11+r12*4],ebp
   a8924:	jne    a8910 <<horizon_world::chunk::BlockSection>::set+0x270>
   a8926:	mov    rcx,rbp
   a8929:	shl    rcx,0x20
   a892d:	add    rcx,r12
   a8930:	inc    rcx
   a8933:	mov    QWORD PTR [rsi+0x88],rcx
   a893a:	jmp    a89f5 <<horizon_world::chunk::BlockSection>::set+0x355>
   a893f:	mov    rdi,rbx
   a8942:	mov    rcx,rax
   a8945:	mov    r9d,r14d
   a8948:	push   QWORD PTR [rsp+0x8]
   a894c:	push   QWORD PTR [rsp+0x8]
   a8950:	call   a7630 <<horizon_world::chunk::BlockSection>::set_indexed>
   a8955:	add    rsp,0x10
   a8959:	jmp    a8ab1 <<horizon_world::chunk::BlockSection>::set+0x411>
   a895e:	mov    rdi,QWORD PTR [rsi+0x80]
   a8965:	mov    r13d,ebp
   a8968:	mov    rdi,QWORD PTR [rdi]
   a896b:	cmp    QWORD PTR [rdi+0x20],r13
   a896f:	jbe    a8b5e <<horizon_world::chunk::BlockSection>::set+0x4be>
   a8975:	mov    rdi,QWORD PTR [rsp+0x18]
   a897a:	cmp    rdi,rcx
   a897d:	jae    a8c15 <<horizon_world::chunk::BlockSection>::set+0x575>
   a8983:	cmp    WORD PTR [r9+rdi*2],0x1
   a8989:	jne    a89ac <<horizon_world::chunk::BlockSection>::set+0x30c>
   a898b:	mov    DWORD PTR [r11+rdi*4],ebp
   a898f:	shl    r13,0x20
   a8993:	inc    r14d
   a8996:	or     r14,r13
   a8999:	mov    QWORD PTR [rsi+0x88],r14
   a89a0:	mov    rax,QWORD PTR [rsp]
   a89a4:	mov    DWORD PTR [rbx+0x4],eax
   a89a7:	jmp    a8aab <<horizon_world::chunk::BlockSection>::set+0x40b>
   a89ac:	mov    rcx,QWORD PTR [rsi+0x40]
   a89b0:	test   rcx,rcx
   a89b3:	je     a8ac3 <<horizon_world::chunk::BlockSection>::set+0x423>
   a89b9:	lea    rdx,[rcx-0x1]
   a89bd:	mov    QWORD PTR [rsi+0x40],rdx
   a89c1:	mov    rdx,QWORD PTR [rsi+0x38]
   a89c5:	mov    r12d,DWORD PTR [rdx+rcx*4-0x4]
   a89ca:	cmp    r10,r12
   a89cd:	jbe    a8c5b <<horizon_world::chunk::BlockSection>::set+0x5bb>
   a89d3:	mov    DWORD PTR [r11+r12*4],ebp
   a89d7:	shl    r13,0x20
   a89db:	lea    ecx,[r12+0x1]
   a89e0:	or     rcx,r13
   a89e3:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   a89e8:	mov    QWORD PTR [rsi+0x88],rcx
   a89ef:	je     a8b6c <<horizon_world::chunk::BlockSection>::set+0x4cc>
   a89f5:	mov    rcx,QWORD PTR [rsi+0x58]
   a89f9:	cmp    rax,rcx
   a89fc:	jae    a8c25 <<horizon_world::chunk::BlockSection>::set+0x585>
   a8a02:	mov    rdx,QWORD PTR [rsi+0x50]
   a8a06:	mov    rdi,QWORD PTR [rsi+0x70]
   a8a0a:	mov    ecx,r8d
   a8a0d:	shl    rdi,cl
   a8a10:	not    rdi
   a8a13:	and    rdi,QWORD PTR [rdx+rax*8]
   a8a17:	mov    r9d,r12d
   a8a1a:	mov    r10,r9
   a8a1d:	shl    r10,cl
   a8a20:	or     r10,rdi
   a8a23:	mov    QWORD PTR [rdx+rax*8],r10
   a8a27:	mov    rax,QWORD PTR [rsi+0x28]
   a8a2b:	mov    rdi,QWORD PTR [rsp+0x18]
   a8a30:	cmp    rdi,rax
   a8a33:	jae    a8c38 <<horizon_world::chunk::BlockSection>::set+0x598>
   a8a39:	mov    rax,QWORD PTR [rsi+0x20]
   a8a3d:	movzx  ecx,WORD PTR [rax+rdi*2]
   a8a41:	dec    ecx
   a8a43:	mov    WORD PTR [rax+rdi*2],cx
   a8a47:	mov    rax,QWORD PTR [rsi+0x28]
   a8a4b:	cmp    rax,r9
   a8a4e:	jbe    a8c48 <<horizon_world::chunk::BlockSection>::set+0x5a8>
   a8a54:	mov    rax,QWORD PTR [rsi+0x20]
   a8a58:	movzx  ebp,WORD PTR [rax+r9*2]
   a8a5d:	inc    ebp
   a8a5f:	mov    WORD PTR [rax+r9*2],bp
   a8a64:	test   cx,cx
   a8a67:	mov    rcx,QWORD PTR [rsp]
   a8a6b:	jne    a8a9a <<horizon_world::chunk::BlockSection>::set+0x3fa>
   a8a6d:	mov    r15,QWORD PTR [rsi+0x40]
   a8a71:	cmp    r15,QWORD PTR [rsi+0x30]
   a8a75:	jne    a8a8b <<horizon_world::chunk::BlockSection>::set+0x3eb>
   a8a77:	lea    rdi,[rsi+0x30]
   a8a7b:	mov    r13,rsi
   a8a7e:	call   QWORD PTR [rip+0x77164]        # 11fbe8 <_DYNAMIC+0x720>
   a8a84:	mov    rcx,QWORD PTR [rsp]
   a8a88:	mov    rsi,r13
   a8a8b:	mov    rax,QWORD PTR [rsi+0x38]
   a8a8f:	mov    DWORD PTR [rax+r15*4],r14d
   a8a93:	inc    r15
   a8a96:	mov    QWORD PTR [rsi+0x40],r15
   a8a9a:	movzx  eax,bp
   a8a9d:	cmp    eax,0x1000
   a8aa2:	je     a8b79 <<horizon_world::chunk::BlockSection>::set+0x4d9>
   a8aa8:	mov    DWORD PTR [rbx+0x4],ecx
   a8aab:	mov    DWORD PTR [rbx],0x0
   a8ab1:	mov    rax,rbx
   a8ab4:	add    rsp,0x38
   a8ab8:	pop    rbx
   a8ab9:	pop    r12
   a8abb:	pop    r13
   a8abd:	pop    r14
   a8abf:	pop    r15
   a8ac1:	pop    rbp
   a8ac2:	ret
   a8ac3:	mov    QWORD PTR [rsp+0x20],rdx
   a8ac8:	lea    rdi,[rsp+0x28]
   a8acd:	mov    rdx,rbp
   a8ad0:	mov    rbp,rsi
   a8ad3:	call   a7cd0 <<horizon_world::chunk::BlockSection>::append_state>
   a8ad8:	cmp    DWORD PTR [rsp+0x28],0x1
   a8add:	jne    a8aeb <<horizon_world::chunk::BlockSection>::set+0x44b>
   a8adf:	mov    rax,QWORD PTR [rsp+0x30]
   a8ae4:	mov    rbx,QWORD PTR [rsp+0x10]
   a8ae9:	jmp    a8b29 <<horizon_world::chunk::BlockSection>::set+0x489>
   a8aeb:	lea    rdi,[rbp+0x48]
   a8aef:	cmp    QWORD PTR [rdi],0xffffffffffffffff
   a8af3:	je     a8bb2 <<horizon_world::chunk::BlockSection>::set+0x512>
   a8af9:	mov    r12d,DWORD PTR [rsp+0x2c]
   a8afe:	mov    rsi,QWORD PTR [rsp+0x20]
   a8b03:	call   a7220 <<horizon_core::storage::PackedStorage>::slot_of>
   a8b08:	mov    r8d,edx
   a8b0b:	mov    rbx,QWORD PTR [rsp+0x10]
   a8b10:	mov    rsi,rbp
   a8b13:	jmp    a89d7 <<horizon_world::chunk::BlockSection>::set+0x337>
   a8b18:	lea    rdi,[rip+0xfffffffffffc17b5]        # 6a2d4 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.349.llvm.13852361202624481243+0xe1>
   a8b1f:	mov    esi,0x1b
   a8b24:	call   a3f00 <horizon_world::compression::invalid::<&str>>
   a8b29:	mov    QWORD PTR [rbx+0x8],rax
   a8b2d:	mov    DWORD PTR [rbx],0x1
   a8b33:	jmp    a8ab1 <<horizon_world::chunk::BlockSection>::set+0x411>
   a8b38:	mov    rdi,rbx
   a8b3b:	mov    ecx,r11d
   a8b3e:	call   a8260 <<horizon_world::chunk::BlockSection>::grow_uniform>
   a8b43:	jmp    a8ab1 <<horizon_world::chunk::BlockSection>::set+0x411>
   a8b48:	mov    rdi,rsi
   a8b4b:	mov    rsi,QWORD PTR [rsp+0x8]
   a8b50:	call   a9150 <<horizon_world::chunk::BlockSection>::collapse>
   a8b55:	mov    rdx,QWORD PTR [rsp]
   a8b59:	jmp    a88d2 <<horizon_world::chunk::BlockSection>::set+0x232>
   a8b5e:	lea    rdi,[rip+0xfffffffffffc1868]        # 6a3cd <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.4050793086170955592>
   a8b65:	mov    esi,0x19
   a8b6a:	jmp    a8b24 <<horizon_world::chunk::BlockSection>::set+0x484>
   a8b6c:	lea    rdi,[rip+0x6fecd]        # 118a40 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x110>
   a8b73:	call   QWORD PTR [rip+0x76c3f]        # 11f7b8 <_DYNAMIC+0x2f0>
   a8b79:	mov    rdi,rsi
   a8b7c:	mov    rsi,QWORD PTR [rsp+0x8]
   a8b81:	call   a9150 <<horizon_world::chunk::BlockSection>::collapse>
   a8b86:	mov    rcx,QWORD PTR [rsp]
   a8b8a:	jmp    a8aa8 <<horizon_world::chunk::BlockSection>::set+0x408>
   a8b8f:	lea    rdx,[rip+0x6fe1a]        # 1189b0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x80>
   a8b96:	mov    rdi,rax
   a8b99:	mov    rsi,rcx
   a8b9c:	call   QWORD PTR [rip+0x76bbe]        # 11f760 <_DYNAMIC+0x298>
   a8ba2:	lea    rdx,[rip+0x6fedf]        # 118a88 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x158>
   a8ba9:	mov    rsi,r10
   a8bac:	call   QWORD PTR [rip+0x76bae]        # 11f760 <_DYNAMIC+0x298>
   a8bb2:	lea    rdi,[rip+0x6fc7f]        # 118838 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x90>
   a8bb9:	call   QWORD PTR [rip+0x76bf9]        # 11f7b8 <_DYNAMIC+0x2f0>
   a8bbf:	lea    rdx,[rip+0x6feda]        # 118aa0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x170>
   a8bc6:	xor    edi,edi
   a8bc8:	xor    esi,esi
   a8bca:	call   QWORD PTR [rip+0x76b90]        # 11f760 <_DYNAMIC+0x298>
   a8bd0:	lea    rdi,[rip+0x6fda9]        # 118980 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x50>
   a8bd7:	call   QWORD PTR [rip+0x76ce3]        # 11f8c0 <_DYNAMIC+0x3f8>
   a8bdd:	lea    rdx,[rip+0x6ff4c]        # 118b30 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x200>
   a8be4:	mov    esi,0x21
   a8be9:	mov    rdi,rcx
   a8bec:	call   QWORD PTR [rip+0x76b6e]        # 11f760 <_DYNAMIC+0x298>
   a8bf2:	lea    rdx,[rip+0x6fe5f]        # 118a58 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x128>
   a8bf9:	mov    rdi,r8
   a8bfc:	mov    rsi,rax
   a8bff:	call   QWORD PTR [rip+0x76b5b]        # 11f760 <_DYNAMIC+0x298>
   a8c05:	lea    rdx,[rip+0x6fe64]        # 118a70 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x140>
   a8c0c:	mov    rsi,rax
   a8c0f:	call   QWORD PTR [rip+0x76b4b]        # 11f760 <_DYNAMIC+0x298>
   a8c15:	lea    rdx,[rip+0x6fbd4]        # 1187f0 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x48>
   a8c1c:	mov    rsi,rcx
   a8c1f:	call   QWORD PTR [rip+0x76b3b]        # 11f760 <_DYNAMIC+0x298>
   a8c25:	lea    rdx,[rip+0x6fdb4]        # 1189e0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0xb0>
   a8c2c:	mov    rdi,rax
   a8c2f:	mov    rsi,rcx
   a8c32:	call   QWORD PTR [rip+0x76b28]        # 11f760 <_DYNAMIC+0x298>
   a8c38:	lea    rdx,[rip+0x6fe19]        # 118a58 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x128>
   a8c3f:	mov    rsi,rax
   a8c42:	call   QWORD PTR [rip+0x76b18]        # 11f760 <_DYNAMIC+0x298>
   a8c48:	lea    rdx,[rip+0x6fe21]        # 118a70 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x140>
   a8c4f:	mov    rdi,r9
   a8c52:	mov    rsi,rax
   a8c55:	call   QWORD PTR [rip+0x76b05]        # 11f760 <_DYNAMIC+0x298>
   a8c5b:	lea    rdx,[rip+0x6fbbe]        # 118820 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x78>
   a8c62:	mov    rdi,r12
   a8c65:	mov    rsi,r10
   a8c68:	call   QWORD PTR [rip+0x76af2]        # 11f760 <_DYNAMIC+0x298>
