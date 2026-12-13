
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000a7630 <<horizon_world::chunk::BlockSection>::set_indexed>:
   a7630:	push   rbp
   a7631:	push   r15
   a7633:	push   r14
   a7635:	push   r13
   a7637:	push   r12
   a7639:	push   rbx
   a763a:	sub    rsp,0x48
   a763e:	mov    ebp,r9d
   a7641:	mov    r10d,r8d
   a7644:	mov    r9,rcx
   a7647:	mov    r14,rsi
   a764a:	mov    r12,rdi
   a764d:	mov    r11d,DWORD PTR [rsp+0x88]
   a7655:	mov    rdi,QWORD PTR [rsi+0x90]
   a765c:	test   rdi,rdi
   a765f:	jne    a7678 <<horizon_world::chunk::BlockSection>::set_indexed+0x48>
   a7661:	mov    rax,QWORD PTR [r14+0x80]
   a7668:	mov    ecx,r11d
   a766b:	mov    rax,QWORD PTR [rax]
   a766e:	cmp    QWORD PTR [rax+0x20],rcx
   a7672:	jbe    a7bbe <<horizon_world::chunk::BlockSection>::set_indexed+0x58e>
   a7678:	mov    rax,QWORD PTR [r14+0x88]
   a767f:	mov    r15d,eax
   a7682:	add    r15d,0xffffffff
   a7686:	setb   cl
   a7689:	shr    rax,0x20
   a768d:	cmp    r11d,eax
   a7690:	sete   al
   a7693:	mov    r13d,ebp
   a7696:	test   cl,al
   a7698:	jne    a7a25 <<horizon_world::chunk::BlockSection>::set_indexed+0x3f5>
   a769e:	mov    QWORD PTR [rsp+0x30],rdx
   a76a3:	mov    QWORD PTR [rsp+0x20],rbp
   a76a8:	mov    QWORD PTR [rsp+0x10],r12
   a76ad:	mov    r12,QWORD PTR [r14+0x8]
   a76b1:	mov    rbp,QWORD PTR [r14+0x10]
   a76b5:	mov    rax,QWORD PTR [r14+0x20]
   a76b9:	mov    QWORD PTR [rsp],rax
   a76bd:	mov    rax,QWORD PTR [r14+0x28]
   a76c1:	mov    QWORD PTR [rsp+0x8],rax
   a76c6:	test   rdi,rdi
   a76c9:	je     a7af7 <<horizon_world::chunk::BlockSection>::set_indexed+0x4c7>
   a76cf:	mov    rsi,QWORD PTR [rdi+0x8]
   a76d3:	mov    r15d,r11d
   a76d6:	movabs rbx,0xf1357aea2e62a9c5
   a76e0:	mov    rax,r15
   a76e3:	imul   rax,rbx
   a76e7:	rol    rax,0x1a
   a76eb:	lea    rcx,[rsi-0x1]
   a76ef:	and    rax,rcx
   a76f2:	mov    r8,rsi
   a76f5:	sub    r8,0x1
   a76f9:	jb     a7c46 <<horizon_world::chunk::BlockSection>::set_indexed+0x616>
   a76ff:	mov    rdx,QWORD PTR [rdi]
   a7702:	movzx  ecx,WORD PTR [rdx+rax*2]
   a7706:	test   cx,cx
   a7709:	je     a7733 <<horizon_world::chunk::BlockSection>::set_indexed+0x103>
   a770b:	nop    DWORD PTR [rax+rax*1+0x0]
   a7710:	dec    ecx
   a7712:	movzx  ecx,cx
   a7715:	cmp    rbp,rcx
   a7718:	jbe    a7be9 <<horizon_world::chunk::BlockSection>::set_indexed+0x5b9>
   a771e:	cmp    DWORD PTR [r12+rcx*4],r11d
   a7722:	je     a7733 <<horizon_world::chunk::BlockSection>::set_indexed+0x103>
   a7724:	inc    rax
   a7727:	and    rax,r8
   a772a:	movzx  ecx,WORD PTR [rdx+rax*2]
   a772e:	test   cx,cx
   a7731:	jne    a7710 <<horizon_world::chunk::BlockSection>::set_indexed+0xe0>
   a7733:	cmp    rax,rsi
   a7736:	jae    a7c58 <<horizon_world::chunk::BlockSection>::set_indexed+0x628>
   a773c:	movzx  eax,WORD PTR [rdx+rax*2]
   a7740:	mov    ecx,eax
   a7742:	sub    cx,0x1
   a7746:	jb     a77b8 <<horizon_world::chunk::BlockSection>::set_indexed+0x188>
   a7748:	mov    QWORD PTR [rsp+0x18],r13
   a774d:	mov    r13,r15
   a7750:	movzx  r15d,cx
   a7754:	mov    rsi,QWORD PTR [rsp+0x8]
   a7759:	cmp    rsi,r15
   a775c:	jbe    a7c78 <<horizon_world::chunk::BlockSection>::set_indexed+0x648>
   a7762:	mov    rcx,QWORD PTR [rsp]
   a7766:	cmp    WORD PTR [rcx+r15*2],0x0
   a776c:	je     a7790 <<horizon_world::chunk::BlockSection>::set_indexed+0x160>
   a776e:	shl    r13,0x20
   a7772:	or     r13,rax
   a7775:	mov    QWORD PTR [r14+0x88],r13
   a777c:	mov    r12,QWORD PTR [rsp+0x10]
   a7781:	mov    rbp,QWORD PTR [rsp+0x20]
   a7786:	mov    r13,QWORD PTR [rsp+0x18]
   a778b:	jmp    a7a25 <<horizon_world::chunk::BlockSection>::set_indexed+0x3f5>
   a7790:	mov    esi,r11d
   a7793:	mov    rdx,r12
   a7796:	mov    rcx,rbp
   a7799:	mov    ebp,r11d
   a779c:	mov    r15,r9
   a779f:	mov    r12d,r10d
   a77a2:	call   b1680 <<horizon_core::paletted::index::PaletteIndex>::remove::<horizon_world::chunk::id_in<true>::{closure#2}>>
   a77a7:	mov    r10d,r12d
   a77aa:	mov    r9,r15
   a77ad:	mov    r11d,ebp
   a77b0:	mov    r15,r13
   a77b3:	mov    r13,QWORD PTR [rsp+0x18]
   a77b8:	mov    rax,QWORD PTR [r14+0x80]
   a77bf:	mov    rax,QWORD PTR [rax]
   a77c2:	cmp    QWORD PTR [rax+0x20],r15
   a77c6:	jbe    a7bd1 <<horizon_world::chunk::BlockSection>::set_indexed+0x5a1>
   a77cc:	mov    rsi,QWORD PTR [r14+0x28]
   a77d0:	cmp    rsi,r13
   a77d3:	mov    r12,QWORD PTR [rsp+0x10]
   a77d8:	jbe    a7c68 <<horizon_world::chunk::BlockSection>::set_indexed+0x638>
   a77de:	mov    rax,QWORD PTR [r14+0x20]
   a77e2:	cmp    WORD PTR [rax+r13*2],0x1
   a77e8:	mov    rbp,QWORD PTR [rsp+0x20]
   a77ed:	jne    a7854 <<horizon_world::chunk::BlockSection>::set_indexed+0x224>
   a77ef:	mov    rdi,QWORD PTR [r14+0x90]
   a77f6:	test   rdi,rdi
   a77f9:	je     a7810 <<horizon_world::chunk::BlockSection>::set_indexed+0x1e0>
   a77fb:	mov    esi,DWORD PTR [rsp+0x80]
   a7802:	mov    rdx,r14
   a7805:	mov    ebx,r11d
   a7808:	call   b1360 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#0}>>
   a780d:	mov    r11d,ebx
   a7810:	mov    rsi,QWORD PTR [r14+0x10]
   a7814:	cmp    rsi,r13
   a7817:	jbe    a7c88 <<horizon_world::chunk::BlockSection>::set_indexed+0x658>
   a781d:	mov    rax,QWORD PTR [r14+0x8]
   a7821:	mov    DWORD PTR [rax+r13*4],r11d
   a7825:	mov    rdi,QWORD PTR [r14+0x90]
   a782c:	test   rdi,rdi
   a782f:	je     a783f <<horizon_world::chunk::BlockSection>::set_indexed+0x20f>
   a7831:	mov    rsi,r13
   a7834:	mov    edx,r11d
   a7837:	mov    rcx,r14
   a783a:	call   b1100 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#1}>>
   a783f:	shl    r15,0x20
   a7843:	inc    ebp
   a7845:	or     rbp,r15
   a7848:	mov    QWORD PTR [r14+0x88],rbp
   a784f:	jmp    a7ad6 <<horizon_world::chunk::BlockSection>::set_indexed+0x4a6>
   a7854:	mov    rax,QWORD PTR [r14+0x40]
   a7858:	test   rax,rax
   a785b:	mov    QWORD PTR [rsp+0x28],r15
   a7860:	je     a7b4b <<horizon_world::chunk::BlockSection>::set_indexed+0x51b>
   a7866:	lea    rcx,[rax-0x1]
   a786a:	mov    QWORD PTR [r14+0x40],rcx
   a786e:	mov    rsi,QWORD PTR [r14+0x10]
   a7872:	mov    rcx,QWORD PTR [r14+0x38]
   a7876:	mov    r15d,DWORD PTR [rcx+rax*4-0x4]
   a787b:	mov    rdi,QWORD PTR [r14+0x90]
   a7882:	test   rdi,rdi
   a7885:	je     a794d <<horizon_world::chunk::BlockSection>::set_indexed+0x31d>
   a788b:	mov    DWORD PTR [rsp+0x8],r10d
   a7890:	cmp    rsi,r15
   a7893:	jbe    a7c98 <<horizon_world::chunk::BlockSection>::set_indexed+0x668>
   a7899:	mov    QWORD PTR [rsp],r9
   a789d:	mov    rdx,QWORD PTR [r14+0x8]
   a78a1:	mov    eax,DWORD PTR [rdx+r15*4]
   a78a5:	mov    rcx,QWORD PTR [rdi+0x8]
   a78a9:	imul   rbx,rax
   a78ad:	rol    rbx,0x1a
   a78b1:	lea    r8,[rcx-0x1]
   a78b5:	and    rbx,r8
   a78b8:	mov    r10,rcx
   a78bb:	sub    r10,0x1
   a78bf:	jb     a7ca8 <<horizon_world::chunk::BlockSection>::set_indexed+0x678>
   a78c5:	mov    r9,QWORD PTR [rdi]
   a78c8:	movzx  r8d,WORD PTR [r9+rbx*2]
   a78cd:	test   r8w,r8w
   a78d1:	je     a7907 <<horizon_world::chunk::BlockSection>::set_indexed+0x2d7>
   a78d3:	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   a78e0:	dec    r8d
   a78e3:	movzx  r8d,r8w
   a78e7:	cmp    rsi,r8
   a78ea:	jbe    a7c09 <<horizon_world::chunk::BlockSection>::set_indexed+0x5d9>
   a78f0:	cmp    DWORD PTR [rdx+r8*4],eax
   a78f4:	je     a7907 <<horizon_world::chunk::BlockSection>::set_indexed+0x2d7>
   a78f6:	inc    rbx
   a78f9:	and    rbx,r10
   a78fc:	movzx  r8d,WORD PTR [r9+rbx*2]
   a7901:	test   r8w,r8w
   a7905:	jne    a78e0 <<horizon_world::chunk::BlockSection>::set_indexed+0x2b0>
   a7907:	cmp    rbx,rcx
   a790a:	jae    a7cba <<horizon_world::chunk::BlockSection>::set_indexed+0x68a>
   a7910:	movzx  ecx,WORD PTR [r9+rbx*2]
   a7915:	add    cx,0xffff
   a7919:	mov    r10d,DWORD PTR [rsp+0x8]
   a791e:	jae    a7b2e <<horizon_world::chunk::BlockSection>::set_indexed+0x4fe>
   a7924:	movzx  ecx,cx
   a7927:	cmp    r15d,ecx
   a792a:	mov    r9,QWORD PTR [rsp]
   a792e:	jne    a794d <<horizon_world::chunk::BlockSection>::set_indexed+0x31d>
   a7930:	mov    esi,eax
   a7932:	mov    rdx,r14
   a7935:	mov    ebx,r11d
   a7938:	call   b14f0 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#3}>>
   a793d:	mov    r10d,DWORD PTR [rsp+0x8]
   a7942:	mov    r9,QWORD PTR [rsp]
   a7946:	mov    r11d,ebx
   a7949:	mov    rsi,QWORD PTR [r14+0x10]
   a794d:	cmp    rsi,r15
   a7950:	jbe    a7b3b <<horizon_world::chunk::BlockSection>::set_indexed+0x50b>
   a7956:	mov    rax,QWORD PTR [r14+0x8]
   a795a:	mov    DWORD PTR [rax+r15*4],r11d
   a795e:	mov    rcx,QWORD PTR [rsp+0x28]
   a7963:	shl    rcx,0x20
   a7967:	lea    eax,[r15+0x1]
   a796b:	or     rax,rcx
   a796e:	mov    QWORD PTR [r14+0x88],rax
   a7975:	mov    rdi,QWORD PTR [r14+0x90]
   a797c:	test   rdi,rdi
   a797f:	je     a7a25 <<horizon_world::chunk::BlockSection>::set_indexed+0x3f5>
   a7985:	mov    DWORD PTR [rsp+0x8],r10d
   a798a:	mov    QWORD PTR [rsp],r9
   a798e:	mov    rbx,QWORD PTR [r14+0x10]
   a7992:	call   QWORD PTR [rip+0x78248]        # 11fbe0 <_DYNAMIC+0x718>
   a7998:	mov    rdi,QWORD PTR [r14+0x90]
   a799f:	cmp    rbx,rax
   a79a2:	jbe    a79f9 <<horizon_world::chunk::BlockSection>::set_indexed+0x3c9>
   a79a4:	test   rdi,rdi
   a79a7:	mov    r11d,DWORD PTR [rsp+0x88]
   a79af:	je     a79ec <<horizon_world::chunk::BlockSection>::set_indexed+0x3bc>
   a79b1:	mov    rsi,QWORD PTR [rdi+0x8]
   a79b5:	test   rsi,rsi
   a79b8:	je     a79d4 <<horizon_world::chunk::BlockSection>::set_indexed+0x3a4>
   a79ba:	mov    rax,QWORD PTR [rdi]
   a79bd:	add    rsi,rsi
   a79c0:	mov    edx,0x2
   a79c5:	mov    rbx,rdi
   a79c8:	mov    rdi,rax
   a79cb:	call   QWORD PTR [rip+0x77d27]        # 11f6f8 <_DYNAMIC+0x230>
   a79d1:	mov    rdi,rbx
   a79d4:	mov    esi,0x18
   a79d9:	mov    edx,0x8
   a79de:	call   QWORD PTR [rip+0x77d14]        # 11f6f8 <_DYNAMIC+0x230>
   a79e4:	mov    r11d,DWORD PTR [rsp+0x88]
   a79ec:	mov    QWORD PTR [r14+0x90],0x0
   a79f7:	jmp    a7a1c <<horizon_world::chunk::BlockSection>::set_indexed+0x3ec>
   a79f9:	test   rdi,rdi
   a79fc:	mov    r11d,DWORD PTR [rsp+0x88]
   a7a04:	je     a7a1c <<horizon_world::chunk::BlockSection>::set_indexed+0x3ec>
   a7a06:	mov    esi,r15d
   a7a09:	mov    edx,r11d
   a7a0c:	mov    rcx,r14
   a7a0f:	call   b0fd0 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#5}>>
   a7a14:	mov    r11d,DWORD PTR [rsp+0x88]
   a7a1c:	mov    r9,QWORD PTR [rsp]
   a7a20:	mov    r10d,DWORD PTR [rsp+0x8]
   a7a25:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   a7a2a:	je     a7ba1 <<horizon_world::chunk::BlockSection>::set_indexed+0x571>
   a7a30:	mov    rsi,QWORD PTR [r14+0x58]
   a7a34:	cmp    r9,rsi
   a7a37:	jae    a7c19 <<horizon_world::chunk::BlockSection>::set_indexed+0x5e9>
   a7a3d:	mov    rax,QWORD PTR [r14+0x50]
   a7a41:	mov    rdx,QWORD PTR [r14+0x70]
   a7a45:	mov    ecx,r10d
   a7a48:	shl    rdx,cl
   a7a4b:	not    rdx
   a7a4e:	and    rdx,QWORD PTR [rax+r9*8]
   a7a52:	mov    edi,r15d
   a7a55:	mov    rsi,rdi
   a7a58:	shl    rsi,cl
   a7a5b:	or     rsi,rdx
   a7a5e:	mov    QWORD PTR [rax+r9*8],rsi
   a7a62:	mov    rsi,QWORD PTR [r14+0x28]
   a7a66:	cmp    rsi,r13
   a7a69:	jbe    a7c29 <<horizon_world::chunk::BlockSection>::set_indexed+0x5f9>
   a7a6f:	mov    rcx,QWORD PTR [r14+0x20]
   a7a73:	movzx  eax,WORD PTR [rcx+r13*2]
   a7a78:	dec    eax
   a7a7a:	mov    WORD PTR [rcx+r13*2],ax
   a7a7f:	mov    rsi,QWORD PTR [r14+0x28]
   a7a83:	cmp    rsi,rdi
   a7a86:	jbe    a7c39 <<horizon_world::chunk::BlockSection>::set_indexed+0x609>
   a7a8c:	mov    rcx,QWORD PTR [r14+0x20]
   a7a90:	movzx  ebx,WORD PTR [rcx+rdi*2]
   a7a94:	inc    ebx
   a7a96:	mov    WORD PTR [rcx+rdi*2],bx
   a7a9a:	test   ax,ax
   a7a9d:	jne    a7ac8 <<horizon_world::chunk::BlockSection>::set_indexed+0x498>
   a7a9f:	mov    r15,QWORD PTR [r14+0x40]
   a7aa3:	cmp    r15,QWORD PTR [r14+0x30]
   a7aa7:	jne    a7ab9 <<horizon_world::chunk::BlockSection>::set_indexed+0x489>
   a7aa9:	lea    rdi,[r14+0x30]
   a7aad:	mov    r13d,r11d
   a7ab0:	call   QWORD PTR [rip+0x78132]        # 11fbe8 <_DYNAMIC+0x720>
   a7ab6:	mov    r11d,r13d
   a7ab9:	mov    rax,QWORD PTR [r14+0x38]
   a7abd:	mov    DWORD PTR [rax+r15*4],ebp
   a7ac1:	inc    r15
   a7ac4:	mov    QWORD PTR [r14+0x40],r15
   a7ac8:	movzx  eax,bx
   a7acb:	cmp    eax,0x1000
   a7ad0:	je     a7bae <<horizon_world::chunk::BlockSection>::set_indexed+0x57e>
   a7ad6:	mov    eax,DWORD PTR [rsp+0x80]
   a7add:	mov    DWORD PTR [r12+0x4],eax
   a7ae2:	xor    eax,eax
   a7ae4:	mov    DWORD PTR [r12],eax
   a7ae8:	add    rsp,0x48
   a7aec:	pop    rbx
   a7aed:	pop    r12
   a7aef:	pop    r13
   a7af1:	pop    r14
   a7af3:	pop    r15
   a7af5:	pop    rbp
   a7af6:	ret
   a7af7:	mov    rdi,r12
   a7afa:	mov    rsi,rbp
   a7afd:	mov    rdx,QWORD PTR [rsp]
   a7b01:	mov    rcx,QWORD PTR [rsp+0x8]
   a7b06:	mov    r15,r9
   a7b09:	mov    ebx,r10d
   a7b0c:	call   abd30 <horizon_world::chunk::build_palette_index>
   a7b11:	mov    r10d,ebx
   a7b14:	mov    r9,r15
   a7b17:	mov    r11d,DWORD PTR [rsp+0x88]
   a7b1f:	mov    rdi,rax
   a7b22:	mov    QWORD PTR [r14+0x90],rax
   a7b29:	jmp    a76cf <<horizon_world::chunk::BlockSection>::set_indexed+0x9f>
   a7b2e:	mov    r9,QWORD PTR [rsp]
   a7b32:	cmp    rsi,r15
   a7b35:	ja     a7956 <<horizon_world::chunk::BlockSection>::set_indexed+0x326>
   a7b3b:	lea    rdx,[rip+0x70cde]        # 118820 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x78>
   a7b42:	mov    rdi,r15
   a7b45:	call   QWORD PTR [rip+0x77c15]        # 11f760 <_DYNAMIC+0x298>
   a7b4b:	lea    rdi,[rsp+0x38]
   a7b50:	mov    rsi,r14
   a7b53:	mov    ebx,r11d
   a7b56:	mov    edx,r11d
   a7b59:	call   a7cd0 <<horizon_world::chunk::BlockSection>::append_state>
   a7b5e:	cmp    BYTE PTR [rsp+0x38],0x0
   a7b63:	je     a7b79 <<horizon_world::chunk::BlockSection>::set_indexed+0x549>
   a7b65:	mov    rax,QWORD PTR [rsp+0x40]
   a7b6a:	mov    QWORD PTR [r12+0x8],rax
   a7b6f:	mov    eax,0x1
   a7b74:	jmp    a7ae4 <<horizon_world::chunk::BlockSection>::set_indexed+0x4b4>
   a7b79:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   a7b7e:	je     a7bfc <<horizon_world::chunk::BlockSection>::set_indexed+0x5cc>
   a7b80:	mov    r15d,DWORD PTR [rsp+0x3c]
   a7b85:	lea    rdi,[r14+0x48]
   a7b89:	mov    rsi,QWORD PTR [rsp+0x30]
   a7b8e:	call   a7220 <<horizon_core::storage::PackedStorage>::slot_of>
   a7b93:	mov    r9,rax
   a7b96:	mov    r10d,edx
   a7b99:	mov    r11d,ebx
   a7b9c:	jmp    a795e <<horizon_world::chunk::BlockSection>::set_indexed+0x32e>
   a7ba1:	lea    rdi,[rip+0x70e98]        # 118a40 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x110>
   a7ba8:	call   QWORD PTR [rip+0x77c0a]        # 11f7b8 <_DYNAMIC+0x2f0>
   a7bae:	mov    rdi,r14
   a7bb1:	mov    esi,r11d
   a7bb4:	call   a9150 <<horizon_world::chunk::BlockSection>::collapse>
   a7bb9:	jmp    a7ad6 <<horizon_world::chunk::BlockSection>::set_indexed+0x4a6>
   a7bbe:	lea    rdi,[rip+0xfffffffffffc2808]        # 6a3cd <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.4050793086170955592>
   a7bc5:	mov    esi,0x19
   a7bca:	call   a3f00 <horizon_world::compression::invalid::<&str>>
   a7bcf:	jmp    a7b6a <<horizon_world::chunk::BlockSection>::set_indexed+0x53a>
   a7bd1:	lea    rdi,[rip+0xfffffffffffc27f5]        # 6a3cd <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.4050793086170955592>
   a7bd8:	mov    esi,0x19
   a7bdd:	call   a3f00 <horizon_world::compression::invalid::<&str>>
   a7be2:	mov    r12,QWORD PTR [rsp+0x10]
   a7be7:	jmp    a7b6a <<horizon_world::chunk::BlockSection>::set_indexed+0x53a>
   a7be9:	lea    rdx,[rip+0x70cf0]        # 1188e0 <anon.d7035d9b0dab72c794f3580d8c04391f.80.llvm.4050793086170955592+0x18>
   a7bf0:	mov    rdi,rcx
   a7bf3:	mov    rsi,rbp
   a7bf6:	call   QWORD PTR [rip+0x77b64]        # 11f760 <_DYNAMIC+0x298>
   a7bfc:	lea    rdi,[rip+0x70c35]        # 118838 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x90>
   a7c03:	call   QWORD PTR [rip+0x77baf]        # 11f7b8 <_DYNAMIC+0x2f0>
   a7c09:	lea    rdx,[rip+0x70ca0]        # 1188b0 <anon.d7035d9b0dab72c794f3580d8c04391f.54.llvm.4050793086170955592+0x48>
   a7c10:	mov    rdi,r8
   a7c13:	call   QWORD PTR [rip+0x77b47]        # 11f760 <_DYNAMIC+0x298>
   a7c19:	lea    rdx,[rip+0x70dc0]        # 1189e0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0xb0>
   a7c20:	mov    rdi,r9
   a7c23:	call   QWORD PTR [rip+0x77b37]        # 11f760 <_DYNAMIC+0x298>
   a7c29:	lea    rdx,[rip+0x70e28]        # 118a58 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x128>
   a7c30:	mov    rdi,r13
   a7c33:	call   QWORD PTR [rip+0x77b27]        # 11f760 <_DYNAMIC+0x298>
   a7c39:	lea    rdx,[rip+0x70e30]        # 118a70 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x140>
   a7c40:	call   QWORD PTR [rip+0x77b1a]        # 11f760 <_DYNAMIC+0x298>
   a7c46:	lea    rdx,[rip+0x70b8b]        # 1187d8 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x30>
   a7c4d:	mov    rdi,rax
   a7c50:	xor    esi,esi
   a7c52:	call   QWORD PTR [rip+0x77b08]        # 11f760 <_DYNAMIC+0x298>
   a7c58:	lea    rdx,[rip+0x70b61]        # 1187c0 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x18>
   a7c5f:	mov    rdi,rax
   a7c62:	call   QWORD PTR [rip+0x77af8]        # 11f760 <_DYNAMIC+0x298>
   a7c68:	lea    rdx,[rip+0x70b81]        # 1187f0 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x48>
   a7c6f:	mov    rdi,r13
   a7c72:	call   QWORD PTR [rip+0x77ae8]        # 11f760 <_DYNAMIC+0x298>
   a7c78:	lea    rdx,[rip+0x70c01]        # 118880 <anon.d7035d9b0dab72c794f3580d8c04391f.54.llvm.4050793086170955592+0x18>
   a7c7f:	mov    rdi,r15
   a7c82:	call   QWORD PTR [rip+0x77ad8]        # 11f760 <_DYNAMIC+0x298>
   a7c88:	lea    rdx,[rip+0x70b79]        # 118808 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x60>
   a7c8f:	mov    rdi,r13
   a7c92:	call   QWORD PTR [rip+0x77ac8]        # 11f760 <_DYNAMIC+0x298>
   a7c98:	lea    rdx,[rip+0x70bb1]        # 118850 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0xa8>
   a7c9f:	mov    rdi,r15
   a7ca2:	call   QWORD PTR [rip+0x77ab8]        # 11f760 <_DYNAMIC+0x298>
   a7ca8:	lea    rdx,[rip+0x70b29]        # 1187d8 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x30>
   a7caf:	mov    rdi,rbx
   a7cb2:	xor    esi,esi
   a7cb4:	call   QWORD PTR [rip+0x77aa6]        # 11f760 <_DYNAMIC+0x298>
   a7cba:	lea    rdx,[rip+0x70aff]        # 1187c0 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x18>
   a7cc1:	mov    rdi,rbx
   a7cc4:	mov    rsi,rcx
   a7cc7:	call   QWORD PTR [rip+0x77a93]        # 11f760 <_DYNAMIC+0x298>
