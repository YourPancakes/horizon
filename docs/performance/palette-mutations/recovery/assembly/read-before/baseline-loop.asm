
/workspace/scratch/385da34ebe58/horizon-baseline-perf/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

0000000000031cc0 <paletted_mutation_bench::sample+0xca0>:
   31cc0:	mov    0x0(%rbp,%r12,1),%rsi
   31cc5:	mov    %rbx,%rdi
   31cc8:	call   33490 <<horizon_core::paletted::PalettedContainer>::get>
   31ccd:	mov    %eax,%eax
   31ccf:	add    %rax,%r14
   31cd2:	add    $0x10,%r12
   31cd6:	cmp    %r12,%r15
   31cd9:	jne    31cc0 <paletted_mutation_bench::sample+0xca0>
