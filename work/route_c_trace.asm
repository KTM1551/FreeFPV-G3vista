0001ece8: cmp      r1, #1
0001ecea: push     {r4, r5}
0001ecec: beq      #0x1ecfc
0001ecee: cbz      r1, #0x1ecf6
0001ecf0: ldrb     r4, [r3, #0x1b]
0001ecf2: lsls     r4, r4, #0x1b
0001ecf4: bpl      #0x1ed08
0001ecf6: pop      {r4, r5}
0001ecf8: b.w      #0x2421c
0001ecfc: ldrb     r4, [r3, #0x1b]
0001ecfe: lsls     r4, r4, #0x1b
0001ed00: bmi      #0x1ecf6
0001ed02: pop      {r4, r5}
0001ed04: b.w      #0x1a484
0001ed08: pop      {r4, r5}
0001ed0a: adr      r0, #8
0001ed0c: movw     r1, #0xbff
0001ed10: b.w      #0x6614a
0001ed14: str      r5, [r5, #0x14]
0001ed16: ldrsh    r3, [r4, r5]
0001ed18: ldrb     r2, [r6, #1]
0001ed1a: str      r6, [r5, #0x30]
0001ed1c: movs     r0, r0
0001ed1e: movs     r0, r0
0001ed20: push.w   {r4, r5, r6, r7, r8, lr}
0001ed24: ldr      r7, [r0, #0x28]
0001ed26: add.w    r5, r0, #0x30
0001ed2a: mov      r4, r0
0001ed2c: ldrb.w   r8, [r7, #0xb]
0001ed30: bl       #0xe640
0001ed34: str      r0, [r4, #0x24]
0001ed36: ldrb     r1, [r7, #7]
0001ed38: strb     r1, [r4, #1]
0001ed3a: cbz      r1, #0x1ed3e
0001ed3c: movs     r1, #1
0001ed3e: mov      r0, r8
0001ed40: strb     r1, [r5, #2]
0001ed42: bl       #0xd844
0001ed46: strb     r0, [r4, #2]
0001ed48: mov      r0, r8
0001ed4a: bl       #0xe684
0001ed4e: strb     r0, [r5]
0001ed50: mov      r0, r8
0001ed52: bl       #0xe634
0001ed56: strb     r0, [r5, #1]
0001ed58: movs     r6, #0
0001ed5a: strh     r6, [r5, #4]
0001ed5c: movs     r2, #1
0001ed5e: str      r6, [r4, #8]
0001ed60: mov      r1, r8
0001ed62: str      r6, [r4, #0xc]
0001ed64: mov      r0, r6
0001ed66: str      r6, [r4, #0x10]
0001ed68: strb     r6, [r4, #0x1c]
0001ed6a: strb     r6, [r4, #0x1d]
0001ed6c: strb     r6, [r4, #0x1e]
0001ed6e: strb     r6, [r4, #0x1f]
0001ed70: bl       #0xe150
0001ed74: strb     r0, [r4, #3]
0001ed76: ldrb     r0, [r7, #9]
0001ed78: strb     r0, [r4]
0001ed7a: ldrh     r0, [r7, #4]
0001ed7c: strh     r0, [r4, #0x22]
0001ed7e: ldrb     r1, [r5]
0001ed80: ldrb     r2, [r5, #1]
0001ed82: add      r1, r2
0001ed84: ldrb     r2, [r4, #2]
0001ed86: add      r1, r2
0001ed88: subs     r0, r0, r1
0001ed8a: subs     r0, r0, #4
0001ed8c: strh     r0, [r4, #0x22]
0001ed8e: strb.w   r8, [r4, #4]
0001ed92: strb     r6, [r5, #3]
0001ed94: strb.w   r6, [r4, #0x20]
0001ed98: pop.w    {r4, r5, r6, r7, r8, pc}
0001ed9c: push.w   {r4, r5, r6, r7, r8, sb, sl, lr}
0001eda0: mov      r5, r2
0001eda2: mov      r7, r1
0001eda4: mov      r6, r0
0001eda6: bl       #0x27cb8
0001edaa: and      r8, r0, #0xf
0001edae: mov      sb, r0
0001edb0: add.w    r0, r6, r6, lsl #1
0001edb4: add.w    r1, r0, r6, lsl #4
0001edb8: ldr      r0, [pc, #0xfc]
0001edba: add.w    sl, r0, r1, lsl #8
0001edbe: add.w    r1, sl, r7, lsl #10
0001edc2: add.w    r4, r1, r8, lsl #6
0001edc6: movs     r1, #1
0001edc8: ldr      r0, [r4]
0001edca: bfi      r0, r1, #0x1b, #2
0001edce: bfi      r0, r1, #0x11, #1
0001edd2: movs     r1, #0
0001edd4: bfi      r0, r1, #0x12, #1
0001edd8: bfi      r0, r1, #0x13, #1
0001eddc: movs     r1, #1
0001edde: bfi      r0, r1, #0xd, #1
0001ede2: movs     r1, #0
0001ede4: bfi      r0, r1, #9, #1
0001ede8: bfi      r0, r1, #3, #1
0001edec: bfi      r0, r1, #4, #1
0001edf0: movs     r1, #1
0001edf2: bfi      r0, r1, #0x1f, #1
0001edf6: str      r0, [r4]
0001edf8: ldrb     r1, [r5, #8]
0001edfa: bfi      r0, r1, #0x15, #1
0001edfe: str      r0, [r4]
0001ee00: ldrb     r1, [r5, #9]
0001ee02: bfi      r0, r1, #0x14, #1
0001ee06: str      r0, [r4]
0001ee08: ldrb     r1, [r5, #0x1c]
0001ee0a: bfi      r0, r1, #8, #1
0001ee0e: str      r0, [r4]
0001ee10: ldrb     r1, [r5, #0x1d]
0001ee12: bfi      r0, r1, #7, #1
0001ee16: str      r0, [r4]
0001ee18: ldrh     r0, [r5, #0x20]
0001ee1a: ldr      r1, [r4, #8]
0001ee1c: bfi      r1, r0, #0, #0xe
0001ee20: str      r1, [r4, #8]
0001ee22: ldr      r1, [r5]
0001ee24: mov      r0, r4
0001ee26: bl       #0x1e144
0001ee2a: ldr      r1, [r5, #4]
0001ee2c: mov      r0, r4
0001ee2e: bl       #0x1dfb0
0001ee32: ldr      r1, [r5, #0xc]
0001ee34: mov      r0, r4
0001ee36: bl       #0x1e160
0001ee3a: ldr      r1, [r5, #0x10]
0001ee3c: mov      r0, r4
0001ee3e: bl       #0x1dfcc
0001ee42: ldr      r0, [r5, #0x14]
0001ee44: add.w    r1, sl, r7, lsl #6
0001ee48: add.w    r1, r1, r8, lsl #2
0001ee4c: movs     r2, #0
0001ee4e: lsrs     r0, r0, #5
0001ee50: strh     r0, [r4, #0x18]
0001ee52: ldr      r0, [r5, #0x18]
0001ee54: lsrs     r0, r0, #5
0001ee56: strh     r0, [r4, #0x1a]
0001ee58: mov.w    r0, #0x1200
0001ee5c: str      r2, [r0, r1]
0001ee5e: add.w    r1, r1, #0x1200
0001ee62: mov      r0, r4
0001ee64: bl       #0x1df78
0001ee68: ldr      r1, [pc, #0x50]
0001ee6a: orr.w    r8, r6, r1
0001ee6e: str.w    r8, [r4, #0x28]
0001ee72: ldrb.w   r0, [r5, #0x24]
0001ee76: cbz      r0, #0x1ee7a
0001ee78: movs     r0, #1
0001ee7a: ldr      r1, [r4]
0001ee7c: bfi      r1, r0, #0x16, #4
0001ee80: str      r1, [r4]
0001ee82: add.w    r0, sb, #1
0001ee86: mov      r1, r7
0001ee88: uxtb     r2, r0
0001ee8a: mov      r0, r6
0001ee8c: bl       #0x27d64
0001ee90: ldrb.w   r0, [r5, #0x24]
0001ee94: cbz      r0, #0x1eea8
0001ee96: ldr      r0, [pc, #0x28]
0001ee98: add.w    r0, r0, r6, lsl #4
0001ee9c: ldr.w    r0, [r0, r7, lsl #2]
0001eea0: pop.w    {r4, r5, r6, r7, r8, sb, sl, lr}
0001eea4: b.w      #0x1e94
0001eea8: mov      r2, r8
0001eeaa: mov      r1, r7
0001eeac: mov      r0, r6
0001eeae: pop.w    {r4, r5, r6, r7, r8, sb, sl, lr}
0001eeb2: b.w      #0x6984c
0001eeb6: movs     r0, r0
0001eeb8: adds     r0, r4, r6
0001eeba: movs     r0, #2
0001eebc: vpaddl.s8 d18, d18
0001eec0: str      r0, [r4, #0x58]
0001eec2: movs     r0, #2
0001eec4: push.w   {r4, r5, r6, r7, r8, lr}
0001eec8: ldrd     ip, r4, [r0, #0xc]
0001eecc: ldrb     r1, [r0, #4]
0001eece: add.w    r3, r0, #0x30
0001eed2: ldrb     r6, [r0, #0x1d]
0001eed4: ldrb     r5, [r0, #0x1c]
0001eed6: ldrb     r7, [r0, #1]
0001eed8: ldrb     r2, [r0]
0001eeda: cbz      r1, #0x1ef2a
0001eedc: cmp      r1, #1
0001eede: bne      #0x1ef32
0001eee0: ldrb     r0, [r3, #2]
0001eee2: mov.w    r8, #0x140
0001eee6: cmp      r0, #0
0001eee8: ldrb     r0, [r4]
0001eeea: beq      #0x1ef36
0001eeec: bic      r0, r0, #2
0001eef0: orr      r0, r0, #1
0001eef4: strb     r0, [r4]
0001eef6: mov      r0, r2
0001eef8: bl       #0x10150
0001eefc: ldr      r1, [r0]
0001eefe: udiv     r0, r1, r8
0001ef02: ldrb     r1, [r4, #1]
0001ef04: bfi      r1, r0, #6, #2
0001ef08: strb     r1, [r4, #1]
0001ef0a: ldrb     r0, [r4, #2]
0001ef0c: bfi      r0, r7, #0, #2
0001ef10: strb     r0, [r4, #2]
0001ef12: ldrb     r0, [r4]
0001ef14: cmp      r5, r6
0001ef16: blo      #0x1ef52
0001ef18: bic      r0, r0, #8
0001ef1c: bfi      r0, r6, #4, #4
0001ef20: strb     r0, [r4]
0001ef22: ldrb     r0, [r4, #1]
0001ef24: bfi      r0, r5, #0, #6
0001ef28: b        #0x1ef62
0001ef2a: ldr.w    r0, [ip, #0xc]
0001ef2e: movs     r1, #0
0001ef30: strb     r1, [r0]
0001ef32: pop.w    {r4, r5, r6, r7, r8, pc}
0001ef36: bic      r0, r0, #3
0001ef3a: strb     r0, [r4]
0001ef3c: mov      r0, r2
