
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

000000000003a4e0 <<horizon_core::paletted::PalettedContainer>::new>:
   3a4e0:	mov    $0x1,%r8d
   3a4e6:	lock xadd %r8,0x4f711(%rip)        # 89c00 <<horizon_core::paletted::Identity as core::default::Default>::default::NEXT>
   3a4ef:	mov    %rdi,%rax
   3a4f2:	movabs $0x8000000000000000,%rdi
   3a4fc:	mov    %rdi,(%rax)
   3a4ff:	mov    %ecx,0x8(%rax)
   3a502:	movq   $0x0,0x18(%rax)
   3a50a:	movq   $0x8,0x20(%rax)
   3a512:	movq   $0x0,0x28(%rax)
   3a51a:	mov    %sil,0x30(%rax)
   3a51e:	mov    %dl,0x31(%rax)
   3a521:	movw   $0x0,0x32(%rax)
   3a527:	mov    %r8,0x38(%rax)
   3a52b:	movl   $0x0,0x40(%rax)
   3a532:	movl   $0x3,0x50(%rax)
   3a539:	movq   $0x0,0x58(%rax)
   3a541:	ret
