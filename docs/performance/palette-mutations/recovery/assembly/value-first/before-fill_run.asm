
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000a92b0 <<horizon_world::chunk::BlockSection>::fill_run>:
   a92b0:	push   rbp
   a92b1:	push   r15
   a92b3:	push   r14
   a92b5:	push   r13
   a92b7:	push   r12
   a92b9:	push   rbx
   a92ba:	sub    rsp,0xa8
   a92c1:	mov    rbx,rdi
   a92c4:	cmp    edx,0xf
   a92c7:	ja     a92e2 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   a92c9:	test   ecx,ecx
   a92cb:	js     a92e2 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   a92cd:	cmp    r8d,0xf
   a92d1:	ja     a92e2 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   a92d3:	test   r9d,r9d
   a92d6:	jle    a92e2 <<horizon_world::chunk::BlockSection>::fill_run+0x32>
   a92d8:	lea    r14d,[r9+rcx*1]
   a92dc:	cmp    r14d,0x10
   a92e0:	jle    a935b <<horizon_world::chunk::BlockSection>::fill_run+0xab>
   a92e2:	call   QWORD PTR [rip+0x76428]        # 11f710 <_DYNAMIC+0x248>
   a92e8:	mov    edi,0x1f
   a92ed:	mov    esi,0x1
   a92f2:	call   QWORD PTR [rip+0x76420]        # 11f718 <_DYNAMIC+0x250>
   a92f8:	test   rax,rax
   a92fb:	je     a980c <<horizon_world::chunk::BlockSection>::fill_run+0x55c>
   a9301:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffc1107]        # 6a40f <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.4050793086170955592+0x42>
   a9308:	movups XMMWORD PTR [rax+0xf],xmm0
   a930c:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffc10ed]        # 6a400 <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.4050793086170955592+0x33>
   a9313:	movups XMMWORD PTR [rax],xmm0
   a9316:	mov    QWORD PTR [rsp+0x48],0x1f
   a931f:	mov    QWORD PTR [rsp+0x50],rax
   a9324:	mov    QWORD PTR [rsp+0x58],0x1f
   a932d:	lea    rsi,[rsp+0x48]
   a9332:	mov    edi,0x15
   a9337:	call   QWORD PTR [rip+0x76733]        # 11fa70 <_DYNAMIC+0x5a8>
   a933d:	mov    QWORD PTR [rbx+0x8],rax
   a9341:	mov    WORD PTR [rbx],0x1
   a9346:	mov    rax,rbx
   a9349:	add    rsp,0xa8
   a9350:	pop    rbx
   a9351:	pop    r12
   a9353:	pop    r13
   a9355:	pop    r14
   a9357:	pop    r15
   a9359:	pop    rbp
   a935a:	ret
   a935b:	mov    QWORD PTR [rsp+0x10],rcx
   a9360:	mov    r15,r9
   a9363:	mov    ecx,DWORD PTR [rsp+0xe0]
   a936a:	dec    r14d
   a936d:	movsxd r13,r14d
   a9370:	shl    r13,0x8
   a9374:	shl    r8d,0x4
   a9378:	mov    QWORD PTR [rsp+0x18],r8
   a937d:	lea    r12,[r8+r13*1]
   a9381:	mov    ebp,edx
   a9383:	or     r12,rbp
   a9386:	lea    rdi,[rsp+0x48]
   a938b:	mov    QWORD PTR [rsp+0x8],rsi
   a9390:	mov    rdx,r12
   a9393:	call   QWORD PTR [rip+0x76507]        # 11f8a0 <_DYNAMIC+0x3d8>
   a9399:	cmp    DWORD PTR [rsp+0x48],0x1
   a939e:	jne    a93a7 <<horizon_world::chunk::BlockSection>::fill_run+0xf7>
   a93a0:	mov    rax,QWORD PTR [rsp+0x50]
   a93a5:	jmp    a933d <<horizon_world::chunk::BlockSection>::fill_run+0x8d>
   a93a7:	mov    QWORD PTR [rsp+0x38],rbp
   a93ac:	mov    eax,DWORD PTR [rsp+0xe8]
   a93b3:	xor    ebp,ebp
   a93b5:	cmp    DWORD PTR [rsp+0x4c],eax
   a93b9:	sete   bpl
   a93bd:	mov    rax,r15
   a93c0:	cmp    eax,0x1
   a93c3:	je     a97d4 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   a93c9:	mov    rax,QWORD PTR [rsp+0x8]
   a93ce:	cmp    QWORD PTR [rax+0x48],0xffffffffffffffff
   a93d3:	je     a97d4 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   a93d9:	lea    rdx,[rax+0x48]
   a93dd:	mov    rax,QWORD PTR [rax+0x88]
   a93e4:	mov    esi,eax
   a93e6:	add    esi,0xffffffff
   a93e9:	setb   cl
   a93ec:	shr    rax,0x20
   a93f0:	cmp    DWORD PTR [rsp+0xe0],eax
   a93f7:	sete   al
   a93fa:	and    al,cl
   a93fc:	movzx  edi,al
   a93ff:	mov    QWORD PTR [rsp+0x30],rdx
   a9404:	mov    rcx,r12
   a9407:	call   a4dc0 <<core::option::Option<u32>>::unwrap_or_else::<<horizon_world::chunk::BlockSection>::fill_run::{closure#1}>>
   a940c:	mov    r11,QWORD PTR [rsp+0x8]
   a9411:	mov    ecx,eax
   a9413:	mov    rsi,QWORD PTR [r11+0x68]
   a9417:	test   rsi,rsi
   a941a:	je     a944c <<horizon_world::chunk::BlockSection>::fill_run+0x19c>
   a941c:	mov    edx,0x100
   a9421:	cmp    rsi,0x100
   a9428:	mov    r8,QWORD PTR [rsp+0x10]
   a942d:	mov    rdi,QWORD PTR [rsp+0x18]
   a9432:	ja     a943d <<horizon_world::chunk::BlockSection>::fill_run+0x18d>
   a9434:	mov    eax,0x100
   a9439:	xor    edx,edx
   a943b:	div    esi
   a943d:	test   rdx,rdx
   a9440:	sete   al
   a9443:	mov    DWORD PTR [rsp+0x28],eax
   a9447:	mov    rsi,r15
   a944a:	jmp    a9461 <<horizon_world::chunk::BlockSection>::fill_run+0x1b1>
   a944c:	mov    DWORD PTR [rsp+0x28],0x0
   a9454:	mov    rsi,r15
   a9457:	mov    r8,QWORD PTR [rsp+0x10]
   a945c:	mov    rdi,QWORD PTR [rsp+0x18]
   a9461:	mov    rax,QWORD PTR [r11+0x88]
   a9468:	mov    r9d,eax
   a946b:	add    r9d,0xffffffff
   a946f:	setb   dl
   a9472:	shr    rax,0x20
   a9476:	mov    r10d,DWORD PTR [rsp+0xe8]
   a947e:	cmp    r10d,eax
   a9481:	sete   al
   a9484:	test   dl,al
   a9486:	jne    a9535 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   a948c:	mov    rdx,QWORD PTR [r11+0x10]
   a9490:	cmp    rdx,0x11
   a9494:	jae    a94f7 <<horizon_world::chunk::BlockSection>::fill_run+0x247>
   a9496:	mov    rax,QWORD PTR [r11+0x28]
   a949a:	cmp    rdx,rax
   a949d:	cmovb  rax,rdx
   a94a1:	mov    r9d,0xffffffff
   a94a7:	test   rax,rax
   a94aa:	je     a9535 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   a94b0:	mov    r9,QWORD PTR [r11+0x8]
   a94b4:	mov    r10,QWORD PTR [r11+0x20]
   a94b8:	xor    edx,edx
   a94ba:	jmp    a94c4 <<horizon_world::chunk::BlockSection>::fill_run+0x214>
   a94bc:	inc    rdx
   a94bf:	cmp    rax,rdx
   a94c2:	je     a952f <<horizon_world::chunk::BlockSection>::fill_run+0x27f>
   a94c4:	cmp    WORD PTR [r10+rdx*2],0x0
   a94ca:	je     a94bc <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   a94cc:	mov    r15d,DWORD PTR [rsp+0xe8]
   a94d4:	cmp    DWORD PTR [r9+rdx*4],r15d
   a94d8:	jne    a94bc <<horizon_world::chunk::BlockSection>::fill_run+0x20c>
   a94da:	mov    eax,DWORD PTR [rsp+0xe8]
   a94e1:	shl    rax,0x20
   a94e5:	add    rax,rdx
   a94e8:	inc    rax
   a94eb:	mov    QWORD PTR [r11+0x88],rax
   a94f2:	mov    r9d,edx
   a94f5:	jmp    a9535 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   a94f7:	mov    rdi,r11
   a94fa:	mov    esi,DWORD PTR [rsp+0xe8]
   a9501:	mov    DWORD PTR [rsp+0x4],ecx
   a9505:	call   a7490 <<horizon_world::chunk::BlockSection>::indexed_id>
   a950a:	mov    ecx,DWORD PTR [rsp+0x4]
   a950e:	mov    rdi,QWORD PTR [rsp+0x18]
   a9513:	mov    r8,QWORD PTR [rsp+0x10]
   a9518:	mov    rsi,r15
   a951b:	mov    r11,QWORD PTR [rsp+0x8]
   a9520:	and    al,0x1
   a9522:	xor    r9d,r9d
   a9525:	cmp    al,0x1
   a9527:	sbb    r9d,r9d
   a952a:	or     r9d,edx
   a952d:	jmp    a9535 <<horizon_world::chunk::BlockSection>::fill_run+0x285>
   a952f:	mov    r9d,0xffffffff
   a9535:	cmp    BYTE PTR [rsp+0x28],0x0
   a953a:	je     a971f <<horizon_world::chunk::BlockSection>::fill_run+0x46f>
   a9540:	mov    DWORD PTR [rsp+0x24],r9d
   a9545:	cmp    QWORD PTR [r11+0x48],0xffffffffffffffff
   a954a:	je     a97e2 <<horizon_world::chunk::BlockSection>::fill_run+0x532>
   a9550:	lea    rdi,[rsp+0x48]
   a9555:	mov    rsi,QWORD PTR [rsp+0x30]
   a955a:	mov    rdx,r12
   a955d:	mov    DWORD PTR [rsp+0x4],ecx
   a9561:	call   a72d0 <<horizon_core::storage::PackedStorage>::word_run>
   a9566:	sub    r14d,DWORD PTR [rsp+0x10]
   a956b:	test   r14d,r14d
   a956e:	jle    a979f <<horizon_world::chunk::BlockSection>::fill_run+0x4ef>
   a9574:	mov    r11,QWORD PTR [rsp+0x8]
   a9579:	lea    rax,[r11+0x30]
   a957d:	mov    QWORD PTR [rsp+0x98],rax
   a9585:	mov    rsi,QWORD PTR [rsp+0x60]
   a958a:	mov    r15,QWORD PTR [rsp+0x48]
   a958f:	mov    r10,QWORD PTR [rsp+0x50]
   a9594:	mov    rax,QWORD PTR [rsp+0x68]
   a9599:	mov    QWORD PTR [rsp+0x10],rax
   a959e:	not    rax
   a95a1:	mov    QWORD PTR [rsp+0x18],rax
   a95a6:	mov    eax,DWORD PTR [rsp+0x78]
   a95aa:	and    eax,0x3f
   a95ad:	mov    QWORD PTR [rsp+0x38],rax
   a95b2:	mov    rax,QWORD PTR [rsp+0x70]
   a95b7:	mov    QWORD PTR [rsp+0x28],rax
   a95bc:	mov    r12,QWORD PTR [rsp+0x58]
   a95c1:	mov    rax,rsi
   a95c4:	neg    rax
   a95c7:	xor    r9d,r9d
   a95ca:	mov    edx,DWORD PTR [rsp+0x4]
   a95ce:	mov    r8d,DWORD PTR [rsp+0x24]
   a95d3:	mov    QWORD PTR [rsp+0x30],rax
   a95d8:	add    r12,rax
   a95db:	mov    r13d,r14d
   a95de:	cmp    r12,r10
   a95e1:	jae    a981c <<horizon_world::chunk::BlockSection>::fill_run+0x56c>
   a95e7:	mov    rax,QWORD PTR [r15+r12*8]
   a95eb:	mov    r14,rax
   a95ee:	and    r14,QWORD PTR [rsp+0x18]
   a95f3:	mov    rcx,QWORD PTR [rsp+0x38]
   a95f8:	shr    r14,cl
   a95fb:	and    rax,QWORD PTR [rsp+0x10]
   a9600:	or     rax,QWORD PTR [rsp+0x28]
   a9605:	mov    QWORD PTR [r15+r12*8],rax
   a9609:	cmp    edx,r14d
   a960c:	jne    a961b <<horizon_world::chunk::BlockSection>::fill_run+0x36b>
   a960e:	sub    r12,rsi
   a9611:	dec    r13d
   a9614:	jg     a95de <<horizon_world::chunk::BlockSection>::fill_run+0x32e>
   a9616:	jmp    a97ab <<horizon_world::chunk::BlockSection>::fill_run+0x4fb>
   a961b:	mov    QWORD PTR [rsp+0xa0],rsi
   a9623:	mov    edi,r14d
   a9626:	mov    rsi,QWORD PTR [r11+0x28]
   a962a:	cmp    rdi,rsi
   a962d:	jae    a984f <<horizon_world::chunk::BlockSection>::fill_run+0x59f>
   a9633:	mov    rax,QWORD PTR [r11+0x20]
   a9637:	xor    ecx,ecx
   a9639:	cmp    r8d,r14d
   a963c:	sete   sil
   a9640:	dec    WORD PTR [rax+rdi*2]
   a9644:	jne    a96f7 <<horizon_world::chunk::BlockSection>::fill_run+0x447>
   a964a:	mov    QWORD PTR [rsp+0x90],rdi
   a9652:	mov    BYTE PTR [rsp+0x3],sil
   a9657:	mov    rsi,QWORD PTR [r11+0x40]
   a965b:	cmp    rsi,QWORD PTR [r11+0x30]
   a965f:	jne    a96a9 <<horizon_world::chunk::BlockSection>::fill_run+0x3f9>
   a9661:	mov    rdi,QWORD PTR [rsp+0x98]
   a9669:	mov    DWORD PTR [rsp+0x44],r9d
   a966e:	mov    QWORD PTR [rsp+0x88],r10
   a9676:	mov    QWORD PTR [rsp+0x80],rsi
   a967e:	call   QWORD PTR [rip+0x76564]        # 11fbe8 <_DYNAMIC+0x720>
   a9684:	mov    rsi,QWORD PTR [rsp+0x80]
   a968c:	xor    ecx,ecx
   a968e:	mov    r10,QWORD PTR [rsp+0x88]
   a9696:	mov    r9d,DWORD PTR [rsp+0x44]
   a969b:	mov    r8d,DWORD PTR [rsp+0x24]
   a96a0:	mov    edx,DWORD PTR [rsp+0x4]
   a96a4:	mov    r11,QWORD PTR [rsp+0x8]
   a96a9:	mov    rax,QWORD PTR [r11+0x38]
   a96ad:	mov    DWORD PTR [rax+rsi*4],r14d
   a96b1:	inc    rsi
   a96b4:	mov    QWORD PTR [r11+0x40],rsi
   a96b8:	mov    rsi,QWORD PTR [r11+0x10]
   a96bc:	mov    rdi,QWORD PTR [rsp+0x90]
   a96c4:	cmp    rdi,rsi
   a96c7:	jae    a985c <<horizon_world::chunk::BlockSection>::fill_run+0x5ac>
   a96cd:	mov    rax,QWORD PTR [r11+0x8]
   a96d1:	mov    eax,DWORD PTR [rax+rdi*4]
   a96d4:	shl    rax,0x20
   a96d8:	inc    r14d
   a96db:	or     r14,rax
   a96de:	cmp    QWORD PTR [r11+0x88],r14
   a96e5:	movzx  esi,BYTE PTR [rsp+0x3]
   a96ea:	jne    a96f7 <<horizon_world::chunk::BlockSection>::fill_run+0x447>
   a96ec:	mov    QWORD PTR [r11+0x88],0x0
   a96f7:	inc    r9d
   a96fa:	lea    r14d,[r13-0x1]
   a96fe:	mov    cl,sil
   a9701:	add    ebp,ecx
   a9703:	cmp    r13d,0x1
   a9707:	mov    rsi,QWORD PTR [rsp+0xa0]
   a970f:	mov    rax,QWORD PTR [rsp+0x30]
   a9714:	jg     a95d8 <<horizon_world::chunk::BlockSection>::fill_run+0x328>
   a971a:	jmp    a97ab <<horizon_world::chunk::BlockSection>::fill_run+0x4fb>
   a971f:	sub    r14d,r8d
   a9722:	test   r14d,r14d
   a9725:	jle    a97d4 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   a972b:	add    r13,QWORD PTR [rsp+0x38]
   a9730:	lea    r14,[rdi+r13*1]
   a9734:	add    r14,0xffffffffffffff00
   a973b:	mov    r15,QWORD PTR [rip+0x7615e]        # 11f8a0 <_DYNAMIC+0x3d8>
   a9742:	mov    r12d,DWORD PTR [rsp+0xe0]
   a974a:	mov    r13,rsi
   a974d:	lea    rdi,[rsp+0x48]
   a9752:	mov    rsi,r11
   a9755:	mov    rdx,r14
   a9758:	mov    ecx,r12d
   a975b:	call   r15
   a975e:	cmp    DWORD PTR [rsp+0x48],0x1
   a9763:	je     a93a0 <<horizon_world::chunk::BlockSection>::fill_run+0xf0>
   a9769:	mov    eax,DWORD PTR [rsp+0xe8]
   a9770:	mov    rcx,rax
   a9773:	cmp    r12d,ecx
   a9776:	setne  al
   a9779:	cmp    DWORD PTR [rsp+0x4c],ecx
   a977d:	sete   cl
   a9780:	and    cl,al
   a9782:	movzx  eax,cl
   a9785:	add    ebp,eax
   a9787:	add    r14,0xffffffffffffff00
   a978e:	mov    rsi,r13
   a9791:	dec    esi
   a9793:	cmp    esi,0x1
   a9796:	mov    r11,QWORD PTR [rsp+0x8]
   a979b:	jg     a974a <<horizon_world::chunk::BlockSection>::fill_run+0x49a>
   a979d:	jmp    a97d4 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   a979f:	xor    r9d,r9d
   a97a2:	mov    r11,QWORD PTR [rsp+0x8]
   a97a7:	mov    edx,DWORD PTR [rsp+0x4]
   a97ab:	mov    eax,edx
   a97ad:	mov    rsi,QWORD PTR [r11+0x28]
   a97b1:	cmp    rsi,rax
   a97b4:	jbe    a982f <<horizon_world::chunk::BlockSection>::fill_run+0x57f>
   a97b6:	mov    rcx,QWORD PTR [r11+0x20]
   a97ba:	add    WORD PTR [rcx+rax*2],r9w
   a97bf:	mov    rsi,QWORD PTR [r11+0x28]
   a97c3:	cmp    rsi,rax
   a97c6:	jbe    a983f <<horizon_world::chunk::BlockSection>::fill_run+0x58f>
   a97c8:	mov    rcx,QWORD PTR [r11+0x20]
   a97cc:	cmp    WORD PTR [rcx+rax*2],0x1000
   a97d2:	je     a97fb <<horizon_world::chunk::BlockSection>::fill_run+0x54b>
   a97d4:	mov    WORD PTR [rbx+0x2],bp
   a97d8:	mov    WORD PTR [rbx],0x0
   a97dd:	jmp    a9346 <<horizon_world::chunk::BlockSection>::fill_run+0x96>
   a97e2:	lea    rdi,[rip+0xfffffffffffc0bfd]        # 6a3e6 <anon.d7035d9b0dab72c794f3580d8c04391f.438.llvm.4050793086170955592+0x19>
   a97e9:	lea    rdx,[rip+0x6f2c8]        # 118ab8 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x188>
   a97f0:	mov    esi,0x1a
   a97f5:	call   QWORD PTR [rip+0x76295]        # 11fa90 <_DYNAMIC+0x5c8>
   a97fb:	mov    rdi,r11
   a97fe:	mov    esi,DWORD PTR [rsp+0xe0]
   a9805:	call   a9150 <<horizon_world::chunk::BlockSection>::collapse>
   a980a:	jmp    a97d4 <<horizon_world::chunk::BlockSection>::fill_run+0x524>
   a980c:	mov    edi,0x1
   a9811:	mov    esi,0x1f
   a9816:	call   QWORD PTR [rip+0x75eec]        # 11f708 <_DYNAMIC+0x240>
   a981c:	lea    rdx,[rip+0x6f12d]        # 118950 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x20>
   a9823:	mov    rdi,r12
   a9826:	mov    rsi,r10
   a9829:	call   QWORD PTR [rip+0x75f31]        # 11f760 <_DYNAMIC+0x298>
   a982f:	lea    rdx,[rip+0x6f29a]        # 118ad0 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x1a0>
   a9836:	mov    rdi,rax
   a9839:	call   QWORD PTR [rip+0x75f21]        # 11f760 <_DYNAMIC+0x298>
   a983f:	lea    rdx,[rip+0x6f2a2]        # 118ae8 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x1b8>
   a9846:	mov    rdi,rax
   a9849:	call   QWORD PTR [rip+0x75f11]        # 11f760 <_DYNAMIC+0x298>
   a984f:	lea    rdx,[rip+0x6f2aa]        # 118b00 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x1d0>
   a9856:	call   QWORD PTR [rip+0x75f04]        # 11f760 <_DYNAMIC+0x298>
   a985c:	lea    rdx,[rip+0x6f2b5]        # 118b18 <anon.d7035d9b0dab72c794f3580d8c04391f.370.llvm.4050793086170955592+0x1e8>
   a9863:	call   QWORD PTR [rip+0x75ef7]        # 11f760 <_DYNAMIC+0x298>
