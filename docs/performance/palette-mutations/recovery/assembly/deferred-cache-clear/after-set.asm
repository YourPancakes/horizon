
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000b30f0 <<horizon_world::chunk::BlockSection>::set>:
   b30f0:	push   rbp
   b30f1:	push   r15
   b30f3:	push   r14
   b30f5:	push   r13
   b30f7:	push   r12
   b30f9:	push   rbx
   b30fa:	sub    rsp,0x38
   b30fe:	cmp    rdx,0xfff
   b3105:	ja     b3596 <<horizon_world::chunk::BlockSection>::set+0x4a6>
   b310b:	mov    r15d,ecx
   b310e:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   b3113:	je     b314b <<horizon_world::chunk::BlockSection>::set+0x5b>
   b3115:	cmp    BYTE PTR [rsi+0x78],0x0
   b3119:	je     b316c <<horizon_world::chunk::BlockSection>::set+0x7c>
   b311b:	mov    r8,QWORD PTR [rsi+0x68]
   b311f:	test   r8,r8
   b3122:	je     b3647 <<horizon_world::chunk::BlockSection>::set+0x557>
   b3128:	mov    rax,rdx
   b312b:	or     rax,r8
   b312e:	mov    rcx,rdx
   b3131:	shr    rax,0x20
   b3135:	je     b31e1 <<horizon_world::chunk::BlockSection>::set+0xf1>
   b313b:	mov    rax,rdx
   b313e:	xor    edx,edx
   b3140:	div    r8
   b3143:	mov    r8,rdx
   b3146:	jmp    b31eb <<horizon_world::chunk::BlockSection>::set+0xfb>
   b314b:	cmp    QWORD PTR [rsi+0x10],0x0
   b3150:	je     b3636 <<horizon_world::chunk::BlockSection>::set+0x546>
   b3156:	mov    rax,QWORD PTR [rsi+0x8]
   b315a:	cmp    DWORD PTR [rax],r15d
   b315d:	jne    b35bf <<horizon_world::chunk::BlockSection>::set+0x4cf>
   b3163:	mov    DWORD PTR [rdi+0x4],r15d
   b3167:	jmp    b351f <<horizon_world::chunk::BlockSection>::set+0x42f>
   b316c:	movzx  ecx,BYTE PTR [rsi+0x79]
   b3170:	lea    eax,[rcx-0x1]
   b3173:	mov    r8d,ecx
   b3176:	xor    r8b,al
   b3179:	cmp    r8b,al
   b317c:	jbe    b31b2 <<horizon_world::chunk::BlockSection>::set+0xc2>
   b317e:	or     ecx,0x100
   b3184:	tzcnt  r9d,ecx
   b3189:	mov    cl,0x6
   b318b:	sub    cl,r9b
   b318e:	mov    rax,rdx
   b3191:	shr    rax,cl
   b3194:	mov    r10d,0x40
   b319a:	mov    ecx,r9d
   b319d:	shr    r10,cl
   b31a0:	add    r10d,0xfff
   b31a7:	mov    r8d,edx
   b31aa:	and    r8d,r10d
   b31ad:	shl    r8d,cl
   b31b0:	jmp    b31f6 <<horizon_world::chunk::BlockSection>::set+0x106>
   b31b2:	cmp    cl,0x21
   b31b5:	jae    b367a <<horizon_world::chunk::BlockSection>::set+0x58a>
   b31bb:	lea    r9,[rip+0xfffffffffffb767e]        # 6a840 <anon.4281791d274b0db3590e93bca06d0650.421.llvm.6047069545291018806+0xac>
   b31c2:	mov    eax,DWORD PTR [r9+rcx*8]
   b31c6:	imul   eax,edx
   b31c9:	shr    eax,0x14
   b31cc:	mov    r8d,ecx
   b31cf:	imul   r8d,edx
   b31d3:	mov    r10d,eax
   b31d6:	imul   r10d,DWORD PTR [r9+rcx*8+0x4]
   b31dc:	sub    r8d,r10d
   b31df:	jmp    b31f6 <<horizon_world::chunk::BlockSection>::set+0x106>
   b31e1:	mov    eax,edx
   b31e3:	xor    edx,edx
   b31e5:	div    r8d
   b31e8:	mov    r8d,edx
   b31eb:	movzx  edx,BYTE PTR [rsi+0x79]
   b31ef:	imul   r8d,edx
   b31f3:	mov    rdx,rcx
   b31f6:	mov    rcx,QWORD PTR [rsi+0x58]
   b31fa:	cmp    rax,rcx
   b31fd:	jae    b3603 <<horizon_world::chunk::BlockSection>::set+0x513>
   b3203:	mov    r12,QWORD PTR [rsi+0x50]
   b3207:	mov    r13,QWORD PTR [r12+rax*8]
   b320b:	mov    ecx,r8d
   b320e:	and    ecx,0x3f
   b3211:	mov    r14,r13
   b3214:	shr    r14,cl
   b3217:	mov    rbp,QWORD PTR [rsi+0x70]
   b321b:	and    r14,rbp
   b321e:	mov    ebx,r14d
   b3221:	mov    r10,QWORD PTR [rsi+0x10]
   b3225:	cmp    rbx,r10
   b3228:	jae    b3616 <<horizon_world::chunk::BlockSection>::set+0x526>
   b322e:	mov    r11,QWORD PTR [rsi+0x8]
   b3232:	mov    r9d,DWORD PTR [r11+rbx*4]
   b3236:	cmp    r9d,r15d
   b3239:	jne    b3243 <<horizon_world::chunk::BlockSection>::set+0x153>
   b323b:	mov    ebx,r15d
   b323e:	jmp    b351c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b3243:	mov    QWORD PTR [rsp+0x18],rbx
   b3248:	mov    QWORD PTR [rsp+0x10],r9
   b324d:	mov    r9d,DWORD PTR [rsi+0x8c]
   b3254:	test   r9d,r9d
   b3257:	sete   bl
   b325a:	mov    QWORD PTR [rsp+0x8],r15
   b325f:	cmp    DWORD PTR [rsi+0x88],r15d
   b3266:	setne  r15b
   b326a:	or     r15b,bl
   b326d:	jne    b32e8 <<horizon_world::chunk::BlockSection>::set+0x1f8>
   b326f:	shl    rbp,cl
   b3272:	dec    r9d
   b3275:	not    rbp
   b3278:	and    r13,rbp
   b327b:	mov    rdx,r9
   b327e:	shl    rdx,cl
   b3281:	or     rdx,r13
   b3284:	mov    QWORD PTR [r12+rax*8],rdx
   b3288:	mov    rax,QWORD PTR [rsi+0x28]
   b328c:	mov    r8,QWORD PTR [rsp+0x18]
   b3291:	cmp    r8,rax
   b3294:	jae    b3654 <<horizon_world::chunk::BlockSection>::set+0x564>
   b329a:	mov    rax,QWORD PTR [rsi+0x20]
   b329e:	movzx  ecx,WORD PTR [rax+r8*2]
   b32a3:	dec    ecx
   b32a5:	mov    WORD PTR [rax+r8*2],cx
   b32aa:	mov    rax,QWORD PTR [rsi+0x28]
   b32ae:	cmp    rax,r9
   b32b1:	mov    rbx,QWORD PTR [rsp+0x10]
   b32b6:	jbe    b3667 <<horizon_world::chunk::BlockSection>::set+0x577>
   b32bc:	mov    rax,QWORD PTR [rsi+0x20]
   b32c0:	movzx  ebp,WORD PTR [rax+r9*2]
   b32c5:	inc    ebp
   b32c7:	mov    WORD PTR [rax+r9*2],bp
   b32cc:	test   cx,cx
   b32cf:	je     b3378 <<horizon_world::chunk::BlockSection>::set+0x288>
   b32d5:	movzx  eax,bp
   b32d8:	cmp    eax,0x1000
   b32dd:	jne    b351c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b32e3:	jmp    b33b8 <<horizon_world::chunk::BlockSection>::set+0x2c8>
   b32e8:	cmp    r10,0x11
   b32ec:	jae    b3356 <<horizon_world::chunk::BlockSection>::set+0x266>
   b32ee:	mov    r9,QWORD PTR [rsi+0x20]
   b32f2:	mov    rcx,QWORD PTR [rsi+0x28]
   b32f6:	cmp    r10,rcx
   b32f9:	mov    r13,rcx
   b32fc:	cmovb  r13,r10
   b3300:	test   rcx,rcx
   b3303:	mov    r15,QWORD PTR [rsp+0x8]
   b3308:	je     b33c8 <<horizon_world::chunk::BlockSection>::set+0x2d8>
   b330e:	xor    r12d,r12d
   b3311:	jmp    b332c <<horizon_world::chunk::BlockSection>::set+0x23c>
   b3313:	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   b3320:	inc    r12
   b3323:	cmp    r13,r12
   b3326:	je     b33c8 <<horizon_world::chunk::BlockSection>::set+0x2d8>
   b332c:	cmp    DWORD PTR [r11+r12*4],r15d
   b3330:	jne    b3320 <<horizon_world::chunk::BlockSection>::set+0x230>
   b3332:	cmp    WORD PTR [r9+r12*2],0x0
   b3338:	je     b3320 <<horizon_world::chunk::BlockSection>::set+0x230>
   b333a:	mov    DWORD PTR [rsi+0x88],r15d
   b3341:	lea    ecx,[r12+0x1]
   b3346:	mov    DWORD PTR [rsi+0x8c],ecx
   b334c:	mov    rbx,QWORD PTR [rsp+0x10]
   b3351:	jmp    b3461 <<horizon_world::chunk::BlockSection>::set+0x371>
   b3356:	mov    r15,rdi
   b3359:	mov    rcx,rax
   b335c:	mov    r9d,r14d
   b335f:	push   QWORD PTR [rsp+0x8]
   b3363:	push   QWORD PTR [rsp+0x18]
   b3367:	call   b1c10 <<horizon_world::chunk::BlockSection>::set_indexed>
   b336c:	add    rsp,0x10
   b3370:	mov    rax,r15
   b3373:	jmp    b3528 <<horizon_world::chunk::BlockSection>::set+0x438>
   b3378:	mov    r15,QWORD PTR [rsi+0x40]
   b337c:	cmp    r15,QWORD PTR [rsi+0x30]
   b3380:	jne    b339b <<horizon_world::chunk::BlockSection>::set+0x2ab>
   b3382:	lea    rax,[rsi+0x30]
   b3386:	mov    r12,rdi
   b3389:	mov    rdi,rax
   b338c:	mov    r13,rsi
   b338f:	call   QWORD PTR [rip+0x6cbab]        # 11ff40 <_DYNAMIC+0x738>
   b3395:	mov    rsi,r13
   b3398:	mov    rdi,r12
   b339b:	mov    rax,QWORD PTR [rsi+0x38]
   b339f:	mov    DWORD PTR [rax+r15*4],r14d
   b33a3:	inc    r15
   b33a6:	mov    QWORD PTR [rsi+0x40],r15
   b33aa:	movzx  eax,bp
   b33ad:	cmp    eax,0x1000
   b33b2:	jne    b351c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b33b8:	mov    r14,rdi
   b33bb:	mov    rdi,rsi
   b33be:	mov    rsi,QWORD PTR [rsp+0x8]
   b33c3:	jmp    b35f6 <<horizon_world::chunk::BlockSection>::set+0x506>
   b33c8:	mov    rbx,QWORD PTR [rsi+0x80]
   b33cf:	mov    r15d,r15d
   b33d2:	mov    rbx,QWORD PTR [rbx]
   b33d5:	cmp    QWORD PTR [rbx+0x20],r15
   b33d9:	jbe    b35d2 <<horizon_world::chunk::BlockSection>::set+0x4e2>
   b33df:	mov    r12,QWORD PTR [rsp+0x18]
   b33e4:	cmp    r12,rcx
   b33e7:	mov    rbx,QWORD PTR [rsp+0x10]
   b33ec:	jae    b368f <<horizon_world::chunk::BlockSection>::set+0x59f>
   b33f2:	cmp    WORD PTR [r9+r12*2],0x1
   b33f8:	mov    r15,QWORD PTR [rsp+0x8]
   b33fd:	jne    b3419 <<horizon_world::chunk::BlockSection>::set+0x329>
   b33ff:	mov    DWORD PTR [r11+r12*4],r15d
   b3403:	inc    r14d
   b3406:	mov    DWORD PTR [rsi+0x88],r15d
   b340d:	mov    DWORD PTR [rsi+0x8c],r14d
   b3414:	jmp    b351c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b3419:	mov    rcx,QWORD PTR [rsi+0x40]
   b341d:	test   rcx,rcx
   b3420:	je     b3537 <<horizon_world::chunk::BlockSection>::set+0x447>
   b3426:	lea    rdx,[rcx-0x1]
   b342a:	mov    QWORD PTR [rsi+0x40],rdx
   b342e:	mov    rdx,QWORD PTR [rsi+0x38]
   b3432:	mov    r12d,DWORD PTR [rdx+rcx*4-0x4]
   b3437:	cmp    r10,r12
   b343a:	jbe    b36b5 <<horizon_world::chunk::BlockSection>::set+0x5c5>
   b3440:	mov    DWORD PTR [r11+r12*4],r15d
   b3444:	mov    DWORD PTR [rsi+0x88],r15d
   b344b:	lea    ecx,[r12+0x1]
   b3450:	cmp    QWORD PTR [rsi+0x48],0xffffffffffffffff
   b3455:	mov    DWORD PTR [rsi+0x8c],ecx
   b345b:	je     b35e0 <<horizon_world::chunk::BlockSection>::set+0x4f0>
   b3461:	mov    rcx,QWORD PTR [rsi+0x58]
   b3465:	cmp    rax,rcx
   b3468:	jae    b36a2 <<horizon_world::chunk::BlockSection>::set+0x5b2>
   b346e:	mov    rdx,QWORD PTR [rsi+0x50]
   b3472:	mov    r10,QWORD PTR [rsi+0x70]
   b3476:	mov    ecx,r8d
   b3479:	shl    r10,cl
   b347c:	not    r10
   b347f:	and    r10,QWORD PTR [rdx+rax*8]
   b3483:	mov    r9d,r12d
   b3486:	mov    r11,r9
   b3489:	shl    r11,cl
   b348c:	or     r11,r10
   b348f:	mov    QWORD PTR [rdx+rax*8],r11
   b3493:	mov    rax,QWORD PTR [rsi+0x28]
   b3497:	mov    r8,QWORD PTR [rsp+0x18]
   b349c:	cmp    r8,rax
   b349f:	jae    b3654 <<horizon_world::chunk::BlockSection>::set+0x564>
   b34a5:	mov    rax,QWORD PTR [rsi+0x20]
   b34a9:	movzx  ecx,WORD PTR [rax+r8*2]
   b34ae:	dec    ecx
   b34b0:	mov    WORD PTR [rax+r8*2],cx
   b34b5:	mov    rax,QWORD PTR [rsi+0x28]
   b34b9:	cmp    rax,r9
   b34bc:	jbe    b3667 <<horizon_world::chunk::BlockSection>::set+0x577>
   b34c2:	mov    rax,QWORD PTR [rsi+0x20]
   b34c6:	movzx  ebp,WORD PTR [rax+r9*2]
   b34cb:	inc    ebp
   b34cd:	mov    WORD PTR [rax+r9*2],bp
   b34d2:	test   cx,cx
   b34d5:	jne    b350e <<horizon_world::chunk::BlockSection>::set+0x41e>
   b34d7:	mov    r15,QWORD PTR [rsi+0x40]
   b34db:	cmp    r15,QWORD PTR [rsi+0x30]
   b34df:	jne    b34fa <<horizon_world::chunk::BlockSection>::set+0x40a>
   b34e1:	lea    rax,[rsi+0x30]
   b34e5:	mov    r12,rdi
   b34e8:	mov    rdi,rax
   b34eb:	mov    r13,rsi
   b34ee:	call   QWORD PTR [rip+0x6ca4c]        # 11ff40 <_DYNAMIC+0x738>
   b34f4:	mov    rsi,r13
   b34f7:	mov    rdi,r12
   b34fa:	mov    rax,QWORD PTR [rsi+0x38]
   b34fe:	mov    DWORD PTR [rax+r15*4],r14d
   b3502:	inc    r15
   b3505:	mov    QWORD PTR [rsi+0x40],r15
   b3509:	mov    r15,QWORD PTR [rsp+0x8]
   b350e:	movzx  eax,bp
   b3511:	cmp    eax,0x1000
   b3516:	je     b35ed <<horizon_world::chunk::BlockSection>::set+0x4fd>
   b351c:	mov    DWORD PTR [rdi+0x4],ebx
   b351f:	mov    DWORD PTR [rdi],0x0
   b3525:	mov    rax,rdi
   b3528:	add    rsp,0x38
   b352c:	pop    rbx
   b352d:	pop    r12
   b352f:	pop    r13
   b3531:	pop    r14
   b3533:	pop    r15
   b3535:	pop    rbp
   b3536:	ret
   b3537:	mov    QWORD PTR [rsp+0x20],rdx
   b353c:	mov    rbp,rdi
   b353f:	lea    rdi,[rsp+0x28]
   b3544:	mov    r13,rsi
   b3547:	mov    edx,r15d
   b354a:	call   b2720 <<horizon_world::chunk::BlockSection>::append_state>
   b354f:	cmp    DWORD PTR [rsp+0x28],0x1
   b3554:	jne    b356b <<horizon_world::chunk::BlockSection>::set+0x47b>
   b3556:	mov    rax,QWORD PTR [rsp+0x30]
   b355b:	mov    rdi,rbp
   b355e:	mov    QWORD PTR [rbp+0x8],rax
   b3562:	mov    DWORD PTR [rbp+0x0],0x1
   b3569:	jmp    b3525 <<horizon_world::chunk::BlockSection>::set+0x435>
   b356b:	lea    rdi,[r13+0x48]
   b356f:	cmp    QWORD PTR [rdi],0xffffffffffffffff
   b3573:	je     b3629 <<horizon_world::chunk::BlockSection>::set+0x539>
   b3579:	mov    r12d,DWORD PTR [rsp+0x2c]
   b357e:	mov    rsi,QWORD PTR [rsp+0x20]
   b3583:	call   b1800 <<horizon_core::storage::PackedStorage>::slot_of>
   b3588:	mov    r8d,edx
   b358b:	mov    rdi,rbp
   b358e:	mov    rsi,r13
   b3591:	jmp    b3444 <<horizon_world::chunk::BlockSection>::set+0x354>
   b3596:	lea    rax,[rip+0xfffffffffffb70fe]        # 6a69b <anon.168136369d37efc87b110eef494b157f.349.llvm.6543910341074406923+0x1ef>
   b359d:	mov    esi,0x1b
   b35a2:	mov    rbx,rdi
   b35a5:	mov    rdi,rax
   b35a8:	call   aaab0 <horizon_world::compression::invalid::<&str>>
   b35ad:	mov    rdi,rbx
   b35b0:	mov    QWORD PTR [rbx+0x8],rax
   b35b4:	mov    DWORD PTR [rbx],0x1
   b35ba:	jmp    b3525 <<horizon_world::chunk::BlockSection>::set+0x435>
   b35bf:	mov    r14,rdi
   b35c2:	mov    ecx,r15d
   b35c5:	call   b2cb0 <<horizon_world::chunk::BlockSection>::grow_uniform>
   b35ca:	mov    rax,r14
   b35cd:	jmp    b3528 <<horizon_world::chunk::BlockSection>::set+0x438>
   b35d2:	lea    rax,[rip+0xfffffffffffb71bb]        # 6a794 <anon.4281791d274b0db3590e93bca06d0650.421.llvm.6047069545291018806>
   b35d9:	mov    esi,0x19
   b35de:	jmp    b35a2 <<horizon_world::chunk::BlockSection>::set+0x4b2>
   b35e0:	lea    rdi,[rip+0x65971]        # 118f58 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x110>
   b35e7:	call   QWORD PTR [rip+0x6c50b]        # 11faf8 <_DYNAMIC+0x2f0>
   b35ed:	mov    r14,rdi
   b35f0:	mov    rdi,rsi
   b35f3:	mov    esi,r15d
   b35f6:	call   b3ba0 <<horizon_world::chunk::BlockSection>::collapse>
   b35fb:	mov    rdi,r14
   b35fe:	jmp    b351c <<horizon_world::chunk::BlockSection>::set+0x42c>
   b3603:	lea    rdx,[rip+0x658be]        # 118ec8 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x80>
   b360a:	mov    rdi,rax
   b360d:	mov    rsi,rcx
   b3610:	call   QWORD PTR [rip+0x6c48a]        # 11faa0 <_DYNAMIC+0x298>
   b3616:	lea    rdx,[rip+0x65983]        # 118fa0 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x158>
   b361d:	mov    rdi,rbx
   b3620:	mov    rsi,r10
   b3623:	call   QWORD PTR [rip+0x6c477]        # 11faa0 <_DYNAMIC+0x298>
   b3629:	lea    rdi,[rip+0x65678]        # 118ca8 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x150>
   b3630:	call   QWORD PTR [rip+0x6c4c2]        # 11faf8 <_DYNAMIC+0x2f0>
   b3636:	lea    rdx,[rip+0x6597b]        # 118fb8 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x170>
   b363d:	xor    edi,edi
   b363f:	xor    esi,esi
   b3641:	call   QWORD PTR [rip+0x6c459]        # 11faa0 <_DYNAMIC+0x298>
   b3647:	lea    rdi,[rip+0x6584a]        # 118e98 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x50>
   b364e:	call   QWORD PTR [rip+0x6c5ac]        # 11fc00 <_DYNAMIC+0x3f8>
   b3654:	lea    rdx,[rip+0x65915]        # 118f70 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x128>
   b365b:	mov    rdi,r8
   b365e:	mov    rsi,rax
   b3661:	call   QWORD PTR [rip+0x6c439]        # 11faa0 <_DYNAMIC+0x298>
   b3667:	lea    rdx,[rip+0x6591a]        # 118f88 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x140>
   b366e:	mov    rdi,r9
   b3671:	mov    rsi,rax
   b3674:	call   QWORD PTR [rip+0x6c426]        # 11faa0 <_DYNAMIC+0x298>
   b367a:	lea    rdx,[rip+0x659df]        # 119060 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0x218>
   b3681:	mov    esi,0x21
   b3686:	mov    rdi,rcx
   b3689:	call   QWORD PTR [rip+0x6c411]        # 11faa0 <_DYNAMIC+0x298>
   b368f:	lea    rdx,[rip+0x655ca]        # 118c60 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x108>
   b3696:	mov    rdi,r12
   b3699:	mov    rsi,rcx
   b369c:	call   QWORD PTR [rip+0x6c3fe]        # 11faa0 <_DYNAMIC+0x298>
   b36a2:	lea    rdx,[rip+0x6584f]        # 118ef8 <anon.4281791d274b0db3590e93bca06d0650.357.llvm.6047069545291018806+0xb0>
   b36a9:	mov    rdi,rax
   b36ac:	mov    rsi,rcx
   b36af:	call   QWORD PTR [rip+0x6c3eb]        # 11faa0 <_DYNAMIC+0x298>
   b36b5:	lea    rdx,[rip+0x655d4]        # 118c90 <anon.168136369d37efc87b110eef494b157f.351.llvm.6543910341074406923+0x138>
   b36bc:	mov    rdi,r12
   b36bf:	mov    rsi,r10
   b36c2:	call   QWORD PTR [rip+0x6c3d8]        # 11faa0 <_DYNAMIC+0x298>
