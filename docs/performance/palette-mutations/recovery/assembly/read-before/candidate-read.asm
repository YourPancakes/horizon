
/workspace/scratch/385da34ebe58/horizon/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

000000000003216b <paletted_mutation_bench::sample+0xc9b>:
   3216b:	call   *0x5611f(%rip)        # 88290 <_DYNAMIC+0x3b0>
   32171:	mov    %rax,0xa0(%rsp)
   32179:	mov    %edx,0xa8(%rsp)
   32180:	cmpq   $0x0,0x18(%rsp)
   32186:	je     32b9c <paletted_mutation_bench::sample+0x16cc>
   3218c:	xor    %r12d,%r12d
   3218f:	lea    0x118(%rsp),%rbx
   32197:	xor    %r13d,%r13d
   3219a:	jmp    321ae <paletted_mutation_bench::sample+0xcde>
   3219c:	nopl   0x0(%rax)
   321a0:	inc    %r13
   321a3:	cmp    0x18(%rsp),%r13
   321a8:	je     32b9f <paletted_mutation_bench::sample+0x16cf>
   321ae:	lea    0x1f8(%rsp),%rax
   321b6:	mov    %rax,0x30(%rsp)
   321bb:	lea    0x30(%rsp),%rax
   321c0:	mov    0x30(%rsp),%rax
   321c5:	mov    0x10(%rax),%r15
   321c9:	test   %r15,%r15
   321cc:	je     321a0 <paletted_mutation_bench::sample+0xcd0>
   321ce:	mov    0x8(%rax),%rbp
   321d2:	shl    $0x4,%r15
   321d6:	xor    %r14d,%r14d
   321d9:	nopl   0x0(%rax)
   321e0:	mov    0x0(%rbp,%r14,1),%rsi
   321e5:	mov    %rbx,%rdi
   321e8:	call   33be0 <<horizon_core::paletted::PalettedContainer>::get>
   321ed:	mov    %eax,%eax
   321ef:	add    %rax,%r12
   321f2:	add    $0x10,%r14
   321f6:	cmp    %r14,%r15
   321f9:	jne    321e0 <paletted_mutation_bench::sample+0xd10>
   321fb:	jmp    321a0 <paletted_mutation_bench::sample+0xcd0>
