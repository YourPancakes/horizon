
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

000000000003a4f0 <<horizon_core::paletted::PalettedContainer>::new>:
   3a4f0:	mov    $0x1,%r8d
   3a4f6:	lock xadd %r8,0x4f741(%rip)        # 89c40 <<horizon_core::paletted::Identity as core::default::Default>::default::NEXT>
   3a4ff:	mov    %rdi,%rax
   3a502:	mov    %sil,0x58(%rdi)
   3a506:	mov    %dl,0x59(%rdi)
   3a509:	movw   $0x0,0x5a(%rdi)
   3a50f:	movabs $0x8000000000000000,%rdx
   3a519:	mov    %rdx,0x18(%rdi)
   3a51d:	mov    %ecx,0x20(%rdi)
   3a520:	movq   $0x0,(%rdi)
   3a527:	movq   $0x8,0x8(%rdi)
   3a52f:	movq   $0x0,0x10(%rdi)
   3a537:	mov    %r8,0x30(%rdi)
   3a53b:	movl   $0x0,0x38(%rdi)
   3a542:	movl   $0x3,0x48(%rdi)
   3a549:	movq   $0x0,0x50(%rdi)
   3a551:	ret
