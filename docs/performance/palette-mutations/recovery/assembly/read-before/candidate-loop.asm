
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000321e0 <paletted_mutation_bench::sample+0xd10>:
   321e0:	mov    0x0(%rbp,%r14,1),%rsi
   321e5:	mov    %rbx,%rdi
   321e8:	call   33be0 <<horizon_core::paletted::PalettedContainer>::get>
   321ed:	mov    %eax,%eax
   321ef:	add    %rax,%r12
   321f2:	add    $0x10,%r14
   321f6:	cmp    %r14,%r15
   321f9:	jne    321e0 <paletted_mutation_bench::sample+0xd10>
