00043dd8: 92b0       sub      sp, #0x48
00043dda: 0020       movs     r0, #0
00043ddc: 0990       str      r0, [sp, #0x24]
00043dde: 0a90       str      r0, [sp, #0x28]
00043de0: 0b90       str      r0, [sp, #0x2c]
00043de2: 0c90       str      r0, [sp, #0x30]
00043de4: 0d90       str      r0, [sp, #0x34]
00043de6: 09a8       add      r0, sp, #0x24
00043de8: bdf702fb   bl       #0x13f0
00043dec: 0a90       str      r0, [sp, #0x28]
00043dee: 0646       mov      r6, r0
00043df0: 0168       ldr      r1, [r0]
00043df2: b1f5404f   cmp.w    r1, #0xc000
00043df6: 7dd3       blo      #0x43ef4
00043df8: a1f54041   sub.w    r1, r1, #0xc000
00043dfc: 0239       subs     r1, #2
00043dfe: 1629       cmp      r1, #0x16
00043e00: 78d2       bhs      #0x43ef4
00043e02: dfe801f0   tbb      [pc, r1]
00043e06: 0b16       asrs     r3, r1, #0x18
00043e08: 7777       strb     r7, [r6, #0x1d]
00043e0a: 7723       movs     r3, #0x77
00043e0c: 2377       strb     r3, [r4, #0x1c]
00043e0e: fd77       strb     r5, [r7, #0x1f]
00043e10: 7777       strb     r7, [r6, #0x1d]
