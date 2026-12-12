00016cf0: 2de9f04f   push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00016cf4: 91b0       sub      sp, #0x44
00016cf6: af4d       ldr      r5, [pc, #0x2bc]
00016cf8: 0020       movs     r0, #0
00016cfa: 4ff00108   mov.w    r8, #1
00016cfe: 0646       mov      r6, r0
00016d00: 0e90       str      r0, [sp, #0x38]
00016d02: 0c90       str      r0, [sp, #0x30]
00016d04: 2a68       ldr      r2, [r5]
00016d06: d2f88c11   ldr.w    r1, [r2, #0x18c]
00016d0a: 4ff40037   mov.w    r7, #0x20000
00016d0e: aa4c       ldr      r4, [pc, #0x2a8]
00016d10: aa4b       ldr      r3, [pc, #0x2a8]
00016d12: 0b91       str      r1, [sp, #0x2c]
00016d14: 00f10801   add.w    r1, r0, #8
00016d18: ddf82cc0   ldr.w    ip, [sp, #0x2c]
00016d1c: 2cfa01fc   lsr.w    ip, ip, r1
00016d20: 5feacc7c   lsls.w   ip, ip, #0x1f
00016d24: 17d0       beq      #0x16d56
00016d26: 4ff0010c   mov.w    ip, #1
00016d2a: 0cfa01fc   lsl.w    ip, ip, r1
00016d2e: 2168       ldr      r1, [r4]
00016d30: 4cea0606   orr.w    r6, ip, r6
00016d34: 491c       adds     r1, r1, #1
00016d36: 2160       str      r1, [r4]
00016d38: 0c99       ldr      r1, [sp, #0x30]
00016d3a: 491c       adds     r1, r1, #1
00016d3c: c9b2       uxtb     r1, r1
00016d3e: 0c91       str      r1, [sp, #0x30]
00016d40: 53f82010   ldr.w    r1, [r3, r0, lsl #2]
00016d44: 491c       adds     r1, r1, #1
00016d46: b942       cmp      r1, r7
00016d48: 43f82010   str.w    r1, [r3, r0, lsl #2]
00016d4c: 03d3       blo      #0x16d56
00016d4e: 01f00101   and      r1, r1, #1
00016d52: 43f82010   str.w    r1, [r3, r0, lsl #2]
00016d56: 401c       adds     r0, r0, #1
00016d58: 0828       cmp      r0, #8
00016d5a: dbd3       blo      #0x16d14
00016d5c: c2f88461   str.w    r6, [r2, #0x184]
00016d60: 0020       movs     r0, #0
00016d62: 04e1       b        #0x16f6e
00016d64: 9648       ldr      r0, [pc, #0x258]
00016d66: 9749       ldr      r1, [pc, #0x25c]
00016d68: 0078       ldrb     r0, [r0]
00016d6a: 00f01f00   and      r0, r0, #0x1f
00016d6e: 01eb4015   add.w    r5, r1, r0, lsl #5
00016d72: 2878       ldrb     r0, [r5]
00016d74: 1ef03cfc   bl       #0x355f0
00016d78: 0779       ldrb     r7, [r0, #4]
00016d7a: 0446       mov      r4, r0
00016d7c: 807b       ldrb     r0, [r0, #0xe]
00016d7e: 012f       cmp      r7, #1
00016d80: 00f00100   and      r0, r0, #1
00016d84: 0990       str      r0, [sp, #0x24]
00016d86: 01d0       beq      #0x16d8c
00016d88: 022f       cmp      r7, #2
00016d8a: 2fd1       bne      #0x16dec
00016d8c: e868       ldr      r0, [r5, #0xc]
00016d8e: c0f30261   ubfx     r1, r0, #0x18, #3
00016d92: 0429       cmp      r1, #4
00016d94: 06d3       blo      #0x16da4
00016d96: 627f       ldrb     r2, [r4, #0x1d]
00016d98: 4ff0010a   mov.w    sl, #1
00016d9c: 012a       cmp      r2, #1
00016d9e: 03d1       bne      #0x16da8
00016da0: 0729       cmp      r1, #7
00016da2: 01d1       bne      #0x16da8
00016da4: 4ff0000a   mov.w    sl, #0
00016da8: 2969       ldr      r1, [r5, #0x10]
00016daa: c0f38540   ubfx     r0, r0, #0x12, #6
00016dae: c1f3007b   ubfx     fp, r1, #0x1c, #1
00016db2: 6969       ldr      r1, [r5, #0x14]
00016db4: 0891       str      r1, [sp, #0x20]
00016db6: 6178       ldrb     r1, [r4, #1]
00016db8: 0a91       str      r1, [sp, #0x28]
00016dba: 217c       ldrb     r1, [r4, #0x10]
00016dbc: 71b9       cbnz     r1, #0x16ddc
00016dbe: 1ff0aff8   bl       #0x35f20
00016dc2: 0021       movs     r1, #0
00016dc4: c171       strb     r1, [r0, #7]
00016dc6: 80f805b0   strb.w   fp, [r0, #5]
00016dca: 0899       ldr      r1, [sp, #0x20]
00016dcc: 4161       str      r1, [r0, #0x14]
00016dce: 5fea0b01   movs.w   r1, fp
00016dd2: 03d0       beq      #0x16ddc
00016dd4: 0899       ldr      r1, [sp, #0x20]
00016dd6: 09b9       cbnz     r1, #0x16ddc
00016dd8: 0121       movs     r1, #1
00016dda: 0170       strb     r1, [r0]
00016ddc: e868       ldr      r0, [r5, #0xc]
00016dde: 012f       cmp      r7, #1
00016de0: 05d0       beq      #0x16dee
00016de2: 6179       ldrb     r1, [r4, #5]
00016de4: c0f31100   ubfx     r0, r0, #0, #0x12
00016de8: 0129       cmp      r1, #1
00016dea: 64d0       beq      #0x16eb6
00016dec: abe0       b        #0x16f46
00016dee: c0f30171   ubfx     r1, r0, #0x1c, #2
00016df2: 0d91       str      r1, [sp, #0x34]
00016df4: c0f30269   ubfx     sb, r0, #0x18, #3
00016df8: c0f31100   ubfx     r0, r0, #0, #0x12
00016dfc: 0490       str      r0, [sp, #0x10]
00016dfe: 7248       ldr      r0, [pc, #0x1c8]
00016e00: 10f80900   ldrb.w   r0, [r0, sb]
00016e04: 0090       str      r0, [sp]
00016e06: a07f       ldrb     r0, [r4, #0x1e]
00016e08: 0128       cmp      r0, #1
00016e0a: 2fd1       bne      #0x16e6c
00016e0c: 0498       ldr      r0, [sp, #0x10]
00016e0e: 30b9       cbnz     r0, #0x16e1e
00016e10: 4ff40c72   mov.w    r2, #0x230
00016e14: 0021       movs     r1, #0
00016e16: 1346       mov      r3, r2
00016e18: 0120       movs     r0, #1
00016e1a: 2df019fe   bl       #0x44a50
00016e1e: 607f       ldrb     r0, [r4, #0x1d]
00016e20: 0128       cmp      r0, #1
00016e22: 09d1       bne      #0x16e38
00016e24: 0098       ldr      r0, [sp]
00016e26: eef7bbfd   bl       #0x59a0
00016e2a: 0128       cmp      r0, #1
00016e2c: 04d1       bne      #0x16e38
00016e2e: bbf1000f   cmp.w    fp, #0
00016e32: 06d0       beq      #0x16e42
00016e34: 0020       movs     r0, #0
00016e36: 8046       mov      r8, r0
00016e38: 0098       ldr      r0, [sp]
00016e3a: eef7b1fd   bl       #0x59a0
00016e3e: 10b1       cbz      r0, #0x16e46
00016e40: 14e0       b        #0x16e6c
00016e42: 0120       movs     r0, #1
00016e44: f7e7       b        #0x16e36
00016e46: 94f81c90   ldrb.w   sb, [r4, #0x1c]
00016e4a: 5f49       ldr      r1, [pc, #0x17c]
00016e4c: 11f80900   ldrb.w   r0, [r1, sb]
00016e50: eef7a6fd   bl       #0x59a0
00016e54: 0128       cmp      r0, #1
00016e56: 07d0       beq      #0x16e68
00016e58: 0021       movs     r1, #0
00016e5a: 0120       movs     r0, #1
00016e5c: 4ff41073   mov.w    r3, #0x240
00016e60: 4ff40c72   mov.w    r2, #0x230
00016e64: 2df0f4fd   bl       #0x44a50
00016e68: 4ff00108   mov.w    r8, #1
00016e6c: 6079       ldrb     r0, [r4, #5]
00016e6e: 0128       cmp      r0, #1
00016e70: 01d0       beq      #0x16e76
00016e72: 78b1       cbz      r0, #0x16e94
00016e74: 2ce0       b        #0x16ed0
00016e76: b8f1000f   cmp.w    r8, #0
00016e7a: 64d0       beq      #0x16f46
00016e7c: 0498       ldr      r0, [sp, #0x10]
00016e7e: 0999       ldr      r1, [sp, #0x24]
00016e80: 0091       str      r1, [sp]
00016e82: 5946       mov      r1, fp
00016e84: cde90140   strd     r4, r0, [sp, #4]
00016e88: 0d9b       ldr      r3, [sp, #0x34]
00016e8a: 089a       ldr      r2, [sp, #0x20]
00016e8c: 0a98       ldr      r0, [sp, #0x28]
00016e8e: 25f021fb   bl       #0x3c4d4
00016e92: 1de0       b        #0x16ed0
00016e94: 207a       ldrb     r0, [r4, #8]
00016e96: 78bb       cbnz     r0, #0x16ef8
00016e98: 207b       ldrb     r0, [r4, #0xc]
00016e9a: 5946       mov      r1, fp
00016e9c: e27b       ldrb     r2, [r4, #0xf]
00016e9e: cdf80490   str.w    sb, [sp, #4]
00016ea2: cde90220   strd     r2, r0, [sp, #8]
00016ea6: 607b       ldrb     r0, [r4, #0xd]
00016ea8: 0090       str      r0, [sp]
00016eaa: 0d9b       ldr      r3, [sp, #0x34]
00016eac: 089a       ldr      r2, [sp, #0x20]
00016eae: 0a98       ldr      r0, [sp, #0x28]
00016eb0: edf73efd   bl       #0x4930
00016eb4: 0ce0       b        #0x16ed0
00016eb6: 2179       ldrb     r1, [r4, #4]
00016eb8: 0229       cmp      r1, #2
00016eba: 0cd1       bne      #0x16ed6
00016ebc: e178       ldrb     r1, [r4, #3]
00016ebe: 0129       cmp      r1, #1
00016ec0: 09d1       bne      #0x16ed6
00016ec2: 0090       str      r0, [sp]
00016ec4: 2346       mov      r3, r4
00016ec6: 089a       ldr      r2, [sp, #0x20]
00016ec8: 5946       mov      r1, fp
00016eca: 0a98       ldr      r0, [sp, #0x28]
00016ecc: 25f078fb   bl       #0x3c5c0
00016ed0: 6079       ldrb     r0, [r4, #5]
00016ed2: 0128       cmp      r0, #1
00016ed4: 37d1       bne      #0x16f46
00016ed6: b8f1000f   cmp.w    r8, #0
00016eda: 34d0       beq      #0x16f46
00016edc: e868       ldr      r0, [r5, #0xc]
00016ede: 5246       mov      r2, sl
00016ee0: c0f30173   ubfx     r3, r0, #0x1c, #2
00016ee4: dde90910   ldrd     r1, r0, [sp, #0x24]
00016ee8: 26f08bff   bl       #0x3de02
00016eec: 0128       cmp      r0, #1
00016eee: 2ad1       bne      #0x16f46
00016ef0: 022f       cmp      r7, #2
00016ef2: 02d0       beq      #0x16efa
00016ef4: 012f       cmp      r7, #1
00016ef6: 0fd0       beq      #0x16f18
00016ef8: 25e0       b        #0x16f46
00016efa: 05a9       add      r1, sp, #0x14
00016efc: 5246       mov      r2, sl
00016efe: 0920       movs     r0, #9
00016f00: cde90001   strd     r0, r1, [sp]
00016f04: e868       ldr      r0, [r5, #0xc]
00016f06: c0f30173   ubfx     r3, r0, #0x1c, #2
00016f0a: dde90910   ldrd     r1, r0, [sp, #0x24]
00016f0e: 26f077ff   bl       #0x3de00
00016f12: 0922       movs     r2, #9
00016f14: 05ab       add      r3, sp, #0x14
00016f16: 12e0       b        #0x16f3e
00016f18: a07f       ldrb     r0, [r4, #0x1e]
00016f1a: 0128       cmp      r0, #1
00016f1c: 01d1       bne      #0x16f22
00016f1e: 4ff0000a   mov.w    sl, #0
00016f22: 05a9       add      r1, sp, #0x14
00016f24: 5246       mov      r2, sl
00016f26: 0a20       movs     r0, #0xa
00016f28: cde90001   strd     r0, r1, [sp]
00016f2c: e868       ldr      r0, [r5, #0xc]
00016f2e: c0f30173   ubfx     r3, r0, #0x1c, #2
00016f32: dde90910   ldrd     r1, r0, [sp, #0x24]
00016f36: 26f063ff   bl       #0x3de00
00016f3a: 0a22       movs     r2, #0xa
00016f3c: 05ab       add      r3, sp, #0x14
00016f3e: 0999       ldr      r1, [sp, #0x24]
00016f40: 5046       mov      r0, sl
00016f42: edf7fafc   bl       #0x493a
00016f46: 0c21       movs     r1, #0xc
00016f48: 4cf20e02   movw     r2, #0xc00e
00016f4c: 0120       movs     r0, #1
00016f4e: eaf74ffb   bl       #0x15f0
00016f52: 1b4c       ldr      r4, [pc, #0x6c]
00016f54: 0e90       str      r0, [sp, #0x38]
00016f56: 2168       ldr      r1, [r4]
00016f58: 8160       str      r1, [r0, #8]
00016f5a: 0921       movs     r1, #9
00016f5c: 0ea8       add      r0, sp, #0x38
00016f5e: eaf7d5fc   bl       #0x190c
00016f62: 2068       ldr      r0, [r4]
00016f64: 401c       adds     r0, r0, #1
00016f66: 2060       str      r0, [r4]
00016f68: 0f98       ldr      r0, [sp, #0x3c]
00016f6a: 401c       adds     r0, r0, #1
00016f6c: c0b2       uxtb     r0, r0
00016f6e: 0c99       ldr      r1, [sp, #0x30]
00016f70: 0f90       str      r0, [sp, #0x3c]
00016f72: 8842       cmp      r0, r1
00016f74: fff4f6ae   blo.w    #0x16d64
00016f78: 0b98       ldr      r0, [sp, #0x2c]
00016f7a: 10f0ff0f   tst.w    r0, #0xff
00016f7e: 15d0       beq      #0x16fac
00016f80: 124a       ldr      r2, [pc, #0x48]
00016f82: 0020       movs     r0, #0
00016f84: 0123       movs     r3, #1
00016f86: 0b99       ldr      r1, [sp, #0x2c]
00016f88: c140       lsrs     r1, r0
00016f8a: c907       lsls     r1, r1, #0x1f
00016f8c: 07d0       beq      #0x16f9e
00016f8e: 03fa00f1   lsl.w    r1, r3, r0
00016f92: 0e43       orrs     r6, r1
00016f94: 52f82010   ldr.w    r1, [r2, r0, lsl #2]
00016f98: 491c       adds     r1, r1, #1
00016f9a: 42f82010   str.w    r1, [r2, r0, lsl #2]
00016f9e: 401c       adds     r0, r0, #1
00016fa0: 0828       cmp      r0, #8
00016fa2: f0d3       blo      #0x16f86
00016fa4: 0348       ldr      r0, [pc, #0xc]
00016fa6: 0068       ldr      r0, [r0]
00016fa8: c0f88461   str.w    r6, [r0, #0x184]
00016fac: 11b0       add      sp, #0x44
00016fae: bde8f08f   pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00016fb2: 0000       movs     r0, r0
00016fb4: 2827       movs     r7, #0x28
00016fb6: 0020       movs     r0, #0
00016fb8: 4047       bx       r8
00016fba: 0020       movs     r0, #0
00016fbc: a037       adds     r7, #0xa0
00016fbe: 0220       movs     r0, #2
00016fc0: 2c27       movs     r7, #0x2c
00016fc2: 0020       movs     r0, #0
00016fc4: 803d       subs     r5, #0x80
00016fc6: 0220       movs     r0, #2
00016fc8: c070       strb     r0, [r0, #3]
00016fca: 0400       movs     r4, r0
00016fcc: 8041       sbcs     r0, r0
00016fce: 0220       movs     r0, #2
00016fd0: c200       lsls     r2, r0, #3
00016fd2: 02f1a442   add.w    r2, r2, #0x52000000
00016fd6: 906a       ldr      r0, [r2, #0x28]
00016fd8: d26a       ldr      r2, [r2, #0x2c]
00016fda: c0f31303   ubfx     r3, r0, #0, #0x14
00016fde: 000d       lsrs     r0, r0, #0x14
00016fe0: c1e90103   strd     r0, r3, [r1, #4]
00016fe4: 0a80       strh     r2, [r1]
00016fe6: 7047       bx       lr
00016fe8: 2de9f05f   push.w   {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00016fec: d34e       ldr      r6, [pc, #0x34c]
00016fee: 1d46       mov      r5, r3
00016ff0: d14b       ldr      r3, [pc, #0x344]
00016ff2: 4ff4b43c   mov.w    ip, #0x16800
00016ff6: dde90aa4   ldrd     sl, r4, [sp, #0x28]
00016ffa: 4ff00009   mov.w    sb, #0
00016ffe: 042c       cmp      r4, #4
00017000: 04d0       beq      #0x1700c
00017002: 0e2c       cmp      r4, #0xe
00017004: 07d0       beq      #0x17016
00017006: 0f2c       cmp      r4, #0xf
00017008: 05d0       beq      #0x17016
0001700a: 07e0       b        #0x1701c
0001700c: 0129       cmp      r1, #1
0001700e: 05d1       bne      #0x1701c
00017010: 0128       cmp      r0, #1
00017012: 03d0       beq      #0x1701c
00017014: 01e0       b        #0x1701a
00017016: 012a       cmp      r2, #1
00017018: 00d1       bne      #0x1701c
0001701a: 3346       mov      r3, r6
0001701c: 062d       cmp      r5, #6
0001701e: 4ff4787b   mov.w    fp, #0x3e0
00017022: 0bd3       blo      #0x1703c
00017024: c6a0       adr      r0, #0x318
00017026: eef7b3fe   bl       #0x5d90
0001702a: 5a46       mov      r2, fp
0001702c: 40f2ab13   movw     r3, #0x1ab
00017030: bde8f05f   pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00017034: 0021       movs     r1, #0
00017036: 0120       movs     r0, #1
00017038: 2df00abd   b.w      #0x44a50
0001703c: c94e       ldr      r6, [pc, #0x324]
0001703e: 012c       cmp      r4, #1
00017040: 4ff43441   mov.w    r1, #0xb400
00017044: 4ff47058   mov.w    r8, #0x3c00
00017048: 06f11007   add.w    r7, r6, #0x10
0001704c: 7ed0       beq      #0x1714c
0001704e: 062c       cmp      r4, #6
00017050: 7dd0       beq      #0x1714e
00017052: 042c       cmp      r4, #4
00017054: 4ff4f041   mov.w    r1, #0x7800
00017058: 7ad0       beq      #0x17150
0001705a: 0e2c       cmp      r4, #0xe
0001705c: fcd0       beq      #0x17058
0001705e: 0020       movs     r0, #0
00017060: 21fa09f1   lsr.w    r1, r1, sb
00017064: c0eb0012   rsb      r2, r0, r0, lsl #4
00017068: 03eb4232   add.w    r2, r3, r2, lsl #13
0001706c: 9208       lsrs     r2, r2, #2
0001706e: 46f82020   str.w    r2, [r6, r0, lsl #2]
00017072: 47f82010   str.w    r1, [r7, r0, lsl #2]
00017076: 401c       adds     r0, r0, #1
00017078: 0428       cmp      r0, #4
0001707a: f3db       blt      #0x17064
0001707c: ba48       ldr      r0, [pc, #0x2e8]
0001707e: 0068       ldr      r0, [r0]
