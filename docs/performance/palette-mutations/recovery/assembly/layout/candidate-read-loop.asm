321f0: mov 0x0(%rbp,%r14,1),%rsi
321f5: mov %r15,%rdi
321f8: call 33bb0 <<horizon_core::paletted::PalettedContainer>::get>
321fd: mov %eax,%eax
321ff: add %rax,%r12
32202: add $0x10,%r14
32206: cmp %r14,%rbx
32209: jne 321f0 <paletted_mutation_bench::sample+0xd20>
