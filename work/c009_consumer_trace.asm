00037864: 2de9f041   push.w   {r4, r5, r6, r7, r8, lr}
00037868: 0c46       mov      r4, r1
0003786a: e5f779fe   bl       #0x1d560
0003786e: 00f10e07   add.w    r7, r0, #0xe
00037872: 0546       mov      r5, r0
00037874: 0e22       movs     r2, #0xe
00037876: 3946       mov      r1, r7
00037878: 0834       adds     r4, #8
0003787a: cbf761fa   bl       #0x2d40
0003787e: 05f11c06   add.w    r6, r5, #0x1c
00037882: 3846       mov      r0, r7
00037884: 0e22       movs     r2, #0xe
00037886: 3146       mov      r1, r6
00037888: cbf75afa   bl       #0x2d40
0003788c: 05f12a07   add.w    r7, r5, #0x2a
00037890: 3046       mov      r0, r6
00037892: 0e22       movs     r2, #0xe
00037894: 3946       mov      r1, r7
00037896: cbf753fa   bl       #0x2d40
0003789a: 0e22       movs     r2, #0xe
0003789c: 3846       mov      r0, r7
0003789e: 2146       mov      r1, r4
000378a0: cbf74efa   bl       #0x2d40
000378a4: e088       ldrh     r0, [r4, #6]
000378a6: 4ff4806e   mov.w    lr, #0x400
000378aa: 2388       ldrh     r3, [r4]
000378ac: 401c       adds     r0, r0, #1
000378ae: 82b2       uxth     r2, r0
000378b0: 9c46       mov      ip, r3
000378b2: 501c       adds     r0, r2, #1
000378b4: 87b2       uxth     r7, r0
000378b6: a088       ldrh     r0, [r4, #4]
000378b8: 401c       adds     r0, r0, #1
000378ba: 81b2       uxth     r1, r0
000378bc: 481c       adds     r0, r1, #1
000378be: 86b2       uxth     r6, r0
000378c0: 6088       ldrh     r0, [r4, #2]
000378c2: 0a2a       cmp      r2, #0xa
000378c4: 09d3       blo      #0x378da
000378c6: 0a3a       subs     r2, #0xa
000378c8: 441c       adds     r4, r0, #1
000378ca: a4b2       uxth     r4, r4
000378cc: 92b2       uxth     r2, r2
000378ce: 7445       cmp      r4, lr
000378d0: 04d3       blo      #0x378dc
000378d2: a4f58064   sub.w    r4, r4, #0x400
000378d6: a4b2       uxth     r4, r4
000378d8: 00e0       b        #0x378dc
000378da: 0446       mov      r4, r0
000378dc: 0a2f       cmp      r7, #0xa
000378de: 0cd3       blo      #0x378fa
000378e0: 0a3f       subs     r7, #0xa
000378e2: 401c       adds     r0, r0, #1
000378e4: 80b2       uxth     r0, r0
000378e6: bfb2       uxth     r7, r7
000378e8: 7045       cmp      r0, lr
000378ea: 06d3       blo      #0x378fa
000378ec: a0f58060   sub.w    r0, r0, #0x400
000378f0: 03f1010c   add.w    ip, r3, #1
000378f4: 80b2       uxth     r0, r0
000378f6: 1ffa8cfc   uxth.w   ip, ip
000378fa: 4ff4205e   mov.w    lr, #0x2800
000378fe: 7145       cmp      r1, lr
00037900: 04d3       blo      #0x3790c
00037902: 5b1c       adds     r3, r3, #1
00037904: a1f52051   sub.w    r1, r1, #0x2800
00037908: 89b2       uxth     r1, r1
0003790a: 9bb2       uxth     r3, r3
0003790c: 7645       cmp      r6, lr
0003790e: 02d3       blo      #0x37916
00037910: a6f52056   sub.w    r6, r6, #0x2800
00037914: b6b2       uxth     r6, r6
00037916: 2b87       strh     r3, [r5, #0x38]
00037918: 6c87       strh     r4, [r5, #0x3a]
0003791a: 05f1380e   add.w    lr, r5, #0x38
0003791e: a987       strh     r1, [r5, #0x3c]
00037920: ea87       strh     r2, [r5, #0x3e]
00037922: a5f846c0   strh.w   ip, [r5, #0x46]
00037926: a5f84800   strh.w   r0, [r5, #0x48]
0003792a: a5f84a60   strh.w   r6, [r5, #0x4a]
0003792e: a5f84c70   strh.w   r7, [r5, #0x4c]
00037932: bde8f081   pop.w    {r4, r5, r6, r7, r8, pc}
00037936: 0000       movs     r0, r0
00037938: 00eb4001   add.w    r1, r0, r0, lsl #1
0003793c: 01ebc000   add.w    r0, r1, r0, lsl #3
00037940: 0349       ldr      r1, [pc, #0xc]
00037942: 01eb0010   add.w    r0, r1, r0, lsl #4
00037946: 0021       movs     r1, #0
00037948: a0f88410   strh.w   r1, [r0, #0x84]
0003794c: 7047       bx       lr
0003794e: 0000       movs     r0, r0
00037950: 908d       ldrh     r0, [r2, #0x2c]
00037952: 0420       movs     r0, #4
00037954: 00eb4001   add.w    r1, r0, r0, lsl #1
00037958: 01ebc000   add.w    r0, r1, r0, lsl #3
0003795c: 0249       ldr      r1, [pc, #8]
0003795e: 01eb0010   add.w    r0, r1, r0, lsl #4
00037962: 90f88a00   ldrb.w   r0, [r0, #0x8a]
00037966: 7047       bx       lr
00037968: 908d       ldrh     r0, [r2, #0x2c]
0003796a: 0420       movs     r0, #4
0003796c: 00eb4002   add.w    r2, r0, r0, lsl #1
00037970: 02ebc000   add.w    r0, r2, r0, lsl #3
00037974: 024a       ldr      r2, [pc, #8]
00037976: 02eb0010   add.w    r0, r2, r0, lsl #4
0003797a: 80f88a10   strb.w   r1, [r0, #0x8a]
0003797e: 7047       bx       lr
00037980: 908d       ldrh     r0, [r2, #0x2c]
00037982: 0420       movs     r0, #4
00037984: 2de9f041   push.w   {r4, r5, r6, r7, r8, lr}
00037988: 88b0       sub      sp, #0x20
0003798a: 1e46       mov      r6, r3
0003798c: 9046       mov      r8, r2
0003798e: 0c46       mov      r4, r1
00037990: 0546       mov      r5, r0
00037992: f3f76ffa   bl       #0x2ae74
00037996: 05eb4501   add.w    r1, r5, r5, lsl #1
0003799a: 184a       ldr      r2, [pc, #0x60]
0003799c: 2044       add      r0, r4
0003799e: 01ebc501   add.w    r1, r1, r5, lsl #3
000379a2: c078       ldrb     r0, [r0, #3]
000379a4: 02eb0117   add.w    r7, r2, r1, lsl #4
000379a8: 5c37       adds     r7, #0x5c
000379aa: 0228       cmp      r0, #2
000379ac: 23d1       bne      #0x379f6
000379ae: 002e       cmp      r6, #0
000379b0: 21d1       bne      #0x379f6
000379b2: 3819       adds     r0, r7, r4
000379b4: 90f82010   ldrb.w   r1, [r0, #0x20]
000379b8: c9b9       cbnz     r1, #0x379ee
000379ba: 0121       movs     r1, #1
000379bc: 80f82010   strb.w   r1, [r0, #0x20]
000379c0: 0096       str      r6, [sp]
000379c2: 0323       movs     r3, #3
000379c4: 0621       movs     r1, #6
000379c6: 2a46       mov      r2, r5
000379c8: cde90154   strd     r5, r4, [sp, #4]
000379cc: 45f26a00   movw     r0, #0x506a
000379d0: cef77af9   bl       #0x5cc8
000379d4: 40f20751   movw     r1, #0x507
000379d8: 0691       str      r1, [sp, #0x18]
000379da: 0821       movs     r1, #8
000379dc: adf81410   strh.w   r1, [sp, #0x14]
000379e0: 8df81750   strb.w   r5, [sp, #0x17]
000379e4: 03a8       add      r0, sp, #0xc
000379e6: 8df81640   strb.w   r4, [sp, #0x16]
000379ea: 0cf093fd   bl       #0x44514
000379ee: 07eb8401   add.w    r1, r7, r4, lsl #2
000379f2: 21f81860   strh.w   r6, [r1, r8, lsl #1]
000379f6: 08b0       add      sp, #0x20
000379f8: bde8f081   pop.w    {r4, r5, r6, r7, r8, pc}
000379fc: 908d       ldrh     r0, [r2, #0x2c]
000379fe: 0420       movs     r0, #4
00037a00: 70b5       push     {r4, r5, r6, lr}
00037a02: 0025       movs     r5, #0
00037a04: 0446       mov      r4, r0
00037a06: f3f735fa   bl       #0x2ae74
00037a0a: 04eb4402   add.w    r2, r4, r4, lsl #1
00037a0e: 0b4b       ldr      r3, [pc, #0x2c]
00037a10: 02ebc402   add.w    r2, r2, r4, lsl #3
00037a14: 0021       movs     r1, #0
00037a16: 03eb0212   add.w    r2, r3, r2, lsl #4
00037a1a: 4318       adds     r3, r0, r1
00037a1c: db78       ldrb     r3, [r3, #3]
00037a1e: 022b       cmp      r3, #2
00037a20: 04d1       bne      #0x37a2c
00037a22: 5318       adds     r3, r2, r1
00037a24: 93f87c30   ldrb.w   r3, [r3, #0x7c]
00037a28: 012b       cmp      r3, #1
00037a2a: 05d0       beq      #0x37a38
00037a2c: 491c       adds     r1, r1, #1
00037a2e: c9b2       uxtb     r1, r1
00037a30: 0829       cmp      r1, #8
00037a32: f2d3       blo      #0x37a1a
00037a34: 2846       mov      r0, r5
00037a36: 70bd       pop      {r4, r5, r6, pc}
00037a38: 0125       movs     r5, #1
00037a3a: fbe7       b        #0x37a34
00037a3c: 908d       ldrh     r0, [r2, #0x2c]
00037a3e: 0420       movs     r0, #4
00037a40: 30b5       push     {r4, r5, lr}
00037a42: 00eb4005   add.w    r5, r0, r0, lsl #1
00037a46: 124c       ldr      r4, [pc, #0x48]
00037a48: 05ebc000   add.w    r0, r5, r0, lsl #3
00037a4c: 0022       movs     r2, #0
00037a4e: 0223       movs     r3, #2
00037a50: 04eb0010   add.w    r0, r4, r0, lsl #4
00037a54: 61b1       cbz      r1, #0x37a70
00037a56: 0129       cmp      r1, #1
00037a58: 0ed0       beq      #0x37a78
00037a5a: 0229       cmp      r1, #2
00037a5c: 10d0       beq      #0x37a80
00037a5e: 0123       movs     r3, #1
00037a60: 0329       cmp      r1, #3
00037a62: 10d0       beq      #0x37a86
00037a64: 0429       cmp      r1, #4
00037a66: 02d1       bne      #0x37a6e
00037a68: 0370       strb     r3, [r0]
00037a6a: 8270       strb     r2, [r0, #2]
00037a6c: 4370       strb     r3, [r0, #1]
00037a6e: 30bd       pop      {r4, r5, pc}
00037a70: 0370       strb     r3, [r0]
00037a72: 0921       movs     r1, #9
00037a74: 4270       strb     r2, [r0, #1]
00037a76: 01e0       b        #0x37a7c
00037a78: 0a21       movs     r1, #0xa
00037a7a: 0370       strb     r3, [r0]
00037a7c: 8170       strb     r1, [r0, #2]
00037a7e: 30bd       pop      {r4, r5, pc}
00037a80: 0c21       movs     r1, #0xc
00037a82: 0370       strb     r3, [r0]
00037a84: fae7       b        #0x37a7c
00037a86: 0370       strb     r3, [r0]
00037a88: 8270       strb     r2, [r0, #2]
00037a8a: 4270       strb     r2, [r0, #1]
00037a8c: 30bd       pop      {r4, r5, pc}
00037a8e: 0000       movs     r0, r0
00037a90: 908d       ldrh     r0, [r2, #0x2c]
00037a92: 0420       movs     r0, #4
00037a94: 70b5       push     {r4, r5, r6, lr}
00037a96: 00eb4006   add.w    r6, r0, r0, lsl #1
00037a9a: 154a       ldr      r2, [pc, #0x54]
00037a9c: 06ebc000   add.w    r0, r6, r0, lsl #3
00037aa0: 0224       movs     r4, #2
00037aa2: 0b25       movs     r5, #0xb
00037aa4: 0023       movs     r3, #0
00037aa6: 0129       cmp      r1, #1
00037aa8: 02eb0010   add.w    r0, r2, r0, lsl #4
00037aac: 09d0       beq      #0x37ac2
00037aae: 0122       movs     r2, #1
00037ab0: 0229       cmp      r1, #2
00037ab2: 09d0       beq      #0x37ac8
00037ab4: 0329       cmp      r1, #3
00037ab6: 0bd0       beq      #0x37ad0
00037ab8: 0429       cmp      r1, #4
00037aba: 0dd0       beq      #0x37ad8
00037abc: 0529       cmp      r1, #5
00037abe: 12d0       beq      #0x37ae6
00037ac0: 0ee0       b        #0x37ae0
00037ac2: 0470       strb     r4, [r0]
00037ac4: 8570       strb     r5, [r0, #2]
00037ac6: 0be0       b        #0x37ae0
00037ac8: 0270       strb     r2, [r0]
00037aca: 4370       strb     r3, [r0, #1]
00037acc: 8370       strb     r3, [r0, #2]
00037ace: 07e0       b        #0x37ae0
00037ad0: 0270       strb     r2, [r0]
00037ad2: 4370       strb     r3, [r0, #1]
00037ad4: 8270       strb     r2, [r0, #2]
00037ad6: 03e0       b        #0x37ae0
00037ad8: 0470       strb     r4, [r0]
00037ada: 8570       strb     r5, [r0, #2]
00037adc: 80f88b20   strb.w   r2, [r0, #0x8b]
00037ae0: 80f88c30   strb.w   r3, [r0, #0x8c]
00037ae4: 70bd       pop      {r4, r5, r6, pc}
00037ae6: 0470       strb     r4, [r0]
00037ae8: 8570       strb     r5, [r0, #2]
00037aea: 80f88c20   strb.w   r2, [r0, #0x8c]
00037aee: 70bd       pop      {r4, r5, r6, pc}
00037af0: 908d       ldrh     r0, [r2, #0x2c]
00037af2: 0420       movs     r0, #4
00037af4: 2de9f04f   push.w   {r4, r5, r6, r7, r8, sb, sl, fp, lr}
00037af8: 8146       mov      sb, r0
00037afa: 73a0       adr      r0, #0x1cc
00037afc: 89b0       sub      sp, #0x24
00037afe: 0026       movs     r6, #0
00037b00: 0068       ldr      r0, [r0]
00037b02: 0890       str      r0, [sp, #0x20]
00037b04: 4846       mov      r0, sb
00037b06: f3f7b5f9   bl       #0x2ae74
00037b0a: 09eb4901   add.w    r1, sb, sb, lsl #1
00037b0e: 0546       mov      r5, r0
00037b10: 6e48       ldr      r0, [pc, #0x1b8]
00037b12: 01ebc901   add.w    r1, r1, sb, lsl #3
00037b16: 00eb011a   add.w    sl, r0, r1, lsl #4
00037b1a: 4846       mov      r0, sb
00037b1c: 0af15c04   add.w    r4, sl, #0x5c
00037b20: f5f759fc   bl       #0x2d3d6
00037b24: 0746       mov      r7, r0
00037b26: 0146       mov      r1, r0
00037b28: 4846       mov      r0, sb
00037b2a: f5f7b9fb   bl       #0x2d2a0
00037b2e: 3946       mov      r1, r7
00037b30: 0190       str      r0, [sp, #4]
00037b32: 4846       mov      r0, sb
00037b34: f5f706fb   bl       #0x2d144
00037b38: 0746       mov      r7, r0
00037b3a: 4846       mov      r0, sb
00037b3c: cdf745fa   bl       #0x4fca
00037b40: 0090       str      r0, [sp]
00037b42: 4846       mov      r0, sb
00037b44: f5f79cfb   bl       #0x2d280
00037b48: 8446       mov      ip, r0
00037b4a: 3b78       ldrb     r3, [r7]
00037b4c: 0020       movs     r0, #0
00037b4e: 40f2dc58   movw     r8, #0x5dc
00037b52: 08aa       add      r2, sp, #0x20
00037b54: 0746       mov      r7, r0
00037b56: 4ff4fa7b   mov.w    fp, #0x1f4
00037b5a: 0fe0       b        #0x37b7c
00037b5c: a97b       ldrb     r1, [r5, #0xe]
00037b5e: 0329       cmp      r1, #3
00037b60: 34f81010   ldrh.w   r1, [r4, r0, lsl #1]
00037b64: 02d0       beq      #0x37b6c
00037b66: 4145       cmp      r1, r8
00037b68: 02d3       blo      #0x37b70
00037b6a: 05e0       b        #0x37b78
00037b6c: 5945       cmp      r1, fp
00037b6e: 03d2       bhs      #0x37b78
00037b70: 491c       adds     r1, r1, #1
00037b72: 1754       strb     r7, [r2, r0]
00037b74: 24f81010   strh.w   r1, [r4, r0, lsl #1]
00037b78: 401c       adds     r0, r0, #1
00037b7a: c0b2       uxtb     r0, r0
00037b7c: 9842       cmp      r0, r3
00037b7e: edd3       blo      #0x37b5c
00037b80: 9cf80200   ldrb.w   r0, [ip, #2]
00037b84: 28b9       cbnz     r0, #0x37b92
00037b86: 0198       ldr      r0, [sp, #4]
00037b88: 0078       ldrb     r0, [r0]
00037b8a: 0328       cmp      r0, #3
00037b8c: 15d0       beq      #0x37bba
00037b8e: 0228       cmp      r0, #2
00037b90: 13d0       beq      #0x37bba
00037b92: ccf713ff   bl       #0x49bc
00037b96: 0128       cmp      r0, #1
00037b98: 0fd0       beq      #0x37bba
00037b9a: 0098       ldr      r0, [sp]
00037b9c: 0078       ldrb     r0, [r0]
00037b9e: 0128       cmp      r0, #1
00037ba0: 0bd0       beq      #0x37bba
00037ba2: 208d       ldrh     r0, [r4, #0x28]
00037ba4: b0f5fa6f   cmp.w    r0, #0x7d0
00037ba8: 02d2       bhs      #0x37bb0
00037baa: 0026       movs     r6, #0
00037bac: 401c       adds     r0, r0, #1
00037bae: 2085       strh     r0, [r4, #0x28]
00037bb0: 9df82000   ldrb.w   r0, [sp, #0x20]
00037bb4: 0128       cmp      r0, #1
00037bb6: 02d0       beq      #0x37bbe
00037bb8: 05e0       b        #0x37bc6
00037bba: 0026       movs     r6, #0
00037bbc: f8e7       b        #0x37bb0
00037bbe: 9df82100   ldrb.w   r0, [sp, #0x21]
00037bc2: 0128       cmp      r0, #1
00037bc4: 0fd0       beq      #0x37be6
00037bc6: 94f82f00   ldrb.w   r0, [r4, #0x2f]
00037bca: 0128       cmp      r0, #1
00037bcc: 05d1       bne      #0x37bda
00037bce: a08d       ldrh     r0, [r4, #0x2c]
00037bd0: 0528       cmp      r0, #5
00037bd2: 02d2       bhs      #0x37bda
00037bd4: 608d       ldrh     r0, [r4, #0x2a]
00037bd6: fa28       cmp      r0, #0xfa
00037bd8: 05d2       bhs      #0x37be6
00037bda: 94f83100   ldrb.w   r0, [r4, #0x31]
00037bde: 0128       cmp      r0, #1
00037be0: 01d0       beq      #0x37be6
00037be2: 002e       cmp      r6, #0
00037be4: 6dd0       beq      #0x37cc2
00037be6: 3a48       ldr      r0, [pc, #0xe8]
00037be8: 90f81201   ldrb.w   r0, [r0, #0x112]
00037bec: 0028       cmp      r0, #0
00037bee: 68d1       bne      #0x37cc2
00037bf0: 3848       ldr      r0, [pc, #0xe0]
00037bf2: 0078       ldrb     r0, [r0]
00037bf4: c006       lsls     r0, r0, #0x1b
00037bf6: 64d4       bmi      #0x37cc2
00037bf8: a87b       ldrb     r0, [r5, #0xe]
00037bfa: 4ff00108   mov.w    r8, #1
00037bfe: 0328       cmp      r0, #3
