000355f0: 00f01f00   and      r0, r0, #0x1f
000355f4: 0249       ldr      r1, [pc, #8]
000355f6: 00eb4000   add.w    r0, r0, r0, lsl #1
000355fa: 01eb0010   add.w    r0, r1, r0, lsl #4
000355fe: 7047       bx       lr
00035600: 10e7       b        #0x35424
00035602: 0720       movs     r0, #7
00035604: 0249       ldr      r1, [pc, #8]
00035606: 4868       ldr      r0, [r1, #4]
00035608: 401c       adds     r0, r0, #1
0003560a: 4860       str      r0, [r1, #4]
0003560c: 7047       bx       lr
0003560e: 0000       movs     r0, r0
00035610: 1c50       str      r4, [r3, r0]
00035612: 0020       movs     r0, #0
00035614: 2de9f843   push.w   {r3, r4, r5, r6, r7, r8, sb, lr}
00035618: 0446       mov      r4, r0
0003561a: 0e46       mov      r6, r1
0003561c: 08a8       add      r0, sp, #0x20
0003561e: 91f84310   ldrb.w   r1, [r1, #0x43]
00035622: 90e88012   ldm.w    r0, {r7, sb, ip}
00035626: 39b9       cbnz     r1, #0x35638
00035628: 6078       ldrb     r0, [r4, #1]
0003562a: 96f83a50   ldrb.w   r5, [r6, #0x3a]
0003562e: a842       cmp      r0, r5
00035630: 02d3       blo      #0x35638
00035632: 307e       ldrb     r0, [r6, #0x18]
00035634: 0228       cmp      r0, #2
00035636: 0cd0       beq      #0x35652
00035638: 307f       ldrb     r0, [r6, #0x1c]
0003563a: 0228       cmp      r0, #2
0003563c: 09d0       beq      #0x35652
0003563e: 0025       movs     r5, #0
00035640: 4ff00108   mov.w    r8, #1
00035644: 0028       cmp      r0, #0
00035646: 2078       ldrb     r0, [r4]
00035648: 05d0       beq      #0x35656
0003564a: 0128       cmp      r0, #1
0003564c: 16d0       beq      #0x3567c
0003564e: 012a       cmp      r2, #1
00035650: 06d1       bne      #0x35660
00035652: 0125       movs     r5, #1
00035654: 4ce0       b        #0x356f0
00035656: 0128       cmp      r0, #1
00035658: 0bd0       beq      #0x35672
0003565a: a078       ldrb     r0, [r4, #2]
0003565c: 9042       cmp      r0, r2
0003565e: 0bd1       bne      #0x35678
00035660: 207a       ldrb     r0, [r4, #8]
00035662: 0025       movs     r5, #0
00035664: 96f82020   ldrb.w   r2, [r6, #0x20]
00035668: 9042       cmp      r0, r2
0003566a: 0cd0       beq      #0x35686
0003566c: 0125       movs     r5, #1
0003566e: 2846       mov      r0, r5
00035670: 36e0       b        #0x356e0
00035672: 2570       strb     r5, [r4]
00035674: a270       strb     r2, [r4, #2]
00035676: 02e0       b        #0x3567e
00035678: a270       strb     r2, [r4, #2]
0003567a: eae7       b        #0x35652
0003567c: 2570       strb     r5, [r4]
0003567e: 0125       movs     r5, #1
00035680: 8cf80080   strb.w   r8, [ip]
00035684: 34e0       b        #0x356f0
00035686: f07e       ldrb     r0, [r6, #0x1b]
00035688: 08b1       cbz      r0, #0x3568e
0003568a: 072b       cmp      r3, #7
0003568c: 06d1       bne      #0x3569c
0003568e: 2369       ldr      r3, [r4, #0x10]
00035690: 4b45       cmp      r3, sb
00035692: 02d0       beq      #0x3569a
00035694: 0125       movs     r5, #1
00035696: 0220       movs     r0, #2
00035698: 22e0       b        #0x356e0
0003569a: 10b1       cbz      r0, #0x356a2
0003569c: 0128       cmp      r0, #1
0003569e: 07d0       beq      #0x356b0
000356a0: 0de0       b        #0x356be
000356a2: 94f90300   ldrsb.w  r0, [r4, #3]
000356a6: b842       cmp      r0, r7
000356a8: 09d0       beq      #0x356be
000356aa: 0125       movs     r5, #1
000356ac: 0320       movs     r0, #3
000356ae: 17e0       b        #0x356e0
000356b0: 94f90300   ldrsb.w  r0, [r4, #3]
000356b4: 0a46       mov      r2, r1
000356b6: 3946       mov      r1, r7
000356b8: 00f0c6fc   bl       #0x36048
000356bc: d8b1       cbz      r0, #0x356f6
000356be: f279       ldrb     r2, [r6, #7]
000356c0: 0e49       ldr      r1, [pc, #0x38]
000356c2: e068       ldr      r0, [r4, #0xc]
000356c4: 01eb8201   add.w    r1, r1, r2, lsl #2
000356c8: 401c       adds     r0, r0, #1
000356ca: ca69       ldr      r2, [r1, #0x1c]
000356cc: 9042       cmp      r0, r2
000356ce: 03d1       bne      #0x356d8
000356d0: a369       ldr      r3, [r4, #0x18]
000356d2: 4968       ldr      r1, [r1, #4]
000356d4: 8b42       cmp      r3, r1
000356d6: 01d3       blo      #0x356dc
000356d8: 9042       cmp      r0, r2
000356da: 09d2       bhs      #0x356f0
000356dc: 0125       movs     r5, #1
000356de: 0520       movs     r0, #5
000356e0: 0090       str      r0, [sp]
000356e2: 327a       ldrb     r2, [r6, #8]
000356e4: 0123       movs     r3, #1
000356e6: 0321       movs     r1, #3
000356e8: 46f23600   movw     r0, #0x6036
000356ec: d0f7ecfa   bl       #0x5cc8
000356f0: 2846       mov      r0, r5
000356f2: bde8f883   pop.w    {r3, r4, r5, r6, r7, r8, sb, pc}
000356f6: 0125       movs     r5, #1
000356f8: 0420       movs     r0, #4
000356fa: f1e7       b        #0x356e0
000356fc: 10b0       add      sp, #0x40
000356fe: 0720       movs     r0, #7
00035700: 10b5       push     {r4, lr}
00035702: 1346       mov      r3, r2
00035704: 027e       ldrb     r2, [r0, #0x18]
00035706: 0024       movs     r4, #0
00035708: 012a       cmp      r2, #1
0003570a: 10d1       bne      #0x3572e
0003570c: 4a1c       adds     r2, r1, #1
0003570e: 0ed1       bne      #0x3572e
00035710: 90f84320   ldrb.w   r2, [r0, #0x43]
00035714: 52b1       cbz      r2, #0x3572c
00035716: 0a46       mov      r2, r1
00035718: 1946       mov      r1, r3
0003571a: fff719ff   bl       #0x35550
0003571e: 0549       ldr      r1, [pc, #0x14]
00035720: 01eb4010   add.w    r0, r1, r0, lsl #5
00035724: 0178       ldrb     r1, [r0]
00035726: 11b9       cbnz     r1, #0x3572e
00035728: 4079       ldrb     r0, [r0, #5]
0003572a: 00b9       cbnz     r0, #0x3572e
0003572c: 0124       movs     r4, #1
0003572e: 2046       mov      r0, r4
00035730: 10bd       pop      {r4, pc}
00035732: 0000       movs     r0, r0
00035734: 20db       blt      #0x35778
00035736: 0720       movs     r0, #7
00035738: 0148       ldr      r0, [pc, #4]
0003573a: 2421       movs     r1, #0x24
0003573c: cdf77fbb   b.w      #0x2e3e
00035740: 44b0       add      sp, #0x110
00035742: 0720       movs     r0, #7
00035744: 2de9f047   push.w   {r4, r5, r6, r7, r8, sb, sl, lr}
00035748: 534d       ldr      r5, [pc, #0x14c]
0003574a: 98b0       sub      sp, #0x60
0003574c: 0024       movs     r4, #0
0003574e: 2f7b       ldrb     r7, [r5, #0xc]
00035750: 1794       str      r4, [sp, #0x5c]
00035752: 3846       mov      r0, r7
00035754: f9f79efc   bl       #0x2f094
00035758: 0646       mov      r6, r0
0003575a: ecf72ffa   bl       #0x21bbc
0003575e: 8246       mov      sl, r0
00035760: 3846       mov      r0, r7
00035762: cff75df9   bl       #0x4a20
00035766: 40b1       cbz      r0, #0x3577a
00035768: 3846       mov      r0, r7
0003576a: cff759f9   bl       #0x4a20
0003576e: 0128       cmp      r0, #1
00035770: 7ed1       bne      #0x35870
00035772: 2846       mov      r0, r5
00035774: 807c       ldrb     r0, [r0, #0x12]
00035776: 0128       cmp      r0, #1
00035778: 7ad1       bne      #0x35870
0003577a: 287c       ldrb     r0, [r5, #0x10]
0003577c: 0128       cmp      r0, #1
0003577e: 77d1       bne      #0x35870
00035780: 687c       ldrb     r0, [r5, #0x11]
00035782: 0128       cmp      r0, #1
00035784: 74d1       bne      #0x35870
00035786: 2c74       strb     r4, [r5, #0x10]
00035788: 4021       movs     r1, #0x40
0003578a: 40f60519   movw     sb, #0x905
0003578e: 6c74       strb     r4, [r5, #0x11]
00035790: 8846       mov      r8, r1
00035792: 4a46       mov      r2, sb
00035794: ac74       strb     r4, [r5, #0x12]
00035796: cbf72bff   bl       #0x15f0
0003579a: 1790       str      r0, [sp, #0x5c]
0003579c: 0521       movs     r1, #5
0003579e: c0f80480   str.w    r8, [r0, #4]
000357a2: 0446       mov      r4, r0
000357a4: c0f80090   str.w    sb, [r0]
000357a8: 1022       movs     r2, #0x10
000357aa: c0f80c90   str.w    sb, [r0, #0xc]
000357ae: 8172       strb     r1, [r0, #0xa]
000357b0: 80f82e10   strb.w   r1, [r0, #0x2e]
000357b4: 3821       movs     r1, #0x38
000357b6: 0181       strh     r1, [r0, #8]
000357b8: c772       strb     r7, [r0, #0xb]
000357ba: 2989       ldrh     r1, [r5, #8]
000357bc: 0161       str      r1, [r0, #0x10]
000357be: 0121       movs     r1, #1
000357c0: 8175       strb     r1, [r0, #0x16]
000357c2: a97b       ldrb     r1, [r5, #0xe]
000357c4: 4175       strb     r1, [r0, #0x15]
000357c6: 04f13000   add.w    r0, r4, #0x30
000357ca: e97b       ldrb     r1, [r5, #0xf]
000357cc: 2175       strb     r1, [r4, #0x14]
000357ce: 697b       ldrb     r1, [r5, #0xd]
000357d0: e175       strb     r1, [r4, #0x17]
000357d2: 2968       ldr      r1, [r5]
000357d4: a161       str      r1, [r4, #0x18]
000357d6: 6968       ldr      r1, [r5, #4]
000357d8: e161       str      r1, [r4, #0x1c]
000357da: 05f11301   add.w    r1, r5, #0x13
000357de: cdf7affa   bl       #0x2d40
000357e2: 96f86810   ldrb.w   r1, [r6, #0x68]
000357e6: 84f82a10   strb.w   r1, [r4, #0x2a]
000357ea: b6f86a10   ldrh.w   r1, [r6, #0x6a]
000357ee: 2185       strh     r1, [r4, #0x28]
000357f0: daf80810   ldr.w    r1, [sl, #8]
000357f4: 6162       str      r1, [r4, #0x24]
000357f6: 94f83600   ldrb.w   r0, [r4, #0x36]
000357fa: 10b9       cbnz     r0, #0x35802
000357fc: 2046       mov      r0, r4
000357fe: 0ef089fe   bl       #0x44514
00035802: 1798       ldr      r0, [sp, #0x5c]
00035804: 10b1       cbz      r0, #0x3580c
00035806: 17a8       add      r0, sp, #0x5c
00035808: cbf740fb   bl       #0xe8c
0003580c: 606a       ldr      r0, [r4, #0x24]
0003580e: 03ad       add      r5, sp, #0xc
00035810: b4f92830   ldrsh.w  r3, [r4, #0x28]
00035814: b27c       ldrb     r2, [r6, #0x12]
00035816: 010c       lsrs     r1, r0, #0x10
00035818: 80b2       uxth     r0, r0
0003581a: cde91501   strd     r0, r1, [sp, #0x54]
0003581e: cde91323   strd     r2, r3, [sp, #0x4c]
00035822: a069       ldr      r0, [r4, #0x18]
00035824: 2389       ldrh     r3, [r4, #8]
00035826: 82b2       uxth     r2, r0
00035828: 010c       lsrs     r1, r0, #0x10
0003582a: e07d       ldrb     r0, [r4, #0x17]
0003582c: cde91121   strd     r2, r1, [sp, #0x44]
00035830: cde90f03   strd     r0, r3, [sp, #0x3c]
00035834: e069       ldr      r0, [r4, #0x1c]
00035836: 94f82e10   ldrb.w   r1, [r4, #0x2e]
0003583a: 94f92a20   ldrsb.w  r2, [r4, #0x2a]
0003583e: 030c       lsrs     r3, r0, #0x10
00035840: 80b2       uxth     r0, r0
00035842: cde90d21   strd     r2, r1, [sp, #0x34]
00035846: cde90b03   strd     r0, r3, [sp, #0x2c]
0003584a: 217d       ldrb     r1, [r4, #0x14]
0003584c: a27d       ldrb     r2, [r4, #0x16]
0003584e: 7368       ldr      r3, [r6, #4]
00035850: 607d       ldrb     r0, [r4, #0x15]
00035852: cde90901   strd     r0, r1, [sp, #0x24]
00035856: c3f3c453   ubfx     r3, r3, #0x17, #5
0003585a: cde90732   strd     r3, r2, [sp, #0x1c]
0003585e: 94f83e30   ldrb.w   r3, [r4, #0x3e]
00035862: 94f83d20   ldrb.w   r2, [r4, #0x3d]
00035866: 94f83c10   ldrb.w   r1, [r4, #0x3c]
0003586a: 94f83b00   ldrb.w   r0, [r4, #0x3b]
0003586e: 00e0       b        #0x35872
00035870: 0fe0       b        #0x35892
00035872: 85e80f00   stm.w    r5, {r0, r1, r2, r3}
00035876: 94f83a20   ldrb.w   r2, [r4, #0x3a]
0003587a: 1723       movs     r3, #0x17
0003587c: a18e       ldrh     r1, [r4, #0x34]
0003587e: 94f83600   ldrb.w   r0, [r4, #0x36]
00035882: 8de80700   stm.w    sp, {r0, r1, r2}
00035886: 0621       movs     r1, #6
00035888: 3a46       mov      r2, r7
0003588a: 45f2cc00   movw     r0, #0x50cc
0003588e: d0f71bfa   bl       #0x5cc8
00035892: 18b0       add      sp, #0x60
00035894: bde8f087   pop.w    {r4, r5, r6, r7, r8, sb, sl, pc}
00035898: 44b0       add      sp, #0x110
0003589a: 0720       movs     r0, #7
0003589c: 2de9f047   push.w   {r4, r5, r6, r7, r8, sb, sl, lr}
000358a0: 1d46       mov      r5, r3
000358a2: 1746       mov      r7, r2
000358a4: 8846       mov      r8, r1
000358a6: 8146       mov      sb, r0
000358a8: dde90864   ldrd     r6, r4, [sp, #0x20]
000358ac: ddf828a0   ldr.w    sl, [sp, #0x28]
000358b0: a179       ldrb     r1, [r4, #6]
000358b2: 2078       ldrb     r0, [r4]
000358b4: 0bf0acfa   bl       #0x40e10
000358b8: e219       adds     r2, r4, r7
000358ba: b8f1010f   cmp.w    r8, #1
000358be: 0aeb0901   add.w    r1, sl, sb
000358c2: 05d0       beq      #0x358d0
000358c4: 15fb0863   smlabb   r3, r5, r8, r6
000358c8: 927a       ldrb     r2, [r2, #0xa]
000358ca: 2ab1       cbz      r2, #0x358d8
000358cc: 0322       movs     r2, #3
000358ce: 04e0       b        #0x358da
000358d0: 137a       ldrb     r3, [r2, #8]
000358d2: 15fb0363   smlabb   r3, r5, r3, r6
000358d6: f7e7       b        #0x358c8
000358d8: 0122       movs     r2, #1
000358da: 5343       muls     r3, r2, r3
000358dc: 0228       cmp      r0, #2
000358de: 81f83e30   strb.w   r3, [r1, #0x3e]
000358e2: 0ed1       bne      #0x35902
000358e4: 012f       cmp      r7, #1
000358e6: 0cd1       bne      #0x35902
000358e8: dab2       uxtb     r2, r3
000358ea: 637a       ldrb     r3, [r4, #9]
000358ec: e07a       ldrb     r0, [r4, #0xb]
000358ee: 15fb0363   smlabb   r3, r5, r3, r6
000358f2: 08b1       cbz      r0, #0x358f8
000358f4: 0320       movs     r0, #3
000358f6: 00e0       b        #0x358fa
000358f8: 0120       movs     r0, #1
000358fa: 03fb0020   mla      r0, r3, r0, r2
000358fe: 81f83e00   strb.w   r0, [r1, #0x3e]
00035902: 91f83e00   ldrb.w   r0, [r1, #0x3e]
00035906: 6028       cmp      r0, #0x60
00035908: 09d9       bls      #0x3591e
0003590a: bde8f047   pop.w    {r4, r5, r6, r7, r8, sb, sl, lr}
0003590e: 0021       movs     r1, #0
00035910: 40f6e523   movw     r3, #0xae5
00035914: 0120       movs     r0, #1
00035916: 4ff40d72   mov.w    r2, #0x234
0003591a: 0ff099b8   b.w      #0x44a50
0003591e: bde8f087   pop.w    {r4, r5, r6, r7, r8, sb, sl, pc}
00035922: 0000       movs     r0, r0
