0003a2a4: push.w   {r0, r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
0003a2a8: sub      sp, #0x14c
0003a2aa: mov      r6, r2
0003a2ac: ldr      r0, [sp, #0x150]
0003a2ae: bl       #0x6ea0
0003a2b2: mov      r8, r0
0003a2b4: bl       #0x36a34
0003a2b8: str      r0, [sp, #0x144]
0003a2ba: ldr      r0, [sp, #0x14c]
0003a2bc: bl       #0x3dc90
0003a2c0: mov      r5, r0
0003a2c2: and      r0, r6, #1
0003a2c6: str      r0, [sp, #0x154]
0003a2c8: movs     r4, #0
0003a2ca: mov      r1, r0
0003a2cc: ldr      r0, [sp, #0x14c]
0003a2ce: add.w    sl, sp, #0x54
0003a2d2: bl       #0x39f28
0003a2d6: cmp      r0, #1
0003a2d8: beq      #0x3a364
0003a2da: ldr      r0, [pc, #0x3dc]
0003a2dc: ldrb.w   r0, [r0, #0x5a]
0003a2e0: lsls     r0, r0, #0x1c
0003a2e2: bpl      #0x3a332
0003a2e4: ldr.w    r0, [r8, #0x24]
0003a2e8: ldr.w    r1, [r8, #0x28]
0003a2ec: lsrs     r3, r0, #0x10
0003a2ee: lsrs     r2, r1, #0x10
0003a2f0: strd     r0, r3, [sp, #0x24]
0003a2f4: strd     r1, r2, [sp, #0x2c]
0003a2f8: ldr.w    r0, [r8, #0x20]
0003a2fc: ldr.w    r1, [r8, #0x1c]
0003a300: lsrs     r2, r0, #0x10
0003a302: lsrs     r3, r1, #0x10
0003a304: strd     r0, r2, [sp, #0x1c]
0003a308: strd     r1, r3, [sp, #0x14]
0003a30c: ldr.w    r0, [r8, #0x18]
0003a310: ldr.w    r1, [r8, #0x14]
0003a314: lsrs     r2, r0, #0x10
0003a316: lsrs     r3, r1, #0x10
0003a318: strd     r0, r2, [sp, #0xc]
0003a31c: strd     r1, r3, [sp, #4]
0003a320: ldr      r0, [sp, #0x154]
0003a322: movs     r3, #0xd
0003a324: ldr      r2, [sp, #0x14c]
0003a326: movs     r1, #3
0003a328: str      r0, [sp]
0003a32a: movw     r0, #0x7015
0003a32e: bl       #0x5cc8
0003a332: ldr      r1, [sp, #0x154]
0003a334: rsb      r0, r1, r1, lsl #3
0003a338: rsb      r0, r0, r1, lsl #7
0003a33c: add.w    r0, r5, r0, lsl #3
0003a340: ldr      r5, [pc, #0x378]
0003a342: ldrb.w   r0, [r0, #0x617]
0003a346: str      r0, [sp, #0x148]
0003a348: ldr      r0, [sp, #0x14c]
0003a34a: ldrb     r0, [r5, r0]
0003a34c: cmp      r0, #1
0003a34e: beq      #0x3a354
0003a350: movs     r0, #0
0003a352: b        #0x3a83e
0003a354: mov      r2, r1
0003a356: ldrd     r1, r0, [sp, #0x148]
0003a35a: bl       #0x3ac98
0003a35e: ldr      r1, [sp, #0x14c]
0003a360: movs     r0, #0
0003a362: strb     r0, [r5, r1]
0003a364: add      sp, #0x15c
0003a366: pop.w    {r4, r5, r6, r7, r8, sb, sl, fp, pc}
0003a36a: mov      r1, r0
0003a36c: ldr      r0, [sp, #0x14c]
0003a36e: bl       #0x2c7b4
0003a372: mov      r5, r0
0003a374: ldr      r0, [sp, #0x144]
0003a376: ldr      r1, [sp, #0x14c]
0003a378: ldr      r2, [sp, #0x130]
0003a37a: ldrb     r0, [r0, r5]
0003a37c: str      r0, [sp, #0x30]
0003a37e: ldr      r0, [sp, #0x144]
0003a380: add      r0, r1
0003a382: ldr      r1, [sp, #0x154]
0003a384: ldrb     r0, [r0, #6]
0003a386: str      r0, [sp, #0x20]
0003a388: ldr      r0, [sp, #0x14c]
0003a38a: bl       #0x3b9ec
0003a38e: mov      r6, r0
0003a390: ldr      r0, [sp, #0x20]
0003a392: cbz      r0, #0x3a3a0
0003a394: str      r5, [sp, #0x1c]
0003a396: ldrb.w   r0, [r6, #0x11a]
0003a39a: cmp      r0, #1
0003a39c: beq      #0x3a3a8
0003a39e: b        #0x3a3ae
0003a3a0: ldrb.w   r0, [r6, #0x120]
0003a3a4: str      r0, [sp, #0x1c]
0003a3a6: b        #0x3a396
0003a3a8: ldr      r0, [sp, #0x130]
0003a3aa: cmp      r0, #0
0003a3ac: bne      #0x3a4a0
0003a3ae: ldr      r0, [sp, #0x20]
0003a3b0: cbnz     r0, #0x3a3ba
0003a3b2: ldrb.w   r0, [r6, #0x2b]
0003a3b6: cmp      r0, #1
0003a3b8: beq      #0x3a4a0
0003a3ba: ldr      r1, [sp, #0x130]
0003a3bc: ldr      r0, [sp, #0x14c]
0003a3be: bl       #0x39fa8
0003a3c2: str      r0, [sp, #0x28]
0003a3c4: ldr      r0, [sp, #0x20]
0003a3c6: cmp      r0, #1
0003a3c8: bne      #0x3a3d0
0003a3ca: ldr      r0, [sp, #0x30]
0003a3cc: cmp      r0, #1
0003a3ce: beq      #0x3a428
0003a3d0: ldrb.w   r0, [r6, #0xee]
0003a3d4: str      r0, [sp, #0x134]
0003a3d6: mov      r0, r6
0003a3d8: bl       #0x3ad12
0003a3dc: str      r0, [sp, #0x24]
0003a3de: cbz      r0, #0x3a45c
0003a3e0: ldr      r0, [sp, #0x134]
0003a3e2: cbz      r0, #0x3a45c
0003a3e4: movw     r1, #0x70d
0003a3e8: str.w    r1, [sl]
0003a3ec: movs     r2, #0xdc
0003a3ee: str.w    r2, [sl, #4]
0003a3f2: str.w    r1, [sl, #0xc]
0003a3f6: movs     r1, #0xd4
0003a3f8: strh.w   r1, [sl, #8]
0003a3fc: movs     r0, #0
0003a3fe: strb.w   r0, [sl, #0xa]
0003a402: ldr      r0, [sp, #0x14c]
0003a404: strb.w   r0, [sl, #0xb]
0003a408: ldr      r0, [sp, #0x134]
0003a40a: strb.w   r0, [sl, #0xd4]
0003a40e: ldr      r0, [sp, #0x130]
0003a410: strb.w   r0, [sl, #0xd5]
0003a414: movs     r0, #0
0003a416: ldrb.w   r1, [r6, #0x113]
0003a41a: strb.w   r1, [sl, #0xd6]
0003a41e: ldrb.w   r1, [r6, #0x121]
0003a422: strb.w   r1, [sl, #0xd7]
0003a426: b        #0x3a444
0003a428: ldrb.w   r0, [r6, #0xef]
0003a42c: b        #0x3a3d4
0003a42e: add.w    r1, r8, r0
0003a432: adds     r0, r0, #1
0003a434: uxtb     r0, r0
0003a436: ldrb     r2, [r1, #9]
0003a438: ldrb     r1, [r1, #0xd]
0003a43a: add      r1, sl
0003a43c: ldrb.w   r3, [r8, r2]
0003a440: strb.w   r3, [r1, #0xd8]
0003a444: ldrb.w   r1, [r8, #8]
0003a448: cmp      r1, r0
0003a44a: bhi      #0x3a42e
0003a44c: movs     r2, #3
0003a44e: movs     r1, #0xc4
0003a450: add.w    r0, sl, #0x10
0003a454: bl       #0x2e2e
0003a458: ldr      r0, [sp, #0x134]
0003a45a: b        #0x3a45e
0003a45c: b        #0x3a472
0003a45e: cmp      r0, #4
0003a460: bls      #0x3a472
0003a462: ldr      r1, [sp, #0x14c]
0003a464: movs     r0, #1
0003a466: mov.w    r2, #0x2b0
0003a46a: movw     r3, #0xe94
0003a46e: bl       #0x44a50
0003a472: movs     r0, #0
0003a474: b        #0x3a736
0003a476: mov      r1, r0
0003a478: ldr      r0, [sp, #0x1c]
0003a47a: bl       #0x3cda4
0003a47e: str      r0, [sp, #0x10]
0003a480: ldrb     r0, [r0]
0003a482: str      r0, [sp, #0x14]
0003a484: ldr      r0, [sp, #0x24]
0003a486: cmp      r0, #0
0003a488: beq      #0x3a49e
0003a48a: ldr      r0, [sp, #0x18]
0003a48c: add.w    r1, r0, r0, lsl #4
0003a490: add.w    r1, r1, r0, lsl #5
0003a494: add.w    r4, r1, sl
0003a498: movs     r0, #0
0003a49a: strb     r0, [r4, #0x10]!
0003a49e: b        #0x3a728
0003a4a0: b        #0x3a7be
0003a4a2: mov      r1, r0
0003a4a4: ldr      r0, [sp, #0x1c]
0003a4a6: bl       #0x3cccc
0003a4aa: mov      r5, r0
0003a4ac: ldrb     r0, [r0, #0xf]
0003a4ae: str      r0, [sp, #0x3c]
0003a4b0: mov      r2, r8
0003a4b2: ldr      r0, [sp, #0x14c]
0003a4b4: mov      r1, r6
0003a4b6: ldrb     r3, [r5, #2]
0003a4b8: bl       #0x3b500
0003a4bc: str      r0, [sp, #0x34]
0003a4be: ldrb     r0, [r5]
0003a4c0: cmp      r0, #5
0003a4c2: bne      #0x3a4d4
0003a4c4: ldr      r1, [sp, #0x14c]
0003a4c6: movs     r0, #1
0003a4c8: mov.w    r2, #0x2b0
0003a4cc: movw     r3, #0xeaa
0003a4d0: bl       #0x44a50
0003a4d4: ldrb     r0, [r5]
0003a4d6: cmp      r0, #3
0003a4d8: beq      #0x3a4de
0003a4da: cmp      r0, #4
0003a4dc: bne      #0x3a5dc
0003a4de: ldrb.w   r2, [r5, #0x2a]
0003a4e2: ldr      r1, [sp, #0x130]
0003a4e4: ldr      r0, [sp, #0x14c]
0003a4e6: bl       #0x3acf2
0003a4ea: str      r0, [sp, #0x38]
0003a4ec: movs     r0, #0
0003a4ee: b        #0x3a71a
0003a4f0: ldrb     r0, [r5, #0x10]
0003a4f2: lsr.w    r0, r0, sb
0003a4f6: lsls     r0, r0, #0x1f
0003a4f8: beq      #0x3a5e0
0003a4fa: add.w    fp, r5, sb
0003a4fe: ldr      r0, [sp, #0x154]
0003a500: ldrb.w   r1, [fp, #0x1f]
0003a504: cmp      r1, r0
0003a506: beq      #0x3a514
0003a508: ldr      r0, [sp, #0x20]
0003a50a: cmp      r0, #1
0003a50c: bne      #0x3a5e0
0003a50e: ldr      r0, [sp, #0x30]
0003a510: cmp      r0, #1
0003a512: bne      #0x3a50c
0003a514: ldrb.w   r1, [fp, #0x1b]
0003a518: ldr      r0, [sp, #0x158]
0003a51a: cmp      r1, r0
0003a51c: beq      #0x3a524
0003a51e: ldr      r0, [sp, #0x30]
0003a520: cmp      r0, #0
0003a522: bne      #0x3a50c
0003a524: add      r0, sp, #0x138
0003a526: ldr      r2, [sp, #0x34]
0003a528: add      r3, sp, #0x140
0003a52a: mov      r1, r6
0003a52c: strd     r2, r8, [sp]
0003a530: strd     r3, r0, [sp, #8]
0003a534: ldrb.w   r3, [fp, #0x23]
0003a538: ldr      r2, [r5, #0x30]
0003a53a: ldr      r0, [sp, #0x150]
0003a53c: bl       #0x39948
0003a540: ldrb.w   fp, [fp, #0x17]
0003a544: mov      r7, r0
0003a546: ldrb.w   r0, [r6, #0x24]
0003a54a: cbz      r0, #0x3a552
0003a54c: cmp      r0, #1
0003a54e: beq      #0x3a558
0003a550: b        #0x3a564
0003a552: cmp      r7, #1
0003a554: beq      #0x3a55e
0003a556: b        #0x3a564
0003a558: ldrb.w   r0, [sp, #0x140]
0003a55c: cbz      r0, #0x3a564
0003a55e: ldr      r0, [sp, #0x14c]
0003a560: bl       #0x37938
0003a564: ldr      r0, [sp, #0x24]
0003a566: cbz      r0, #0x3a5de
0003a568: cbz      r4, #0x3a5de
0003a56a: cbnz     r7, #0x3a57a
0003a56c: ldrb.w   r1, [r5, #0x2a]
0003a570: udiv     r2, fp, r1
0003a574: mls      r0, r1, r2, fp
0003a578: cbnz     r0, #0x3a5de
0003a57a: ldrb     r0, [r4]
0003a57c: str      r0, [sp]
0003a57e: ldrb.w   r0, [r6, #0x108]
0003a582: cbz      r0, #0x3a5e2
0003a584: ldrb.w   r0, [r8]
0003a588: cbz      r0, #0x3a5e4
0003a58a: movs     r1, #2
0003a58c: ldr      r0, [sp]
0003a58e: add.w    r0, r0, r0, lsl #3
0003a592: add      r0, r4
0003a594: strb     r1, [r0, #4]
0003a596: sub.w    r0, fp, #1
0003a59a: ldrb.w   r1, [r5, #0x2a]
0003a59e: sdiv     r1, r0, r1
0003a5a2: ldr      r0, [sp]
0003a5a4: add.w    r0, r0, r0, lsl #3
0003a5a8: add      r0, r4
0003a5aa: adds     r1, r1, #1
0003a5ac: strb     r1, [r0, #8]
0003a5ae: ldrb     r1, [r5]
0003a5b0: cmp      r1, #4
0003a5b2: beq      #0x3a64a
0003a5b4: ldrb     r1, [r5, #5]
0003a5b6: strb     r1, [r0, #9]
0003a5b8: ldrb     r1, [r5, #0xa]
0003a5ba: strb     r1, [r0, #0xa]
0003a5bc: ldrb     r1, [r5, #1]
0003a5be: strb     r1, [r0, #0xb]
0003a5c0: ldrb     r1, [r5, #2]
0003a5c2: strb     r1, [r0, #0xc]
0003a5c4: ldrb     r0, [r4]
0003a5c6: adds     r0, r0, #1
0003a5c8: uxtb     r0, r0
0003a5ca: strb     r0, [r4]
0003a5cc: cmp      r0, #4
0003a5ce: bls      #0x3a5ec
0003a5d0: movs     r0, #1
0003a5d2: movw     r3, #0xefc
0003a5d6: mov.w    r2, #0x2b0
0003a5da: b        #0x3a5e6
0003a5dc: b        #0x3a724
0003a5de: b        #0x3a5ec
0003a5e0: b        #0x3a714
0003a5e2: b        #0x3a5fc
0003a5e4: b        #0x3a644
0003a5e6: ldr      r1, [sp, #0x14c]
0003a5e8: bl       #0x44a50
0003a5ec: ldr      r0, [pc, #0xc8]
0003a5ee: ldr      r1, [r0, #0x18]
0003a5f0: cmp      r1, #1
0003a5f2: beq      #0x3a64e
0003a5f4: ldr      r1, [r0, #0x10]
0003a5f6: cmp      r1, #1
0003a5f8: beq      #0x3a65e
0003a5fa: b        #0x3a666
0003a5fc: movs     r0, #0
0003a5fe: str      r0, [sp, #4]
0003a600: ldr      r0, [sp]
0003a602: add.w    r0, r0, r0, lsl #3
0003a606: add      r0, r4
0003a608: str      r0, [sp, #8]
0003a60a: b        #0x3a638
0003a60c: ldr      r1, [sp, #4]
0003a60e: add.w    r0, r8, r1
0003a612: ldrb     r1, [r0, #9]
0003a614: str      r1, [sp, #0x2c]
0003a616: ldrb     r0, [r0, #0xd]
0003a618: str      r0, [sp, #0xc]
0003a61a: ldr      r0, [sp, #0x14c]
0003a61c: bl       #0x2ac54
0003a620: cbz      r0, #0x3a630
0003a622: ldr      r1, [sp, #0x2c]
0003a624: add      r0, sp, #0x138
0003a626: ldrb     r2, [r0, r1]
0003a628: ldrd     r0, r1, [sp, #8]
0003a62c: add      r0, r1
0003a62e: strb     r2, [r0, #4]
0003a630: ldr      r0, [sp, #4]
0003a632: adds     r0, r0, #1
0003a634: uxtb     r0, r0
0003a636: str      r0, [sp, #4]
0003a638: ldrb.w   r1, [r8, #8]
0003a63c: ldr      r0, [sp, #4]
0003a63e: cmp      r1, r0
0003a640: bhi      #0x3a60c
0003a642: b        #0x3a596
0003a644: ldrb.w   r1, [sp, #0x138]
0003a648: b        #0x3a58c
0003a64a: movs     r1, #7
0003a64c: b        #0x3a5b6
0003a64e: ldr      r0, [r0, #0x1c]
0003a650: ldrb.w   r1, [r5, #0x2a]
0003a654: muls     r0, r1, r0
0003a656: cmp      r0, fp
0003a658: bls      #0x3a664
0003a65a: movs     r7, #0
0003a65c: b        #0x3a666
0003a65e: cmp.w    fp, #1
0003a662: beq      #0x3a6c0
0003a664: movs     r7, #1
0003a666: ldrb.w   r0, [r6, #0x119]
0003a66a: cmp      r0, #1
0003a66c: beq      #0x3a678
0003a66e: ldrb.w   r1, [r5, #0x2a]
0003a672: smulbb   r0, r0, r1
0003a676: uxtb     r0, r0
0003a678: ldrb     r1, [r5]
0003a67a: cmp      r1, #4
0003a67c: beq      #0x3a708
0003a67e: cbz      r7, #0x3a686
0003a680: ldrb     r1, [r5, #7]
0003a682: cmp      r1, r0
0003a684: bhs      #0x3a708
0003a686: ldrb.w   r0, [r6, #0x118]
0003a68a: ldrb.w   r1, [r5, #0x2a]
0003a68e: smulbb   r2, r0, r1
0003a692: cmp      r2, fp
0003a694: bls      #0x3a6ea
0003a696: ldrb.w   r0, [r6, #0x24]
0003a69a: cbz      r0, #0x3a6ca
0003a69c: ldrb.w   r2, [sp, #0x140]
0003a6a0: movs     r0, #7
0003a6a2: bics     r0, r2
0003a6a4: strb     r0, [r5, #9]
0003a6a6: movs     r2, #1
0003a6a8: ldrb     r0, [r5, #0x10]
0003a6aa: lsl.w    r3, r2, sb
0003a6ae: bics     r0, r3
0003a6b0: strb     r0, [r5, #0x10]
0003a6b2: beq      #0x3a6ce
0003a6b4: b        #0x3a6d0
0003a6b6: movs     r0, r0
0003a6b8: adds     r5, #0xd4
0003a6ba: movs     r0, #0
0003a6bc: cmp      r7, #0xe6
0003a6be: movs     r0, #0
0003a6c0: ldrb     r0, [r0, #0x14]
0003a6c2: mvns     r0, r0
0003a6c4: strb.w   r0, [sp, #0x140]
0003a6c8: b        #0x3a65a
0003a6ca: movs     r0, #7
0003a6cc: b        #0x3a6a4
0003a6ce: strb     r2, [r5]
0003a6d0: ldr      r0, [sp, #0x28]
0003a6d2: ldrb     r0, [r0, #3]
0003a6d4: cmp      r0, #1
0003a6d6: bne      #0x3a714
0003a6d8: cmp      r1, #1
0003a6da: bne      #0x3a714
0003a6dc: ldrb     r0, [r5, #7]
0003a6de: cmp      r0, #2
0003a6e0: blo      #0x3a714
0003a6e2: cbnz     r7, #0x3a714
0003a6e4: strb.w   r2, [r5, #0x28]
0003a6e8: b        #0x3a714
0003a6ea: ldr      r0, [sp, #0x28]
0003a6ec: ldrb     r0, [r0, #4]
0003a6ee: cbz      r0, #0x3a708
0003a6f0: ldr      r3, [sp, #0x10]
0003a6f2: mov      r2, r5
0003a6f4: ldr      r1, [sp, #0x30]
0003a6f6: ldr      r0, [sp, #0x1c]
0003a6f8: bl       #0x3b8f8
0003a6fc: cbz      r0, #0x3a708
0003a6fe: ldr      r1, [sp, #0x10]
0003a700: mov      r0, r5
0003a702: bl       #0x3b8d6
0003a706: b        #0x3a714
0003a708: ldrd     r1, r0, [sp, #0x18]
0003a70c: ldrd     r3, r2, [sp, #0x10]
0003a710: bl       #0x39fc0
0003a714: add.w    r0, sb, #1
0003a718: uxtb     r0, r0
0003a71a: ldr      r1, [sp, #0x38]
0003a71c: mov      sb, r0
0003a71e: cmp      r0, r1
0003a720: blo.w    #0x3a4f0
0003a724: ldr      r0, [sp, #0x3c]
0003a726: str      r0, [sp, #0x14]
0003a728: ldr      r0, [sp, #0x14]
0003a72a: cmp      r0, #0xff
0003a72c: bne.w    #0x3a4a2
0003a730: ldr      r0, [sp, #0x18]
0003a732: adds     r0, r0, #1
0003a734: uxtb     r0, r0
0003a736: ldr      r1, [sp, #0x134]
0003a738: str      r0, [sp, #0x18]
0003a73a: cmp      r0, r1
0003a73c: blo.w    #0x3a476
0003a740: ldr      r0, [sp, #0x24]
0003a742: cbz      r0, #0x3a7be
0003a744: cbz      r1, #0x3a7be
0003a746: movs     r5, #0
0003a748: b        #0x3a82c
0003a74a: add.w    r0, r5, r5, lsl #4
0003a74e: add.w    r1, r0, r5, lsl #5
0003a752: ldr      r0, [pc, #0xf8]
0003a754: add.w    r4, r1, sl
0003a758: adds     r4, #0x10
0003a75a: ldrb.w   r0, [r0, #0x5a]
0003a75e: lsls     r0, r0, #0x1c
0003a760: bpl      #0x3a828
0003a762: ldrb.w   r0, [r6, #0x108]
0003a766: cbz      r0, #0x3a772
0003a768: ldrb.w   r0, [r6, #0x107]
0003a76c: cmp      r0, #1
0003a76e: beq      #0x3a7d8
0003a770: b        #0x3a828
0003a772: add      r7, sp, #0x44
0003a774: ldrb.w   r3, [r4, #0x25]
0003a778: ldrb     r2, [r4, #0x1c]
0003a77a: ldrb     r1, [r4, #0x13]
0003a77c: ldrb     r0, [r4, #0xa]
0003a77e: stm.w    r7, {r0, r1, r2, r3}
0003a782: add      r7, sp, #0x34
0003a784: ldrb.w   r3, [r4, #0x24]
0003a788: ldrb     r2, [r4, #0x1b]
0003a78a: ldrb     r1, [r4, #0x12]
0003a78c: ldrb     r0, [r4, #9]
0003a78e: stm.w    r7, {r0, r1, r2, r3}
0003a792: add      r7, sp, #0x24
0003a794: ldrb.w   r3, [r4, #0x23]
0003a798: ldrb     r2, [r4, #0x1a]
0003a79a: ldrb     r1, [r4, #0x11]
0003a79c: ldrb     r0, [r4, #8]
0003a79e: stm.w    r7, {r0, r1, r2, r3}
0003a7a2: add      r7, sp, #0x14
0003a7a4: ldrb.w   r3, [r4, #0x20]
0003a7a8: ldrb     r2, [r4, #0x17]
0003a7aa: ldrb     r1, [r4, #0xe]
0003a7ac: ldrb     r0, [r4, #5]
0003a7ae: stm.w    r7, {r0, r1, r2, r3}
0003a7b2: ldrb     r3, [r4, #0x1f]
0003a7b4: add      r7, sp, #4
0003a7b6: ldrb     r2, [r4, #0x16]
0003a7b8: ldrb     r1, [r4, #0xd]
0003a7ba: ldrb     r0, [r4, #4]
0003a7bc: b        #0x3a7c0
0003a7be: b        #0x3a838
0003a7c0: stm.w    r7, {r0, r1, r2, r3}
0003a7c4: ldrb     r0, [r4]
0003a7c6: movs     r3, #0x15
0003a7c8: ldr      r2, [sp, #0x14c]
0003a7ca: movs     r1, #1
0003a7cc: str      r0, [sp]
0003a7ce: movw     r0, #0x7017
0003a7d2: bl       #0x5cc8
0003a7d6: b        #0x3a828
0003a7d8: add      r7, sp, #0x34
0003a7da: ldrb.w   r3, [r4, #0x25]
0003a7de: ldrb     r2, [r4, #0x1c]
0003a7e0: ldrb     r1, [r4, #0x13]
0003a7e2: ldrb     r0, [r4, #0xa]
0003a7e4: stm.w    r7, {r0, r1, r2, r3}
0003a7e8: add      r7, sp, #0x24
0003a7ea: ldrb.w   r3, [r4, #0x24]
0003a7ee: ldrb     r2, [r4, #0x1b]
0003a7f0: ldrb     r1, [r4, #0x12]
0003a7f2: ldrb     r0, [r4, #9]
0003a7f4: stm.w    r7, {r0, r1, r2, r3}
0003a7f8: add      r7, sp, #0x14
0003a7fa: ldrb.w   r3, [r4, #0x23]
0003a7fe: ldrb     r2, [r4, #0x1a]
0003a800: ldrb     r1, [r4, #0x11]
0003a802: ldrb     r0, [r4, #8]
0003a804: stm.w    r7, {r0, r1, r2, r3}
0003a808: add      r7, sp, #4
0003a80a: ldrb     r3, [r4, #0x1f]
0003a80c: ldrb     r2, [r4, #0x16]
0003a80e: ldrb     r1, [r4, #0xd]
0003a810: ldrb     r0, [r4, #4]
0003a812: stm.w    r7, {r0, r1, r2, r3}
0003a816: ldrb     r0, [r4]
0003a818: movs     r3, #0x11
0003a81a: ldr      r2, [sp, #0x14c]
0003a81c: movs     r1, #1
0003a81e: str      r0, [sp]
0003a820: movw     r0, #0x7032
0003a824: bl       #0x5cc8
0003a828: adds     r5, r5, #1
0003a82a: uxtb     r5, r5
0003a82c: ldr      r0, [sp, #0x134]
0003a82e: cmp      r5, r0
0003a830: blo      #0x3a74a
0003a832: mov      r0, sl
0003a834: bl       #0x44514
0003a838: ldr      r0, [sp, #0x130]
0003a83a: adds     r0, r0, #1
0003a83c: uxtb     r0, r0
0003a83e: ldr      r1, [sp, #0x148]
0003a840: str      r0, [sp, #0x130]
0003a842: cmp      r0, r1
0003a844: blo.w    #0x3a36a
0003a848: b        #0x3a364
0003a84a: movs     r0, r0
0003a84c: adds     r5, #0xd4
0003a84e: movs     r0, #0
