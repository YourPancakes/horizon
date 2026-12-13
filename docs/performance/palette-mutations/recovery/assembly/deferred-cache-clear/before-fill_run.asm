
/workspace/scratch/385da34ebe58/world-deferred-cache-clear/before-block_section_mutation_bench:     file format elf64-x86-64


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
   b8732:	call   QWORD PTR [rip+0x67018]        # 11f750 <_DYNAMIC+0x248>
   b8738:	mov    edi,0x1f
   b873d:	mov    esi,0x1
   b8742:	call   QWORD PTR [rip+0x67010]        # 11f758 <_DYNAMIC+0x250>
   b8748:	test   rax,rax
   b874b:	je     b8c5f <<horizon_world::chunk::BlockSection>::fill_run+0x55f>
   b8751:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffb1ef7]        # 6a64f <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.12489435165675061240+0x42>
   b8758:	movups XMMWORD PTR [rax+0xf],xmm0
   b875c:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffb1edd]        # 6a640 <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.12489435165675061240+0x33>
   b8763:	movups XMMWORD PTR [rax],xmm0
   b8766:	mov    QWORD PTR [rsp+0x48],0x1f
   b876f:	mov    QWORD PTR [rsp+0x50],rax
   b8774:	mov    QWORD PTR [rsp+0x58],0x1f
   b877d:	lea    rsi,[rsp+0x48]
   b8782:	mov    edi,0x15
   b8787:	call   QWORD PTR [rip+0x67333]        # 11fac0 <_DYNAMIC+0x5b8>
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
   b87ab:	mov    QWORD PTR [rsp+0x18],rcx
   b87b0:	mov    r15,r9
   b87b3:	mov    ecx,DWORD PTR [rsp+0xe0]
   b87ba:	dec    r14d
   b87bd:	movsxd r13,r14d
   b87c0:	shl    r13,0x8
   b87c4:	shl    r8d,0x4
   b87c8:	mov    QWORD PTR [rsp+0x20],r8
   b87cd:	lea    r12,[r8+r13*1]
   b87d1:	mov    ebp,edx
   b87d3:	or     r12,rbp
   b87d6:	lea    rdi,[rsp+0x48]
   b87db:	mov    QWORD PTR [rsp+0x10],rsi
   b87e0:	mov    rdx,r12
   b87e3:	call   QWORD PTR [rip+0x670f7]        # 11f8e0 <_DYNAMIC+0x3d8>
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
   b8813:	je     b8c27 <<horizon_world::chunk::BlockSection>::fill_run+0x527>
   b8819:	mov    rax,QWORD PTR [rsp+0x10]
   b881e:	cmp    QWORD PTR [rax+0x48],0xffffffffffffffff
   b8823:	je     b8c27 <<horizon_world::chunk::BlockSection>::fill_run+0x527>
   b8829:	mov    esi,DWORD PTR [rax+0x8c]
   b882f:	add    esi,0xffffffff
   b8832:	setb   cl
   b8835:	mov    edx,DWORD PTR [rsp+0xe0]
   b883c:	cmp    DWORD PTR [rax+0x88],edx
   b8842:	lea    rdx,[rax+0x48]
   b8846:	sete   al
   b8849:	and    al,cl
   b884b:	movzx  edi,al
   b884e:	mov    QWORD PTR [rsp+0x30],rdx
   b8853:	mov    rcx,r12
   b8856:	call   b4210 <<core::option::Option<u32>>::unwrap_or_else::<<horizon_world::chunk::BlockSection>::fill_run::{closure#1}>>
   b885b:	mov    r11,QWORD PTR [rsp+0x10]
   b8860:	mov    ecx,eax
   b8862:	mov    rsi,QWORD PTR [r11+0x68]
   b8866:	test   rsi,rsi
   b8869:	je     b8898 <<horizon_world::chunk::BlockSection>::fill_run+0x198>
   b886b:	mov    edx,0x100
   b8870:	cmp    rsi,0x100
   b8877:	mov    r8,QWORD PTR [rsp+0x18]
   b887c:	mov    rdi,QWORD PTR [rsp+0x20]
   b8881:	ja     b888c <<horizon_world::chunk::BlockSection>::fill_run+0x18c>
   b8883:	mov    eax,0x100
   b8888:	xor    edx,edx
   b888a:	div    esi
   b888c:	test   rdx,rdx
   b888f:	sete   r10b
   b8893:	mov    rsi,r15
   b8896:	jmp    b88a8 <<horizon_world::chunk::BlockSection>::fill_run+0x1a8>
   b8898:	xor    r10d,r10d
   b889b:	mov    rsi,r15
   b889e:	mov    r8,QWORD PTR [rsp+0x18]
   b88a3:	mov    rdi,QWORD PTR [rsp+0x20]
   b88a8:	mov    r9d,DWORD PTR [r11+0x8c]
   b88af:	add    r9d,0xffffffff
   b88b3:	setb   al
   b88b6:	mov    edx,DWORD PTR [rsp+0xe8]
   b88bd:	cmp    DWORD PTR [r11+0x88],edx
   b88c4:	sete   dl
   b88c7:	test   dl,al
   b88c9:	jne    b898d <<horizon_world::chunk::BlockSection>::fill_run+0x28d>
   b88cf:	mov    rdx,QWORD PTR [r11+0x10]
   b88d3:	cmp    rdx,0x11
   b88d7:	jae    b8940 <<horizon_world::chunk::BlockSection>::fill_run+0x240>
   b88d9:	mov    rax,QWORD PTR [r11+0x28]
   b88dd:	cmp    rdx,rax
   b88e0:	cmovb  rax,rdx
   b88e4:	mov    r9d,0xffffffff
   b88ea:	test   rax,rax
   b88ed:	je     b898d <<horizon_world::chunk::BlockSection>::fill_run+0x28d>
   b88f3:	mov    DWORD PTR [rsp+0x4],r10d
   b88f8:	mov    r9,QWORD PTR [r11+0x8]
   b88fc:	mov    r10,QWORD PTR [r11+0x20]
   b8900:	xor    edx,edx
   b8902:	jmp    b890c <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   b8904:	inc    rdx
   b8907:	cmp    rax,rdx
   b890a:	je     b8982 <<horizon_world::chunk::BlockSection>::fill_run+0x282>
   b890c:	mov    r15d,DWORD PTR [rsp+0xe8]
   b8914:	cmp    DWORD PTR [r9+rdx*4],r15d
   b8918:	jne    b8904 <<horizon_world::chunk::BlockSection>::fill_run+0x204>
   b891a:	cmp    WORD PTR [r10+rdx*2],0x0
   b8920:	je     b8904 <<horizon_world::chunk::BlockSection>::fill_run+0x204>
   b8922:	lea    eax,[rdx+0x1]
   b8925:	mov    r9d,DWORD PTR [rsp+0xe8]
   b892d:	mov    DWORD PTR [r11+0x88],r9d
   b8934:	mov    DWORD PTR [r11+0x8c],eax
   b893b:	mov    r9d,edx
   b893e:	jmp    b8988 <<horizon_world::chunk::BlockSection>::fill_run+0x288>
   b8940:	mov    rdi,r11
   b8943:	mov    esi,DWORD PTR [rsp+0xe8]
   b894a:	mov    DWORD PTR [rsp+0xc],ecx
   b894e:	mov    DWORD PTR [rsp+0x4],r10d
   b8953:	call   b68e0 <<horizon_world::chunk::BlockSection>::indexed_id>
   b8958:	mov    r10d,DWORD PTR [rsp+0x4]
   b895d:	mov    ecx,DWORD PTR [rsp+0xc]
   b8961:	mov    rdi,QWORD PTR [rsp+0x20]
   b8966:	mov    r8,QWORD PTR [rsp+0x18]
   b896b:	mov    rsi,r15
   b896e:	mov    r11,QWORD PTR [rsp+0x10]
   b8973:	and    al,0x1
   b8975:	xor    r9d,r9d
   b8978:	cmp    al,0x1
   b897a:	sbb    r9d,r9d
   b897d:	or     r9d,edx
   b8980:	jmp    b898d <<horizon_world::chunk::BlockSection>::fill_run+0x28d>
   b8982:	mov    r9d,0xffffffff
   b8988:	mov    r10d,DWORD PTR [rsp+0x4]
   b898d:	test   r10b,r10b
   b8990:	je     b8b75 <<horizon_world::chunk::BlockSection>::fill_run+0x475>
   b8996:	mov    DWORD PTR [rsp+0x4],r9d
   b899b:	cmp    QWORD PTR [r11+0x48],0xffffffffffffffff
   b89a0:	je     b8c35 <<horizon_world::chunk::BlockSection>::fill_run+0x535>
   b89a6:	lea    rdi,[rsp+0x48]
   b89ab:	mov    rsi,QWORD PTR [rsp+0x30]
   b89b0:	mov    rdx,r12
   b89b3:	mov    DWORD PTR [rsp+0xc],ecx
   b89b7:	call   b6720 <<horizon_core::storage::PackedStorage>::word_run>
   b89bc:	sub    r14d,DWORD PTR [rsp+0x18]
   b89c1:	test   r14d,r14d
   b89c4:	jle    b8bf2 <<horizon_world::chunk::BlockSection>::fill_run+0x4f2>
   b89ca:	mov    r11,QWORD PTR [rsp+0x10]
   b89cf:	lea    rax,[r11+0x30]
   b89d3:	mov    QWORD PTR [rsp+0x90],rax
   b89db:	mov    rsi,QWORD PTR [rsp+0x60]
   b89e0:	mov    r15,QWORD PTR [rsp+0x48]
   b89e5:	mov    r10,QWORD PTR [rsp+0x50]
   b89ea:	mov    rax,QWORD PTR [rsp+0x68]
   b89ef:	mov    QWORD PTR [rsp+0x18],rax
   b89f4:	not    rax
   b89f7:	mov    QWORD PTR [rsp+0x20],rax
   b89fc:	mov    eax,DWORD PTR [rsp+0x78]
   b8a00:	and    eax,0x3f
   b8a03:	mov    QWORD PTR [rsp+0x38],rax
   b8a08:	mov    rax,QWORD PTR [rsp+0x70]
   b8a0d:	mov    QWORD PTR [rsp+0x30],rax
   b8a12:	mov    r12,QWORD PTR [rsp+0x58]
   b8a17:	mov    rax,rsi
   b8a1a:	neg    rax
   b8a1d:	xor    r9d,r9d
   b8a20:	mov    edx,DWORD PTR [rsp+0xc]
   b8a24:	mov    r8d,DWORD PTR [rsp+0x4]
   b8a29:	mov    QWORD PTR [rsp+0xa0],rax
   b8a31:	add    r12,rax
   b8a34:	mov    r13d,r14d
   b8a37:	cmp    r12,r10
   b8a3a:	jae    b8c6f <<horizon_world::chunk::BlockSection>::fill_run+0x56f>
   b8a40:	mov    rax,QWORD PTR [r15+r12*8]
   b8a44:	mov    r14,rax
   b8a47:	and    r14,QWORD PTR [rsp+0x20]
   b8a4c:	mov    rcx,QWORD PTR [rsp+0x38]
   b8a51:	shr    r14,cl
   b8a54:	and    rax,QWORD PTR [rsp+0x18]
   b8a59:	or     rax,QWORD PTR [rsp+0x30]
   b8a5e:	mov    QWORD PTR [r15+r12*8],rax
   b8a62:	cmp    edx,r14d
   b8a65:	jne    b8a74 <<horizon_world::chunk::BlockSection>::fill_run+0x374>
   b8a67:	sub    r12,rsi
   b8a6a:	dec    r13d
   b8a6d:	jg     b8a37 <<horizon_world::chunk::BlockSection>::fill_run+0x337>
   b8a6f:	jmp    b8bfe <<horizon_world::chunk::BlockSection>::fill_run+0x4fe>
   b8a74:	mov    QWORD PTR [rsp+0x98],rsi
   b8a7c:	mov    edi,r14d
   b8a7f:	mov    rsi,QWORD PTR [r11+0x28]
   b8a83:	cmp    rdi,rsi
   b8a86:	jae    b8ca2 <<horizon_world::chunk::BlockSection>::fill_run+0x5a2>
   b8a8c:	mov    rax,QWORD PTR [r11+0x20]
   b8a90:	xor    ecx,ecx
   b8a92:	cmp    r8d,r14d
   b8a95:	sete   BYTE PTR [rsp+0xb]
   b8a9a:	dec    WORD PTR [rax+rdi*2]
   b8a9e:	jne    b8b46 <<horizon_world::chunk::BlockSection>::fill_run+0x446>
   b8aa4:	mov    QWORD PTR [rsp+0x28],rdi
   b8aa9:	mov    rsi,QWORD PTR [r11+0x40]
   b8aad:	cmp    rsi,QWORD PTR [r11+0x30]
   b8ab1:	jne    b8afb <<horizon_world::chunk::BlockSection>::fill_run+0x3fb>
   b8ab3:	mov    rdi,QWORD PTR [rsp+0x90]
   b8abb:	mov    DWORD PTR [rsp+0x44],r9d
   b8ac0:	mov    QWORD PTR [rsp+0x88],r10
   b8ac8:	mov    QWORD PTR [rsp+0x80],rsi
   b8ad0:	call   QWORD PTR [rip+0x670b2]        # 11fb88 <_DYNAMIC+0x680>
   b8ad6:	mov    rsi,QWORD PTR [rsp+0x80]
   b8ade:	xor    ecx,ecx
   b8ae0:	mov    r10,QWORD PTR [rsp+0x88]
   b8ae8:	mov    r9d,DWORD PTR [rsp+0x44]
   b8aed:	mov    r8d,DWORD PTR [rsp+0x4]
   b8af2:	mov    edx,DWORD PTR [rsp+0xc]
   b8af6:	mov    r11,QWORD PTR [rsp+0x10]
   b8afb:	mov    rax,QWORD PTR [r11+0x38]
   b8aff:	mov    DWORD PTR [rax+rsi*4],r14d
   b8b03:	inc    rsi
   b8b06:	mov    QWORD PTR [r11+0x40],rsi
   b8b0a:	mov    rsi,QWORD PTR [r11+0x10]
   b8b0e:	cmp    QWORD PTR [rsp+0x28],rsi
   b8b13:	jae    b8caf <<horizon_world::chunk::BlockSection>::fill_run+0x5af>
   b8b19:	lea    eax,[r14+0x1]
   b8b1d:	cmp    DWORD PTR [r11+0x8c],eax
   b8b24:	mov    rsi,QWORD PTR [rsp+0x28]
   b8b29:	jne    b8b46 <<horizon_world::chunk::BlockSection>::fill_run+0x446>
   b8b2b:	mov    rax,QWORD PTR [r11+0x8]
   b8b2f:	mov    eax,DWORD PTR [rax+rsi*4]
   b8b32:	cmp    DWORD PTR [r11+0x88],eax
   b8b39:	jne    b8b46 <<horizon_world::chunk::BlockSection>::fill_run+0x446>
   b8b3b:	mov    QWORD PTR [r11+0x88],0x0
   b8b46:	inc    r9d
   b8b49:	lea    r14d,[r13-0x1]
   b8b4d:	movzx  eax,BYTE PTR [rsp+0xb]
   b8b52:	mov    cl,al
   b8b54:	add    ebp,ecx
   b8b56:	cmp    r13d,0x1
   b8b5a:	mov    rsi,QWORD PTR [rsp+0x98]
   b8b62:	mov    rax,QWORD PTR [rsp+0xa0]
   b8b6a:	jg     b8a31 <<horizon_world::chunk::BlockSection>::fill_run+0x331>
   b8b70:	jmp    b8bfe <<horizon_world::chunk::BlockSection>::fill_run+0x4fe>
   b8b75:	sub    r14d,r8d
   b8b78:	test   r14d,r14d
   b8b7b:	jle    b8c27 <<horizon_world::chunk::BlockSection>::fill_run+0x527>
   b8b81:	add    r13,QWORD PTR [rsp+0x38]
   b8b86:	lea    r14,[rdi+r13*1]
   b8b8a:	add    r14,0xffffffffffffff00
   b8b91:	mov    r15,QWORD PTR [rip+0x66d48]        # 11f8e0 <_DYNAMIC+0x3d8>
   b8b98:	mov    r12d,DWORD PTR [rsp+0xe0]
   b8ba0:	mov    r13,rsi
   b8ba3:	lea    rdi,[rsp+0x48]
   b8ba8:	mov    rsi,r11
   b8bab:	mov    rdx,r14
   b8bae:	mov    ecx,r12d
   b8bb1:	call   r15
   b8bb4:	cmp    DWORD PTR [rsp+0x48],0x1
   b8bb9:	je     b87f0 <<horizon_world::chunk::BlockSection>::fill_run+0xf0>
   b8bbf:	mov    ecx,DWORD PTR [rsp+0xe8]
   b8bc6:	cmp    r12d,ecx
   b8bc9:	setne  al
   b8bcc:	cmp    DWORD PTR [rsp+0x4c],ecx
   b8bd0:	sete   cl
   b8bd3:	and    cl,al
   b8bd5:	movzx  eax,cl
   b8bd8:	add    ebp,eax
   b8bda:	add    r14,0xffffffffffffff00
   b8be1:	mov    rsi,r13
   b8be4:	dec    esi
   b8be6:	cmp    esi,0x1
   b8be9:	mov    r11,QWORD PTR [rsp+0x10]
   b8bee:	jg     b8ba0 <<horizon_world::chunk::BlockSection>::fill_run+0x4a0>
   b8bf0:	jmp    b8c27 <<horizon_world::chunk::BlockSection>::fill_run+0x527>
   b8bf2:	xor    r9d,r9d
   b8bf5:	mov    r11,QWORD PTR [rsp+0x10]
   b8bfa:	mov    edx,DWORD PTR [rsp+0xc]
   b8bfe:	mov    eax,edx
   b8c00:	mov    rsi,QWORD PTR [r11+0x28]
   b8c04:	cmp    rsi,rax
   b8c07:	jbe    b8c82 <<horizon_world::chunk::BlockSection>::fill_run+0x582>
   b8c09:	mov    rcx,QWORD PTR [r11+0x20]
   b8c0d:	add    WORD PTR [rcx+rax*2],r9w
   b8c12:	mov    rsi,QWORD PTR [r11+0x28]
   b8c16:	cmp    rsi,rax
   b8c19:	jbe    b8c92 <<horizon_world::chunk::BlockSection>::fill_run+0x592>
   b8c1b:	mov    rcx,QWORD PTR [r11+0x20]
   b8c1f:	cmp    WORD PTR [rcx+rax*2],0x1000
   b8c25:	je     b8c4e <<horizon_world::chunk::BlockSection>::fill_run+0x54e>
   b8c27:	mov    WORD PTR [rbx+0x2],bp
   b8c2b:	mov    WORD PTR [rbx],0x0
   b8c30:	jmp    b8796 <<horizon_world::chunk::BlockSection>::fill_run+0x96>
   b8c35:	lea    rdi,[rip+0xfffffffffffb19ea]        # 6a626 <anon.0b784fbe224dac33946d733abab70e4a.438.llvm.12489435165675061240+0x19>
   b8c3c:	lea    rdx,[rip+0x601dd]        # 118e20 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x188>
   b8c43:	mov    esi,0x1a
   b8c48:	call   QWORD PTR [rip+0x66e92]        # 11fae0 <_DYNAMIC+0x5d8>
   b8c4e:	mov    rdi,r11
   b8c51:	mov    esi,DWORD PTR [rsp+0xe0]
   b8c58:	call   b85a0 <<horizon_world::chunk::BlockSection>::collapse>
   b8c5d:	jmp    b8c27 <<horizon_world::chunk::BlockSection>::fill_run+0x527>
   b8c5f:	mov    edi,0x1
   b8c64:	mov    esi,0x1f
   b8c69:	call   QWORD PTR [rip+0x66ad9]        # 11f748 <_DYNAMIC+0x240>
   b8c6f:	lea    rdx,[rip+0x60042]        # 118cb8 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x20>
   b8c76:	mov    rdi,r12
   b8c79:	mov    rsi,r10
   b8c7c:	call   QWORD PTR [rip+0x66b1e]        # 11f7a0 <_DYNAMIC+0x298>
   b8c82:	lea    rdx,[rip+0x601af]        # 118e38 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x1a0>
   b8c89:	mov    rdi,rax
   b8c8c:	call   QWORD PTR [rip+0x66b0e]        # 11f7a0 <_DYNAMIC+0x298>
   b8c92:	lea    rdx,[rip+0x601b7]        # 118e50 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x1b8>
   b8c99:	mov    rdi,rax
   b8c9c:	call   QWORD PTR [rip+0x66afe]        # 11f7a0 <_DYNAMIC+0x298>
   b8ca2:	lea    rdx,[rip+0x601bf]        # 118e68 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x1d0>
   b8ca9:	call   QWORD PTR [rip+0x66af1]        # 11f7a0 <_DYNAMIC+0x298>
   b8caf:	lea    rdx,[rip+0x601ca]        # 118e80 <anon.0b784fbe224dac33946d733abab70e4a.370.llvm.12489435165675061240+0x1e8>
   b8cb6:	mov    rdi,QWORD PTR [rsp+0x28]
   b8cbb:	call   QWORD PTR [rip+0x66adf]        # 11f7a0 <_DYNAMIC+0x298>
