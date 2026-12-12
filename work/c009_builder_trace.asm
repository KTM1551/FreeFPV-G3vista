00035924: 2de9f04f   push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00035928: a9b0       sub      sp, #0xa4
0003592a: 0021       movs     r1, #0
0003592c: 00f01f00   and      r0, r0, #0x1f
00035930: 1f91       str      r1, [sp, #0x7c]
00035932: 2491       str      r1, [sp, #0x90]
00035934: 0121       movs     r1, #1
00035936: 2591       str      r1, [sp, #0x94]
00035938: 20a9       add      r1, sp, #0x80
0003593a: 1d91       str      r1, [sp, #0x74]
0003593c: fe49       ldr      r1, [pc, #0x3f8]
0003593e: 01eb4017   add.w    r7, r1, r0, lsl #5
00035942: f868       ldr      r0, [r7, #0xc]
00035944: c0f38541   ubfx     r1, r0, #0x12, #6
00035948: 2391       str      r1, [sp, #0x8c]
0003594a: 3969       ldr      r1, [r7, #0x10]
0003594c: c0f3017a   ubfx     sl, r0, #0x1c, #2
00035950: c1f30071   ubfx     r1, r1, #0x1c, #1
00035954: 1c91       str      r1, [sp, #0x70]
00035956: 7969       ldr      r1, [r7, #0x14]
00035958: 2791       str      r1, [sp, #0x9c]
0003595a: 3878       ldrb     r0, [r7]
0003595c: fff748fe   bl       #0x355f0
00035960: 90f80490   ldrb.w   sb, [r0, #4]
00035964: 0446       mov      r4, r0
00035966: 8079       ldrb     r0, [r0, #6]
00035968: 2690       str      r0, [sp, #0x98]
0003596a: 6078       ldrb     r0, [r4, #1]
0003596c: 1e90       str      r0, [sp, #0x78]
0003596e: f868       ldr      r0, [r7, #0xc]
00035970: 94f807b0   ldrb.w   fp, [r4, #7]
00035974: c0f30268   ubfx     r8, r0, #0x18, #3
00035978: f048       ldr      r0, [pc, #0x3c0]
0003597a: b8f1040f   cmp.w    r8, #4
0003597e: 10f80850   ldrb.w   r5, [r0, r8]
00035982: 06d3       blo      #0x35992
00035984: 0120       movs     r0, #1
00035986: 2290       str      r0, [sp, #0x88]
00035988: a8f10400   sub.w    r0, r8, #4
0003598c: 00f0ff08   and      r8, r0, #0xff
00035990: 01e0       b        #0x35996
00035992: 0020       movs     r0, #0
00035994: 2290       str      r0, [sp, #0x88]
00035996: 2846       mov      r0, r5
00035998: d0f702f8   bl       #0x59a0
0003599c: e84e       ldr      r6, [pc, #0x3a0]
0003599e: 88bb       cbnz     r0, #0x35a04
000359a0: a07f       ldrb     r0, [r4, #0x1e]
000359a2: 0128       cmp      r0, #1
000359a4: 2ed1       bne      #0x35a04
000359a6: 94f81c80   ldrb.w   r8, [r4, #0x1c]
000359aa: e449       ldr      r1, [pc, #0x390]
000359ac: 11f80800   ldrb.w   r0, [r1, r8]
000359b0: cff7f6ff   bl       #0x59a0
000359b4: 0128       cmp      r0, #1
000359b6: 07d0       beq      #0x359c8
000359b8: 0021       movs     r1, #0
000359ba: 40f6c363   movw     r3, #0xec3
000359be: 0120       movs     r0, #1
000359c0: 4ff40d72   mov.w    r2, #0x234
000359c4: 0ff044f8   bl       #0x44a50
000359c8: 0020       movs     r0, #0
000359ca: 2290       str      r0, [sp, #0x88]
000359cc: 1c98       ldr      r0, [sp, #0x70]
000359ce: b8b9       cbnz     r0, #0x35a00
000359d0: f079       ldrb     r0, [r6, #7]
000359d2: 0923       movs     r3, #9
000359d4: f178       ldrb     r1, [r6, #3]
000359d6: a27d       ldrb     r2, [r4, #0x16]
000359d8: cde90710   strd     r1, r0, [sp, #0x1c]
000359dc: cde90525   strd     r2, r5, [sp, #0x14]
000359e0: 387c       ldrb     r0, [r7, #0x10]
000359e2: 1c99       ldr      r1, [sp, #0x70]
000359e4: 00f03f00   and      r0, r0, #0x3f
000359e8: cde90310   strd     r1, r0, [sp, #0xc]
000359ec: cde901a8   strd     sl, r8, [sp, #4]
000359f0: 2398       ldr      r0, [sp, #0x8c]
000359f2: 0321       movs     r1, #3
000359f4: 0090       str      r0, [sp]
000359f6: 46f23420   movw     r0, #0x6234
000359fa: 1e9a       ldr      r2, [sp, #0x78]
000359fc: d0f764f9   bl       #0x5cc8
00035a00: 0120       movs     r0, #1
00035a02: 7055       strb     r0, [r6, r5]
00035a04: 2299       ldr      r1, [sp, #0x88]
00035a06: 1e98       ldr      r0, [sp, #0x78]
00035a08: e8f76dfd   bl       #0x1e4e6
00035a0c: b9f1010f   cmp.w    sb, #1
00035a10: 0190       str      r0, [sp, #4]
00035a12: 50d0       beq      #0x35ab6
00035a14: b9f1020f   cmp.w    sb, #2
00035a18: 4dd0       beq      #0x35ab6
00035a1a: b9f1060f   cmp.w    sb, #6
00035a1e: 4ad0       beq      #0x35ab6
00035a20: b9f10f0f   cmp.w    sb, #0xf
00035a24: 47d0       beq      #0x35ab6
00035a26: b9f1100f   cmp.w    sb, #0x10
00035a2a: 44d0       beq      #0x35ab6
00035a2c: b9f1040f   cmp.w    sb, #4
00035a30: 41d0       beq      #0x35ab6
00035a32: b721       movs     r1, #0xb7
00035a34: 4cf20902   movw     r2, #0xc009
00035a38: 0120       movs     r0, #1
00035a3a: cbf7d9fd   bl       #0x15f0
00035a3e: 1f90       str      r0, [sp, #0x7c]
00035a40: 0121       movs     r1, #1
00035a42: 0172       strb     r1, [r0, #8]
00035a44: 80f80b90   strb.w   sb, [r0, #0xb]
00035a48: 7a68       ldr      r2, [r7, #4]
00035a4a: c0f80f20   str.w    r2, [r0, #0xf]
00035a4e: 019a       ldr      r2, [sp, #4]
00035a50: 8273       strb     r2, [r0, #0xe]
00035a52: 2278       ldrb     r2, [r4]
00035a54: c274       strb     r2, [r0, #0x13]
00035a56: 1e9a       ldr      r2, [sp, #0x78]
00035a58: 0275       strb     r2, [r0, #0x14]
00035a5a: 80f81680   strb.w   r8, [r0, #0x16]
00035a5e: 80f81790   strb.w   sb, [r0, #0x17]
00035a62: 6279       ldrb     r2, [r4, #5]
00035a64: 0276       strb     r2, [r0, #0x18]
00035a66: 239a       ldr      r2, [sp, #0x8c]
00035a68: 4276       strb     r2, [r0, #0x19]
00035a6a: 8176       strb     r1, [r0, #0x1a]
00035a6c: 1c99       ldr      r1, [sp, #0x70]
00035a6e: 0177       strb     r1, [r0, #0x1c]
00035a70: 3969       ldr      r1, [r7, #0x10]
00035a72: ca43       mvns     r2, r1
00035a74: 9206       lsls     r2, r2, #0x1a
00035a76: 7dd0       beq      #0x35b74
00035a78: 01f03f01   and      r1, r1, #0x3f
00035a7c: 4177       strb     r1, [r0, #0x1d]
00035a7e: b968       ldr      r1, [r7, #8]
00035a80: c0f82310   str.w    r1, [r0, #0x23]
00035a84: f968       ldr      r1, [r7, #0xc]
00035a86: c1f31101   ubfx     r1, r1, #0, #0x12
00035a8a: c0f82710   str.w    r1, [r0, #0x27]
00035a8e: 2799       ldr      r1, [sp, #0x9c]
00035a90: c0f82b10   str.w    r1, [r0, #0x2b]
00035a94: 94f82010   ldrb.w   r1, [r4, #0x20]
00035a98: 80f83810   strb.w   r1, [r0, #0x38]
00035a9c: 0a21       movs     r1, #0xa
00035a9e: 1fa8       add      r0, sp, #0x7c
00035aa0: cbf734ff   bl       #0x190c
00035aa4: a748       ldr      r0, [pc, #0x29c]
00035aa6: 017d       ldrb     r1, [r0, #0x14]
00035aa8: 0129       cmp      r1, #1
00035aaa: 26d1       bne      #0x35afa
00035aac: 0179       ldrb     r1, [r0, #4]
00035aae: 4945       cmp      r1, sb
00035ab0: 7ed1       bne      #0x35bb0
00035ab2: 0120       movs     r0, #1
00035ab4: 1ce2       b        #0x35ef0
00035ab6: 607f       ldrb     r0, [r4, #0x1d]
00035ab8: 0128       cmp      r0, #1
00035aba: 23d1       bne      #0x35b04
00035abc: a07f       ldrb     r0, [r4, #0x1e]
00035abe: 0128       cmp      r0, #1
00035ac0: 20d1       bne      #0x35b04
00035ac2: e57e       ldrb     r5, [r4, #0x1b]
00035ac4: 1c98       ldr      r0, [sp, #0x70]
00035ac6: d8b1       cbz      r0, #0x35b00
00035ac8: 0121       movs     r1, #1
00035aca: 2846       mov      r0, r5
00035acc: d9f770fd   bl       #0xf5b0
00035ad0: 387c       ldrb     r0, [r7, #0x10]
00035ad2: 04ab       add      r3, sp, #0x10
00035ad4: a17d       ldrb     r1, [r4, #0x16]
00035ad6: 1c9a       ldr      r2, [sp, #0x70]
00035ad8: 00f03f00   and      r0, r0, #0x3f
00035adc: 0392       str      r2, [sp, #0xc]
00035ade: 83e82300   stm.w    r3, {r0, r1, r5}
00035ae2: 239a       ldr      r2, [sp, #0x8c]
00035ae4: 0723       movs     r3, #7
00035ae6: cde9002a   strd     r2, sl, [sp]
00035aea: 1e9a       ldr      r2, [sp, #0x78]
00035aec: 0321       movs     r1, #3
00035aee: 46f23320   movw     r0, #0x6233
00035af2: cdf80880   str.w    r8, [sp, #8]
00035af6: d0f7e7f8   bl       #0x5cc8
00035afa: 29b0       add      sp, #0xa4
00035afc: bde8f08f   pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00035b00: 0120       movs     r0, #1
00035b02: 7055       strb     r0, [r6, r5]
00035b04: 2298       ldr      r0, [sp, #0x88]
00035b06: c0ebc000   rsb      r0, r0, r0, lsl #3
00035b0a: 00eb8001   add.w    r1, r0, r0, lsl #2
00035b0e: 8e48       ldr      r0, [pc, #0x238]
00035b10: 00ebc106   add.w    r6, r0, r1, lsl #3
00035b14: 08ebc801   add.w    r1, r8, r8, lsl #3
00035b18: 01eb4810   add.w    r0, r1, r8, lsl #5
00035b1c: 3518       adds     r5, r6, r0
00035b1e: 2078       ldrb     r0, [r4]
00035b20: 85f87000   strb.w   r0, [r5, #0x70]
00035b24: 1e98       ldr      r0, [sp, #0x78]
00035b26: 85f87100   strb.w   r0, [r5, #0x71]
00035b2a: a078       ldrb     r0, [r4, #2]
00035b2c: 85f87200   strb.w   r0, [r5, #0x72]
00035b30: 85f87380   strb.w   r8, [r5, #0x73]
00035b34: 85f87490   strb.w   sb, [r5, #0x74]
00035b38: 6079       ldrb     r0, [r4, #5]
00035b3a: 85f87500   strb.w   r0, [r5, #0x75]
00035b3e: 2398       ldr      r0, [sp, #0x8c]
00035b40: 85f87600   strb.w   r0, [r5, #0x76]
00035b44: a07d       ldrb     r0, [r4, #0x16]
00035b46: 401e       subs     r0, r0, #1
00035b48: 85f87700   strb.w   r0, [r5, #0x77]
00035b4c: e07d       ldrb     r0, [r4, #0x17]
00035b4e: 85f87800   strb.w   r0, [r5, #0x78]
00035b52: 1c98       ldr      r0, [sp, #0x70]
00035b54: 85f87900   strb.w   r0, [r5, #0x79]
00035b58: 7035       adds     r5, #0x70
00035b5a: 3869       ldr      r0, [r7, #0x10]
00035b5c: c143       mvns     r1, r0
00035b5e: 8906       lsls     r1, r1, #0x1a
00035b60: 2cd0       beq      #0x35bbc
00035b62: 00f03f00   and      r0, r0, #0x3f
00035b66: a872       strb     r0, [r5, #0xa]
00035b68: 85f80ba0   strb.w   sl, [r5, #0xb]
00035b6c: 607b       ldrb     r0, [r4, #0xd]
00035b6e: 2873       strb     r0, [r5, #0xc]
00035b70: 207b       ldrb     r0, [r4, #0xc]
00035b72: 00e0       b        #0x35b76
00035b74: b8e1       b        #0x35ee8
00035b76: 6873       strb     r0, [r5, #0xd]
00035b78: a07a       ldrb     r0, [r4, #0xa]
00035b7a: e873       strb     r0, [r5, #0xf]
00035b7c: 2698       ldr      r0, [sp, #0x98]
00035b7e: a873       strb     r0, [r5, #0xe]
00035b80: b868       ldr      r0, [r7, #8]
00035b82: 2861       str      r0, [r5, #0x10]
00035b84: f868       ldr      r0, [r7, #0xc]
00035b86: c0f31100   ubfx     r0, r0, #0, #0x12
00035b8a: 6861       str      r0, [r5, #0x14]
00035b8c: 2798       ldr      r0, [sp, #0x9c]
00035b8e: a861       str      r0, [r5, #0x18]
00035b90: b869       ldr      r0, [r7, #0x18]
00035b92: 2862       str      r0, [r5, #0x20]
00035b94: 207d       ldrb     r0, [r4, #0x14]
00035b96: 85f82400   strb.w   r0, [r5, #0x24]
00035b9a: 94f82d00   ldrb.w   r0, [r4, #0x2d]
00035b9e: 85f82600   strb.w   r0, [r5, #0x26]
00035ba2: 94f82e00   ldrb.w   r0, [r4, #0x2e]
00035ba6: 85f82700   strb.w   r0, [r5, #0x27]
00035baa: 94f82f00   ldrb.w   r0, [r4, #0x2f]
00035bae: 00e0       b        #0x35bb2
00035bb0: 9de1       b        #0x35eee
00035bb2: 85f82800   strb.w   r0, [r5, #0x28]
00035bb6: 207c       ldrb     r0, [r4, #0x10]
00035bb8: 18b1       cbz      r0, #0x35bc2
00035bba: 08e0       b        #0x35bce
00035bbc: 4ff0ff30   mov.w    r0, #-1
00035bc0: d1e7       b        #0x35b66
00035bc2: 2398       ldr      r0, [sp, #0x8c]
00035bc4: 6149       ldr      r1, [pc, #0x184]
00035bc6: 01eb4010   add.w    r0, r1, r0, lsl #5
00035bca: c069       ldr      r0, [r0, #0x1c]
00035bcc: e861       str      r0, [r5, #0x1c]
00035bce: 06eb0810   add.w    r0, r6, r8, lsl #4
00035bd2: 3030       adds     r0, #0x30
00035bd4: 0090       str      r0, [sp]
00035bd6: b9f1020f   cmp.w    sb, #2
00035bda: 06d1       bne      #0x35bea
00035bdc: 1c98       ldr      r0, [sp, #0x70]
00035bde: 20b9       cbnz     r0, #0x35bea
00035be0: 2978       ldrb     r1, [r5]
00035be2: 2298       ldr      r0, [sp, #0x88]
00035be4: eaf794fc   bl       #0x20510
00035be8: 2590       str      r0, [sp, #0x94]
00035bea: 06eb0800   add.w    r0, r6, r8
00035bee: 2178       ldrb     r1, [r4]
00035bf0: 0172       strb     r1, [r0, #8]
00035bf2: 94f82c10   ldrb.w   r1, [r4, #0x2c]
00035bf6: 80f82c10   strb.w   r1, [r0, #0x2c]
00035bfa: 06eb8800   add.w    r0, r6, r8, lsl #2
00035bfe: 616a       ldr      r1, [r4, #0x24]
00035c00: c160       str      r1, [r0, #0xc]
00035c02: a16a       ldr      r1, [r4, #0x28]
00035c04: c161       str      r1, [r0, #0x1c]
00035c06: 2698       ldr      r0, [sp, #0x98]
00035c08: 48b3       cbz      r0, #0x35c5e
00035c0a: 2598       ldr      r0, [sp, #0x94]
00035c0c: 38b3       cbz      r0, #0x35c5e
00035c0e: 16f80a00   ldrb.w   r0, [r6, sl]
00035c12: 4f49       ldr      r1, [pc, #0x13c]
00035c14: 401c       adds     r0, r0, #1
00035c16: 06f80a00   strb.w   r0, [r6, sl]
00035c1a: b868       ldr      r0, [r7, #8]
00035c1c: 01ebc001   add.w    r1, r1, r0, lsl #3
00035c20: 0098       ldr      r0, [sp]
00035c22: 0160       str      r1, [r0]
00035c24: f868       ldr      r0, [r7, #0xc]
00035c26: c0f3ce01   ubfx     r1, r0, #3, #0xf
00035c2a: 0098       ldr      r0, [sp]
00035c2c: 8180       strh     r1, [r0, #4]
00035c2e: 0099       ldr      r1, [sp]
00035c30: 1c98       ldr      r0, [sp, #0x70]
00035c32: 8871       strb     r0, [r1, #6]
00035c34: 0098       ldr      r0, [sp]
00035c36: e17a       ldrb     r1, [r4, #0xb]
00035c38: c171       strb     r1, [r0, #7]
00035c3a: 0120       movs     r0, #1
00035c3c: 0099       ldr      r1, [sp]
00035c3e: c872       strb     r0, [r1, #0xb]
00035c40: 0098       ldr      r0, [sp]
00035c42: 617d       ldrb     r1, [r4, #0x15]
00035c44: 0173       strb     r1, [r0, #0xc]
00035c46: 0098       ldr      r0, [sp]
00035c48: 217d       ldrb     r1, [r4, #0x14]
00035c4a: 4173       strb     r1, [r0, #0xd]
00035c4c: 387c       ldrb     r0, [r7, #0x10]
00035c4e: 00f03f01   and      r1, r0, #0x3f
00035c52: 0098       ldr      r0, [sp]
00035c54: 8173       strb     r1, [r0, #0xe]
00035c56: 0098       ldr      r0, [sp]
00035c58: a17d       ldrb     r1, [r4, #0x16]
00035c5a: c173       strb     r1, [r0, #0xf]
00035c5c: 07e0       b        #0x35c6e
00035c5e: 0099       ldr      r1, [sp]
00035c60: 0020       movs     r0, #0
00035c62: c872       strb     r0, [r1, #0xb]
00035c64: 06eb0a00   add.w    r0, r6, sl
00035c68: 0179       ldrb     r1, [r0, #4]
00035c6a: 491c       adds     r1, r1, #1
00035c6c: 0171       strb     r1, [r0, #4]
00035c6e: 06eb0a01   add.w    r1, r6, sl
00035c72: 16f80a00   ldrb.w   r0, [r6, sl]
00035c76: 0091       str      r1, [sp]
00035c78: 0979       ldrb     r1, [r1, #4]
00035c7a: 4318       adds     r3, r0, r1
00035c7c: 5b45       cmp      r3, fp
00035c7e: 7ff43caf   bne.w    #0x35afa
00035c82: 627c       ldrb     r2, [r4, #0x11]
00035c84: 8df82e20   strb.w   r2, [sp, #0x2e]
00035c88: 6278       ldrb     r2, [r4, #1]
00035c8a: 8df82f20   strb.w   r2, [sp, #0x2f]
00035c8e: 4ff42052   mov.w    r2, #0x2800
00035c92: 7b68       ldr      r3, [r7, #4]
00035c94: 8df82c00   strb.w   r0, [sp, #0x2c]
00035c98: b3fbf2fc   udiv     ip, r3, r2
00035c9c: 8df82d10   strb.w   r1, [sp, #0x2d]
00035ca0: 02fb1c32   mls      r2, r2, ip, r3
00035ca4: adf83020   strh.w   r2, [sp, #0x30]
00035ca8: 8df83290   strb.w   sb, [sp, #0x32]
00035cac: 6079       ldrb     r0, [r4, #5]
00035cae: 8df83300   strb.w   r0, [sp, #0x33]
00035cb2: 94f82000   ldrb.w   r0, [r4, #0x20]
00035cb6: 8df83400   strb.w   r0, [sp, #0x34]
00035cba: 608a       ldrh     r0, [r4, #0x12]
00035cbc: adf83600   strh.w   r0, [sp, #0x36]
00035cc0: 0020       movs     r0, #0
00035cc2: 1de0       b        #0x35d00
00035cc4: 3218       adds     r2, r6, r0
00035cc6: 0df1240c   add.w    ip, sp, #0x24
00035cca: 0ceb000e   add.w    lr, ip, r0
00035cce: 92f82c30   ldrb.w   r3, [r2, #0x2c]
00035cd2: 0ceb800c   add.w    ip, ip, r0, lsl #2
00035cd6: 8ef81430   strb.w   r3, [lr, #0x14]
00035cda: 06eb8003   add.w    r3, r6, r0, lsl #2
00035cde: d3f80c80   ldr.w    r8, [r3, #0xc]
00035ce2: ccf81880   str.w    r8, [ip, #0x18]
00035ce6: db69       ldr      r3, [r3, #0x1c]
00035ce8: ccf82830   str.w    r3, [ip, #0x28]
00035cec: 127a       ldrb     r2, [r2, #8]
00035cee: 8ef83820   strb.w   r2, [lr, #0x38]
00035cf2: 06eb0012   add.w    r2, r6, r0, lsl #4
00035cf6: 3032       adds     r2, #0x30
00035cf8: ccf83c20   str.w    r2, [ip, #0x3c]
00035cfc: 401c       adds     r0, r0, #1
00035cfe: c0b2       uxtb     r0, r0
00035d00: 5845       cmp      r0, fp
00035d02: dfd3       blo      #0x35cc4
00035d04: 9df83200   ldrb.w   r0, [sp, #0x32]
00035d08: 0128       cmp      r0, #1
00035d0a: 06d1       bne      #0x35d1a
00035d0c: 9df83300   ldrb.w   r0, [sp, #0x33]
00035d10: 0128       cmp      r0, #1
00035d12: 02d1       bne      #0x35d1a
00035d14: 09a8       add      r0, sp, #0x24
00035d16: cff73af9   bl       #0x4f8e
00035d1a: 1e98       ldr      r0, [sp, #0x78]
00035d1c: f5f7aaf8   bl       #0x2ae74
00035d20: 0078       ldrb     r0, [r0]
00035d22: c8b9       cbnz     r0, #0x35d58
00035d24: 9df83200   ldrb.w   r0, [sp, #0x32]
00035d28: 0428       cmp      r0, #4
00035d2a: 03d1       bne      #0x35d34
00035d2c: 9df83300   ldrb.w   r0, [sp, #0x33]
00035d30: 0128       cmp      r0, #1
00035d32: 14d0       beq      #0x35d5e
00035d34: 09a8       add      r0, sp, #0x24
00035d36: 0de0       b        #0x35d54
00035d38: 803d       subs     r5, #0x80
00035d3a: 0220       movs     r0, #2
00035d3c: c070       strb     r0, [r0, #3]
00035d3e: 0400       movs     r4, r0
00035d40: 3027       movs     r7, #0x30
00035d42: 0020       movs     r0, #0
00035d44: 3436       adds     r6, #0x34
00035d46: 0020       movs     r0, #0
00035d48: 20e3       b        #0x3638c
00035d4a: 0720       movs     r0, #7
00035d4c: 20db       blt      #0x35d90
00035d4e: 0720       movs     r0, #7
00035d50: 0000       movs     r0, r0
00035d52: 1073       strb     r0, [r2, #0xc]
00035d54: 01f0b4fa   bl       #0x372c0
00035d58: 6879       ldrb     r0, [r5, #5]
00035d5a: 08b3       cbz      r0, #0x35da0
00035d5c: 4ce0       b        #0x35df8
00035d5e: 6e48       ldr      r0, [pc, #0x1b8]
00035d60: 6178       ldrb     r1, [r4, #1]
00035d62: 0173       strb     r1, [r0, #0xc]
00035d64: 4ff42051   mov.w    r1, #0x2800
00035d68: 7a68       ldr      r2, [r7, #4]
00035d6a: b2fbf1f3   udiv     r3, r2, r1
00035d6e: 01fb1321   mls      r1, r1, r3, r2
00035d72: 0181       strh     r1, [r0, #8]
00035d74: 1022       movs     r2, #0x10
00035d76: 6179       ldrb     r1, [r4, #5]
00035d78: 8173       strb     r1, [r0, #0xe]
00035d7a: 94f82010   ldrb.w   r1, [r4, #0x20]
00035d7e: c173       strb     r1, [r0, #0xf]
00035d80: 96f82c10   ldrb.w   r1, [r6, #0x2c]
00035d84: 4173       strb     r1, [r0, #0xd]
00035d86: f168       ldr      r1, [r6, #0xc]
00035d88: 0160       str      r1, [r0]
00035d8a: f169       ldr      r1, [r6, #0x1c]
00035d8c: 4160       str      r1, [r0, #4]
00035d8e: 1330       adds     r0, #0x13
00035d90: 06f13001   add.w    r1, r6, #0x30
00035d94: ccf7d4ff   bl       #0x2d40
00035d98: 5f49       ldr      r1, [pc, #0x17c]
00035d9a: 0120       movs     r0, #1
00035d9c: 0874       strb     r0, [r1, #0x10]
00035d9e: dbe7       b        #0x35d58
00035da0: b9f1020f   cmp.w    sb, #2
00035da4: 28d1       bne      #0x35df8
00035da6: b821       movs     r1, #0xb8
00035da8: 4cf22002   movw     r2, #0xc020
00035dac: 0120       movs     r0, #1
00035dae: cbf71ffc   bl       #0x15f0
00035db2: 2490       str      r0, [sp, #0x90]
00035db4: 0025       movs     r5, #0
00035db6: 80f808b0   strb.w   fp, [r0, #8]
00035dba: a17b       ldrb     r1, [r4, #0xe]
00035dbc: c172       strb     r1, [r0, #0xb]
00035dbe: 80f809a0   strb.w   sl, [r0, #9]
00035dc2: 80f80a90   strb.w   sb, [r0, #0xa]
00035dc6: 7968       ldr      r1, [r7, #4]
00035dc8: c160       str      r1, [r0, #0xc]
00035dca: 1e99       ldr      r1, [sp, #0x78]
00035dcc: 0174       strb     r1, [r0, #0x10]
00035dce: 0de0       b        #0x35dec
00035dd0: 05ebc500   add.w    r0, r5, r5, lsl #3
00035dd4: 249a       ldr      r2, [sp, #0x90]
00035dd6: 00eb4510   add.w    r0, r0, r5, lsl #5
00035dda: 3118       adds     r1, r6, r0
00035ddc: 1044       add      r0, r2
00035dde: 2922       movs     r2, #0x29
00035de0: 1130       adds     r0, #0x11
00035de2: 7031       adds     r1, #0x70
00035de4: ccf7acff   bl       #0x2d40
00035de8: 6d1c       adds     r5, r5, #1
00035dea: edb2       uxtb     r5, r5
00035dec: 5d45       cmp      r5, fp
00035dee: efd3       blo      #0x35dd0
00035df0: 0a21       movs     r1, #0xa
00035df2: 24a8       add      r0, sp, #0x90
00035df4: cbf78afd   bl       #0x190c
00035df8: b721       movs     r1, #0xb7
00035dfa: 4cf20902   movw     r2, #0xc009
00035dfe: 0120       movs     r0, #1
00035e00: cbf7f6fb   bl       #0x15f0
00035e04: 1f90       str      r0, [sp, #0x7c]
00035e06: 0025       movs     r5, #0
00035e08: 80f808b0   strb.w   fp, [r0, #8]
00035e0c: a17b       ldrb     r1, [r4, #0xe]
00035e0e: 0173       strb     r1, [r0, #0xc]
00035e10: 80f809a0   strb.w   sl, [r0, #9]
00035e14: 617a       ldrb     r1, [r4, #9]
00035e16: 8172       strb     r1, [r0, #0xa]
00035e18: 80f80b90   strb.w   sb, [r0, #0xb]
00035e1c: 7968       ldr      r1, [r7, #4]
00035e1e: c0f80f10   str.w    r1, [r0, #0xf]
00035e22: 617c       ldrb     r1, [r4, #0x11]
00035e24: 4173       strb     r1, [r0, #0xd]
00035e26: 0199       ldr      r1, [sp, #4]
00035e28: 8173       strb     r1, [r0, #0xe]
00035e2a: 13e0       b        #0x35e54
00035e2c: 05ebc500   add.w    r0, r5, r5, lsl #3
00035e30: 00eb4517   add.w    r7, r0, r5, lsl #5
00035e34: 1f98       ldr      r0, [sp, #0x7c]
00035e36: f119       adds     r1, r6, r7
00035e38: 3844       add      r0, r7
00035e3a: 2922       movs     r2, #0x29
00035e3c: 1330       adds     r0, #0x13
00035e3e: 7031       adds     r1, #0x70
00035e40: ccf77eff   bl       #0x2d40
00035e44: 1f99       ldr      r1, [sp, #0x7c]
00035e46: 6d1c       adds     r5, r5, #1
00035e48: 94f82000   ldrb.w   r0, [r4, #0x20]
00035e4c: edb2       uxtb     r5, r5
00035e4e: 3944       add      r1, r7
00035e50: 81f83800   strb.w   r0, [r1, #0x38]
00035e54: 5d45       cmp      r5, fp
00035e56: e9d3       blo      #0x35e2c
00035e58: b9f1020f   cmp.w    sb, #2
00035e5c: 05d0       beq      #0x35e6a
00035e5e: b9f10f0f   cmp.w    sb, #0xf
00035e62: 02d0       beq      #0x35e6a
00035e64: b9f1100f   cmp.w    sb, #0x10
00035e68: 02d1       bne      #0x35e70
00035e6a: 1f98       ldr      r0, [sp, #0x7c]
00035e6c: 01f0b0f9   bl       #0x371d0
00035e70: 0a21       movs     r1, #0xa
00035e72: 1fa8       add      r0, sp, #0x7c
00035e74: cbf74afd   bl       #0x190c
00035e78: 0022       movs     r2, #0
00035e7a: 2849       ldr      r1, [pc, #0xa0]
00035e7c: 06f80a20   strb.w   r2, [r6, sl]
00035e80: 0098       ldr      r0, [sp]
00035e82: 0271       strb     r2, [r0, #4]
00035e84: 087d       ldrb     r0, [r1, #0x14]
00035e86: 0128       cmp      r0, #1
00035e88: 7ff437ae   bne.w    #0x35afa
00035e8c: 887d       ldrb     r0, [r1, #0x16]
00035e8e: 0128       cmp      r0, #1
00035e90: 03d1       bne      #0x35e9a
00035e92: 0b79       ldrb     r3, [r1, #4]
00035e94: 4b45       cmp      r3, sb
00035e96: 00d1       bne      #0x35e9a
00035e98: 00e0       b        #0x35e9c
00035e9a: 0020       movs     r0, #0
00035e9c: 1d9b       ldr      r3, [sp, #0x74]
00035e9e: 0025       movs     r5, #0
00035ea0: 8846       mov      r8, r1
00035ea2: 5870       strb     r0, [r3, #1]
00035ea4: 1d98       ldr      r0, [sp, #0x74]
00035ea6: 0270       strb     r2, [r0]
00035ea8: 1d98       ldr      r0, [sp, #0x74]
00035eaa: 8270       strb     r2, [r0, #2]
00035eac: 0f7e       ldrb     r7, [r1, #0x18]
00035eae: 18e0       b        #0x35ee2
00035eb0: 05ebc500   add.w    r0, r5, r5, lsl #3
00035eb4: 00eb4510   add.w    r0, r0, r5, lsl #5
00035eb8: 3044       add      r0, r6
00035eba: 90f87910   ldrb.w   r1, [r0, #0x79]
00035ebe: 1d98       ldr      r0, [sp, #0x74]
00035ec0: c170       strb     r1, [r0, #3]
00035ec2: 1d98       ldr      r0, [sp, #0x74]
00035ec4: 4571       strb     r5, [r0, #5]
00035ec6: 1d99       ldr      r1, [sp, #0x74]
00035ec8: 81f804a0   strb.w   sl, [r1, #4]
00035ecc: 6078       ldrb     r0, [r4, #1]
00035ece: 1d99       ldr      r1, [sp, #0x74]
00035ed0: cef7bbfc   bl       #0x484a
00035ed4: 98f81800   ldrb.w   r0, [r8, #0x18]
00035ed8: 08b1       cbz      r0, #0x35ede
00035eda: 002f       cmp      r7, #0
00035edc: d4d1       bne      #0x35e88
00035ede: 6d1c       adds     r5, r5, #1
00035ee0: edb2       uxtb     r5, r5
00035ee2: 5d45       cmp      r5, fp
00035ee4: e4d3       blo      #0x35eb0
00035ee6: 08e6       b        #0x35afa
00035ee8: 4ff0ff31   mov.w    r1, #-1
00035eec: c6e5       b        #0x35a7c
00035eee: 0020       movs     r0, #0
00035ef0: 8df88100   strb.w   r0, [sp, #0x81]
00035ef4: 0020       movs     r0, #0
00035ef6: 1c99       ldr      r1, [sp, #0x70]
00035ef8: 8df88000   strb.w   r0, [sp, #0x80]
00035efc: 8df88200   strb.w   r0, [sp, #0x82]
00035f00: 8df88310   strb.w   r1, [sp, #0x83]
00035f04: 8df88500   strb.w   r0, [sp, #0x85]
00035f08: 8df88400   strb.w   r0, [sp, #0x84]
00035f0c: 6078       ldrb     r0, [r4, #1]
00035f0e: 1d99       ldr      r1, [sp, #0x74]
00035f10: cef79bfc   bl       #0x484a
00035f14: f1e5       b        #0x35afa
00035f16: 0000       movs     r0, r0
00035f18: 44b0       add      sp, #0x110
00035f1a: 0720       movs     r0, #7
00035f1c: 3436       adds     r6, #0x34
00035f1e: 0020       movs     r0, #0
