0001f7ec: push.w   {r4, r5, r6, r7, r8, lr}
0001f7f0: ldr      r4, [r1, #4]
0001f7f2: mov      r7, r2
0001f7f4: mov      r6, r1
0001f7f6: b        #0x1f810
0001f7f8: mov      r5, r4
0001f7fa: ldr      r4, [r4, #0x10]
0001f7fc: ldrb.w   r0, [r5, #0x38]
0001f800: lsls     r0, r0, #0x1f
0001f802: beq      #0x1f80a
0001f804: ldr      r0, [r5, #0xc]
0001f806: bl       #0x110a
0001f80a: mov      r0, r5
0001f80c: bl       #0x110a
0001f810: cmp      r4, #0
0001f812: bne      #0x1f7f8
0001f814: ldr      r0, [r6, #0x28]
0001f816: cbz      r0, #0x1f81c
0001f818: bl       #0x110a
0001f81c: mov      r0, r6
0001f81e: bl       #0x110a
0001f822: cmp      r7, #0
0001f824: beq      #0x1f83c
0001f826: ldrb     r0, [r6, #0xd]
0001f828: cmp      r0, #5
0001f82a: beq      #0x1f830
0001f82c: cmp      r0, #0xd
0001f82e: bne      #0x1f83c
0001f830: ldr      r1, [pc, #0xc]
0001f832: ldrh.w   r0, [r1, #0x28a]
0001f836: adds     r0, r0, #1
0001f838: strh.w   r0, [r1, #0x28a]
0001f83c: pop.w    {r4, r5, r6, r7, r8, pc}
0001f840: b        #0x1fd4c
0001f842: movs     r0, #1
0001f844: push.w   {r4, r5, r6, r7, r8, lr}
0001f848: ldrd     r6, r7, [r2, #0x28]
0001f84c: mov      r4, r0
0001f84e: ldr      r0, [r2, #0x10]
0001f850: mov      r8, r1
0001f852: ldr      r5, [r7, #0x34]
0001f854: str      r0, [r5, #0xc]
0001f856: mov      r0, r5
0001f858: bl       #0x1e754
0001f85c: str      r5, [r4]
0001f85e: mov.w    r1, #0x100000
0001f862: ldr      r0, [r6]
0001f864: adds     r0, #0x10
0001f866: strd     r0, r5, [r4, #4]
0001f86a: ldr      r0, [pc, #0x28]
0001f86c: str      r0, [r4, #0xc]
0001f86e: movs     r0, #0
0001f870: strd     r0, r1, [r4, #0x10]
0001f874: movs     r1, #1
0001f876: strb     r1, [r4, #0x1e]
0001f878: strb.w   r8, [r4, #0x18]
0001f87c: strb     r0, [r4, #0x19]
0001f87e: strb     r0, [r4, #0x1a]
0001f880: strb     r1, [r4, #0x1b]
0001f882: strh     r0, [r4, #0x26]
0001f884: strb     r0, [r4, #0x1c]
0001f886: strb     r0, [r4, #0x1d]
0001f888: strh     r0, [r4, #0x24]
0001f88a: ldrh     r1, [r7, #0x3c]
0001f88c: strh     r1, [r4, #0x28]
0001f88e: str      r0, [r4, #0x2c]
0001f890: pop.w    {r4, r5, r6, r7, r8, pc}
0001f894: movs     r0, r0
0001f896: strb     r0, [r2, #0xc]
0001f898: push.w   {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0001f89c: sub      sp, #0x28
0001f89e: mov      r4, r0
0001f8a0: ldrb     r0, [r2, #4]
0001f8a2: add.w    sl, r2, #0x30
0001f8a6: str      r0, [sp, #4]
0001f8a8: ldrd     r0, r5, [r2, #0x28]
0001f8ac: str      r0, [sp, #0x1c]
0001f8ae: ldr      r0, [r2, #8]
0001f8b0: str      r0, [sp, #0xc]
0001f8b2: ldrh     r6, [r2, #0x34]
0001f8b4: ldrb     r0, [r2]
0001f8b6: str      r0, [sp, #0x20]
0001f8b8: ldrb.w   r0, [r2, #0x33]
0001f8bc: cmp      r0, #1
0001f8be: beq      #0x1f91c
0001f8c0: movs     r1, #4
0001f8c2: str      r1, [sp, #8]
0001f8c4: ldr      r1, [r5, #0x34]
0001f8c6: str      r1, [sp]
0001f8c8: ldr.w    sb, [r5, #4]
0001f8cc: ldrh.w   r1, [sb, #4]
0001f8d0: uxth.w   fp, r1
0001f8d4: ldrh     r1, [r5, #0xc]
0001f8d6: uxth.w   r8, r1
0001f8da: ldrh     r1, [r5, #0x24]
0001f8dc: uxth     r7, r1
0001f8de: cbz      r0, #0x1f8e6
0001f8e0: ldr      r1, [r2, #0x10]
0001f8e2: str.w    r1, [sb, #0xc]
0001f8e6: ldr      r0, [sp]
0001f8e8: bl       #0x1e754
0001f8ec: ldr      r0, [sp]
0001f8ee: str      r0, [r4]
0001f8f0: ldr      r0, [sp, #0x1c]
0001f8f2: ldr      r1, [r0]
0001f8f4: ldr      r0, [sp, #8]
0001f8f6: add      r0, r1
0001f8f8: subs     r0, r0, r6
0001f8fa: adds     r0, #0x10
0001f8fc: str      r0, [r4, #4]
0001f8fe: ldr      r0, [sp]
0001f900: mov.w    r1, #0x100000
0001f904: str      r0, [r4, #8]
0001f906: ldr      r0, [pc, #0x108]
0001f908: str      r0, [r4, #0xc]
0001f90a: movs     r0, #0
0001f90c: strd     r0, r1, [r4, #0x10]
0001f910: ldr      r2, [sp, #4]
0001f912: movs     r1, #1
0001f914: cbz      r2, #0x1f920
0001f916: cmp      r2, #1
0001f918: beq      #0x1f924
0001f91a: b        #0x1f926
0001f91c: movs     r1, #0
0001f91e: b        #0x1f8c2
0001f920: strb     r0, [r4, #0x1e]
0001f922: b        #0x1f926
0001f924: strb     r1, [r4, #0x1e]
0001f926: ldr      r2, [sp, #0x2c]
0001f928: strb     r2, [r4, #0x18]
0001f92a: strb     r0, [r4, #0x19]
0001f92c: ldrb.w   r2, [sl, #3]
0001f930: cbz      r2, #0x1f9b0
0001f932: cmp      r7, #0
0001f934: beq      #0x1f93c
0001f936: mov.w    r0, #1
0001f93a: b        #0x1f940
0001f93c: mov.w    r0, #0
0001f940: strb     r0, [r4, #0x1a]
0001f942: beq      #0x1f94e
0001f944: add.w    r2, r6, fp
0001f948: add.w    r0, r2, r8
0001f94c: b        #0x1f952
0001f94e: mov.w    r0, #0
0001f952: strh     r0, [r4, #0x26]
0001f954: add.w    r0, r6, fp
0001f958: strb     r1, [r4, #0x1c]
0001f95a: strh     r0, [r4, #0x24]
0001f95c: add      r0, r8
0001f95e: add      r0, r7
0001f960: strh     r0, [r4, #0x28]
0001f962: strb     r1, [r4, #0x1b]
0001f964: mov.w    r0, #3
0001f968: strb     r0, [r4, #0x1d]
0001f96a: ldr      r0, [sp, #0xc]
0001f96c: str      r0, [r4, #0x2c]
0001f96e: ldrh     r0, [r4, #0x24]
0001f970: ldrh     r1, [r4, #0x28]
0001f972: cmp      r0, r1
0001f974: bne      #0x1f986
0001f976: ldr.w    r0, [sb, #4]
0001f97a: adds     r0, r0, #1
0001f97c: str.w    r0, [sb, #4]
0001f980: ldrh     r0, [r4, #0x28]
0001f982: adds     r0, r0, #1
0001f984: strh     r0, [r4, #0x28]
0001f986: ldr      r1, [r4, #0x2c]
0001f988: strd     r7, r1, [sp, #0x14]
0001f98c: strd     fp, r8, [sp, #0xc]
0001f990: ldrh     r1, [r4, #0x28]
0001f992: ldrh     r0, [r4, #0x26]
0001f994: adds     r1, r1, #4
0001f996: ldrb     r2, [r4, #0x1a]
0001f998: str      r2, [sp]
0001f99a: movs     r2, #8
0001f99c: strd     r0, r1, [sp, #4]
0001f9a0: ldrh     r3, [r4, #0x24]
0001f9a2: movw     r0, #0x5303
0001f9a6: ldr      r1, [sp, #0x20]
0001f9a8: bl       #0x207c0
0001f9ac: ldr      r0, [pc, #0x64]
0001f9ae: b        #0x1f9b2
0001f9b0: b        #0x1fa04
0001f9b2: ldr.w    r2, [r0, #0x184]
0001f9b6: add.w    r1, r2, r8
0001f9ba: add      r1, r7
0001f9bc: str.w    r1, [r0, #0x184]
0001f9c0: ldrh     r2, [r4, #0x28]
0001f9c2: ldr.w    r1, [r0, #0x188]
0001f9c6: add      r1, r2
0001f9c8: adds     r1, r1, #4
0001f9ca: str.w    r1, [r0, #0x188]
0001f9ce: ldr.w    r1, [r0, #0x18c]
0001f9d2: adds     r1, r1, #1
0001f9d4: str.w    r1, [r0, #0x18c]
0001f9d8: ldr      r2, [sp, #0x1c]
0001f9da: ldrh     r1, [r4, #0x28]
0001f9dc: subs     r3, r1, r6
0001f9de: ldrh     r2, [r2, #4]
0001f9e0: adds     r3, r3, #4
0001f9e2: cmp      r3, r2
0001f9e4: bhs      #0x1f9fe
0001f9e6: subs     r1, r2, r1
0001f9e8: ldr.w    r2, [r0, #0x198]
0001f9ec: subs     r1, r1, #4
0001f9ee: add      r1, r2
0001f9f0: str.w    r1, [r0, #0x198]
0001f9f4: ldr.w    r1, [r0, #0x19c]
0001f9f8: adds     r1, r1, #1
0001f9fa: str.w    r1, [r0, #0x19c]
0001f9fe: add      sp, #0x34
0001fa00: pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0001fa04: strb     r0, [r4, #0x1a]
0001fa06: strh     r0, [r4, #0x26]
0001fa08: strb     r0, [r4, #0x1c]
0001fa0a: strh     r0, [r4, #0x24]
0001fa0c: ldrh     r0, [r5, #0x3c]
0001fa0e: b        #0x1f960
0001fa10: movs     r0, r0
0001fa12: strb     r0, [r2, #0xc]
0001fa14: b        #0x1ff20
0001fa16: movs     r0, #1
0001fa18: push.w   {r0, r1, r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0001fa1c: sub      sp, #0x30
0001fa1e: mov      r5, r2
0001fa20: adds     r2, #0x30
0001fa22: mov      r4, r0
0001fa24: movs     r6, #0
0001fa26: str      r2, [sp, #4]
0001fa28: mov      r7, r6
0001fa2a: ldrb     r0, [r5, #4]
0001fa2c: mov      sb, r6
0001fa2e: str      r0, [sp]
0001fa30: ldrd     r1, r0, [r5, #0x28]
0001fa34: str      r1, [sp, #0x28]
0001fa36: ldrb     r1, [r5]
0001fa38: str      r1, [sp, #0x20]
0001fa3a: ldr.w    sl, [r0, #0x34]
