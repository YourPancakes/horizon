
/workspace/scratch/385da34ebe58/horizon-baseline-perf/target/fast/examples/block_section_mutation_bench:     file format elf64-x86-64


Disassembly of section .text:

00000000000a1630 <<horizon_world::chunk::BlockSection>::set>:
   a1630:	push   rbp
   a1631:	push   r15
   a1633:	push   r14
   a1635:	push   r13
   a1637:	push   r12
   a1639:	push   rbx
   a163a:	sub    rsp,0x178
   a1641:	mov    rbx,rdi
   a1644:	cmp    rdx,0xfff
   a164b:	jbe    a169d <<horizon_world::chunk::BlockSection>::set+0x6d>
   a164d:	call   QWORD PTR [rip+0x7c2e5]        # 11d938 <_DYNAMIC+0x248>
   a1653:	mov    edi,0x1b
   a1658:	mov    esi,0x1
   a165d:	call   QWORD PTR [rip+0x7c2dd]        # 11d940 <_DYNAMIC+0x250>
   a1663:	test   rax,rax
   a1666:	je     a2344 <<horizon_world::chunk::BlockSection>::set+0xd14>
   a166c:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffc8988]        # 69ffb <anon.dc215c8a730a8eef041b039f6d38a684.0.llvm.4391738853064717732+0x11f>
   a1673:	movups XMMWORD PTR [rax+0xb],xmm0
   a1677:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffc8972]        # 69ff0 <anon.dc215c8a730a8eef041b039f6d38a684.0.llvm.4391738853064717732+0x114>
   a167e:	movups XMMWORD PTR [rax],xmm0
   a1681:	mov    QWORD PTR [rsp+0x58],0x1b
   a168a:	mov    QWORD PTR [rsp+0x60],rax
   a168f:	mov    QWORD PTR [rsp+0x68],0x1b
   a1698:	jmp    a1756 <<horizon_world::chunk::BlockSection>::set+0x126>
   a169d:	mov    r14,rsi
   a16a0:	mov    eax,ecx
   a16a2:	mov    rsi,QWORD PTR [rsi+0x80]
   a16a9:	mov    rsi,QWORD PTR [rsi]
   a16ac:	cmp    QWORD PTR [rsi+0x20],rax
   a16b0:	jbe    a170b <<horizon_world::chunk::BlockSection>::set+0xdb>
   a16b2:	lea    rax,[r14+0x48]
   a16b6:	mov    QWORD PTR [rsp+0xe0],rax
   a16be:	cmp    QWORD PTR [r14+0x48],0xffffffffffffffff
   a16c3:	mov    DWORD PTR [rsp+0xc],ecx
   a16c7:	je     a1775 <<horizon_world::chunk::BlockSection>::set+0x145>
   a16cd:	cmp    BYTE PTR [r14+0x78],0x0
   a16d2:	je     a1792 <<horizon_world::chunk::BlockSection>::set+0x162>
   a16d8:	mov    rsi,QWORD PTR [r14+0x68]
   a16dc:	test   rsi,rsi
   a16df:	je     a23dd <<horizon_world::chunk::BlockSection>::set+0xdad>
   a16e5:	mov    rax,rdx
   a16e8:	or     rax,rsi
   a16eb:	mov    rcx,rdx
   a16ee:	shr    rax,0x20
   a16f2:	je     a18b9 <<horizon_world::chunk::BlockSection>::set+0x289>
   a16f8:	mov    rax,rdx
   a16fb:	xor    edx,edx
   a16fd:	div    rsi
   a1700:	mov    r12,rdx
   a1703:	mov    r15,rax
   a1706:	jmp    a18c5 <<horizon_world::chunk::BlockSection>::set+0x295>
   a170b:	call   QWORD PTR [rip+0x7c227]        # 11d938 <_DYNAMIC+0x248>
   a1711:	mov    edi,0x19
   a1716:	mov    esi,0x1
   a171b:	call   QWORD PTR [rip+0x7c21f]        # 11d940 <_DYNAMIC+0x250>
   a1721:	test   rax,rax
   a1724:	je     a2354 <<horizon_world::chunk::BlockSection>::set+0xd24>
   a172a:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffc89c1]        # 6a0f2 <anon.a563c35b0b99b7a3293d6a2c6ded096d.327.llvm.5065697339258594664+0x9>
   a1731:	movups XMMWORD PTR [rax+0x9],xmm0
   a1735:	movups xmm0,XMMWORD PTR [rip+0xfffffffffffc89ad]        # 6a0e9 <anon.a563c35b0b99b7a3293d6a2c6ded096d.327.llvm.5065697339258594664>
   a173c:	movups XMMWORD PTR [rax],xmm0
   a173f:	mov    QWORD PTR [rsp+0x58],0x19
   a1748:	mov    QWORD PTR [rsp+0x60],rax
   a174d:	mov    QWORD PTR [rsp+0x68],0x19
   a1756:	lea    rsi,[rsp+0x58]
   a175b:	mov    edi,0x15
   a1760:	call   QWORD PTR [rip+0x7c512]        # 11dc78 <_DYNAMIC+0x588>
   a1766:	mov    QWORD PTR [rbx+0x8],rax
   a176a:	mov    DWORD PTR [rbx],0x1
   a1770:	jmp    a2144 <<horizon_world::chunk::BlockSection>::set+0xb14>
   a1775:	cmp    QWORD PTR [r14+0x10],0x0
   a177a:	je     a2387 <<horizon_world::chunk::BlockSection>::set+0xd57>
   a1780:	mov    rax,QWORD PTR [r14+0x8]
   a1784:	mov    ebp,DWORD PTR [rax]
   a1786:	cmp    ebp,ecx
   a1788:	jne    a17d8 <<horizon_world::chunk::BlockSection>::set+0x1a8>
   a178a:	mov    DWORD PTR [rbx+0x4],ecx
   a178d:	jmp    a213e <<horizon_world::chunk::BlockSection>::set+0xb0e>
   a1792:	movzx  edi,BYTE PTR [r14+0x79]
   a1797:	lea    eax,[rdi-0x1]
   a179a:	mov    ecx,edi
   a179c:	xor    cl,al
   a179e:	cmp    cl,al
   a17a0:	jbe    a1888 <<horizon_world::chunk::BlockSection>::set+0x258>
   a17a6:	or     edi,0x100
   a17ac:	tzcnt  eax,edi
   a17b0:	mov    cl,0x6
   a17b2:	sub    cl,al
   a17b4:	mov    r15,rdx
   a17b7:	shr    r15,cl
   a17ba:	mov    esi,0x40
   a17bf:	mov    ecx,eax
   a17c1:	shr    rsi,cl
   a17c4:	add    esi,0xfff
   a17ca:	mov    r12d,edx
   a17cd:	and    r12d,esi
   a17d0:	shl    r12d,cl
   a17d3:	jmp    a18d1 <<horizon_world::chunk::BlockSection>::set+0x2a1>
   a17d8:	mov    r15,rdx
   a17db:	lea    rdi,[rsp+0x58]
   a17e0:	mov    edx,0x1000
   a17e5:	mov    esi,0x4
   a17ea:	call   QWORD PTR [rip+0x7c510]        # 11dd00 <_DYNAMIC+0x610>
   a17f0:	mov    rax,QWORD PTR [rsp+0x58]
   a17f5:	cmp    rax,0xffffffffffffffff
   a17f9:	je     a1a00 <<horizon_world::chunk::BlockSection>::set+0x3d0>
   a17ff:	mov    QWORD PTR [rsp+0x18],rax
   a1804:	mov    rax,QWORD PTR [rsp+0x60]
   a1809:	mov    QWORD PTR [rsp+0x10],rax
   a180e:	mov    rsi,QWORD PTR [rsp+0x68]
   a1813:	movups xmm0,XMMWORD PTR [rsp+0x68]
   a1818:	mov    r10,QWORD PTR [rsp+0x78]
   a181d:	mov    r13,QWORD PTR [rsp+0x80]
   a1825:	movzx  r11d,BYTE PTR [rsp+0x88]
   a182e:	movzx  r12d,BYTE PTR [rsp+0x89]
   a1837:	movzx  edi,r12b
   a183b:	mov    eax,DWORD PTR [rsp+0x8a]
   a1842:	mov    DWORD PTR [rsp+0x28],eax
   a1846:	movzx  eax,WORD PTR [rsp+0x8e]
   a184e:	mov    WORD PTR [rsp+0x2c],ax
   a1853:	test   r11b,0x1
   a1857:	je     a1acc <<horizon_world::chunk::BlockSection>::set+0x49c>
   a185d:	test   r10,r10
   a1860:	je     a2486 <<horizon_world::chunk::BlockSection>::set+0xe56>
   a1866:	mov    rax,r15
   a1869:	mov    rcx,r15
   a186c:	or     rcx,r10
   a186f:	shr    rcx,0x20
   a1873:	mov    r15,QWORD PTR [rsp+0x10]
   a1878:	je     a218e <<horizon_world::chunk::BlockSection>::set+0xb5e>
   a187e:	xor    edx,edx
   a1880:	div    r10
   a1883:	jmp    a2193 <<horizon_world::chunk::BlockSection>::set+0xb63>
   a1888:	cmp    dil,0x21
   a188c:	jae    a2427 <<horizon_world::chunk::BlockSection>::set+0xdf7>
   a1892:	lea    rax,[rip+0xfffffffffffc88e3]        # 6a17c <anon.a563c35b0b99b7a3293d6a2c6ded096d.327.llvm.5065697339258594664+0x93>
   a1899:	mov    r15d,DWORD PTR [rax+rdi*8]
   a189d:	imul   r15d,edx
   a18a1:	shr    r15d,0x14
   a18a5:	mov    r12d,edi
   a18a8:	imul   r12d,edx
   a18ac:	mov    ecx,r15d
   a18af:	imul   ecx,DWORD PTR [rax+rdi*8+0x4]
   a18b4:	sub    r12d,ecx
   a18b7:	jmp    a18d1 <<horizon_world::chunk::BlockSection>::set+0x2a1>
   a18b9:	mov    eax,edx
   a18bb:	xor    edx,edx
   a18bd:	div    esi
   a18bf:	mov    r12d,edx
   a18c2:	mov    r15d,eax
   a18c5:	movzx  eax,BYTE PTR [r14+0x79]
   a18ca:	imul   r12d,eax
   a18ce:	mov    rdx,rcx
   a18d1:	mov    rsi,QWORD PTR [r14+0x58]
   a18d5:	cmp    r15,rsi
   a18d8:	jae    a2364 <<horizon_world::chunk::BlockSection>::set+0xd34>
   a18de:	mov    rax,QWORD PTR [r14+0x50]
   a18e2:	mov    rbp,QWORD PTR [rax+r15*8]
   a18e6:	mov    ecx,r12d
   a18e9:	shr    rbp,cl
   a18ec:	and    rbp,QWORD PTR [r14+0x70]
   a18f0:	mov    r13d,ebp
   a18f3:	mov    rdi,QWORD PTR [r14+0x10]
   a18f7:	cmp    r13,rdi
   a18fa:	jae    a2374 <<horizon_world::chunk::BlockSection>::set+0xd44>
   a1900:	mov    rcx,QWORD PTR [r14+0x8]
   a1904:	mov    r10d,DWORD PTR [rcx+r13*4]
   a1908:	mov    eax,DWORD PTR [rsp+0xc]
   a190c:	cmp    r10d,eax
   a190f:	jne    a1919 <<horizon_world::chunk::BlockSection>::set+0x2e9>
   a1911:	mov    DWORD PTR [rbx+0x4],eax
   a1914:	jmp    a213e <<horizon_world::chunk::BlockSection>::set+0xb0e>
   a1919:	lea    r11,[r14+0x18]
   a191d:	mov    r8,QWORD PTR [r14+0x20]
   a1921:	mov    rsi,QWORD PTR [r14+0x28]
   a1925:	cmp    DWORD PTR [r14+0xa0],0x1
   a192d:	mov    QWORD PTR [rsp+0x10],rdi
   a1932:	jne    a196a <<horizon_world::chunk::BlockSection>::set+0x33a>
   a1934:	cmp    DWORD PTR [r14+0xa4],eax
   a193b:	jne    a196a <<horizon_world::chunk::BlockSection>::set+0x33a>
   a193d:	mov    edi,DWORD PTR [r14+0xa8]
   a1944:	cmp    rsi,rdi
   a1947:	jbe    a246c <<horizon_world::chunk::BlockSection>::set+0xe3c>
   a194d:	cmp    WORD PTR [r8+rdi*2],0x0
   a1953:	jne    a1f42 <<horizon_world::chunk::BlockSection>::set+0x912>
   a1959:	mov    rdi,QWORD PTR [rsp+0x10]
   a195e:	cmp    rdi,rsi
   a1961:	mov    r9,rsi
   a1964:	cmovb  r9,rdi
   a1968:	jmp    a1979 <<horizon_world::chunk::BlockSection>::set+0x349>
   a196a:	cmp    rdi,rsi
   a196d:	mov    r9,rsi
   a1970:	cmovb  r9,rdi
   a1974:	test   rsi,rsi
   a1977:	je     a199a <<horizon_world::chunk::BlockSection>::set+0x36a>
   a1979:	xor    edi,edi
   a197b:	jmp    a1988 <<horizon_world::chunk::BlockSection>::set+0x358>
   a197d:	nop    DWORD PTR [rax]
   a1980:	inc    rdi
   a1983:	cmp    r9,rdi
   a1986:	je     a199a <<horizon_world::chunk::BlockSection>::set+0x36a>
   a1988:	cmp    WORD PTR [r8+rdi*2],0x0
   a198e:	je     a1980 <<horizon_world::chunk::BlockSection>::set+0x350>
   a1990:	cmp    DWORD PTR [rcx+rdi*4],eax
   a1993:	jne    a1980 <<horizon_world::chunk::BlockSection>::set+0x350>
   a1995:	jmp    a1f29 <<horizon_world::chunk::BlockSection>::set+0x8f9>
   a199a:	cmp    r13,rsi
   a199d:	jae    a2417 <<horizon_world::chunk::BlockSection>::set+0xde7>
   a19a3:	cmp    WORD PTR [r8+r13*2],0x1
   a19a9:	jne    a19cd <<horizon_world::chunk::BlockSection>::set+0x39d>
   a19ab:	mov    DWORD PTR [rcx+r13*4],eax
   a19af:	mov    DWORD PTR [r14+0xa0],0x1
   a19ba:	mov    DWORD PTR [r14+0xa4],eax
   a19c1:	mov    DWORD PTR [r14+0xa8],ebp
   a19c8:	jmp    a213a <<horizon_world::chunk::BlockSection>::set+0xb0a>
   a19cd:	mov    rsi,QWORD PTR [r14+0x40]
   a19d1:	test   rsi,rsi
   a19d4:	je     a1b16 <<horizon_world::chunk::BlockSection>::set+0x4e6>
   a19da:	lea    rdx,[rsi-0x1]
   a19de:	mov    QWORD PTR [r14+0x40],rdx
   a19e2:	mov    rdx,QWORD PTR [r14+0x38]
   a19e6:	mov    edi,DWORD PTR [rdx+rsi*4-0x4]
   a19ea:	mov    rsi,QWORD PTR [rsp+0x10]
   a19ef:	cmp    rsi,rdi
   a19f2:	jbe    a2479 <<horizon_world::chunk::BlockSection>::set+0xe49>
   a19f8:	mov    DWORD PTR [rcx+rdi*4],eax
   a19fb:	jmp    a1f29 <<horizon_world::chunk::BlockSection>::set+0x8f9>
   a1a00:	lea    rax,[rsp+0x60]
   a1a05:	mov    rcx,QWORD PTR [rax+0x10]
   a1a09:	mov    QWORD PTR [rsp+0x170],rcx
   a1a11:	movups xmm0,XMMWORD PTR [rax]
   a1a14:	movaps XMMWORD PTR [rsp+0x160],xmm0
   a1a1c:	mov    QWORD PTR [rsp+0x90],0x0
   a1a28:	mov    QWORD PTR [rsp+0x98],0x1
   a1a34:	mov    QWORD PTR [rsp+0xa0],0x0
   a1a40:	mov    QWORD PTR [rsp+0xb8],0x60000020
   a1a4c:	lea    rax,[rsp+0x90]
   a1a54:	mov    QWORD PTR [rsp+0xa8],rax
   a1a5c:	lea    rax,[rip+0x753e5]        # 116e48 <anon.a563c35b0b99b7a3293d6a2c6ded096d.556.llvm.5065697339258594664>
   a1a63:	mov    QWORD PTR [rsp+0xb0],rax
   a1a6b:	lea    rdi,[rsp+0x160]
   a1a73:	lea    rsi,[rsp+0xa8]
   a1a7b:	call   QWORD PTR [rip+0x7c1ef]        # 11dc70 <_DYNAMIC+0x580>
   a1a81:	test   al,al
   a1a83:	jne    a231a <<horizon_world::chunk::BlockSection>::set+0xcea>
   a1a89:	mov    rax,QWORD PTR [rsp+0xa0]
   a1a91:	mov    QWORD PTR [rsp+0x130],rax
   a1a99:	movups xmm0,XMMWORD PTR [rsp+0x90]
   a1aa1:	movaps XMMWORD PTR [rsp+0x120],xmm0
   a1aa9:	lea    rsi,[rsp+0x120]
   a1ab1:	mov    edi,0x15
   a1ab6:	call   QWORD PTR [rip+0x7c1bc]        # 11dc78 <_DYNAMIC+0x588>
   a1abc:	mov    QWORD PTR [rbx+0x8],rax
   a1ac0:	mov    eax,0x1
   a1ac5:	mov    DWORD PTR [rbx],eax
   a1ac7:	jmp    a2144 <<horizon_world::chunk::BlockSection>::set+0xb14>
   a1acc:	lea    eax,[r12-0x1]
   a1ad1:	mov    ecx,r12d
   a1ad4:	xor    cl,al
   a1ad6:	cmp    cl,al
   a1ad8:	mov    rdx,r15
   a1adb:	jbe    a2159 <<horizon_world::chunk::BlockSection>::set+0xb29>
   a1ae1:	or     edi,0x100
   a1ae7:	tzcnt  eax,edi
   a1aeb:	mov    cl,0x6
   a1aed:	sub    cl,al
   a1aef:	mov    rdi,rdx
   a1af2:	shr    rdi,cl
   a1af5:	mov    r8d,0x40
   a1afb:	mov    ecx,eax
   a1afd:	shr    r8,cl
   a1b00:	add    r8d,0xfff
   a1b07:	and    edx,r8d
   a1b0a:	shl    edx,cl
   a1b0c:	mov    r15,QWORD PTR [rsp+0x10]
   a1b11:	jmp    a2199 <<horizon_world::chunk::BlockSection>::set+0xb69>
   a1b16:	mov    QWORD PTR [rsp+0xf8],r13
   a1b1e:	mov    DWORD PTR [rsp+0x20],r10d
   a1b23:	mov    QWORD PTR [rsp+0xf0],rdx
   a1b2b:	bsr    rax,QWORD PTR [rsp+0x10]
   a1b31:	xor    eax,0x3f
   a1b34:	mov    cl,0x40
   a1b36:	sub    cl,al
   a1b38:	movzx  eax,cl
   a1b3b:	cmp    al,0x5
   a1b3d:	mov    r13d,0x4
   a1b43:	cmovae r13d,eax
   a1b47:	lea    rdi,[r14+0x48]
   a1b4b:	call   QWORD PTR [rip+0x7c1a7]        # 11dcf8 <_DYNAMIC+0x608>
   a1b51:	cmp    r13b,al
   a1b54:	je     a1ebb <<horizon_world::chunk::BlockSection>::set+0x88b>
   a1b5a:	movzx  esi,r13b
   a1b5e:	lea    r15,[rsp+0x58]
   a1b63:	mov    edx,0x1000
   a1b68:	mov    rdi,r15
   a1b6b:	call   QWORD PTR [rip+0x7c18f]        # 11dd00 <_DYNAMIC+0x610>
   a1b71:	lea    rdi,[rsp+0x120]
   a1b79:	mov    rsi,r15
   a1b7c:	call   9f160 <<core::result::Result<horizon_core::storage::PackedStorage, horizon_core::storage::StorageError>>::map_err::<core::io::error::Error, <horizon_world::chunk::PalettedContainer>::from_nbt::{closure#3}>>
   a1b81:	mov    rax,QWORD PTR [rsp+0x120]
   a1b89:	mov    rcx,QWORD PTR [rsp+0x128]
   a1b91:	cmp    rax,0xffffffffffffffff
   a1b95:	je     a22cc <<horizon_world::chunk::BlockSection>::set+0xc9c>
   a1b9b:	mov    rsi,QWORD PTR [rsp+0x150]
   a1ba3:	mov    QWORD PTR [rsp+0x118],rsi
   a1bab:	mov    QWORD PTR [rsp+0xd8],rsi
   a1bb3:	movups xmm0,XMMWORD PTR [rsp+0x130]
   a1bbb:	movups xmm1,XMMWORD PTR [rsp+0x140]
   a1bc3:	movups XMMWORD PTR [rsp+0xc8],xmm1
   a1bcb:	movups XMMWORD PTR [rsp+0xb8],xmm0
   a1bd3:	mov    QWORD PTR [rsp+0x48],rax
   a1bd8:	mov    QWORD PTR [rsp+0xa8],rax
   a1be0:	mov    QWORD PTR [rsp+0x30],rcx
   a1be5:	mov    QWORD PTR [rsp+0xb0],rcx
   a1bed:	movzx  eax,BYTE PTR [rsp+0xd9]
   a1bf5:	mov    QWORD PTR [rsp+0x18],rax
   a1bfa:	add    eax,0x100
   a1bff:	tzcnt  ecx,eax
   a1c03:	mov    eax,0x6
   a1c08:	sub    eax,ecx
   a1c0a:	mov    edx,0x40
   a1c0f:	mov    DWORD PTR [rsp+0x44],ecx
   a1c13:	shr    rdx,cl
   a1c16:	and    eax,0x3f
   a1c19:	mov    QWORD PTR [rsp+0x108],rax
   a1c21:	add    rdx,0xfff
   a1c28:	mov    QWORD PTR [rsp+0x100],rdx
   a1c30:	mov    rsi,QWORD PTR [rsp+0xc8]
   a1c38:	mov    rax,QWORD PTR [rsp+0xd0]
   a1c40:	mov    QWORD PTR [rsp+0x110],rax
   a1c48:	mov    rax,QWORD PTR [rsp+0xb8]
   a1c50:	mov    QWORD PTR [rsp+0x50],rax
   a1c55:	xor    edi,edi
   a1c57:	lea    rax,[rip+0x751ba]        # 116e18 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x220>
   a1c5e:	mov    QWORD PTR [rsp+0x38],rax
   a1c63:	xor    r10d,r10d
   a1c66:	xor    r9d,r9d
   a1c69:	lea    rax,[r10+0x1]
   a1c6d:	cmp    rax,rsi
   a1c70:	mov    r12d,0x0
   a1c76:	cmovne r12,rax
   a1c7a:	lea    rax,[r14+0x48]
   a1c7e:	cmp    QWORD PTR [rax],0xffffffffffffffff
   a1c82:	je     a22db <<horizon_world::chunk::BlockSection>::set+0xcab>
   a1c88:	cmp    BYTE PTR [r14+0x78],0x0
   a1c8d:	je     a1cbc <<horizon_world::chunk::BlockSection>::set+0x68c>
   a1c8f:	mov    rcx,QWORD PTR [r14+0x68]
   a1c93:	test   rcx,rcx
   a1c96:	je     a23a4 <<horizon_world::chunk::BlockSection>::set+0xd74>
   a1c9c:	mov    rax,r9
   a1c9f:	or     rax,rcx
   a1ca2:	shr    rax,0x20
   a1ca6:	je     a1d2d <<horizon_world::chunk::BlockSection>::set+0x6fd>
   a1cac:	mov    rax,r9
   a1caf:	xor    edx,edx
   a1cb1:	div    rcx
   a1cb4:	mov    rcx,rdx
   a1cb7:	mov    rdx,rax
   a1cba:	jmp    a1d38 <<horizon_world::chunk::BlockSection>::set+0x708>
   a1cbc:	movzx  eax,BYTE PTR [r14+0x79]
   a1cc1:	lea    ecx,[rax-0x1]
   a1cc4:	mov    edx,eax
   a1cc6:	xor    dl,cl
   a1cc8:	cmp    dl,cl
   a1cca:	jbe    a1cff <<horizon_world::chunk::BlockSection>::set+0x6cf>
   a1ccc:	or     eax,0x100
   a1cd1:	tzcnt  eax,eax
   a1cd5:	mov    cl,0x6
   a1cd7:	sub    cl,al
   a1cd9:	mov    rdx,r9
   a1cdc:	shr    rdx,cl
   a1cdf:	mov    r11d,0x40
   a1ce5:	mov    ecx,eax
   a1ce7:	shr    r11,cl
   a1cea:	add    r11d,0xfff
   a1cf1:	mov    r15d,r9d
   a1cf4:	and    r15d,r11d
   a1cf7:	shl    r15d,cl
   a1cfa:	mov    rcx,r15
   a1cfd:	jmp    a1d40 <<horizon_world::chunk::BlockSection>::set+0x710>
   a1cff:	cmp    al,0x21
   a1d01:	jae    a2453 <<horizon_world::chunk::BlockSection>::set+0xe23>
   a1d07:	lea    r8,[rip+0xfffffffffffc846e]        # 6a17c <anon.a563c35b0b99b7a3293d6a2c6ded096d.327.llvm.5065697339258594664+0x93>
   a1d0e:	mov    edx,DWORD PTR [r8+rax*8]
   a1d12:	imul   edx,r9d
   a1d16:	shr    edx,0x14
   a1d19:	mov    ecx,eax
   a1d1b:	imul   ecx,r9d
   a1d1f:	mov    r11d,edx
   a1d22:	imul   r11d,DWORD PTR [r8+rax*8+0x4]
   a1d28:	sub    ecx,r11d
   a1d2b:	jmp    a1d40 <<horizon_world::chunk::BlockSection>::set+0x710>
   a1d2d:	mov    eax,r9d
   a1d30:	xor    edx,edx
   a1d32:	div    ecx
   a1d34:	mov    ecx,edx
   a1d36:	mov    edx,eax
   a1d38:	movzx  eax,BYTE PTR [r14+0x79]
   a1d3d:	imul   ecx,eax
   a1d40:	mov    r15,QWORD PTR [r14+0x58]
   a1d44:	cmp    rdx,r15
   a1d47:	jae    a2398 <<horizon_world::chunk::BlockSection>::set+0xd68>
   a1d4d:	mov    rax,QWORD PTR [r14+0x50]
   a1d51:	mov    r11,QWORD PTR [rax+rdx*8]
   a1d55:	shr    r11,cl
   a1d58:	mov    r15d,DWORD PTR [r14+0x70]
   a1d5c:	test   BYTE PTR [rsp+0x118],0x1
   a1d64:	je     a1d85 <<horizon_world::chunk::BlockSection>::set+0x755>
   a1d66:	test   rsi,rsi
   a1d69:	je     a23a4 <<horizon_world::chunk::BlockSection>::set+0xd74>
   a1d6f:	mov    rax,r9
   a1d72:	or     rax,rsi
   a1d75:	shr    rax,0x20
   a1d79:	je     a1de9 <<horizon_world::chunk::BlockSection>::set+0x7b9>
   a1d7b:	mov    rax,r9
   a1d7e:	xor    edx,edx
   a1d80:	div    rsi
   a1d83:	jmp    a1df3 <<horizon_world::chunk::BlockSection>::set+0x7c3>
   a1d85:	mov    rdx,QWORD PTR [rsp+0x18]
   a1d8a:	lea    eax,[rdx-0x1]
   a1d8d:	mov    ecx,edx
   a1d8f:	xor    cl,al
   a1d91:	cmp    cl,al
   a1d93:	jbe    a1db7 <<horizon_world::chunk::BlockSection>::set+0x787>
   a1d95:	mov    rax,r9
   a1d98:	mov    rcx,QWORD PTR [rsp+0x108]
   a1da0:	shr    rax,cl
   a1da3:	mov    r10d,r9d
   a1da6:	and    r10d,DWORD PTR [rsp+0x100]
   a1dae:	mov    ecx,DWORD PTR [rsp+0x44]
   a1db2:	shl    r10d,cl
   a1db5:	jmp    a1df9 <<horizon_world::chunk::BlockSection>::set+0x7c9>
   a1db7:	cmp    dl,0x21
   a1dba:	jae    a245e <<horizon_world::chunk::BlockSection>::set+0xe2e>
   a1dc0:	lea    r8,[rip+0xfffffffffffc83b5]        # 6a17c <anon.a563c35b0b99b7a3293d6a2c6ded096d.327.llvm.5065697339258594664+0x93>
   a1dc7:	mov    ecx,DWORD PTR [r8+rdx*8]
   a1dcb:	mov    eax,ecx
   a1dcd:	imul   eax,r9d
   a1dd1:	shr    eax,0x14
   a1dd4:	imul   ecx,r9d
   a1dd8:	shr    ecx,0x14
   a1ddb:	imul   ecx,DWORD PTR [r8+rdx*8+0x4]
   a1de1:	mov    r10d,edi
   a1de4:	sub    r10d,ecx
   a1de7:	jmp    a1df9 <<horizon_world::chunk::BlockSection>::set+0x7c9>
   a1de9:	mov    eax,r9d
   a1dec:	xor    edx,edx
   a1dee:	div    esi
   a1df0:	mov    r10d,edx
   a1df3:	imul   r10d,DWORD PTR [rsp+0x18]
   a1df9:	cmp    rax,QWORD PTR [rsp+0x50]
   a1dfe:	jae    a23b6 <<horizon_world::chunk::BlockSection>::set+0xd86>
   a1e04:	mov    r8,rsi
   a1e07:	inc    r9
   a1e0a:	mov    rdx,QWORD PTR [rsp+0x110]
   a1e12:	mov    ecx,r10d
   a1e15:	shl    rdx,cl
   a1e18:	not    rdx
   a1e1b:	mov    rsi,QWORD PTR [rsp+0x30]
   a1e20:	and    rdx,QWORD PTR [rsi+rax*8]
   a1e24:	and    r15d,r11d
   a1e27:	shl    r15,cl
   a1e2a:	or     r15,rdx
   a1e2d:	mov    QWORD PTR [rsi+rax*8],r15
   a1e31:	add    edi,DWORD PTR [rsp+0x18]
   a1e35:	mov    r10,r12
   a1e38:	cmp    r9,0x1000
   a1e3f:	mov    rsi,r8
   a1e42:	jne    a1c69 <<horizon_world::chunk::BlockSection>::set+0x639>
   a1e48:	lea    rdi,[rsp+0xa8]
   a1e50:	mov    rsi,QWORD PTR [rsp+0xf0]
   a1e58:	call   a30a0 <<horizon_core::storage::PackedStorage>::slot_of>
   a1e5d:	mov    r15,rax
   a1e60:	mov    r12d,edx
   a1e63:	lea    rax,[r14+0x48]
   a1e67:	mov    rsi,QWORD PTR [rax]
   a1e6a:	cmp    rsi,0xffffffffffffffff
   a1e6e:	je     a1e88 <<horizon_world::chunk::BlockSection>::set+0x858>
   a1e70:	test   rsi,rsi
   a1e73:	je     a1e88 <<horizon_world::chunk::BlockSection>::set+0x858>
   a1e75:	mov    rdi,QWORD PTR [r14+0x50]
   a1e79:	shl    rsi,0x3
   a1e7d:	mov    edx,0x8
   a1e82:	call   QWORD PTR [rip+0x7ba98]        # 11d920 <_DYNAMIC+0x230>
   a1e88:	mov    rax,QWORD PTR [rsp+0xd8]
   a1e90:	lea    rcx,[r14+0x48]
   a1e94:	mov    QWORD PTR [rcx+0x30],rax
   a1e98:	movups xmm0,XMMWORD PTR [rsp+0xa8]
   a1ea0:	movups xmm1,XMMWORD PTR [rsp+0xb8]
   a1ea8:	movups xmm2,XMMWORD PTR [rsp+0xc8]
   a1eb0:	movups XMMWORD PTR [rcx+0x20],xmm2
   a1eb4:	movups XMMWORD PTR [rcx+0x10],xmm1
   a1eb8:	movups XMMWORD PTR [rcx],xmm0
   a1ebb:	mov    r13,QWORD PTR [r14+0x10]
   a1ebf:	cmp    r13,QWORD PTR [r14]
   a1ec2:	jne    a1ecd <<horizon_world::chunk::BlockSection>::set+0x89d>
   a1ec4:	mov    rdi,r14
   a1ec7:	call   QWORD PTR [rip+0x7beb3]        # 11dd80 <_DYNAMIC+0x690>
   a1ecd:	mov    rcx,QWORD PTR [r14+0x8]
   a1ed1:	mov    eax,DWORD PTR [rsp+0xc]
   a1ed5:	mov    DWORD PTR [rcx+r13*4],eax
   a1ed9:	inc    r13
   a1edc:	mov    QWORD PTR [r14+0x10],r13
   a1ee0:	mov    rdx,QWORD PTR [r14+0x28]
   a1ee4:	cmp    rdx,QWORD PTR [r14+0x18]
   a1ee8:	mov    r13,QWORD PTR [rsp+0xf8]
   a1ef0:	jne    a1f0a <<horizon_world::chunk::BlockSection>::set+0x8da>
   a1ef2:	lea    rdi,[r14+0x18]
   a1ef6:	mov    QWORD PTR [rsp+0x18],rdx
   a1efb:	call   QWORD PTR [rip+0x7be87]        # 11dd88 <_DYNAMIC+0x698>
   a1f01:	mov    rdx,QWORD PTR [rsp+0x18]
   a1f06:	mov    eax,DWORD PTR [rsp+0xc]
   a1f0a:	mov    rcx,QWORD PTR [r14+0x20]
   a1f0e:	mov    WORD PTR [rcx+rdx*2],0x0
   a1f14:	inc    rdx
   a1f17:	mov    QWORD PTR [r14+0x28],rdx
   a1f1b:	mov    rdi,QWORD PTR [rsp+0x10]
   a1f20:	mov    r10d,DWORD PTR [rsp+0x20]
   a1f25:	lea    r11,[r14+0x18]
   a1f29:	mov    DWORD PTR [r14+0xa0],0x1
   a1f34:	mov    DWORD PTR [r14+0xa4],eax
   a1f3b:	mov    DWORD PTR [r14+0xa8],edi
   a1f42:	lea    rax,[r14+0x48]
   a1f46:	cmp    QWORD PTR [rax],0xffffffffffffffff
   a1f4a:	je     a22ed <<horizon_world::chunk::BlockSection>::set+0xcbd>
   a1f50:	mov    rsi,QWORD PTR [r14+0x58]
   a1f54:	cmp    r15,rsi
   a1f57:	jae    a23ea <<horizon_world::chunk::BlockSection>::set+0xdba>
   a1f5d:	mov    rax,QWORD PTR [r14+0x50]
   a1f61:	mov    rdx,QWORD PTR [r14+0x70]
   a1f65:	mov    ecx,r12d
   a1f68:	shl    rdx,cl
   a1f6b:	not    rdx
   a1f6e:	and    rdx,QWORD PTR [rax+r15*8]
   a1f72:	mov    edi,edi
   a1f74:	mov    rsi,rdi
   a1f77:	shl    rsi,cl
   a1f7a:	or     rsi,rdx
   a1f7d:	mov    QWORD PTR [rax+r15*8],rsi
   a1f81:	mov    rsi,QWORD PTR [r14+0x28]
   a1f85:	cmp    r13,rsi
   a1f88:	jae    a23fa <<horizon_world::chunk::BlockSection>::set+0xdca>
   a1f8e:	mov    rcx,QWORD PTR [r14+0x20]
   a1f92:	movzx  eax,WORD PTR [rcx+r13*2]
   a1f97:	dec    eax
   a1f99:	mov    WORD PTR [rcx+r13*2],ax
   a1f9e:	mov    rsi,QWORD PTR [r14+0x28]
   a1fa2:	cmp    rsi,rdi
   a1fa5:	jbe    a240a <<horizon_world::chunk::BlockSection>::set+0xdda>
   a1fab:	mov    rcx,QWORD PTR [r14+0x20]
   a1faf:	movzx  r15d,WORD PTR [rcx+rdi*2]
   a1fb4:	inc    r15d
   a1fb7:	mov    WORD PTR [rcx+rdi*2],r15w
   a1fbc:	test   ax,ax
   a1fbf:	jne    a201b <<horizon_world::chunk::BlockSection>::set+0x9eb>
   a1fc1:	mov    r12,QWORD PTR [r14+0x40]
   a1fc5:	cmp    r12,QWORD PTR [r14+0x30]
   a1fc9:	jne    a1fe5 <<horizon_world::chunk::BlockSection>::set+0x9b5>
   a1fcb:	lea    rdi,[r14+0x30]
   a1fcf:	mov    DWORD PTR [rsp+0x20],r10d
   a1fd4:	mov    r13,r11
   a1fd7:	call   QWORD PTR [rip+0x7bdb3]        # 11dd90 <_DYNAMIC+0x6a0>
   a1fdd:	mov    r11,r13
   a1fe0:	mov    r10d,DWORD PTR [rsp+0x20]
   a1fe5:	mov    rax,QWORD PTR [r14+0x38]
   a1fe9:	mov    DWORD PTR [rax+r12*4],ebp
   a1fed:	inc    r12
   a1ff0:	mov    QWORD PTR [r14+0x40],r12
   a1ff4:	cmp    DWORD PTR [r14+0xa0],0x1
   a1ffc:	jne    a201b <<horizon_world::chunk::BlockSection>::set+0x9eb>
   a1ffe:	cmp    DWORD PTR [r14+0xa4],r10d
   a2005:	jne    a201b <<horizon_world::chunk::BlockSection>::set+0x9eb>
   a2007:	cmp    DWORD PTR [r14+0xa8],ebp
   a200e:	jne    a201b <<horizon_world::chunk::BlockSection>::set+0x9eb>
   a2010:	mov    DWORD PTR [r14+0xa0],0x0
   a201b:	movzx  eax,r15w
   a201f:	cmp    eax,0x1000
   a2024:	jne    a213a <<horizon_world::chunk::BlockSection>::set+0xb0a>
   a202a:	mov    r12,r11
   a202d:	mov    ebp,r10d
   a2030:	call   QWORD PTR [rip+0x7b902]        # 11d938 <_DYNAMIC+0x248>
   a2036:	mov    edi,0x4
   a203b:	mov    esi,0x4
   a2040:	call   QWORD PTR [rip+0x7b8fa]        # 11d940 <_DYNAMIC+0x250>
   a2046:	test   rax,rax
   a2049:	je     a22fa <<horizon_world::chunk::BlockSection>::set+0xcca>
   a204f:	mov    r15,rax
   a2052:	mov    eax,DWORD PTR [rsp+0xc]
   a2056:	mov    DWORD PTR [r15],eax
   a2059:	mov    rsi,QWORD PTR [r14]
   a205c:	test   rsi,rsi
   a205f:	je     a2078 <<horizon_world::chunk::BlockSection>::set+0xa48>
   a2061:	mov    rdi,QWORD PTR [r14+0x8]
   a2065:	shl    rsi,0x2
   a2069:	mov    edx,0x4
   a206e:	call   QWORD PTR [rip+0x7b8ac]        # 11d920 <_DYNAMIC+0x230>
   a2074:	mov    eax,DWORD PTR [rsp+0xc]
   a2078:	mov    QWORD PTR [r14],0x1
   a207f:	mov    QWORD PTR [r14+0x8],r15
   a2083:	mov    QWORD PTR [r14+0x10],0x1
   a208b:	mov    DWORD PTR [r14+0xa0],0x1
   a2096:	mov    DWORD PTR [r14+0xa4],eax
   a209d:	mov    DWORD PTR [r14+0xa8],0x0
   a20a8:	call   QWORD PTR [rip+0x7b88a]        # 11d938 <_DYNAMIC+0x248>
   a20ae:	mov    edi,0x2
   a20b3:	mov    esi,0x2
   a20b8:	call   QWORD PTR [rip+0x7b882]        # 11d940 <_DYNAMIC+0x250>
   a20be:	test   rax,rax
   a20c1:	je     a230a <<horizon_world::chunk::BlockSection>::set+0xcda>
   a20c7:	mov    r15,rax
   a20ca:	mov    WORD PTR [rax],0x1000
   a20cf:	mov    rsi,QWORD PTR [r12]
   a20d3:	test   rsi,rsi
   a20d6:	je     a20ea <<horizon_world::chunk::BlockSection>::set+0xaba>
   a20d8:	mov    rdi,QWORD PTR [r14+0x20]
   a20dc:	add    rsi,rsi
   a20df:	mov    edx,0x2
   a20e4:	call   QWORD PTR [rip+0x7b836]        # 11d920 <_DYNAMIC+0x230>
   a20ea:	mov    QWORD PTR [r14+0x18],0x1
   a20f2:	mov    QWORD PTR [r14+0x20],r15
   a20f6:	mov    QWORD PTR [r14+0x28],0x1
   a20fe:	mov    QWORD PTR [r14+0x40],0x0
   a2106:	mov    rsi,QWORD PTR [r14+0x48]
   a210a:	cmp    rsi,0xffffffffffffffff
   a210e:	je     a2128 <<horizon_world::chunk::BlockSection>::set+0xaf8>
   a2110:	test   rsi,rsi
   a2113:	je     a2128 <<horizon_world::chunk::BlockSection>::set+0xaf8>
   a2115:	mov    rdi,QWORD PTR [r14+0x50]
   a2119:	shl    rsi,0x3
   a211d:	mov    edx,0x8
   a2122:	call   QWORD PTR [rip+0x7b7f8]        # 11d920 <_DYNAMIC+0x230>
   a2128:	mov    rax,QWORD PTR [rsp+0xe0]
   a2130:	mov    QWORD PTR [rax],0xffffffffffffffff
   a2137:	mov    r10d,ebp
   a213a:	mov    DWORD PTR [rbx+0x4],r10d
   a213e:	mov    DWORD PTR [rbx],0x0
   a2144:	mov    rax,rbx
   a2147:	add    rsp,0x178
   a214e:	pop    rbx
   a214f:	pop    r12
   a2151:	pop    r13
   a2153:	pop    r14
   a2155:	pop    r15
   a2157:	pop    rbp
   a2158:	ret
   a2159:	cmp    r12b,0x21
   a215d:	mov    r15,QWORD PTR [rsp+0x10]
   a2162:	jae    a2495 <<horizon_world::chunk::BlockSection>::set+0xe65>
   a2168:	lea    rax,[rip+0xfffffffffffc800d]        # 6a17c <anon.a563c35b0b99b7a3293d6a2c6ded096d.327.llvm.5065697339258594664+0x93>
   a216f:	mov    ecx,edi
   a2171:	imul   ecx,edx
   a2174:	imul   edx,DWORD PTR [rax+rdi*8]
   a2178:	shr    edx,0x14
   a217b:	mov    r8d,edx
   a217e:	imul   r8d,DWORD PTR [rax+rdi*8+0x4]
   a2184:	sub    ecx,r8d
   a2187:	mov    rdi,rdx
   a218a:	mov    edx,ecx
   a218c:	jmp    a2199 <<horizon_world::chunk::BlockSection>::set+0xb69>
   a218e:	xor    edx,edx
   a2190:	div    r10d
   a2193:	imul   edx,edi
   a2196:	mov    rdi,rax
   a2199:	cmp    rdi,rsi
   a219c:	jae    a2439 <<horizon_world::chunk::BlockSection>::set+0xe09>
   a21a2:	mov    rax,r13
   a21a5:	mov    ecx,edx
   a21a7:	shl    rax,cl
   a21aa:	not    rax
   a21ad:	and    rax,QWORD PTR [r15+rdi*8]
   a21b1:	bts    rax,rdx
   a21b5:	mov    QWORD PTR [r15+rdi*8],rax
   a21b9:	lea    rax,[r14+0x48]
   a21bd:	mov    rsi,QWORD PTR [rax]
   a21c0:	cmp    rsi,0xffffffffffffffff
   a21c4:	je     a220c <<horizon_world::chunk::BlockSection>::set+0xbdc>
   a21c6:	test   rsi,rsi
   a21c9:	je     a220c <<horizon_world::chunk::BlockSection>::set+0xbdc>
   a21cb:	mov    rdi,QWORD PTR [r14+0x50]
   a21cf:	shl    rsi,0x3
   a21d3:	mov    edx,0x8
   a21d8:	movaps XMMWORD PTR [rsp+0xe0],xmm0
   a21e0:	mov    QWORD PTR [rsp+0x30],r12
   a21e5:	mov    r12,r10
   a21e8:	mov    DWORD PTR [rsp+0x10],ebp
   a21ec:	mov    ebp,r11d
   a21ef:	call   QWORD PTR [rip+0x7b72b]        # 11d920 <_DYNAMIC+0x230>
   a21f5:	mov    r11d,ebp
   a21f8:	mov    ebp,DWORD PTR [rsp+0x10]
   a21fc:	mov    r10,r12
   a21ff:	mov    r12,QWORD PTR [rsp+0x30]
   a2204:	movaps xmm0,XMMWORD PTR [rsp+0xe0]
   a220c:	mov    rax,QWORD PTR [rsp+0x18]
   a2211:	mov    QWORD PTR [r14+0x48],rax
   a2215:	mov    QWORD PTR [r14+0x50],r15
   a2219:	movups XMMWORD PTR [r14+0x58],xmm0
   a221e:	mov    QWORD PTR [r14+0x68],r10
   a2222:	mov    QWORD PTR [r14+0x70],r13
   a2226:	mov    BYTE PTR [r14+0x78],r11b
   a222a:	mov    BYTE PTR [r14+0x79],r12b
   a222e:	mov    eax,DWORD PTR [rsp+0x28]
   a2232:	mov    DWORD PTR [r14+0x7a],eax
   a2236:	movzx  eax,WORD PTR [rsp+0x2c]
   a223b:	mov    WORD PTR [r14+0x7e],ax
   a2240:	mov    r15,QWORD PTR [r14+0x10]
   a2244:	cmp    r15,QWORD PTR [r14]
   a2247:	jne    a2252 <<horizon_world::chunk::BlockSection>::set+0xc22>
   a2249:	mov    rdi,r14
   a224c:	call   QWORD PTR [rip+0x7bb2e]        # 11dd80 <_DYNAMIC+0x690>
   a2252:	mov    rcx,QWORD PTR [r14+0x8]
   a2256:	mov    eax,DWORD PTR [rsp+0xc]
   a225a:	mov    DWORD PTR [rcx+r15*4],eax
   a225e:	inc    r15
   a2261:	mov    QWORD PTR [r14+0x10],r15
   a2265:	cmp    QWORD PTR [r14+0x28],0x0
   a226a:	je     a2442 <<horizon_world::chunk::BlockSection>::set+0xe12>
   a2270:	mov    rcx,QWORD PTR [r14+0x20]
   a2274:	mov    WORD PTR [rcx],0xfff
   a2279:	mov    r15,QWORD PTR [r14+0x28]
   a227d:	cmp    r15,QWORD PTR [r14+0x18]
   a2281:	jne    a2291 <<horizon_world::chunk::BlockSection>::set+0xc61>
   a2283:	lea    rdi,[r14+0x18]
   a2287:	call   QWORD PTR [rip+0x7bafb]        # 11dd88 <_DYNAMIC+0x698>
   a228d:	mov    eax,DWORD PTR [rsp+0xc]
   a2291:	mov    rcx,QWORD PTR [r14+0x20]
   a2295:	mov    WORD PTR [rcx+r15*2],0x1
   a229c:	inc    r15
   a229f:	mov    QWORD PTR [r14+0x28],r15
   a22a3:	mov    DWORD PTR [r14+0xa0],0x1
   a22ae:	mov    DWORD PTR [r14+0xa4],eax
   a22b5:	mov    DWORD PTR [r14+0xa8],0x1
   a22c0:	mov    DWORD PTR [rbx+0x4],ebp
   a22c3:	xor    eax,eax
   a22c5:	mov    DWORD PTR [rbx],eax
   a22c7:	jmp    a2144 <<horizon_world::chunk::BlockSection>::set+0xb14>
   a22cc:	mov    QWORD PTR [rbx+0x8],rcx
   a22d0:	mov    DWORD PTR [rbx],0x1
   a22d6:	jmp    a2144 <<horizon_world::chunk::BlockSection>::set+0xb14>
   a22db:	lea    rdi,[rip+0x749b6]        # 116c98 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0xa0>
   a22e2:	call   QWORD PTR [rip+0x7b6f8]        # 11d9e0 <_DYNAMIC+0x2f0>
   a22e8:	jmp    a24a7 <<horizon_world::chunk::BlockSection>::set+0xe77>
   a22ed:	lea    rdi,[rip+0x749bc]        # 116cb0 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0xb8>
   a22f4:	call   QWORD PTR [rip+0x7b6e6]        # 11d9e0 <_DYNAMIC+0x2f0>
   a22fa:	mov    edi,0x4
   a22ff:	mov    esi,0x4
   a2304:	call   QWORD PTR [rip+0x7b736]        # 11da40 <_DYNAMIC+0x350>
   a230a:	mov    edi,0x2
   a230f:	mov    esi,0x2
   a2314:	call   QWORD PTR [rip+0x7b726]        # 11da40 <_DYNAMIC+0x350>
   a231a:	lea    rdi,[rip+0xfffffffffffc7f63]        # 6a284 <anon.a563c35b0b99b7a3293d6a2c6ded096d.557.llvm.5065697339258594664>
   a2321:	lea    rcx,[rip+0x748d0]        # 116bf8 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664>
   a2328:	lea    r8,[rip+0x74b49]        # 116e78 <anon.a563c35b0b99b7a3293d6a2c6ded096d.559.llvm.5065697339258594664>
   a232f:	lea    rdx,[rsp+0x27]
   a2334:	mov    esi,0x37
   a2339:	call   QWORD PTR [rip+0x7b619]        # 11d958 <_DYNAMIC+0x268>
   a233f:	jmp    a24a7 <<horizon_world::chunk::BlockSection>::set+0xe77>
   a2344:	mov    edi,0x1
   a2349:	mov    esi,0x1b
   a234e:	call   QWORD PTR [rip+0x7b5dc]        # 11d930 <_DYNAMIC+0x240>
   a2354:	mov    edi,0x1
   a2359:	mov    esi,0x19
   a235e:	call   QWORD PTR [rip+0x7b5cc]        # 11d930 <_DYNAMIC+0x240>
   a2364:	lea    rdx,[rip+0x74a65]        # 116dd0 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x1d8>
   a236b:	mov    rdi,r15
   a236e:	call   QWORD PTR [rip+0x7b614]        # 11d988 <_DYNAMIC+0x298>
   a2374:	lea    rdx,[rip+0x748d5]        # 116c50 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x58>
   a237b:	mov    rsi,rdi
   a237e:	mov    rdi,r13
   a2381:	call   QWORD PTR [rip+0x7b601]        # 11d988 <_DYNAMIC+0x298>
   a2387:	lea    rdx,[rip+0x7496a]        # 116cf8 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x100>
   a238e:	xor    edi,edi
   a2390:	xor    esi,esi
   a2392:	call   QWORD PTR [rip+0x7b5f0]        # 11d988 <_DYNAMIC+0x298>
   a2398:	mov    rax,rdx
   a239b:	lea    rcx,[rip+0x749e6]        # 116d88 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x190>
   a23a2:	jmp    a23c2 <<horizon_world::chunk::BlockSection>::set+0xd92>
   a23a4:	lea    rdi,[rip+0x749f5]        # 116da0 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x1a8>
   a23ab:	call   QWORD PTR [rip+0x7b737]        # 11dae8 <_DYNAMIC+0x3f8>
   a23b1:	jmp    a24a7 <<horizon_world::chunk::BlockSection>::set+0xe77>
   a23b6:	mov    r15,QWORD PTR [rsp+0x50]
   a23bb:	lea    rcx,[rip+0x749f6]        # 116db8 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x1c0>
   a23c2:	mov    QWORD PTR [rsp+0x38],rcx
   a23c7:	mov    rdi,rax
   a23ca:	mov    rsi,r15
   a23cd:	mov    rdx,QWORD PTR [rsp+0x38]
   a23d2:	call   QWORD PTR [rip+0x7b5b0]        # 11d988 <_DYNAMIC+0x298>
   a23d8:	jmp    a24a7 <<horizon_world::chunk::BlockSection>::set+0xe77>
   a23dd:	lea    rdi,[rip+0x749bc]        # 116da0 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x1a8>
   a23e4:	call   QWORD PTR [rip+0x7b6fe]        # 11dae8 <_DYNAMIC+0x3f8>
   a23ea:	lea    rdx,[rip+0x749f7]        # 116de8 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x1f0>
   a23f1:	mov    rdi,r15
   a23f4:	call   QWORD PTR [rip+0x7b58e]        # 11d988 <_DYNAMIC+0x298>
   a23fa:	lea    rdx,[rip+0x748c7]        # 116cc8 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0xd0>
   a2401:	mov    rdi,r13
   a2404:	call   QWORD PTR [rip+0x7b57e]        # 11d988 <_DYNAMIC+0x298>
   a240a:	lea    rdx,[rip+0x748cf]        # 116ce0 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0xe8>
   a2411:	call   QWORD PTR [rip+0x7b571]        # 11d988 <_DYNAMIC+0x298>
   a2417:	lea    rdx,[rip+0x7484a]        # 116c68 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x70>
   a241e:	mov    rdi,r13
   a2421:	call   QWORD PTR [rip+0x7b561]        # 11d988 <_DYNAMIC+0x298>
   a2427:	lea    rdx,[rip+0x749ea]        # 116e18 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x220>
   a242e:	mov    esi,0x21
   a2433:	call   QWORD PTR [rip+0x7b54f]        # 11d988 <_DYNAMIC+0x298>
   a2439:	lea    rdx,[rip+0x74978]        # 116db8 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x1c0>
   a2440:	jmp    a24a1 <<horizon_world::chunk::BlockSection>::set+0xe71>
   a2442:	lea    rdx,[rip+0x748c7]        # 116d10 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x118>
   a2449:	xor    edi,edi
   a244b:	xor    esi,esi
   a244d:	call   QWORD PTR [rip+0x7b535]        # 11d988 <_DYNAMIC+0x298>
   a2453:	mov    r15d,0x21
   a2459:	jmp    a23c7 <<horizon_world::chunk::BlockSection>::set+0xd97>
   a245e:	mov    r15d,0x21
   a2464:	mov    rax,rdx
   a2467:	jmp    a23c7 <<horizon_world::chunk::BlockSection>::set+0xd97>
   a246c:	lea    rdx,[rip+0x7498d]        # 116e00 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x208>
   a2473:	call   QWORD PTR [rip+0x7b50f]        # 11d988 <_DYNAMIC+0x298>
   a2479:	lea    rdx,[rip+0x74800]        # 116c80 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x88>
   a2480:	call   QWORD PTR [rip+0x7b502]        # 11d988 <_DYNAMIC+0x298>
   a2486:	lea    rdi,[rip+0x74913]        # 116da0 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x1a8>
   a248d:	call   QWORD PTR [rip+0x7b655]        # 11dae8 <_DYNAMIC+0x3f8>
   a2493:	jmp    a24a7 <<horizon_world::chunk::BlockSection>::set+0xe77>
   a2495:	lea    rdx,[rip+0x7497c]        # 116e18 <anon.a563c35b0b99b7a3293d6a2c6ded096d.263.llvm.5065697339258594664+0x220>
   a249c:	mov    esi,0x21
   a24a1:	call   QWORD PTR [rip+0x7b4e1]        # 11d988 <_DYNAMIC+0x298>
   a24a7:	ud2
   a24a9:	mov    rbx,rax
   a24ac:	cmp    QWORD PTR [rsp+0x18],0x0
   a24b2:	je     a250c <<horizon_world::chunk::BlockSection>::set+0xedc>
   a24b4:	mov    rsi,QWORD PTR [rsp+0x18]
   a24b9:	shl    rsi,0x3
   a24bd:	mov    edx,0x8
   a24c2:	mov    rdi,QWORD PTR [rsp+0x10]
   a24c7:	jmp    a2506 <<horizon_world::chunk::BlockSection>::set+0xed6>
   a24c9:	mov    rbx,rax
   a24cc:	mov    rsi,QWORD PTR [rsp+0x90]
   a24d4:	test   rsi,rsi
   a24d7:	je     a250c <<horizon_world::chunk::BlockSection>::set+0xedc>
   a24d9:	mov    rdi,QWORD PTR [rsp+0x98]
   a24e1:	mov    edx,0x1
   a24e6:	jmp    a2506 <<horizon_world::chunk::BlockSection>::set+0xed6>
   a24e8:	mov    rbx,rax
   a24eb:	cmp    QWORD PTR [rsp+0x48],0x0
   a24f1:	je     a250c <<horizon_world::chunk::BlockSection>::set+0xedc>
   a24f3:	mov    rsi,QWORD PTR [rsp+0x48]
   a24f8:	shl    rsi,0x3
   a24fc:	mov    edx,0x8
   a2501:	mov    rdi,QWORD PTR [rsp+0x30]
   a2506:	call   QWORD PTR [rip+0x7b414]        # 11d920 <_DYNAMIC+0x230>
   a250c:	mov    rdi,rbx
   a250f:	call   114d40 <_Unwind_Resume@plt>
