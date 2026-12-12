00043a34: dc48       ldr      r0, [pc, #0x370]
00043a36: acb0       sub      sp, #0xb0
00043a38: 4ff0000b   mov.w    fp, #0
00043a3c: 5d46       mov      r5, fp
00043a3e: d0e90210   ldrd     r1, r0, [r0, #8]
00043a42: cdf888b0   str.w    fp, [sp, #0x88]
00043a46: cde92610   strd     r1, r0, [sp, #0x98]
00043a4a: c1f76dfb   bl       #0x5128
00043a4e: 2846       mov      r0, r5
00043a50: c1f76ffb   bl       #0x5132
00043a54: 6d1c       adds     r5, r5, #1
00043a56: edb2       uxtb     r5, r5
00043a58: 022d       cmp      r5, #2
00043a5a: f8d3       blo      #0x43a4e
00043a5c: 0d20       movs     r0, #0xd
00043a5e: bef7bdf8   bl       #0x1bdc
00043a62: dff84883   ldr.w    r8, [pc, #0x348]
00043a66: 0df18c09   add.w    sb, sp, #0x8c
00043a6a: 26a8       add      r0, sp, #0x98
00043a6c: bdf7c0fc   bl       #0x13f0
00043a70: 0646       mov      r6, r0
00043a72: 2290       str      r0, [sp, #0x88]
00043a74: 0089       ldrh     r0, [r0, #8]
00043a76: adf86400   strh.w   r0, [sp, #0x64]
00043a7a: 7089       ldrh     r0, [r6, #0xa]
00043a7c: adf86600   strh.w   r0, [sp, #0x66]
00043a80: b089       ldrh     r0, [r6, #0xc]
00043a82: adf86800   strh.w   r0, [sp, #0x68]
00043a86: f089       ldrh     r0, [r6, #0xe]
00043a88: adf86a00   strh.w   r0, [sp, #0x6a]
00043a8c: b08a       ldrh     r0, [r6, #0x14]
00043a8e: adf87000   strh.w   r0, [sp, #0x70]
00043a92: c1f753fb   bl       #0x513c
00043a96: b48a       ldrh     r4, [r6, #0x14]
00043a98: 0021       movs     r1, #0
00043a9a: e0b2       uxtb     r0, r4
00043a9c: e7f757fb   bl       #0x2b14e
00043aa0: 022c       cmp      r4, #2
00043aa2: 7dd2       bhs      #0x43ba0
00043aa4: 3146       mov      r1, r6
00043aa6: e0b2       uxtb     r0, r4
00043aa8: f3f7dcfe   bl       #0x37864
00043aac: 2298       ldr      r0, [sp, #0x88]
00043aae: 10b1       cbz      r0, #0x43ab6
00043ab0: 22a8       add      r0, sp, #0x88
00043ab2: bdf7ebf9   bl       #0xe8c
00043ab6: f3f7e3fc   bl       #0x37480
00043aba: c1f744fb   bl       #0x5146
00043abe: 0021       movs     r1, #0
00043ac0: e0b2       uxtb     r0, r4
00043ac2: e7f743fb   bl       #0x2b14c
00043ac6: f4f7dfff   bl       #0x38a88
00043aca: e7f77dfe   bl       #0x2b7c8
00043ace: 0027       movs     r7, #0
00043ad0: 0646       mov      r6, r0
00043ad2: ade0       b        #0x43c30
00043ad4: 3946       mov      r1, r7
00043ad6: f4f7b7ff   bl       #0x38a48
00043ada: 0546       mov      r5, r0
00043adc: e2f7bef9   bl       #0x25e5c
00043ae0: 0290       str      r0, [sp, #8]
00043ae2: 2846       mov      r0, r5
00043ae4: e7f7c6f9   bl       #0x2ae74
00043ae8: 8246       mov      sl, r0
00043aea: 18f80500   ldrb.w   r0, [r8, r5]
00043aee: 0128       cmp      r0, #1
00043af0: 04d1       bne      #0x43afc
00043af2: 2846       mov      r0, r5
00043af4: ecf7ecfa   bl       #0x300d0
00043af8: 08f805b0   strb.w   fp, [r8, r5]
00043afc: 0121       movs     r1, #1
00043afe: e0b2       uxtb     r0, r4
00043b00: e7f725fb   bl       #0x2b14e
00043b04: 3146       mov      r1, r6
00043b06: 2846       mov      r0, r5
00043b08: c1f722fb   bl       #0x5150
00043b0c: 0121       movs     r1, #1
00043b0e: e0b2       uxtb     r0, r4
00043b10: e7f71cfb   bl       #0x2b14c
00043b14: 1daa       add      r2, sp, #0x74
00043b16: 2946       mov      r1, r5
00043b18: 19a8       add      r0, sp, #0x64
00043b1a: c1f71efb   bl       #0x515a
00043b1e: 0128       cmp      r0, #1
00043b20: 67d1       bne      #0x43bf2
00043b22: 0020       movs     r0, #0
00043b24: 4ff6ff71   movw     r1, #0xffff
00043b28: 29f81010   strh.w   r1, [sb, r0, lsl #1]
00043b2c: 401c       adds     r0, r0, #1
00043b2e: 80b2       uxth     r0, r0
00043b30: 0628       cmp      r0, #6
00043b32: f9d3       blo      #0x43b28
00043b34: 2021       movs     r1, #0x20
00043b36: 11a8       add      r0, sp, #0x44
00043b38: bff781f9   bl       #0x2e3e
00043b3c: 0221       movs     r1, #2
00043b3e: 8df844b0   strb.w   fp, [sp, #0x44]
00043b42: e0b2       uxtb     r0, r4
00043b44: e7f703fb   bl       #0x2b14e
00043b48: 11ab       add      r3, sp, #0x44
00043b4a: 2946       mov      r1, r5
00043b4c: 23aa       add      r2, sp, #0x8c
00043b4e: 1da8       add      r0, sp, #0x74
00043b50: c1f708fb   bl       #0x5164
00043b54: 0221       movs     r1, #2
00043b56: 0390       str      r0, [sp, #0xc]
00043b58: e0b2       uxtb     r0, r4
00043b5a: e7f7f7fa   bl       #0x2b14c
00043b5e: 0399       ldr      r1, [sp, #0xc]
00043b60: 23ab       add      r3, sp, #0x8c
00043b62: 11aa       add      r2, sp, #0x44
00043b64: 2846       mov      r0, r5
00043b66: dcf7effc   bl       #0x20548
00043b6a: 9df85400   ldrb.w   r0, [sp, #0x54]
00043b6e: 18b1       cbz      r0, #0x43b78
00043b70: 0299       ldr      r1, [sp, #8]
00043b72: 81f804b0   strb.w   fp, [r1, #4]
00043b76: 22e0       b        #0x43bbe
00043b78: 0321       movs     r1, #3
00043b7a: e0b2       uxtb     r0, r4
00043b7c: e7f7e7fa   bl       #0x2b14e
00043b80: 11a9       add      r1, sp, #0x44
00043b82: 039b       ldr      r3, [sp, #0xc]
00043b84: 1da8       add      r0, sp, #0x74
00043b86: 3246       mov      r2, r6
00043b88: cde90091   strd     sb, r1, [sp]
00043b8c: 2946       mov      r1, r5
00043b8e: dcf72bff   bl       #0x209e8
00043b92: 0321       movs     r1, #3
00043b94: e0b2       uxtb     r0, r4
00043b96: e7f7d9fa   bl       #0x2b14c
00043b9a: 0421       movs     r1, #4
00043b9c: e0b2       uxtb     r0, r4
00043b9e: 00e0       b        #0x43ba2
00043ba0: fae0       b        #0x43d98
00043ba2: e7f7d4fa   bl       #0x2b14e
00043ba6: 8249       ldr      r1, [pc, #0x208]
00043ba8: 11aa       add      r2, sp, #0x44
00043baa: 0298       ldr      r0, [sp, #8]
00043bac: c1f7dffa   bl       #0x516e
00043bb0: 7f48       ldr      r0, [pc, #0x1fc]
00043bb2: edf7e7fb   bl       #0x31384
00043bb6: 0421       movs     r1, #4
00043bb8: e0b2       uxtb     r0, r4
00043bba: e7f7c7fa   bl       #0x2b14c
00043bbe: 022e       cmp      r6, #2
00043bc0: 14d1       bne      #0x43bec
00043bc2: 9af80100   ldrb.w   r0, [sl, #1]
00043bc6: 0128       cmp      r0, #1
00043bc8: 10d1       bne      #0x43bec
00043bca: 9df88600   ldrb.w   r0, [sp, #0x86]
00043bce: 0428       cmp      r0, #4
00043bd0: 0cd3       blo      #0x43bec
00043bd2: 0121       movs     r1, #1
00043bd4: 2a46       mov      r2, r5
00043bd6: 08f80510   strb.w   r1, [r8, r5]
00043bda: cde90010   strd     r1, r0, [sp]
00043bde: 0223       movs     r3, #2
00043be0: 41f21100   movw     r0, #0x1011
00043be4: 0421       movs     r1, #4
00043be6: c2f76ff8   bl       #0x5cc8
00043bea: 02e0       b        #0x43bf2
00043bec: 2846       mov      r0, r5
00043bee: ecf76ffa   bl       #0x300d0
00043bf2: 0721       movs     r1, #7
00043bf4: e0b2       uxtb     r0, r4
00043bf6: e7f7aafa   bl       #0x2b14e
00043bfa: 029b       ldr      r3, [sp, #8]
00043bfc: 19aa       add      r2, sp, #0x64
00043bfe: 1da9       add      r1, sp, #0x74
00043c00: 2846       mov      r0, r5
00043c02: c1f7b9fa   bl       #0x5178
00043c06: 0721       movs     r1, #7
00043c08: e0b2       uxtb     r0, r4
00043c0a: e7f79ffa   bl       #0x2b14c
00043c0e: 45b9       cbnz     r5, #0x43c22
00043c10: 0120       movs     r0, #1
00043c12: c0f705ff   bl       #0x4a20
00043c16: 0128       cmp      r0, #1
00043c18: 03d1       bne      #0x43c22
00043c1a: 0020       movs     r0, #0
00043c1c: 19a9       add      r1, sp, #0x64
00043c1e: c1f7b0fa   bl       #0x5182
00043c22: 0298       ldr      r0, [sp, #8]
00043c24: 28aa       add      r2, sp, #0xa0
00043c26: 2946       mov      r1, r5
00043c28: e2f75cfc   bl       #0x264e4
00043c2c: 7f1c       adds     r7, r7, #1
00043c2e: bfb2       uxth     r7, r7
00043c30: 2046       mov      r0, r4
00043c32: f4f79fff   bl       #0x38b74
00043c36: b842       cmp      r0, r7
00043c38: e0b2       uxtb     r0, r4
00043c3a: 3ff64baf   bhi.w    #0x43ad4
00043c3e: 0821       movs     r1, #8
00043c40: e7f785fa   bl       #0x2b14e
00043c44: ecf77efa   bl       #0x30144
00043c48: 0821       movs     r1, #8
00043c4a: e0b2       uxtb     r0, r4
00043c4c: e7f77efa   bl       #0x2b14c
00043c50: 5849       ldr      r1, [pc, #0x160]
00043c52: 4868       ldr      r0, [r1, #4]
00043c54: d0f8c4c3   ldr.w    ip, [r0, #0x3c4]
00043c58: d0f8c073   ldr.w    r7, [r0, #0x3c0]
00043c5c: 564a       ldr      r2, [pc, #0x158]
00043c5e: 5068       ldr      r0, [r2, #4]
00043c60: 466d       ldr      r6, [r0, #0x54]
00043c62: 036d       ldr      r3, [r0, #0x50]
00043c64: cde9087c   strd     r7, ip, [sp, #0x20]
00043c68: cde90636   strd     r3, r6, [sp, #0x18]
00043c6c: c36c       ldr      r3, [r0, #0x4c]
00043c6e: 0868       ldr      r0, [r1]
00043c70: d0f8c413   ldr.w    r1, [r0, #0x3c4]
00043c74: d0f8c063   ldr.w    r6, [r0, #0x3c0]
00043c78: 1068       ldr      r0, [r2]
00043c7a: 426d       ldr      r2, [r0, #0x54]
00043c7c: cde90413   strd     r1, r3, [sp, #0x10]
00043c80: cde90226   strd     r2, r6, [sp, #8]
00043c84: 016d       ldr      r1, [r0, #0x50]
00043c86: c06c       ldr      r0, [r0, #0x4c]
00043c88: 0a23       movs     r3, #0xa
00043c8a: 2a46       mov      r2, r5
00043c8c: cde90001   strd     r0, r1, [sp]
00043c90: 0121       movs     r1, #1
00043c92: 46f23100   movw     r0, #0x6031
00043c96: c2f717f8   bl       #0x5cc8
00043c9a: 4848       ldr      r0, [pc, #0x120]
00043c9c: 90f81101   ldrb.w   r0, [r0, #0x111]
00043ca0: 0128       cmp      r0, #1
00043ca2: 02d1       bne      #0x43caa
00043ca4: 4648       ldr      r0, [pc, #0x118]
00043ca6: 007d       ldrb     r0, [r0, #0x14]
00043ca8: 30b1       cbz      r0, #0x43cb8
00043caa: 4548       ldr      r0, [pc, #0x114]
00043cac: 017d       ldrb     r1, [r0, #0x14]
00043cae: 0129       cmp      r1, #1
00043cb0: 04d1       bne      #0x43cbc
00043cb2: c07d       ldrb     r0, [r0, #0x17]
00043cb4: 0228       cmp      r0, #2
00043cb6: 01d1       bne      #0x43cbc
00043cb8: c1f768fa   bl       #0x518c
00043cbc: 2046       mov      r0, r4
00043cbe: f4f759ff   bl       #0x38b74
00043cc2: 0028       cmp      r0, #0
00043cc4: 3ff4d1ae   beq.w    #0x43a6a
00043cc8: bdf86600   ldrh.w   r0, [sp, #0x66]
00043ccc: 8006       lsls     r0, r0, #0x1a
00043cce: 0cd1       bne      #0x43cea
00043cd0: bdf86a00   ldrh.w   r0, [sp, #0x6a]
00043cd4: 48b9       cbnz     r0, #0x43cea
00043cd6: bdf87000   ldrh.w   r0, [sp, #0x70]
00043cda: fdf79ffb   bl       #0x4141c
00043cde: 3948       ldr      r0, [pc, #0xe4]
00043ce0: 394a       ldr      r2, [pc, #0xe4]
00043ce2: 0168       ldr      r1, [r0]
00043ce4: 1160       str      r1, [r2]
00043ce6: c0f800b0   str.w    fp, [r0]
00043cea: bdf86600   ldrh.w   r0, [sp, #0x66]
00043cee: 10f0ff0f   tst.w    r0, #0xff
00043cf2: 7ff4baae   bne.w    #0x43a6a
00043cf6: bdf86a00   ldrh.w   r0, [sp, #0x6a]
00043cfa: 0028       cmp      r0, #0
00043cfc: f9d1       bne      #0x43cf2
00043cfe: 3348       ldr      r0, [pc, #0xcc]
00043d00: 3023       movs     r3, #0x30
00043d02: 5f22       movs     r2, #0x5f
00043d04: 0188       ldrh     r1, [r0]
00043d06: 0120       movs     r0, #1
00043d08: cde90103   strd     r0, r3, [sp, #4]
00043d0c: 4920       movs     r0, #0x49
00043d0e: 0090       str      r0, [sp]
00043d10: 0523       movs     r3, #5
00043d12: cde90321   strd     r2, r1, [sp, #0xc]
00043d16: 0621       movs     r1, #6
00043d18: 2a46       mov      r2, r5
00043d1a: 4ff48050   mov.w    r0, #0x1000
00043d1e: c1f7d3ff   bl       #0x5cc8
00043d22: 2846       mov      r0, r5
00043d24: e9f7b4fb   bl       #0x2d490
00043d28: 0446       mov      r4, r0
00043d2a: 0120       movs     r0, #1
00043d2c: bcf716fe   bl       #0x95c
00043d30: 2749       ldr      r1, [pc, #0x9c]
00043d32: 800a       lsrs     r0, r0, #0xa
00043d34: 0a78       ldrb     r2, [r1]
00043d36: 2749       ldr      r1, [pc, #0x9c]
00043d38: 0b78       ldrb     r3, [r1]
00043d3a: b4f86a10   ldrh.w   r1, [r4, #0x6a]
00043d3e: cde90d13   strd     r1, r3, [sp, #0x34]
00043d42: cde90f20   strd     r2, r0, [sp, #0x3c]
00043d46: a069       ldr      r0, [r4, #0x18]
00043d48: b4f86810   ldrh.w   r1, [r4, #0x68]
00043d4c: b4f86230   ldrh.w   r3, [r4, #0x62]
00043d50: 020c       lsrs     r2, r0, #0x10
00043d52: 80b2       uxth     r0, r0
00043d54: cde90b21   strd     r2, r1, [sp, #0x2c]
00043d58: cde90930   strd     r3, r0, [sp, #0x24]
00043d5c: 6069       ldr      r0, [r4, #0x14]
00043d5e: b4f86010   ldrh.w   r1, [r4, #0x60]
00043d62: b4f84230   ldrh.w   r3, [r4, #0x42]
00043d66: 020c       lsrs     r2, r0, #0x10
00043d68: 0593       str      r3, [sp, #0x14]
00043d6a: 80b2       uxth     r0, r0
00043d6c: 0891       str      r1, [sp, #0x20]
00043d6e: cde90602   strd     r0, r2, [sp, #0x18]
00043d72: b4f84020   ldrh.w   r2, [r4, #0x40]
00043d76: 6068       ldr      r0, [r4, #4]
00043d78: 638f       ldrh     r3, [r4, #0x3a]
00043d7a: 268f       ldrh     r6, [r4, #0x38]
00043d7c: 010c       lsrs     r1, r0, #0x10
00043d7e: cde90332   strd     r3, r2, [sp, #0xc]
00043d82: 80b2       uxth     r0, r0
00043d84: 2a46       mov      r2, r5
00043d86: 8de84300   stm.w    sp, {r0, r1, r6}
00043d8a: 1123       movs     r3, #0x11
00043d8c: 41f21000   movw     r0, #0x1010
00043d90: 0621       movs     r1, #6
00043d92: c1f799ff   bl       #0x5cc8
00043d96: 68e6       b        #0x43a6a
00043d98: 2298       ldr      r0, [sp, #0x88]
00043d9a: 0028       cmp      r0, #0
00043d9c: fbd0       beq      #0x43d96
00043d9e: 22a8       add      r0, sp, #0x88
00043da0: bdf774f8   bl       #0xe8c
00043da4: 61e6       b        #0x43a6a
00043da6: 0000       movs     r0, r0
00043da8: 5886       strh     r0, [r3, #0x32]
00043daa: 0400       movs     r4, r0
00043dac: 6e47       bxns     sp
00043dae: 0020       movs     r0, #0
00043db0: f446       mov      ip, lr
00043db2: 0520       movs     r0, #5
00043db4: 5827       movs     r7, #0x58
00043db6: 0020       movs     r0, #0
00043db8: 6028       cmp      r0, #0x60
00043dba: 0020       movs     r0, #0
00043dbc: d805       lsls     r0, r3, #0x17
00043dbe: 1c73       strb     r4, [r3, #0xc]
00043dc0: 3436       adds     r6, #0x34
00043dc2: 0020       movs     r0, #0
00043dc4: 7850       str      r0, [r7, r1]
00043dc6: 0020       movs     r0, #0
00043dc8: 8850       str      r0, [r1, r2]
00043dca: 0020       movs     r0, #0
00043dcc: 5a48       ldr      r0, [pc, #0x168]
00043dce: 0020       movs     r0, #0
00043dd0: 9250       str      r2, [r2, r2]
00043dd2: 0020       movs     r0, #0
00043dd4: 9150       str      r1, [r2, r2]
00043dd6: 0020       movs     r0, #0
