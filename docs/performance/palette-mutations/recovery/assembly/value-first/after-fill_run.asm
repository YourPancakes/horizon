
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b8700 <<horizon_world::chunk::BlockSection>::fill_run>:
   b8700:	push   rbp
   b8701:	push   r15
   b8703:	push   r14
   b8705:	push   r13
   b8707:	push   r12
   b8709:	push   rbx
   b870a:	sub    rsp,0xa8
   b8711:	mov    rbx,rdi
   b8714:	cmp    edx,0xf
   b8717:	ja     b8732 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b8719:	test   ecx,ecx
   b871b:	js     b8732 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b871d:	cmp    r8d,0xf
   b8721:	ja     b8732 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b8723:	test   r9d,r9d
   b8726:	jle    b8732 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   b8728:	lea    r14d,[r9+rcx*1]
   b872c:	cmp    r14d,0x10
   b8730:	jle    b87ab <<horizon_world::chunk::BlockSection>::fill_run+0xab>
   b8732:	call   QWORD PTR [rip+0x66fd8]        # 11f710 <_DYNAMIC+0x248>
   b8738:	mov    edi,0x1f
   b873d:	mov    esi,0x1
   b8742:	call   QWORD PTR [rip+0x66fd0]        # 11f718 <_DYNAMIC+0x250>
   b8748:	test   rax,rax
   b874b:	je     b8c5c <<horizon_world::chunk::BlockSection>::fill_run+0x55c>
   b8751:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffb1ef7]        # 6a64f <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.4612351100330651979+0x42>
   b8758:	movups XMMWORD PTR [rax+0xf],xmm0
   b875c:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffb1edd]        # 6a640 <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.4612351100330651979+0x33>
   b8763:	movups XMMWORD PTR [rax],xmm0
   b8766:	mov    QWORD PTR [rsp+0x48],0x1f
   b876f:	mov    QWORD PTR [rsp+0x50],rax
   b8774:	mov    QWORD PTR [rsp+0x58],0x1f
   b877d:	lea    rsi,[rsp+0x48]
   b8782:	mov    edi,0x15
   b8787:	call   QWORD PTR [rip+0x672f3]        # 11fa80 <_DYNAMIC+0x5b8>
   b878d:	mov    QWORD PTR [rbx+0x8],rax
   b8791:	mov    WORD PTR [rbx],0x1
   b8796:	mov    rax,rbx
   b8799:	add    rsp,0xa8
   b87a0:	pop    rbx
   b87a1:	pop    r12
   b87a3:	pop    r13
   b87a5:	pop    r14
   b87a7:	pop    r15
   b87a9:	pop    rbp
   b87aa:	ret
   b87ab:	mov    QWORD PTR [rsp+0x10],rcx
   b87b0:	mov    r15,r9
   b87b3:	mov    ecx,DWORD PTR [rsp+0xe0]
   b87ba:	dec    r14d
   b87bd:	movsxd r13,r14d
   b87c0:	shl    r13,0x8
   b87c4:	shl    r8d,0x4
   b87c8:	mov    QWORD PTR [rsp+0x18],r8
   b87cd:	lea    r12,[r8+r13*1]
   b87d1:	mov    ebp,edx
   b87d3:	or     r12,rbp
   b87d6:	lea    rdi,[rsp+0x48]
   b87db:	mov    QWORD PTR [rsp+0x8],rsi
   b87e0:	mov    rdx,r12
   b87e3:	call   QWORD PTR [rip+0x670b7]        # 11f8a0 <_DYNAMIC+0x3d8>
   b87e9:	cmp    DWORD PTR [rsp+0x48],0x1
   b87ee:	jne    b87f7 <<horizon_world::chunk::BlockSection>::fill_run+0xf7>
   b87f0:	mov    rax,QWORD PTR [rsp+0x50]
   b87f5:	jmp    b878d <<horizon_world::chunk::BlockSection>::fill_run+0x8d>
   b87f7:	mov    QWORD PTR [rsp+0x38],rbp
   b87fc:	mov    eax,DWORD PTR [rsp+0xe8]
   b8803:	xor    ebp,ebp
   b8805:	cmp    DWORD PTR [rsp+0x4c],eax
   b8809:	sete   bpl
   b880d:	mov    rax,r15
   b8810:	cmp    eax,0x1
   b8813:	je     b8c24 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   b8819:	mov    rax,QWORD PTR [rsp+0x8]
   b881e:	cmp    QWORD PTR [rax+0x48],0xffffffffffffffff
   b8823:	je     b8c24 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   b8829:	lea    rdx,[rax+0x48]
   b882d:	mov    rax,QWORD PTR [rax+0x88]
   b8834:	mov    esi,eax
   b8836:	add    esi,0xffffffff
   b8839:	setb   cl
   b883c:	shr    rax,0x20
   b8840:	cmp    DWORD PTR [rsp+0xe0],eax
   b8847:	sete   al
   b884a:	and    al,cl
   b884c:	movzx  edi,al
   b884f:	mov    QWORD PTR [rsp+0x30],rdx
   b8854:	mov    rcx,r12
   b8857:	call   b4210 <<core::option::Option<u32>>::unwrap_or_else::<<horizon_world::chunk::BlockSection>::fill_run::{closure#1}>>
   b885c:	mov    r11,QWORD PTR [rsp+0x8]
   b8861:	mov    ecx,eax
   b8863:	mov    rsi,QWORD PTR [r11+0x68]
   b8867:	test   rsi,rsi
   b886a:	je     b889c <<horizon_world::chunk::BlockSection>::fill_run+0x19c>
   b886c:	mov    edx,0x100
   b8871:	cmp    rsi,0x100
   b8878:	mov    r8,QWORD PTR [rsp+0x10]
   b887d:	mov    rdi,QWORD PTR [rsp+0x18]
   b8882:	ja     b888d <<horizon_world::chunk::BlockSection>::fill_run+0x18d>
   b8884:	mov    eax,0x100
   b8889:	xor    edx,edx
   b888b:	div    esi
   b888d:	test   rdx,rdx
   b8890:	sete   al
   b8893:	mov    DWORD PTR [rsp+0x28],eax
   b8897:	mov    rsi,r15
   b889a:	jmp    b88b1 <<horizon_world::chunk::BlockSection>::fill_run+0x1b1>
   b889c:	mov    DWORD PTR [rsp+0x28],0x0
   b88a4:	mov    rsi,r15
   b88a7:	mov    r8,QWORD PTR [rsp+0x10]
   b88ac:	mov    rdi,QWORD PTR [rsp+0x18]
   b88b1:	mov    rax,QWORD PTR [r11+0x88]
   b88b8:	mov    r9d,eax
   b88bb:	add    r9d,0xffffffff
   b88bf:	setb   dl
   b88c2:	shr    rax,0x20
   b88c6:	mov    r10d,DWORD PTR [rsp+0xe8]
   b88ce:	cmp    r10d,eax
   b88d1:	sete   al
   b88d4:	test   dl,al
   b88d6:	jne    b8985 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   b88dc:	mov    rdx,QWORD PTR [r11+0x10]
   b88e0:	cmp    rdx,0x11
   b88e4:	jae    b8947 <<horizon_world::chunk::BlockSection>::fill_run+0x247>
   b88e6:	mov    rax,QWORD PTR [r11+0x28]
   b88ea:	cmp    rdx,rax
   b88ed:	cmovb  rax,rdx
   b88f1:	mov    r9d,0xffffffff
   b88f7:	test   rax,rax
   b88fa:	je     b8985 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   b8900:	mov    r9,QWORD PTR [r11+0x8]
   b8904:	mov    r10,QWORD PTR [r11+0x20]
   b8908:	xor    edx,edx
   b890a:	jmp    b8914 <<horizon_world::chunk::BlockSection>::fill_run+0x214>
   b890c:	inc    rdx
   b890f:	cmp    rax,rdx
   b8912:	je     b897f <<horizon_world::chunk::BlockSection>::fill_run+0x27f>
   b8914:	mov    r15d,DWORD PTR [rsp+0xe8]
   b891c:	cmp    DWORD PTR [r9+rdx*4],r15d
   b8920:	jne    b890c <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   b8922:	cmp    WORD PTR [r10+rdx*2],0x0
   b8928:	je     b890c <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   b892a:	mov    eax,DWORD PTR [rsp+0xe8]
   b8931:	shl    rax,0x20
   b8935:	add    rax,rdx
   b8938:	inc    rax
   b893b:	mov    QWORD PTR [r11+0x88],rax
   b8942:	mov    r9d,edx
   b8945:	jmp    b8985 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   b8947:	mov    rdi,r11
   b894a:	mov    esi,DWORD PTR [rsp+0xe8]
   b8951:	mov    DWORD PTR [rsp+0x4],ecx
   b8955:	call   b68e0 <<horizon_world::chunk::BlockSection>::indexed_id>
   b895a:	mov    ecx,DWORD PTR [rsp+0x4]
   b895e:	mov    rdi,QWORD PTR [rsp+0x18]
   b8963:	mov    r8,QWORD PTR [rsp+0x10]
   b8968:	mov    rsi,r15
   b896b:	mov    r11,QWORD PTR [rsp+0x8]
   b8970:	and    al,0x1
   b8972:	xor    r9d,r9d
   b8975:	cmp    al,0x1
   b8977:	sbb    r9d,r9d
   b897a:	or     r9d,edx
   b897d:	jmp    b8985 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   b897f:	mov    r9d,0xffffffff
   b8985:	cmp    BYTE PTR [rsp+0x28],0x0
   b898a:	je     b8b6f <<horizon_world::chunk::BlockSection>::fill_run+0x46f>
   b8990:	mov    DWORD PTR [rsp+0x24],r9d
   b8995:	cmp    QWORD PTR [r11+0x48],0xffffffffffffffff
   b899a:	je     b8c32 <<horizon_world::chunk::BlockSection>::fill_run+0x532>
   b89a0:	lea    rdi,[rsp+0x48]
   b89a5:	mov    rsi,QWORD PTR [rsp+0x30]
   b89aa:	mov    rdx,r12
   b89ad:	mov    DWORD PTR [rsp+0x4],ecx
   b89b1:	call   b6720 <<horizon_core::storage::PackedStorage>::word_run>
   b89b6:	sub    r14d,DWORD PTR [rsp+0x10]
   b89bb:	test   r14d,r14d
   b89be:	jle    b8bef <<horizon_world::chunk::BlockSection>::fill_run+0x4ef>
   b89c4:	mov    r11,QWORD PTR [rsp+0x8]
   b89c9:	lea    rax,[r11+0x30]
   b89cd:	mov    QWORD PTR [rsp+0x98],rax
   b89d5:	mov    rsi,QWORD PTR [rsp+0x60]
   b89da:	mov    r15,QWORD PTR [rsp+0x48]
   b89df:	mov    r10,QWORD PTR [rsp+0x50]
   b89e4:	mov    rax,QWORD PTR [rsp+0x68]
   b89e9:	mov    QWORD PTR [rsp+0x10],rax
   b89ee:	not    rax
   b89f1:	mov    QWORD PTR [rsp+0x18],rax
   b89f6:	mov    eax,DWORD PTR [rsp+0x78]
   b89fa:	and    eax,0x3f
   b89fd:	mov    QWORD PTR [rsp+0x38],rax
   b8a02:	mov    rax,QWORD PTR [rsp+0x70]
   b8a07:	mov    QWORD PTR [rsp+0x28],rax
   b8a0c:	mov    r12,QWORD PTR [rsp+0x58]
   b8a11:	mov    rax,rsi
   b8a14:	neg    rax
   b8a17:	xor    r9d,r9d
   b8a1a:	mov    edx,DWORD PTR [rsp+0x4]
   b8a1e:	mov    r8d,DWORD PTR [rsp+0x24]
   b8a23:	mov    QWORD PTR [rsp+0x30],rax
   b8a28:	add    r12,rax
   b8a2b:	mov    r13d,r14d
   b8a2e:	cmp    r12,r10
   b8a31:	jae    b8c6c <<horizon_world::chunk::BlockSection>::fill_run+0x56c>
   b8a37:	mov    rax,QWORD PTR [r15+r12*8]
   b8a3b:	mov    r14,rax
   b8a3e:	and    r14,QWORD PTR [rsp+0x18]
   b8a43:	mov    rcx,QWORD PTR [rsp+0x38]
   b8a48:	shr    r14,cl
   b8a4b:	and    rax,QWORD PTR [rsp+0x10]
   b8a50:	or     rax,QWORD PTR [rsp+0x28]
   b8a55:	mov    QWORD PTR [r15+r12*8],rax
   b8a59:	cmp    edx,r14d
   b8a5c:	jne    b8a6b <<horizon_world::chunk::BlockSection>::fill_run+0x36b>
   b8a5e:	sub    r12,rsi
   b8a61:	dec    r13d
   b8a64:	jg     b8a2e <<horizon_world::chunk::BlockSection>::fill_run+0x32e>
   b8a66:	jmp    b8bfb <<horizon_world::chunk::BlockSection>::fill_run+0x4fb>
   b8a6b:	mov    QWORD PTR [rsp+0xa0],rsi
   b8a73:	mov    edi,r14d
   b8a76:	mov    rsi,QWORD PTR [r11+0x28]
   b8a7a:	cmp    rdi,rsi
   b8a7d:	jae    b8c9f <<horizon_world::chunk::BlockSection>::fill_run+0x59f>
   b8a83:	mov    rax,QWORD PTR [r11+0x20]
   b8a87:	xor    ecx,ecx
   b8a89:	cmp    r8d,r14d
   b8a8c:	sete   sil
   b8a90:	dec    WORD PTR [rax+rdi*2]
   b8a94:	jne    b8b47 <<horizon_world::chunk::BlockSection>::fill_run+0x447>
   b8a9a:	mov    QWORD PTR [rsp+0x90],rdi
   b8aa2:	mov    BYTE PTR [rsp+0x3],sil
   b8aa7:	mov    rsi,QWORD PTR [r11+0x40]
   b8aab:	cmp    rsi,QWORD PTR [r11+0x30]
   b8aaf:	jne    b8af9 <<horizon_world::chunk::BlockSection>::fill_run+0x3f9>
   b8ab1:	mov    rdi,QWORD PTR [rsp+0x98]
   b8ab9:	mov    DWORD PTR [rsp+0x44],r9d
   b8abe:	mov    QWORD PTR [rsp+0x88],r10
   b8ac6:	mov    QWORD PTR [rsp+0x80],rsi
   b8ace:	call   QWORD PTR [rip+0x67074]        # 11fb48 <_DYNAMIC+0x680>
   b8ad4:	mov    rsi,QWORD PTR [rsp+0x80]
   b8adc:	xor    ecx,ecx
   b8ade:	mov    r10,QWORD PTR [rsp+0x88]
   b8ae6:	mov    r9d,DWORD PTR [rsp+0x44]
   b8aeb:	mov    r8d,DWORD PTR [rsp+0x24]
   b8af0:	mov    edx,DWORD PTR [rsp+0x4]
   b8af4:	mov    r11,QWORD PTR [rsp+0x8]
   b8af9:	mov    rax,QWORD PTR [r11+0x38]
   b8afd:	mov    DWORD PTR [rax+rsi*4],r14d
   b8b01:	inc    rsi
   b8b04:	mov    QWORD PTR [r11+0x40],rsi
   b8b08:	mov    rsi,QWORD PTR [r11+0x10]
   b8b0c:	mov    rdi,QWORD PTR [rsp+0x90]
   b8b14:	cmp    rdi,rsi
   b8b17:	jae    b8cac <<horizon_world::chunk::BlockSection>::fill_run+0x5ac>
   b8b1d:	mov    rax,QWORD PTR [r11+0x8]
   b8b21:	mov    eax,DWORD PTR [rax+rdi*4]
   b8b24:	shl    rax,0x20
   b8b28:	inc    r14d
   b8b2b:	or     r14,rax
   b8b2e:	cmp    QWORD PTR [r11+0x88],r14
   b8b35:	movzx  esi,BYTE PTR [rsp+0x3]
   b8b3a:	jne    b8b47 <<horizon_world::chunk::BlockSection>::fill_run+0x447>
   b8b3c:	mov    QWORD PTR [r11+0x88],0x0
   b8b47:	inc    r9d
   b8b4a:	lea    r14d,[r13-0x1]
   b8b4e:	mov    cl,sil
   b8b51:	add    ebp,ecx
   b8b53:	cmp    r13d,0x1
   b8b57:	mov    rsi,QWORD PTR [rsp+0xa0]
   b8b5f:	mov    rax,QWORD PTR [rsp+0x30]
   b8b64:	jg     b8a28 <<horizon_world::chunk::BlockSection>::fill_run+0x328>
   b8b6a:	jmp    b8bfb <<horizon_world::chunk::BlockSection>::fill_run+0x4fb>
   b8b6f:	sub    r14d,r8d
   b8b72:	test   r14d,r14d
   b8b75:	jle    b8c24 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   b8b7b:	add    r13,QWORD PTR [rsp+0x38]
   b8b80:	lea    r14,[rdi+r13*1]
   b8b84:	add    r14,0xffffffffffffff00
   b8b8b:	mov    r15,QWORD PTR [rip+0x66d0e]        # 11f8a0 <_DYNAMIC+0x3d8>
   b8b92:	mov    r12d,DWORD PTR [rsp+0xe0]
   b8b9a:	mov    r13,rsi
   b8b9d:	lea    rdi,[rsp+0x48]
   b8ba2:	mov    rsi,r11
   b8ba5:	mov    rdx,r14
   b8ba8:	mov    ecx,r12d
   b8bab:	call   r15
   b8bae:	cmp    DWORD PTR [rsp+0x48],0x1
   b8bb3:	je     b87f0 <<horizon_world::chunk::BlockSection>::fill_run+0xf0>
   b8bb9:	mov    eax,DWORD PTR [rsp+0xe8]
   b8bc0:	mov    rcx,rax
   b8bc3:	cmp    r12d,ecx
   b8bc6:	setne  al
   b8bc9:	cmp    DWORD PTR [rsp+0x4c],ecx
   b8bcd:	sete   cl
   b8bd0:	and    cl,al
   b8bd2:	movzx  eax,cl
   b8bd5:	add    ebp,eax
   b8bd7:	add    r14,0xffffffffffffff00
   b8bde:	mov    rsi,r13
   b8be1:	dec    esi
   b8be3:	cmp    esi,0x1
   b8be6:	mov    r11,QWORD PTR [rsp+0x8]
   b8beb:	jg     b8b9a <<horizon_world::chunk::BlockSection>::fill_run+0x49a>
   b8bed:	jmp    b8c24 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   b8bef:	xor    r9d,r9d
   b8bf2:	mov    r11,QWORD PTR [rsp+0x8]
   b8bf7:	mov    edx,DWORD PTR [rsp+0x4]
   b8bfb:	mov    eax,edx
   b8bfd:	mov    rsi,QWORD PTR [r11+0x28]
   b8c01:	cmp    rsi,rax
   b8c04:	jbe    b8c7f <<horizon_world::chunk::BlockSection>::fill_run+0x57f>
   b8c06:	mov    rcx,QWORD PTR [r11+0x20]
   b8c0a:	add    WORD PTR [rcx+rax*2],r9w
   b8c0f:	mov    rsi,QWORD PTR [r11+0x28]
   b8c13:	cmp    rsi,rax
   b8c16:	jbe    b8c8f <<horizon_world::chunk::BlockSection>::fill_run+0x58f>
   b8c18:	mov    rcx,QWORD PTR [r11+0x20]
   b8c1c:	cmp    WORD PTR [rcx+rax*2],0x1000
   b8c22:	je     b8c4b <<horizon_world::chunk::BlockSection>::fill_run+0x54b>
   b8c24:	mov    WORD PTR [rbx+0x2],bp
   b8c28:	mov    WORD PTR [rbx],0x0
   b8c2d:	jmp    b8796 <<horizon_world::chunk::BlockSection>::fill_run+0x96>
   b8c32:	lea    rdi,[rip+0xfffffffffffb19ed]        # 6a626 <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.4612351100330651979+0x19>
   b8c39:	lea    rdx,[rip+0x601a0]        # 118de0 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x188>
   b8c40:	mov    esi,0x1a
   b8c45:	call   QWORD PTR [rip+0x66e55]        # 11faa0 <_DYNAMIC+0x5d8>
   b8c4b:	mov    rdi,r11
   b8c4e:	mov    esi,DWORD PTR [rsp+0xe0]
   b8c55:	call   b85a0 <<horizon_world::chunk::BlockSection>::collapse>
   b8c5a:	jmp    b8c24 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   b8c5c:	mov    edi,0x1
   b8c61:	mov    esi,0x1f
   b8c66:	call   QWORD PTR [rip+0x66a9c]        # 11f708 <_DYNAMIC+0x240>
   b8c6c:	lea    rdx,[rip+0x60005]        # 118c78 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x20>
   b8c73:	mov    rdi,r12
   b8c76:	mov    rsi,r10
   b8c79:	call   QWORD PTR [rip+0x66ae1]        # 11f760 <_DYNAMIC+0x298>
   b8c7f:	lea    rdx,[rip+0x60172]        # 118df8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x1a0>
   b8c86:	mov    rdi,rax
   b8c89:	call   QWORD PTR [rip+0x66ad1]        # 11f760 <_DYNAMIC+0x298>
   b8c8f:	lea    rdx,[rip+0x6017a]        # 118e10 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x1b8>
   b8c96:	mov    rdi,rax
   b8c99:	call   QWORD PTR [rip+0x66ac1]        # 11f760 <_DYNAMIC+0x298>
   b8c9f:	lea    rdx,[rip+0x60182]        # 118e28 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x1d0>
   b8ca6:	call   QWORD PTR [rip+0x66ab4]        # 11f760 <_DYNAMIC+0x298>
   b8cac:	lea    rdx,[rip+0x6018d]        # 118e40 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.4612351100330651979+0x1e8>
   b8cb3:	call   QWORD PTR [rip+0x66aa7]        # 11f760 <_DYNAMIC+0x298>
