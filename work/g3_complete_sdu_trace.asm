
-- fragment_insert 0x1db9c:0x1dc3e
0001db9c: 70b5       push     {r4, r5, r6, lr}
0001db9e: 0546       mov      r5, r0
0001dba0: 0c46       mov      r4, r1
0001dba2: 0020       movs     r0, #0
0001dba4: 6a68       ldr      r2, [r5, #4]
0001dba6: 62b1       cbz      r2, #0x1dbc2
0001dba8: 94f83410   ldrb.w   r1, [r4, #0x34]
0001dbac: 92f83430   ldrb.w   r3, [r2, #0x34]
0001dbb0: 9942       cmp      r1, r3
0001dbb2: 03d3       blo      #0x1dbbc
0001dbb4: 1046       mov      r0, r2
0001dbb6: 1269       ldr      r2, [r2, #0x10]
0001dbb8: 002a       cmp      r2, #0
0001dbba: f7d1       bne      #0x1dbac
0001dbbc: 38b1       cbz      r0, #0x1dbce
0001dbbe: 0461       str      r4, [r0, #0x10]
0001dbc0: 06e0       b        #0x1dbd0
0001dbc2: 6c60       str      r4, [r5, #4]
0001dbc4: 0020       movs     r0, #0
0001dbc6: 2061       str      r0, [r4, #0x10]
0001dbc8: 208e       ldrh     r0, [r4, #0x30]
0001dbca: 2883       strh     r0, [r5, #0x18]
0001dbcc: 01e0       b        #0x1dbd2
0001dbce: 6c60       str      r4, [r5, #4]
0001dbd0: 2261       str      r2, [r4, #0x10]
0001dbd2: f2f74dff   bl       #0x10a70
0001dbd6: 6861       str      r0, [r5, #0x14]
0001dbd8: 2869       ldr      r0, [r5, #0x10]
0001dbda: 6168       ldr      r1, [r4, #4]
0001dbdc: 0844       add      r0, r1
0001dbde: 2861       str      r0, [r5, #0x10]
0001dbe0: 70bd       pop      {r4, r5, r6, pc}
0001dbe2: f0b4       push     {r4, r5, r6, r7}
0001dbe4: c568       ldr      r5, [r0, #0xc]
0001dbe6: c378       ldrb     r3, [r0, #3]
0001dbe8: c46a       ldr      r4, [r0, #0x2c]
0001dbea: 6e68       ldr      r6, [r5, #4]
0001dbec: 1e44       add      r6, r3
0001dbee: 6e60       str      r6, [r5, #4]
0001dbf0: 42b1       cbz      r2, #0x1dc04
0001dbf2: 827f       ldrb     r2, [r0, #0x1e]
0001dbf4: 1a44       add      r2, r3
0001dbf6: 8277       strb     r2, [r0, #0x1e]
0001dbf8: 027f       ldrb     r2, [r0, #0x1c]
0001dbfa: 521c       adds     r2, r2, #1
0001dbfc: 0277       strb     r2, [r0, #0x1c]
0001dbfe: 04f11800   add.w    r0, r4, #0x18
0001dc02: 06e0       b        #0x1dc12
0001dc04: c27f       ldrb     r2, [r0, #0x1f]
0001dc06: 1a44       add      r2, r3
0001dc08: c277       strb     r2, [r0, #0x1f]
0001dc0a: 427f       ldrb     r2, [r0, #0x1d]
0001dc0c: 521c       adds     r2, r2, #1
0001dc0e: 4277       strb     r2, [r0, #0x1d]
0001dc10: 2046       mov      r0, r4
0001dc12: f0bc       pop      {r4, r5, r6, r7}
0001dc14: fff7acbf   b.w      #0x1db70
0001dc18: 4268       ldr      r2, [r0, #4]
0001dc1a: 0023       movs     r3, #0
0001dc1c: 5ab1       cbz      r2, #0x1dc36
0001dc1e: 8268       ldr      r2, [r0, #8]
0001dc20: 1160       str      r1, [r2]
0001dc22: 0b60       str      r3, [r1]
0001dc24: 8160       str      r1, [r0, #8]
0001dc26: 0288       ldrh     r2, [r0]
0001dc28: 521c       adds     r2, r2, #1
0001dc2a: 0280       strh     r2, [r0]
0001dc2c: c268       ldr      r2, [r0, #0xc]
0001dc2e: 0969       ldr      r1, [r1, #0x10]
0001dc30: 1144       add      r1, r2
0001dc32: c160       str      r1, [r0, #0xc]
0001dc34: 7047       bx       lr
0001dc36: 4160       str      r1, [r0, #4]
0001dc38: 8160       str      r1, [r0, #8]
0001dc3a: 0b60       str      r3, [r1]
0001dc3c: f3e7       b        #0x1dc26

-- node_create 0x21080:0x21150
00021080: 2de9fc5f   push.w   {r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, ip, lr}
00021084: 8246       mov      sl, r0
00021086: 107b       ldrb     r0, [r2, #0xc]
00021088: ff27       movs     r7, #0xff
0002108a: 1546       mov      r5, r2
0002108c: 8b46       mov      fp, r1
0002108e: 4ff6ff76   movw     r6, #0xffff
00021092: 08b9       cbnz     r0, #0x21098
00021094: ee8a       ldrh     r6, [r5, #0x16]
00021096: 2f7e       ldrb     r7, [r5, #0x18]
00021098: 5046       mov      r0, sl
0002109a: edf702fb   bl       #0xe6a2
0002109e: 00b1       cbz      r0, #0x210a2
000210a0: 0120       movs     r0, #1
000210a2: 8046       mov      r8, r0
000210a4: 3020       movs     r0, #0x30
000210a6: fdf70bfe   bl       #0x1ecc0
000210aa: 041e       subs     r4, r0, #0
000210ac: 68d0       beq      #0x21180
000210ae: 3021       movs     r1, #0x30
000210b0: e1f7b4fd   bl       #0x2c1c
000210b4: 4549       ldr      r1, [pc, #0x114]
000210b6: 4ff00009   mov.w    sb, #0
000210ba: e161       str      r1, [r4, #0x1c]
000210bc: 2046       mov      r0, r4
000210be: c4f80090   str.w    sb, [r4]
000210c2: 2162       str      r1, [r4, #0x20]
000210c4: a685       strh     r6, [r4, #0x2c]
000210c6: c4f82890   str.w    sb, [r4, #0x28]
000210ca: 2b7d       ldrb     r3, [r5, #0x14]
000210cc: ea7b       ldrb     r2, [r5, #0xf]
000210ce: 2969       ldr      r1, [r5, #0x10]
000210d0: 00f08cfd   bl       #0x21bec
000210d4: b8f1000f   cmp.w    r8, #0
000210d8: 43d1       bne      #0x21162
000210da: 0121       movs     r1, #1
000210dc: 2846       mov      r0, r5
000210de: faf7d4ff   bl       #0x1c08a
000210e2: 0128       cmp      r0, #1
000210e4: 3dd0       beq      #0x21162
000210e6: 287a       ldrb     r0, [r5, #8]
000210e8: 2081       strh     r0, [r4, #8]
000210ea: 697a       ldrb     r1, [r5, #9]
000210ec: e07e       ldrb     r0, [r4, #0x1b]
000210ee: 61f30100   bfi      r0, r1, #0, #2
000210f2: e076       strb     r0, [r4, #0x1b]
000210f4: 297a       ldrb     r1, [r5, #8]
000210f6: a176       strb     r1, [r4, #0x1a]
000210f8: 297b       ldrb     r1, [r5, #0xc]
000210fa: 69b1       cbz      r1, #0x21118
000210fc: 40f00400   orr      r0, r0, #4
00021100: e076       strb     r0, [r4, #0x1b]
00021102: 297b       ldrb     r1, [r5, #0xc]
00021104: 0322       movs     r2, #3
00021106: 287a       ldrb     r0, [r5, #8]
00021108: cde90001   strd     r0, r1, [sp]
0002110c: 6b78       ldrb     r3, [r5, #1]
0002110e: 5146       mov      r1, sl
00021110: 46f22a00   movw     r0, #0x602a
00021114: e2f7f9f8   bl       #0x330a
00021118: 6878       ldrb     r0, [r5, #1]
0002111a: 6073       strb     r0, [r4, #0xd]
0002111c: 84f82770   strb.w   r7, [r4, #0x27]
00021120: 84f80eb0   strb.w   fp, [r4, #0xe]
00021124: a878       ldrb     r0, [r5, #2]
00021126: e073       strb     r0, [r4, #0xf]
00021128: a97a       ldrb     r1, [r5, #0xa]
0002112a: e07e       ldrb     r0, [r4, #0x1b]
0002112c: 61f3c710   bfi      r0, r1, #7, #1
00021130: e076       strb     r0, [r4, #0x1b]
00021132: 4020       movs     r0, #0x40
00021134: fdf7c4fd   bl       #0x1ecc0
00021138: 0600       movs     r6, r0
0002113a: 1dd0       beq      #0x21178
0002113c: 4021       movs     r1, #0x40
0002113e: e1f76dfd   bl       #0x2c1c
00021142: 96f83810   ldrb.w   r1, [r6, #0x38]
00021146: b8f1000f   cmp.w    r8, #0
0002114a: 6af34201   bfi      r1, sl, #1, #2

-- contiguous_handoff 0x233d0:0x234c0
000233d0: 2de9f047   push.w   {r4, r5, r6, r7, r8, sb, sl, lr}
000233d4: 86b0       sub      sp, #0x18
000233d6: 8946       mov      sb, r1
000233d8: 0021       movs     r1, #0
000233da: 1546       mov      r5, r2
000233dc: 8246       mov      sl, r0
000233de: 0c46       mov      r4, r1
000233e0: 0591       str      r1, [sp, #0x14]
000233e2: 1369       ldr      r3, [r2, #0x10]
000233e4: ec2b       cmp      r3, #0xec
000233e6: 08d9       bls      #0x233fa
000233e8: 2a89       ldrh     r2, [r5, #8]
000233ea: 35a0       adr      r0, #0xd4
000233ec: 697b       ldrb     r1, [r5, #0xd]
000233ee: e0f757f8   bl       #0x34a0
000233f2: 0020       movs     r0, #0
000233f4: 06b0       add      sp, #0x18
000233f6: bde8f087   pop.w    {r4, r5, r6, r7, r8, sb, sl, pc}
000233fa: 6868       ldr      r0, [r5, #4]
000233fc: 03e0       b        #0x23406
000233fe: 8288       ldrh     r2, [r0, #4]
00023400: 0069       ldr      r0, [r0, #0x10]
00023402: 1144       add      r1, r2
00023404: 89b2       uxth     r1, r1
00023406: 0028       cmp      r0, #0
00023408: f9d1       bne      #0x233fe
0002340a: 1831       adds     r1, #0x18
0002340c: 4b46       mov      r3, sb
0002340e: 88b2       uxth     r0, r1
00023410: 5246       mov      r2, sl
00023412: 40f20121   movw     r1, #0x201
00023416: e4f723ff   bl       #0x8260
0002341a: 0590       str      r0, [sp, #0x14]
0002341c: 0646       mov      r6, r0
0002341e: a86a       ldr      r0, [r5, #0x28]
00023420: 20b1       cbz      r0, #0x2342c
00023422: 0168       ldr      r1, [r0]
00023424: 3161       str      r1, [r6, #0x10]
00023426: 4068       ldr      r0, [r0, #4]
00023428: 7061       str      r0, [r6, #0x14]
0002342a: 01e0       b        #0x23430
0002342c: 3461       str      r4, [r6, #0x10]
0002342e: 7461       str      r4, [r6, #0x14]
00023430: 06f11807   add.w    r7, r6, #0x18
00023434: 6c68       ldr      r4, [r5, #4]
00023436: b846       mov      r8, r7
00023438: 0ae0       b        #0x23450
0002343a: 6268       ldr      r2, [r4, #4]
0002343c: 3846       mov      r0, r7
0002343e: e168       ldr      r1, [r4, #0xc]
00023440: dff76dfb   bl       #0x2b1e
00023444: 6068       ldr      r0, [r4, #4]
00023446: 3189       ldrh     r1, [r6, #8]
00023448: 0744       add      r7, r0
0002344a: 0844       add      r0, r1
0002344c: 3081       strh     r0, [r6, #8]
0002344e: 2469       ldr      r4, [r4, #0x10]
00023450: 002c       cmp      r4, #0
00023452: f2d1       bne      #0x2343a
00023454: 01ae       add      r6, sp, #4
00023456: 98f80030   ldrb.w   r3, [r8]
0002345a: e97b       ldrb     r1, [r5, #0xf]
0002345c: 4446       mov      r4, r8
0002345e: a87b       ldrb     r0, [r5, #0xe]
00023460: 2a69       ldr      r2, [r5, #0x10]
00023462: 86e80f00   stm.w    r6, {r0, r1, r2, r3}
00023466: 2889       ldrh     r0, [r5, #8]
00023468: 0622       movs     r2, #6
0002346a: 0090       str      r0, [sp]
0002346c: 5146       mov      r1, sl
0002346e: 6b7b       ldrb     r3, [r5, #0xd]
00023470: 44f63b00   movw     r0, #0x483b
00023474: dff770ff   bl       #0x3358
00023478: 2048       ldr      r0, [pc, #0x80]
0002347a: 2a69       ldr      r2, [r5, #0x10]
0002347c: d0f88010   ldr.w    r1, [r0, #0x80]
00023480: 1144       add      r1, r2
00023482: c0f88010   str.w    r1, [r0, #0x80]
00023486: 2078       ldrb     r0, [r4]
00023488: 1128       cmp      r0, #0x11
0002348a: 07d0       beq      #0x2349c
0002348c: 1228       cmp      r0, #0x12
0002348e: 0bd0       beq      #0x234a8
00023490: 0b21       movs     r1, #0xb
00023492: 05a8       add      r0, sp, #0x14
00023494: def720f9   bl       #0x16d8
00023498: 0120       movs     r0, #1
0002349a: abe7       b        #0x233f4
0002349c: 4a46       mov      r2, sb
0002349e: 2146       mov      r1, r4
000234a0: 5046       mov      r0, sl
000234a2: 05f081fc   bl       #0x28da8
000234a6: 04e0       b        #0x234b2
000234a8: 4a46       mov      r2, sb
000234aa: 2146       mov      r1, r4
000234ac: 5046       mov      r0, sl
000234ae: 05f067fc   bl       #0x28d80
000234b2: 0598       ldr      r0, [sp, #0x14]
000234b4: 0028       cmp      r0, #0
000234b6: efd0       beq      #0x23498
000234b8: 05a8       add      r0, sp, #0x14
000234ba: ddf74bfc   bl       #0xd54
000234be: ebe7       b        #0x23498

-- producer_205_206 0x28d70:0x28de0
00028d70: f8bd       pop      {r3, r4, r5, r6, r7, pc}
00028d72: 0000       movs     r0, r0
00028d74: 6d61       str      r5, [r5, #0x14]
00028d76: 635f       ldrsh    r3, [r4, r5]
00028d78: 636d       ldr      r3, [r4, #0x54]
00028d7a: 6e2e       cmp      r6, #0x6e
00028d7c: 6300       lsls     r3, r4, #1
00028d7e: 0000       movs     r0, r0
00028d80: 70b5       push     {r4, r5, r6, lr}
00028d82: 0023       movs     r3, #0
00028d84: 0d46       mov      r5, r1
00028d86: 0246       mov      r2, r0
00028d88: 40f20621   movw     r1, #0x206
00028d8c: 2c20       movs     r0, #0x2c
00028d8e: dff767fa   bl       #0x8260
00028d92: 1c22       movs     r2, #0x1c
00028d94: 0446       mov      r4, r0
00028d96: 1030       adds     r0, #0x10
00028d98: 2946       mov      r1, r5
00028d9a: d9f7c0fe   bl       #0x2b1e
00028d9e: 2046       mov      r0, r4
00028da0: bde87040   pop.w    {r4, r5, r6, lr}
00028da4: 39f0bbba   b.w      #0x6231e
00028da8: 70b5       push     {r4, r5, r6, lr}
00028daa: 0023       movs     r3, #0
00028dac: 0d46       mov      r5, r1
00028dae: 0246       mov      r2, r0
00028db0: 40f20521   movw     r1, #0x205
00028db4: 2c20       movs     r0, #0x2c
00028db6: dff753fa   bl       #0x8260
00028dba: 1c22       movs     r2, #0x1c
00028dbc: 0446       mov      r4, r0
00028dbe: 1030       adds     r0, #0x10
00028dc0: 2946       mov      r1, r5
00028dc2: d9f7acfe   bl       #0x2b1e
00028dc6: 2046       mov      r0, r4
00028dc8: bde87040   pop.w    {r4, r5, r6, lr}
00028dcc: 39f0a7ba   b.w      #0x6231e
00028dd0: 10b5       push     {r4, lr}
00028dd2: 0c46       mov      r4, r1
00028dd4: e7f7aefa   bl       #0x10334
00028dd8: 10b1       cbz      r0, #0x28de0
00028dda: 0128       cmp      r0, #1
00028ddc: 02d0       beq      #0x28de4
00028dde: 0ae0       b        #0x28df6

-- consumer_dispatch 0x2421c:0x24270
0002421c: 2de9fe4f   push.w   {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
00024220: 9046       mov      r8, r2
00024222: 344a       ldr      r2, [pc, #0xd0]
00024224: 8146       mov      sb, r0
00024226: 8a46       mov      sl, r1
00024228: 0027       movs     r7, #0
0002422a: 1d46       mov      r5, r3
0002422c: 02eb8906   add.w    r6, r2, sb, lsl #2
00024230: b8f10f0f   cmp.w    r8, #0xf
00024234: 06f5a046   add.w    r6, r6, #0x5000
00024238: 41d2       bhs      #0x242be
0002423a: dfe808f0   tbb      [pc, r8]
0002423e: 082e       cmp      r6, #8
00024240: 402e       cmp      r6, #0x40
00024242: 402e       cmp      r6, #0x40
00024244: 2e2e       cmp      r6, #0x2e
00024246: 2e0e       lsrs     r6, r5, #0x18
00024248: 0e0e       lsrs     r6, r1, #0x18
0002424a: 0e2e       cmp      r6, #0xe
0002424c: 0800       movs     r0, r1
0002424e: a97b       ldrb     r1, [r5, #0xe]
00024250: 1a46       mov      r2, r3
00024252: 4846       mov      r0, sb
00024254: fff7bcf8   bl       #0x233d0
00024258: 1de0       b        #0x24296
0002425a: 6868       ldr      r0, [r5, #4]
0002425c: c068       ldr      r0, [r0, #0xc]
0002425e: 0078       ldrb     r0, [r0]
00024260: 5528       cmp      r0, #0x55
00024262: 13d0       beq      #0x2428c
00024264: 1a46       mov      r2, r3
00024266: 4146       mov      r1, r8
00024268: 4846       mov      r0, sb
0002426a: fcf795fd   bl       #0x20d98
0002426e: 0400       movs     r4, r0
