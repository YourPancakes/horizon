
/workspace/scratch/385da34ebe58/horizon-baseline-perf/target/fast/examples/paletted_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

0000000000031c47 <paletted_mutation_bench::sample+0xc27>:
   31c47:	call   *0x5540b(%rip)        # 87058 <_DYNAMIC+0x3b0>
   31c4d:	mov    %rax,0x90(%rsp)
   31c55:	mov    %edx,0x98(%rsp)
   31c5c:	cmpq   $0x0,0x8(%rsp)
   31c62:	je     3258f <paletted_mutation_bench::sample+0x156f>
   31c68:	xor    %r14d,%r14d
   31c6b:	lea    0xf0(%rsp),%rbx
   31c73:	xor    %r13d,%r13d
   31c76:	jmp    31c8e <paletted_mutation_bench::sample+0xc6e>
   31c78:	nopl   0x0(%rax,%rax,1)
   31c80:	inc    %r13
   31c83:	cmp    0x8(%rsp),%r13
   31c88:	je     32592 <paletted_mutation_bench::sample+0x1572>
   31c8e:	lea    0x1b8(%rsp),%rax
   31c96:	mov    %rax,0x20(%rsp)
   31c9b:	lea    0x20(%rsp),%rax
   31ca0:	mov    0x20(%rsp),%rax
   31ca5:	mov    0x10(%rax),%r15
   31ca9:	test   %r15,%r15
   31cac:	je     31c80 <paletted_mutation_bench::sample+0xc60>
   31cae:	mov    0x8(%rax),%rbp
   31cb2:	shl    $0x4,%r15
   31cb6:	xor    %r12d,%r12d
   31cb9:	nopl   0x0(%rax)
   31cc0:	mov    0x0(%rbp,%r12,1),%rsi
   31cc5:	mov    %rbx,%rdi
   31cc8:	call   33490 <<horizon_core::paletted::PalettedContainer>::get>
   31ccd:	mov    %eax,%eax
   31ccf:	add    %rax,%r14
   31cd2:	add    $0x10,%r12
   31cd6:	cmp    %r12,%r15
   31cd9:	jne    31cc0 <paletted_mutation_bench::sample+0xca0>
   31cdb:	jmp    31c80 <paletted_mutation_bench::sample+0xc60>
