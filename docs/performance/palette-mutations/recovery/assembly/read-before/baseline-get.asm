
/workspace/scratch/385da34ebe58/horizon-baseline-perf/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

0000000000033490 <<horizon_core::paletted::PalettedContainer>::get>:
   33490:	push   %rax
   33491:	mov    0x18(%rdi),%rax
   33495:	movabs $0x8000000000000000,%rcx
   3349f:	xor    %rax,%rcx
   334a2:	test   %rax,%rax
   334a5:	mov    $0x1,%eax
   334aa:	cmovs  %rcx,%rax
   334ae:	test   %rax,%rax
   334b1:	je     334f9 <<horizon_core::paletted::PalettedContainer>::get+0x69>
   334b3:	cmp    $0x1,%rax
   334b7:	jne    334fe <<horizon_core::paletted::PalettedContainer>::get+0x6e>
   334b9:	movzbl 0x52(%rdi),%eax
   334bd:	lea    -0x1(%rax),%ecx
   334c0:	mov    %eax,%edx
   334c2:	xor    %cl,%dl
   334c4:	cmp    %cl,%dl
   334c6:	jbe    33545 <<horizon_core::paletted::PalettedContainer>::get+0xb5>
   334c8:	lea    0x100(%rax),%ecx
   334ce:	tzcnt  %ecx,%r8d
   334d3:	mov    $0x6,%cl
   334d5:	sub    %r8b,%cl
   334d8:	mov    %rsi,%r9
   334db:	shr    %cl,%r9
   334de:	mov    $0x40,%edx
   334e3:	mov    %r8d,%ecx
   334e6:	shr    %cl,%rdx
   334e9:	mov    $0xffffffff,%ecx
   334ee:	add    %edx,%ecx
   334f0:	and    %ecx,%esi
   334f2:	mov    %r8d,%ecx
   334f5:	shl    %cl,%esi
   334f7:	jmp    3356d <<horizon_core::paletted::PalettedContainer>::get+0xdd>
   334f9:	mov    0x20(%rdi),%eax
   334fc:	pop    %rcx
   334fd:	ret
   334fe:	movzbl 0x52(%rdi),%r8d
   33503:	lea    -0x1(%r8),%eax
   33507:	mov    %r8d,%ecx
   3350a:	xor    %al,%cl
   3350c:	cmp    %al,%cl
   3350e:	jbe    335b0 <<horizon_core::paletted::PalettedContainer>::get+0x120>
   33514:	lea    0x100(%r8),%eax
   3351b:	tzcnt  %eax,%eax
   3351f:	mov    $0x6,%cl
   33521:	sub    %al,%cl
   33523:	mov    %rsi,%r9
   33526:	shr    %cl,%r9
   33529:	mov    $0x40,%edx
   3352e:	mov    %eax,%ecx
   33530:	shr    %cl,%rdx
   33533:	mov    $0xffffffff,%ecx
   33538:	add    %edx,%ecx
   3353a:	and    %ecx,%esi
   3353c:	mov    %eax,%ecx
   3353e:	shl    %cl,%esi
   33540:	jmp    335dc <<horizon_core::paletted::PalettedContainer>::get+0x14c>
   33545:	cmp    $0x21,%al
   33547:	jae    3363b <<horizon_core::paletted::PalettedContainer>::get+0x1ab>
   3354d:	lea    -0x20a38(%rip),%rcx        # 12b1c <anon.24a5a6c0ba4891b70d8c6a6ff345635a.1.llvm.14883691188796083047+0x43c>
   33554:	mov    (%rcx,%rax,8),%r9d
   33558:	imul   %esi,%r9d
   3355c:	shr    $0x14,%r9d
   33560:	imul   %eax,%esi
   33563:	mov    %r9d,%edx
   33566:	imul   0x4(%rcx,%rax,8),%edx
   3356b:	sub    %edx,%esi
   3356d:	mov    0x10(%rdi),%rcx
   33571:	cmp    %rcx,%r9
   33574:	jae    33605 <<horizon_core::paletted::PalettedContainer>::get+0x175>
   3357a:	mov    0x8(%rdi),%rcx
   3357e:	mov    (%rcx,%r9,8),%rdx
   33582:	mov    %esi,%ecx
   33584:	shr    %cl,%rdx
   33587:	mov    $0xffffffffffffffff,%r8
   3358e:	mov    %eax,%ecx
   33590:	shl    %cl,%r8
   33593:	mov    0x28(%rdi),%rsi
   33597:	not    %r8
   3359a:	and    %rdx,%r8
   3359d:	cmp    %rsi,%r8
   335a0:	jae    3362b <<horizon_core::paletted::PalettedContainer>::get+0x19b>
   335a6:	mov    0x20(%rdi),%rax
   335aa:	mov    (%rax,%r8,4),%eax
   335ae:	pop    %rcx
   335af:	ret
   335b0:	cmp    $0x21,%r8b
   335b4:	jae    33650 <<horizon_core::paletted::PalettedContainer>::get+0x1c0>
   335ba:	lea    -0x20aa5(%rip),%rax        # 12b1c <anon.24a5a6c0ba4891b70d8c6a6ff345635a.1.llvm.14883691188796083047+0x43c>
   335c1:	mov    (%rax,%r8,8),%r9d
   335c5:	imul   %esi,%r9d
   335c9:	shr    $0x14,%r9d
   335cd:	imul   %r8d,%esi
   335d1:	mov    %r9d,%ecx
   335d4:	imul   0x4(%rax,%r8,8),%ecx
   335da:	sub    %ecx,%esi
   335dc:	mov    0x10(%rdi),%rax
   335e0:	cmp    %rax,%r9
   335e3:	jae    33618 <<horizon_core::paletted::PalettedContainer>::get+0x188>
   335e5:	mov    0x8(%rdi),%rax
   335e9:	mov    (%rax,%r9,8),%rax
   335ed:	mov    %esi,%ecx
   335ef:	shr    %cl,%rax
   335f2:	mov    $0xffffffffffffffff,%rdx
   335f9:	mov    %r8d,%ecx
   335fc:	shl    %cl,%rdx
   335ff:	not    %edx
   33601:	and    %edx,%eax
   33603:	pop    %rcx
   33604:	ret
   33605:	lea    0x50c9c(%rip),%rdx        # 842a8 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x288>
   3360c:	mov    %r9,%rdi
   3360f:	mov    %rcx,%rsi
   33612:	call   *0x539c8(%rip)        # 86fe0 <_DYNAMIC+0x338>
   33618:	lea    0x50c89(%rip),%rdx        # 842a8 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x288>
   3361f:	mov    %r9,%rdi
   33622:	mov    %rax,%rsi
   33625:	call   *0x539b5(%rip)        # 86fe0 <_DYNAMIC+0x338>
   3362b:	lea    0x50c5e(%rip),%rdx        # 84290 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x270>
   33632:	mov    %r8,%rdi
   33635:	call   *0x539a5(%rip)        # 86fe0 <_DYNAMIC+0x338>
   3363b:	lea    0x50c7e(%rip),%rdx        # 842c0 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x2a0>
   33642:	mov    $0x21,%esi
   33647:	mov    %rax,%rdi
   3364a:	call   *0x53990(%rip)        # 86fe0 <_DYNAMIC+0x338>
   33650:	lea    0x50c69(%rip),%rdx        # 842c0 <anon.24a5a6c0ba4891b70d8c6a6ff345635a.2.llvm.14883691188796083047+0x2a0>
   33657:	mov    $0x21,%esi
   3365c:	mov    %r8,%rdi
   3365f:	call   *0x5397b(%rip)        # 86fe0 <_DYNAMIC+0x338>
