0001eb10: push     {r4, r5, r6, lr}
0001eb12: mov      r4, r0
0001eb14: ldr      r0, [r2]
0001eb16: mov      r5, r2
0001eb18: cbz      r1, #0x1eb22
0001eb1a: str      r0, [r1]
0001eb1c: ldr      r0, [r5]
0001eb1e: cbz      r0, #0x1eb26
0001eb20: b        #0x1eb28
0001eb22: str      r0, [r4, #4]
0001eb24: b        #0x1eb1c
0001eb26: str      r1, [r4, #8]
0001eb28: movs     r0, #0
0001eb2a: str      r0, [r5]
0001eb2c: ldrh     r0, [r4]
0001eb2e: subs     r0, r0, #1
0001eb30: strh     r0, [r4]
0001eb32: bl       #0x10a70
0001eb36: str      r0, [r4, #0x10]
0001eb38: ldr      r0, [r4, #0xc]
0001eb3a: ldr      r1, [r5, #0x10]
0001eb3c: subs     r0, r0, r1
0001eb3e: str      r0, [r4, #0xc]
0001eb40: pop      {r4, r5, r6, pc}
0001eb42: movs     r0, r0
0001eb44: push.w   {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
0001eb48: mov      r5, r2
0001eb4a: mov      r6, r1
0001eb4c: mov      r8, r0
0001eb4e: bl       #0x27cb8
0001eb52: add.w    r1, r8, r8, lsl #1
0001eb56: mov      fp, r0
0001eb58: and      r7, r0, #0xf
0001eb5c: ldr      r0, [pc, #0x154]
0001eb5e: add.w    r1, r1, r8, lsl #4
0001eb62: add.w    sb, r0, r1, lsl #8
0001eb66: add.w    r0, sb, r6, lsl #10
0001eb6a: add.w    r4, r0, r7, lsl #6
0001eb6e: movs     r1, #3
0001eb70: ldr      r0, [r4]
0001eb72: bfi      r0, r1, #0x1b, #2
0001eb76: movs     r1, #1
0001eb78: bfi      r0, r1, #0x11, #1
0001eb7c: bfi      r0, r1, #0x12, #1
0001eb80: movs     r1, #0
0001eb82: bfi      r0, r1, #0x13, #1
0001eb86: movs     r1, #1
0001eb88: bfi      r0, r1, #0xd, #1
0001eb8c: bfi      r0, r1, #0xe, #1
0001eb90: bfi      r0, r1, #0xf, #1
0001eb94: movs     r1, #0
0001eb96: bfi      r0, r1, #9, #1
0001eb9a: bfi      r0, r1, #0xa, #1
0001eb9e: bfi      r0, r1, #0xb, #1
0001eba2: str      r0, [r4]
0001eba4: ldr      r0, [r5, #0x2c]
0001eba6: str      r0, [r4, #0xc]
0001eba8: ldrb     r1, [r5, #0x1e]
0001ebaa: ldr      r0, [r4]
0001ebac: bfi      r0, r1, #0x1f, #1
0001ebb0: str      r0, [r4]
0001ebb2: ldrb     r1, [r5, #0x1c]
0001ebb4: bfi      r0, r1, #4, #1
0001ebb8: str      r0, [r4]
0001ebba: ldrb     r1, [r5, #0x1d]
0001ebbc: bfi      r0, r1, #0x1d, #2
0001ebc0: str      r0, [r4]
0001ebc2: ldrb     r1, [r5, #0x1a]
0001ebc4: bfi      r0, r1, #3, #1
0001ebc8: str      r0, [r4]
0001ebca: ldrb     r1, [r5, #0x1b]
0001ebcc: bfi      r0, r1, #5, #2
0001ebd0: str      r0, [r4]
0001ebd2: ldrh     r0, [r5, #0x24]
0001ebd4: strh     r0, [r4, #6]
0001ebd6: ldrh     r0, [r5, #0x26]
0001ebd8: strh     r0, [r4, #4]
0001ebda: mov      r0, r4
0001ebdc: ldm      r5!, {r1}
0001ebde: bl       #0x1e144
0001ebe2: ldr      r1, [r5]
0001ebe4: mov      r0, r4
0001ebe6: bl       #0x1dfb0
0001ebea: ldr      r1, [r5, #4]
0001ebec: mov      r0, r4
0001ebee: bl       #0x1e160
0001ebf2: ldr      r1, [r5, #8]
0001ebf4: mov      r0, r4
0001ebf6: bl       #0x1dfcc
0001ebfa: ldr      r0, [r5, #0xc]
0001ebfc: movs     r2, #0xff
0001ebfe: lsrs     r0, r0, #5
0001ec00: strh     r0, [r4, #0x18]
0001ec02: ldr      r0, [r5, #0xc]
0001ec04: lsrs     r0, r0, #5
0001ec06: strh     r0, [r4, #0x1a]
0001ec08: ldrb     r1, [r5, #0x1b]
0001ec0a: ldr      r0, [r4]
0001ec0c: bfi      r0, r1, #0x15, #1
0001ec10: str      r0, [r4]
0001ec12: ldrb     r1, [r5, #0x1c]
0001ec14: bfi      r0, r1, #0x14, #1
0001ec18: str      r0, [r4]
0001ec1a: ldrb     r1, [r5, #0x1d]
0001ec1c: bfi      r0, r1, #8, #1
0001ec20: str      r0, [r4]
0001ec22: ldrb     r1, [r5, #0x1e]
0001ec24: bfi      r0, r1, #7, #1
0001ec28: str      r0, [r4]
0001ec2a: ldrh     r0, [r5, #0x24]
0001ec2c: ldr      r1, [r4, #8]
0001ec2e: bfi      r1, r0, #0, #0xe
0001ec32: str      r1, [r4, #8]
0001ec34: ldrb     r0, [r5, #0x15]
0001ec36: ldr      r1, [r4]
0001ec38: bfi      r1, r0, #0x16, #4
0001ec3c: str      r1, [r4]
0001ec3e: add.w    r0, sb, r6, lsl #7
0001ec42: add.w    r1, r0, r7, lsl #3
0001ec46: movw     r0, #0x1005
0001ec4a: add.w    sl, r1, #0x1000
0001ec4e: add      r1, r0
0001ec50: mov      r0, r4
0001ec52: str.w    r2, [sl, #4]
0001ec56: bl       #0x1df78
0001ec5a: add.w    r0, sb, r6, lsl #6
0001ec5e: add.w    r1, r0, r7, lsl #2
0001ec62: mov.w    r0, #0x1200
0001ec66: movs     r2, #0
0001ec68: str      r2, [r0, r1]
0001ec6a: add.w    r1, r1, #0x1200
0001ec6e: mov      r0, r4
0001ec70: bl       #0x1df94
0001ec74: ldr      r0, [pc, #0x40]
0001ec76: mov      r1, r6
0001ec78: orr.w    r7, r8, r0
0001ec7c: str      r7, [r4, #0x30]
0001ec7e: add.w    r0, fp, #1
0001ec82: uxtb     r2, r0
0001ec84: mov      r0, r8
0001ec86: bl       #0x27d64
0001ec8a: ldrb     r0, [r5, #0x15]
0001ec8c: cbz      r0, #0x1eca8
0001ec8e: ldr      r1, [pc, #0x2c]
0001ec90: add.w    r0, r1, r8, lsl #4
0001ec94: ldr.w    r0, [r0, r6, lsl #2]
0001ec98: bl       #0x1e94
0001ec9c: ldr      r0, [sp, #0xc]
0001ec9e: ldr.w    r1, [sl, #4]
0001eca2: str      r1, [r0]
0001eca4: pop.w    {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, pc}
0001eca8: mov      r2, r7
0001ecaa: mov      r1, r6
0001ecac: mov      r0, r8
0001ecae: bl       #0x6984c
0001ecb2: b        #0x1ec9c
0001ecb4: adds     r0, r4, r6
0001ecb6: movs     r0, #2
0001ecb8: vsra.u32 d17, d1, #0x10
0001ecbc: str      r0, [r4, #0x58]
0001ecbe: movs     r0, #2
0001ecc0: push     {r4, r5, r6, lr}
0001ecc2: ldr      r2, [pc, #0x20]
0001ecc4: mov      r5, r0
0001ecc6: mov      r1, r0
0001ecc8: movs     r0, #3
0001ecca: bl       #0x10e2
0001ecce: movs     r4, r0
0001ecd0: bne      #0x1ece0
0001ecd2: movs     r2, #3
0001ecd4: mov      r3, r5
0001ecd6: movs     r1, #2
0001ecd8: movw     r0, #0x531e
0001ecdc: bl       #0x3324
0001ece0: mov      r0, r4
0001ece2: pop      {r4, r5, r6, pc}
0001ece4: lsls     r4, r1, #3
0001ece6: ldr      r5, [pc, #0x114]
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
