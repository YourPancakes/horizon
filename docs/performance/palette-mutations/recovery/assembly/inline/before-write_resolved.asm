
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000a8670 <<horizon_world::chunk::BlockSection>::write_resolved>:
   a8670:	push   rbp
   a8671:	push   r15
   a8673:	push   r14
   a8675:	push   r12
   a8677:	push   rbx
   a8678:	cmp    QWORD PTR [rdi+0x48],0xffffffffffffffff
   a867d:	je     a8734 <<horizon_world::chunk::BlockSection>::write_resolved+0xc4>
   a8683:	mov    rax,QWORD PTR [rdi+0x58]
   a8687:	cmp    rsi,rax
   a868a:	jae    a8751 <<horizon_world::chunk::BlockSection>::write_resolved+0xe1>
   a8690:	mov    ebx,ecx
   a8692:	mov    ecx,edx
   a8694:	mov    rdx,QWORD PTR [rdi+0x70]
   a8698:	shl    rdx,cl
   a869b:	mov    r10,QWORD PTR [rdi+0x50]
   a869f:	not    rdx
   a86a2:	and    rdx,QWORD PTR [r10+rsi*8]
   a86a6:	mov    eax,r8d
   a86a9:	mov    r8,rax
   a86ac:	shl    r8,cl
   a86af:	or     r8,rdx
   a86b2:	mov    QWORD PTR [r10+rsi*8],r8
   a86b6:	mov    ecx,ebx
   a86b8:	mov    rsi,QWORD PTR [rdi+0x28]
   a86bc:	cmp    rsi,rcx
   a86bf:	jbe    a8764 <<horizon_world::chunk::BlockSection>::write_resolved+0xf4>
   a86c5:	mov    rdx,QWORD PTR [rdi+0x20]
   a86c9:	movzx  r8d,WORD PTR [rdx+rcx*2]
   a86ce:	dec    r8d
   a86d1:	mov    WORD PTR [rdx+rcx*2],r8w
   a86d6:	cmp    rsi,rax
   a86d9:	jbe    a8774 <<horizon_world::chunk::BlockSection>::write_resolved+0x104>
   a86df:	movzx  ebp,WORD PTR [rdx+rax*2]
   a86e3:	inc    ebp
   a86e5:	mov    WORD PTR [rdx+rax*2],bp
   a86e9:	test   r8w,r8w
   a86ed:	jne    a8721 <<horizon_world::chunk::BlockSection>::write_resolved+0xb1>
   a86ef:	mov    r14,QWORD PTR [rdi+0x40]
   a86f3:	cmp    r14,QWORD PTR [rdi+0x30]
   a86f7:	jne    a8712 <<horizon_world::chunk::BlockSection>::write_resolved+0xa2>
   a86f9:	lea    rax,[rdi+0x30]
   a86fd:	mov    r15,rdi
   a8700:	mov    rdi,rax
   a8703:	mov    r12d,r9d
   a8706:	call   QWORD PTR [rip+0x77424]        # 11fb30 <_DYNAMIC+0x728>
   a870c:	mov    rdi,r15
   a870f:	mov    r9d,r12d
   a8712:	mov    rax,QWORD PTR [rdi+0x38]
   a8716:	mov    DWORD PTR [rax+r14*4],ebx
   a871a:	inc    r14
   a871d:	mov    QWORD PTR [rdi+0x40],r14
   a8721:	movzx  eax,bp
   a8724:	cmp    eax,0x1000
   a8729:	je     a8741 <<horizon_world::chunk::BlockSection>::write_resolved+0xd1>
   a872b:	pop    rbx
   a872c:	pop    r12
   a872e:	pop    r14
   a8730:	pop    r15
   a8732:	pop    rbp
   a8733:	ret
   a8734:	lea    rdi,[rip+0x70245]        # 118980 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x110>
   a873b:	call   QWORD PTR [rip+0x76fb7]        # 11f6f8 <_DYNAMIC+0x2f0>
   a8741:	mov    esi,r9d
   a8744:	pop    rbx
   a8745:	pop    r12
   a8747:	pop    r14
   a8749:	pop    r15
   a874b:	pop    rbp
   a874c:	jmp    a9070 <<horizon_world::chunk::BlockSection>::collapse>
   a8751:	lea    rdx,[rip+0x701c8]        # 118920 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0xb0>
   a8758:	mov    rdi,rsi
   a875b:	mov    rsi,rax
   a875e:	call   QWORD PTR [rip+0x76f3c]        # 11f6a0 <_DYNAMIC+0x298>
   a8764:	lea    rdx,[rip+0x7022d]        # 118998 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x128>
   a876b:	mov    rdi,rcx
   a876e:	call   QWORD PTR [rip+0x76f2c]        # 11f6a0 <_DYNAMIC+0x298>
   a8774:	lea    rdx,[rip+0x70235]        # 1189b0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.8619102934306652551+0x140>
   a877b:	mov    rdi,rax
   a877e:	call   QWORD PTR [rip+0x76f1c]        # 11f6a0 <_DYNAMIC+0x298>
