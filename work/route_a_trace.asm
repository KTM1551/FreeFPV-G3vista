00022108: push.w   {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0002210c: sub      sp, #0x4c
0002210e: mov      r7, r0
00022110: ldr      r0, [sp, #0x54]
00022112: ldrb     r6, [r0, #2]
00022114: ldrb.w   sb, [r0, #3]
00022118: ldrb     r0, [r0, #0xa]
0002211a: str      r0, [sp, #0x44]
0002211c: ldrd     r0, r1, [sp, #0x54]
00022120: ldr      r2, [sp, #0x50]
00022122: bl       #0x216cc
00022126: str      r0, [sp, #0x40]
00022128: mov.w    r8, #0
0002212c: ldr      r0, [pc, #0x244]
0002212e: add.w    r5, r0, r7, lsl #2
00022132: add.w    r5, r5, #0x5000
00022136: b        #0x22236
00022138: ldr      r0, [sp, #0x54]
0002213a: ldr      r1, [r0, #0x1c]
0002213c: add      r0, sp, #0x24
0002213e: add.w    r4, r1, r8, lsl #4
00022142: movs     r1, #0x1c
00022144: bl       #0x2c1c
00022148: ldr      r0, [sp, #0x54]
0002214a: add      r2, sp, #0x24
0002214c: mov      r1, r4
0002214e: bl       #0x214c0
00022152: cmp      r0, #0
00022154: beq      #0x2222e
00022156: ldr      r1, [sp, #0x58]
00022158: add      r0, sp, #0x24
0002215a: bl       #0x1c08a
0002215e: mov      fp, r0
00022160: ldr      r0, [sp, #0x58]
00022162: cmp      r0, #1
00022164: bne      #0x22176
00022166: ldrb     r2, [r4, #0xe]
00022168: add      r3, sp, #0x24
0002216a: mov      r1, r6
0002216c: mov      r0, sb
0002216e: bl       #0x23808
00022172: cmp      r0, #1
00022174: beq      #0x2222e
00022176: ldrb.w   r0, [sp, #0x2e]
0002217a: add.w    r1, sb, sb, lsl #3
0002217e: cmp      r0, #0
00022180: ldr      r0, [pc, #0x1f0]
00022182: add.w    r0, r0, r1, lsl #8
00022186: add.w    r1, r6, r6, lsl #1
0002218a: add.w    r1, r0, r1, lsl #7
0002218e: ldrb.w   r0, [sp, #0x25]
00022192: add.w    r0, r0, r0, lsl #1
00022196: add.w    r0, r1, r0, lsl #3
0002219a: beq      #0x221a2
0002219c: movw     r1, #0x2c84
000221a0: b        #0x221a6
000221a2: movw     r1, #0x1964
000221a6: add.w    sl, r0, r1
000221aa: ldr      r0, [pc, #0x1c8]
000221ac: add.w    r1, sb, sb, lsl #3
000221b0: add.w    r0, r0, r1, lsl #8
000221b4: add.w    r1, r6, r6, lsl #1
000221b8: add.w    r1, r0, r1, lsl #7
000221bc: ldrb.w   r0, [sp, #0x25]
000221c0: add.w    r0, r0, r0, lsl #1
000221c4: add.w    r0, r1, r0, lsl #3
000221c8: movw     r1, #0x3e84
000221cc: add      r0, r1
000221ce: str      r0, [sp]
000221d0: ldrh.w   r1, [sp, #0x28]
000221d4: mov      r0, sl
000221d6: bl       #0x25b68
000221da: movs     r4, r0
000221dc: beq      #0x22244
000221de: add      r3, sp, #0x24
000221e0: mov      r2, r4
000221e2: mov      r1, r6
000221e4: mov      r0, r7
000221e6: str.w    sl, [sp]
000221ea: bl       #0x20f76
000221ee: ldrb.w   r0, [sp, #0x39]
000221f2: cmp      r0, #1
000221f4: beq      #0x222f2
000221f6: add      r4, sp, #4
000221f8: ldrh.w   r3, [sp, #0x2a]
000221fc: ldrb.w   r2, [sp, #0x31]
00022200: ldrb.w   r1, [sp, #0x30]
00022204: ldrh.w   r0, [sp, #0x28]
00022208: stm.w    r4, {r0, r1, r2, r3}
0002220c: ldrb.w   r0, [sp, #0x25]
00022210: movs     r2, #6
00022212: str      r0, [sp]
00022214: orr.w    r0, r7, r6, lsl #2
00022218: uxtb     r1, r0
0002221a: mov      r3, r7
0002221c: movw     r0, #0x5206
00022220: bl       #0x330a
00022224: ldr.w    r0, [r5, #0x114]
00022228: adds     r0, r0, #1
0002222a: str.w    r0, [r5, #0x114]
0002222e: add.w    r0, r8, #1
00022232: and      r8, r0, #0xff
00022236: ldr      r1, [sp, #0x40]
00022238: cmp      r8, r1
0002223a: blo.w    #0x22138
0002223e: add      sp, #0x5c
00022240: pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
00022244: add      r2, sp, #0x24
00022246: mov      r1, r6
00022248: mov      r0, sb
0002224a: bl       #0x21080
0002224e: movs     r4, r0
00022250: beq      #0x2223e
00022252: ldrb     r0, [r4, #0x1b]
00022254: ldr      r3, [sp]
00022256: ldr      r1, [sp, #0x58]
00022258: ubfx     r2, r0, #6, #1
0002225c: ldr      r0, [sp, #0x50]
0002225e: bl       #0x248c6
00022262: ldrb     r1, [r4, #0x1b]
00022264: ldr      r0, [sp, #0x44]
00022266: lsls     r2, r1, #0x18
00022268: bmi      #0x222c2
0002226a: cmp      r0, #1
0002226c: beq      #0x222bc
0002226e: cmp      r0, #2
00022270: beq      #0x222bc
00022272: ldr      r2, [sp, #0x58]
00022274: mov      r3, r4
00022276: ldr      r0, [sp]
00022278: strd     r2, fp, [sp]
0002227c: ldr      r1, [sp, #0x50]
0002227e: mov      r2, sl
00022280: str      r0, [sp, #8]
00022282: mov      r0, r7
00022284: bl       #0x1dc9c
00022288: cmp      r0, #1
0002228a: strb.w   r0, [sp, #0x39]
0002228e: beq      #0x222d8
00022290: add      r4, sp, #4
00022292: ldrh.w   r3, [sp, #0x2a]
00022296: ldrb.w   r2, [sp, #0x31]
0002229a: ldrb.w   r1, [sp, #0x30]
0002229e: ldrh.w   r0, [sp, #0x28]
000222a2: stm.w    r4, {r0, r1, r2, r3}
000222a6: ldrb.w   r0, [sp, #0x25]
000222aa: movs     r2, #6
000222ac: str      r0, [sp]
000222ae: orr.w    r0, r7, r6, lsl #2
000222b2: uxtb     r1, r0
000222b4: mov      r3, r7
000222b6: movw     r0, #0x5205
000222ba: b        #0x22220
000222bc: orr      r1, r1, #8
000222c0: strb     r1, [r4, #0x1b]
000222c2: str.w    fp, [sp]
000222c6: mov      r2, r4
000222c8: ldr      r3, [sp, #0x58]
000222ca: mov      r1, sl
000222cc: ldr      r0, [sp, #0x50]
000222ce: bl       #0x1dc3e
000222d2: movs     r0, #1
000222d4: strb.w   r0, [sp, #0x39]
000222d8: ldrb     r3, [r4, #0xf]
000222da: add.w    sl, sp, #0x14
000222de: ldrb     r2, [r4, #0xe]
000222e0: ldrd     r0, r1, [r4, #0x10]
000222e4: stm.w    sl, {r0, r1, r2, r3}
000222e8: ldrb     r3, [r4, #0xa]
000222ea: ldrb     r2, [r4, #0xb]
000222ec: ldrb     r1, [r4, #0xc]
000222ee: ldrh     r0, [r4, #8]
000222f0: b        #0x222f4
000222f2: b        #0x22324
000222f4: add.w    sl, sp, #4
000222f8: stm.w    sl, {r0, r1, r2, r3}
000222fc: ldrb     r0, [r4, #0xd]
000222fe: movs     r2, #0xa
00022300: str      r0, [sp]
00022302: orr.w    r0, r7, r6, lsl #2
00022306: uxtb     r1, r0
00022308: mov      r3, r7
0002230a: mov.w    r0, #0x5200
0002230e: bl       #0x3358
00022312: ldr.w    r0, [r5, #0x11c]
00022316: adds     r0, r0, #1
00022318: str.w    r0, [r5, #0x11c]
0002231c: ldrh     r0, [r4, #0x10]
0002231e: ldrb     r1, [r4, #0xd]
00022320: uxth     r2, r0
00022322: b        #0x2236c
00022324: ldrb     r3, [r4, #0xf]
00022326: add.w    sl, sp, #0x14
0002232a: ldrb     r2, [r4, #0xe]
0002232c: ldrd     r0, r1, [r4, #0x10]
00022330: stm.w    sl, {r0, r1, r2, r3}
00022334: add.w    sl, sp, #4
00022338: ldrb     r3, [r4, #0xa]
0002233a: ldrb     r2, [r4, #0xb]
0002233c: ldrb     r1, [r4, #0xc]
0002233e: ldrh     r0, [r4, #8]
00022340: stm.w    sl, {r0, r1, r2, r3}
00022344: ldrb     r0, [r4, #0xd]
00022346: movs     r2, #8
00022348: str      r0, [sp]
0002234a: orr.w    r0, r7, r6, lsl #2
0002234e: uxtb     r1, r0
00022350: mov      r3, r7
00022352: movw     r0, #0x5201
00022356: bl       #0x3358
0002235a: ldr.w    r0, [r5, #0x11c]
0002235e: adds     r0, r0, #1
00022360: str.w    r0, [r5, #0x11c]
00022364: ldrh.w   r2, [sp, #0x2a]
00022368: ldrb.w   r1, [sp, #0x25]
0002236c: mov      r0, r7
0002236e: bl       #0x69484
00022372: b        #0x2222e
00022374: str      r4, [r0, #0x70]
00022376: movs     r0, #2
