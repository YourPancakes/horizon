
/workspace/scratch/385da34ebe58/palette-recovery-v1-binaries/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000a76b0 <<horizon_world::chunk::BlockSection>::set_indexed>:
   a76b0:	push   rbp
   a76b1:	push   r15
   a76b3:	push   r14
   a76b5:	push   r13
   a76b7:	push   r12
   a76b9:	push   rbx
   a76ba:	sub    rsp,0x48
   a76be:	mov    r15,rsi
   a76c1:	mov    rbp,rdi
   a76c4:	mov    r12d,DWORD PTR [rsp+0x88]
   a76cc:	mov    rdi,QWORD PTR [rsi+0x90]
   a76d3:	test   rdi,rdi
   a76d6:	jne    a76ef <<horizon_world::chunk::BlockSection>::set_indexed+0x3f>
   a76d8:	mov    rax,QWORD PTR [r15+0x80]
   a76df:	mov    esi,r12d
   a76e2:	mov    rax,QWORD PTR [rax]
   a76e5:	cmp    QWORD PTR [rax+0x20],rsi
   a76e9:	jbe    a7bb8 <<horizon_world::chunk::BlockSection>::set_indexed+0x508>
   a76ef:	mov    r14d,DWORD PTR [rsp+0x80]
   a76f7:	mov    rax,QWORD PTR [r15+0x88]
   a76fe:	mov    r13d,eax
   a7701:	add    r13d,0xffffffff
   a7705:	setb   sil
   a7709:	shr    rax,0x20
   a770d:	cmp    r12d,eax
   a7710:	sete   al
   a7713:	test   sil,al
   a7716:	jne    a7ae3 <<horizon_world::chunk::BlockSection>::set_indexed+0x433>
   a771c:	mov    QWORD PTR [rsp+0x30],rdx
   a7721:	mov    QWORD PTR [rsp+0x8],rbp
   a7726:	mov    r14,QWORD PTR [r15+0x8]
   a772a:	mov    rbx,QWORD PTR [r15+0x10]
   a772e:	mov    rax,QWORD PTR [r15+0x20]
   a7732:	mov    QWORD PTR [rsp+0x20],rax
   a7737:	mov    rax,QWORD PTR [r15+0x28]
   a773b:	mov    QWORD PTR [rsp+0x28],rax
   a7740:	test   rdi,rdi
   a7743:	je     a7b12 <<horizon_world::chunk::BlockSection>::set_indexed+0x462>
   a7749:	mov    rsi,QWORD PTR [rdi+0x8]
   a774d:	mov    r13d,r12d
   a7750:	movabs rbp,0xf1357aea2e62a9c5
   a775a:	mov    rax,r13
   a775d:	imul   rax,rbp
   a7761:	rol    rax,0x1a
   a7765:	lea    rdx,[rsi-0x1]
   a7769:	and    rax,rdx
   a776c:	mov    r10,rsi
   a776f:	sub    r10,0x1
   a7773:	jb     a7c0e <<horizon_world::chunk::BlockSection>::set_indexed+0x55e>
   a7779:	mov    rdx,QWORD PTR [rdi]
   a777c:	movzx  r11d,WORD PTR [rdx+rax*2]
   a7781:	test   r11w,r11w
   a7785:	je     a77b7 <<horizon_world::chunk::BlockSection>::set_indexed+0x107>
   a7787:	nop    WORD PTR [rax+rax*1+0x0]
   a7790:	dec    r11d
   a7793:	movzx  r11d,r11w
   a7797:	cmp    rbx,r11
   a779a:	jbe    a7bde <<horizon_world::chunk::BlockSection>::set_indexed+0x52e>
   a77a0:	cmp    DWORD PTR [r14+r11*4],r12d
   a77a4:	je     a77b7 <<horizon_world::chunk::BlockSection>::set_indexed+0x107>
   a77a6:	inc    rax
   a77a9:	and    rax,r10
   a77ac:	movzx  r11d,WORD PTR [rdx+rax*2]
   a77b1:	test   r11w,r11w
   a77b5:	jne    a7790 <<horizon_world::chunk::BlockSection>::set_indexed+0xe0>
   a77b7:	cmp    rax,rsi
   a77ba:	jae    a7c20 <<horizon_world::chunk::BlockSection>::set_indexed+0x570>
   a77c0:	movzx  eax,WORD PTR [rdx+rax*2]
   a77c4:	mov    edx,eax
   a77c6:	sub    dx,0x1
   a77ca:	jb     a783c <<horizon_world::chunk::BlockSection>::set_indexed+0x18c>
   a77cc:	mov    esi,r12d
   a77cf:	mov    r12,r13
   a77d2:	movzx  r13d,dx
   a77d6:	mov    rdx,QWORD PTR [rsp+0x28]
   a77db:	cmp    rdx,r13
   a77de:	jbe    a7c40 <<horizon_world::chunk::BlockSection>::set_indexed+0x590>
   a77e4:	mov    rdx,QWORD PTR [rsp+0x20]
   a77e9:	cmp    WORD PTR [rdx+r13*2],0x0
   a77ef:	je     a7814 <<horizon_world::chunk::BlockSection>::set_indexed+0x164>
   a77f1:	shl    r12,0x20
   a77f5:	or     r12,rax
   a77f8:	mov    QWORD PTR [r15+0x88],r12
   a77ff:	mov    rbp,QWORD PTR [rsp+0x8]
   a7804:	mov    r14d,DWORD PTR [rsp+0x80]
   a780c:	mov    r12d,esi
   a780f:	jmp    a7ae3 <<horizon_world::chunk::BlockSection>::set_indexed+0x433>
   a7814:	mov    rdx,r14
   a7817:	mov    r14,rcx
   a781a:	mov    rcx,rbx
   a781d:	mov    ebx,r8d
   a7820:	mov    r13,r9
   a7823:	call   b15a0 <<horizon_core::paletted::index::PaletteIndex>::remove::<horizon_world::chunk::id_in<true>::{closure#2}>>
   a7828:	mov    r9,r13
   a782b:	mov    rcx,r14
   a782e:	mov    r8d,ebx
   a7831:	mov    r13,r12
   a7834:	mov    r12d,DWORD PTR [rsp+0x88]
   a783c:	mov    rax,QWORD PTR [r15+0x80]
   a7843:	mov    rax,QWORD PTR [rax]
   a7846:	cmp    QWORD PTR [rax+0x20],r13
   a784a:	jbe    a7bcb <<horizon_world::chunk::BlockSection>::set_indexed+0x51b>
   a7850:	mov    ebx,r9d
   a7853:	mov    rsi,QWORD PTR [r15+0x28]
   a7857:	cmp    rsi,rbx
   a785a:	jbe    a7c30 <<horizon_world::chunk::BlockSection>::set_indexed+0x580>
   a7860:	mov    rax,QWORD PTR [r15+0x20]
   a7864:	cmp    WORD PTR [rax+rbx*2],0x1
   a7869:	mov    r14d,DWORD PTR [rsp+0x80]
   a7871:	jne    a78e8 <<horizon_world::chunk::BlockSection>::set_indexed+0x238>
   a7873:	mov    rdi,QWORD PTR [r15+0x90]
   a787a:	test   rdi,rdi
   a787d:	je     a7898 <<horizon_world::chunk::BlockSection>::set_indexed+0x1e8>
   a787f:	mov    esi,r14d
   a7882:	mov    rdx,r15
   a7885:	mov    r14,r9
   a7888:	call   b1280 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#0}>>
   a788d:	mov    r9,r14
   a7890:	mov    r14d,DWORD PTR [rsp+0x80]
   a7898:	mov    rsi,QWORD PTR [r15+0x10]
   a789c:	cmp    rsi,rbx
   a789f:	mov    rbp,QWORD PTR [rsp+0x8]
   a78a4:	jbe    a7c53 <<horizon_world::chunk::BlockSection>::set_indexed+0x5a3>
   a78aa:	mov    rax,QWORD PTR [r15+0x8]
   a78ae:	mov    DWORD PTR [rax+rbx*4],r12d
   a78b2:	mov    rdi,QWORD PTR [r15+0x90]
   a78b9:	test   rdi,rdi
   a78bc:	je     a78d2 <<horizon_world::chunk::BlockSection>::set_indexed+0x222>
   a78be:	mov    rsi,rbx
   a78c1:	mov    edx,r12d
   a78c4:	mov    rcx,r15
   a78c7:	mov    rbx,r9
   a78ca:	call   b1020 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#1}>>
   a78cf:	mov    r9,rbx
   a78d2:	shl    r13,0x20
   a78d6:	inc    r9d
   a78d9:	or     r9,r13
   a78dc:	mov    QWORD PTR [r15+0x88],r9
   a78e3:	jmp    a7afa <<horizon_world::chunk::BlockSection>::set_indexed+0x44a>
   a78e8:	mov    rax,QWORD PTR [r15+0x40]
   a78ec:	test   rax,rax
   a78ef:	mov    QWORD PTR [rsp+0x10],r9
   a78f4:	mov    QWORD PTR [rsp+0x18],r13
   a78f9:	je     a7b5f <<horizon_world::chunk::BlockSection>::set_indexed+0x4af>
   a78ff:	lea    rdx,[rax-0x1]
   a7903:	mov    QWORD PTR [r15+0x40],rdx
   a7907:	mov    rsi,QWORD PTR [r15+0x10]
   a790b:	mov    rdx,QWORD PTR [r15+0x38]
   a790f:	mov    r13d,DWORD PTR [rdx+rax*4-0x4]
   a7914:	mov    rdi,QWORD PTR [r15+0x90]
   a791b:	test   rdi,rdi
   a791e:	je     a79f3 <<horizon_world::chunk::BlockSection>::set_indexed+0x343>
   a7924:	cmp    rsi,r13
   a7927:	jbe    a7c63 <<horizon_world::chunk::BlockSection>::set_indexed+0x5b3>
   a792d:	mov    rdx,QWORD PTR [r15+0x8]
   a7931:	mov    eax,DWORD PTR [rdx+r13*4]
   a7935:	mov    r10,QWORD PTR [rdi+0x8]
   a7939:	imul   rbp,rax
   a793d:	rol    rbp,0x1a
   a7941:	lea    r9,[r10-0x1]
   a7945:	and    rbp,r9
   a7948:	mov    rbx,r10
   a794b:	sub    rbx,0x1
   a794f:	jb     a7c73 <<horizon_world::chunk::BlockSection>::set_indexed+0x5c3>
   a7955:	mov    r11,QWORD PTR [rdi]
   a7958:	movzx  r9d,WORD PTR [r11+rbp*2]
   a795d:	test   r9w,r9w
   a7961:	je     a7997 <<horizon_world::chunk::BlockSection>::set_indexed+0x2e7>
   a7963:	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   a7970:	dec    r9d
   a7973:	movzx  r9d,r9w
   a7977:	cmp    rsi,r9
   a797a:	jbe    a7bfe <<horizon_world::chunk::BlockSection>::set_indexed+0x54e>
   a7980:	cmp    DWORD PTR [rdx+r9*4],eax
   a7984:	je     a7997 <<horizon_world::chunk::BlockSection>::set_indexed+0x2e7>
   a7986:	inc    rbp
   a7989:	and    rbp,rbx
   a798c:	movzx  r9d,WORD PTR [r11+rbp*2]
   a7991:	test   r9w,r9w
   a7995:	jne    a7970 <<horizon_world::chunk::BlockSection>::set_indexed+0x2c0>
   a7997:	cmp    rbp,r10
   a799a:	jae    a7c85 <<horizon_world::chunk::BlockSection>::set_indexed+0x5d5>
   a79a0:	movzx  edx,WORD PTR [r11+rbp*2]
   a79a5:	add    dx,0xffff
   a79a9:	jae    a7b4c <<horizon_world::chunk::BlockSection>::set_indexed+0x49c>
   a79af:	movzx  edx,dx
   a79b2:	cmp    r13d,edx
   a79b5:	mov    rbp,QWORD PTR [rsp+0x8]
   a79ba:	jne    a79f8 <<horizon_world::chunk::BlockSection>::set_indexed+0x348>
   a79bc:	mov    esi,eax
   a79be:	mov    rdx,r15
   a79c1:	mov    ebx,r8d
   a79c4:	mov    r14,rcx
   a79c7:	call   b1410 <<horizon_core::paletted::index::PaletteIndex>::remove::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#3}>>
   a79cc:	mov    rcx,r14
   a79cf:	mov    r14d,DWORD PTR [rsp+0x80]
   a79d7:	mov    r8d,ebx
   a79da:	mov    rsi,QWORD PTR [r15+0x10]
   a79de:	cmp    rsi,r13
   a79e1:	ja     a79fd <<horizon_world::chunk::BlockSection>::set_indexed+0x34d>
   a79e3:	lea    rdx,[rip+0x70d76]        # 118760 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x78>
   a79ea:	mov    rdi,r13
   a79ed:	call   QWORD PTR [rip+0x77cad]        # 11f6a0 <_DYNAMIC+0x298>
   a79f3:	mov    rbp,QWORD PTR [rsp+0x8]
   a79f8:	cmp    rsi,r13
   a79fb:	jbe    a79e3 <<horizon_world::chunk::BlockSection>::set_indexed+0x333>
   a79fd:	mov    rax,QWORD PTR [r15+0x8]
   a7a01:	mov    DWORD PTR [rax+r13*4],r12d
   a7a05:	mov    rdx,QWORD PTR [rsp+0x18]
   a7a0a:	shl    rdx,0x20
   a7a0e:	lea    eax,[r13+0x1]
   a7a12:	or     rax,rdx
   a7a15:	mov    QWORD PTR [r15+0x88],rax
   a7a1c:	mov    rdi,QWORD PTR [r15+0x90]
   a7a23:	test   rdi,rdi
   a7a26:	je     a7ade <<horizon_world::chunk::BlockSection>::set_indexed+0x42e>
   a7a2c:	mov    rbx,rcx
   a7a2f:	mov    ebp,r8d
   a7a32:	mov    r14,QWORD PTR [r15+0x10]
   a7a36:	call   QWORD PTR [rip+0x780e4]        # 11fb20 <_DYNAMIC+0x718>
   a7a3c:	mov    rdi,QWORD PTR [r15+0x90]
   a7a43:	cmp    r14,rax
   a7a46:	jbe    a7ab8 <<horizon_world::chunk::BlockSection>::set_indexed+0x408>
   a7a48:	test   rdi,rdi
   a7a4b:	mov    r8d,ebp
   a7a4e:	mov    rcx,rbx
   a7a51:	mov    r9,QWORD PTR [rsp+0x10]
   a7a56:	mov    r14d,DWORD PTR [rsp+0x80]
   a7a5e:	je     a7aa6 <<horizon_world::chunk::BlockSection>::set_indexed+0x3f6>
   a7a60:	mov    rsi,QWORD PTR [rdi+0x8]
   a7a64:	test   rsi,rsi
   a7a67:	je     a7a8b <<horizon_world::chunk::BlockSection>::set_indexed+0x3db>
   a7a69:	mov    rax,QWORD PTR [rdi]
   a7a6c:	add    rsi,rsi
   a7a6f:	mov    edx,0x2
   a7a74:	mov    r14,rdi
   a7a77:	mov    rdi,rax
   a7a7a:	call   QWORD PTR [rip+0x77bb8]        # 11f638 <_DYNAMIC+0x230>
   a7a80:	mov    rdi,r14
   a7a83:	mov    r14d,DWORD PTR [rsp+0x80]
   a7a8b:	mov    esi,0x18
   a7a90:	mov    edx,0x8
   a7a95:	call   QWORD PTR [rip+0x77b9d]        # 11f638 <_DYNAMIC+0x230>
   a7a9b:	mov    r8d,ebp
   a7a9e:	mov    rcx,rbx
   a7aa1:	mov    r9,QWORD PTR [rsp+0x10]
   a7aa6:	mov    QWORD PTR [r15+0x90],0x0
   a7ab1:	mov    rbp,QWORD PTR [rsp+0x8]
   a7ab6:	jmp    a7ae3 <<horizon_world::chunk::BlockSection>::set_indexed+0x433>
   a7ab8:	test   rdi,rdi
   a7abb:	mov    r14d,DWORD PTR [rsp+0x80]
   a7ac3:	je     a7ad3 <<horizon_world::chunk::BlockSection>::set_indexed+0x423>
   a7ac5:	mov    esi,r13d
   a7ac8:	mov    edx,r12d
   a7acb:	mov    rcx,r15
   a7ace:	call   b0ef0 <<horizon_core::paletted::index::PaletteIndex>::insert::<<horizon_world::chunk::BlockSection>::set_nonuniform<true>::{closure#5}>>
   a7ad3:	mov    r8d,ebp
   a7ad6:	mov    rcx,rbx
   a7ad9:	mov    rbp,QWORD PTR [rsp+0x8]
   a7ade:	mov    r9,QWORD PTR [rsp+0x10]
   a7ae3:	mov    rdi,r15
   a7ae6:	mov    rsi,rcx
   a7ae9:	mov    edx,r8d
   a7aec:	mov    ecx,r9d
   a7aef:	mov    r8d,r13d
   a7af2:	mov    r9d,r12d
   a7af5:	call   a8670 <<horizon_world::chunk::BlockSection>::write_resolved>
   a7afa:	mov    DWORD PTR [rbp+0x4],r14d
   a7afe:	xor    eax,eax
   a7b00:	mov    DWORD PTR [rbp+0x0],eax
   a7b03:	add    rsp,0x48
   a7b07:	pop    rbx
   a7b08:	pop    r12
   a7b0a:	pop    r13
   a7b0c:	pop    r14
   a7b0e:	pop    r15
   a7b10:	pop    rbp
   a7b11:	ret
   a7b12:	mov    rdi,r14
   a7b15:	mov    rsi,rbx
   a7b18:	mov    rdx,QWORD PTR [rsp+0x20]
   a7b1d:	mov    QWORD PTR [rsp+0x18],rcx
   a7b22:	mov    rcx,QWORD PTR [rsp+0x28]
   a7b27:	mov    ebp,r8d
   a7b2a:	mov    r13,r9
   a7b2d:	call   abc50 <horizon_world::chunk::build_palette_index>
   a7b32:	mov    r9,r13
   a7b35:	mov    rcx,QWORD PTR [rsp+0x18]
   a7b3a:	mov    r8d,ebp
   a7b3d:	mov    rdi,rax
   a7b40:	mov    QWORD PTR [r15+0x90],rax
   a7b47:	jmp    a7749 <<horizon_world::chunk::BlockSection>::set_indexed+0x99>
   a7b4c:	mov    rbp,QWORD PTR [rsp+0x8]
   a7b51:	cmp    rsi,r13
   a7b54:	ja     a79fd <<horizon_world::chunk::BlockSection>::set_indexed+0x34d>
   a7b5a:	jmp    a79e3 <<horizon_world::chunk::BlockSection>::set_indexed+0x333>
   a7b5f:	lea    rdi,[rsp+0x38]
   a7b64:	mov    rsi,r15
   a7b67:	mov    edx,r12d
   a7b6a:	call   a7ca0 <<horizon_world::chunk::BlockSection>::append_state>
   a7b6f:	cmp    BYTE PTR [rsp+0x38],0x0
   a7b74:	je     a7b8e <<horizon_world::chunk::BlockSection>::set_indexed+0x4de>
   a7b76:	mov    rax,QWORD PTR [rsp+0x40]
   a7b7b:	mov    rbp,QWORD PTR [rsp+0x8]
   a7b80:	mov    QWORD PTR [rbp+0x8],rax
   a7b84:	mov    eax,0x1
   a7b89:	jmp    a7b00 <<horizon_world::chunk::BlockSection>::set_indexed+0x450>
   a7b8e:	cmp    QWORD PTR [r15+0x48],0xffffffffffffffff
   a7b93:	mov    rbp,QWORD PTR [rsp+0x8]
   a7b98:	je     a7bf1 <<horizon_world::chunk::BlockSection>::set_indexed+0x541>
   a7b9a:	mov    r13d,DWORD PTR [rsp+0x3c]
   a7b9f:	lea    rdi,[r15+0x48]
   a7ba3:	mov    rsi,QWORD PTR [rsp+0x30]
   a7ba8:	call   a72a0 <<horizon_core::storage::PackedStorage>::slot_of>
   a7bad:	mov    rcx,rax
   a7bb0:	mov    r8d,edx
   a7bb3:	jmp    a7a05 <<horizon_world::chunk::BlockSection>::set_indexed+0x355>
   a7bb8:	lea    rdi,[rip+0xfffffffffffc280e]        # 6a3cd <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.8619102934306652551>
   a7bbf:	mov    esi,0x19
   a7bc4:	call   a3f80 <horizon_world::compression::invalid::<&str>>
   a7bc9:	jmp    a7b80 <<horizon_world::chunk::BlockSection>::set_indexed+0x4d0>
   a7bcb:	lea    rdi,[rip+0xfffffffffffc27fb]        # 6a3cd <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.8619102934306652551>
   a7bd2:	mov    esi,0x19
   a7bd7:	call   a3f80 <horizon_world::compression::invalid::<&str>>
   a7bdc:	jmp    a7b7b <<horizon_world::chunk::BlockSection>::set_indexed+0x4cb>
   a7bde:	lea    rdx,[rip+0x70c3b]        # 118820 <anon.d7035d9b0dab72c794f3580d8c04391f.80.llvm.8619102934306652551+0x18>
   a7be5:	mov    rdi,r11
   a7be8:	mov    rsi,rbx
   a7beb:	call   QWORD PTR [rip+0x77aaf]        # 11f6a0 <_DYNAMIC+0x298>
   a7bf1:	lea    rdi,[rip+0x70b80]        # 118778 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x90>
   a7bf8:	call   QWORD PTR [rip+0x77afa]        # 11f6f8 <_DYNAMIC+0x2f0>
   a7bfe:	lea    rdx,[rip+0x70beb]        # 1187f0 <anon.d7035d9b0dab72c794f3580d8c04391f.54.llvm.8619102934306652551+0x48>
   a7c05:	mov    rdi,r9
   a7c08:	call   QWORD PTR [rip+0x77a92]        # 11f6a0 <_DYNAMIC+0x298>
   a7c0e:	lea    rdx,[rip+0x70b03]        # 118718 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x30>
   a7c15:	mov    rdi,rax
   a7c18:	xor    esi,esi
   a7c1a:	call   QWORD PTR [rip+0x77a80]        # 11f6a0 <_DYNAMIC+0x298>
   a7c20:	lea    rdx,[rip+0x70ad9]        # 118700 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x18>
   a7c27:	mov    rdi,rax
   a7c2a:	call   QWORD PTR [rip+0x77a70]        # 11f6a0 <_DYNAMIC+0x298>
   a7c30:	lea    rdx,[rip+0x70af9]        # 118730 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x48>
   a7c37:	mov    rdi,rbx
   a7c3a:	call   QWORD PTR [rip+0x77a60]        # 11f6a0 <_DYNAMIC+0x298>
   a7c40:	mov    rsi,rdx
   a7c43:	lea    rdx,[rip+0x70b76]        # 1187c0 <anon.d7035d9b0dab72c794f3580d8c04391f.54.llvm.8619102934306652551+0x18>
   a7c4a:	mov    rdi,r13
   a7c4d:	call   QWORD PTR [rip+0x77a4d]        # 11f6a0 <_DYNAMIC+0x298>
   a7c53:	lea    rdx,[rip+0x70aee]        # 118748 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x60>
   a7c5a:	mov    rdi,rbx
   a7c5d:	call   QWORD PTR [rip+0x77a3d]        # 11f6a0 <_DYNAMIC+0x298>
   a7c63:	lea    rdx,[rip+0x70b26]        # 118790 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0xa8>
   a7c6a:	mov    rdi,r13
   a7c6d:	call   QWORD PTR [rip+0x77a2d]        # 11f6a0 <_DYNAMIC+0x298>
   a7c73:	lea    rdx,[rip+0x70a9e]        # 118718 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x30>
   a7c7a:	mov    rdi,rbp
   a7c7d:	xor    esi,esi
   a7c7f:	call   QWORD PTR [rip+0x77a1b]        # 11f6a0 <_DYNAMIC+0x298>
   a7c85:	lea    rdx,[rip+0x70a74]        # 118700 <anon.dd6bc83a5e0d8904d89d8ee4d11c6676.351.llvm.13852361202624481243+0x18>
   a7c8c:	mov    rdi,rbp
   a7c8f:	mov    rsi,r10
   a7c92:	call   QWORD PTR [rip+0x77a08]        # 11f6a0 <_DYNAMIC+0x298>
