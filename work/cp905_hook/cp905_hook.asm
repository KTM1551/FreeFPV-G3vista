
cp905_hook.elf:     file format elf32-littlearm


Disassembly of section .text:

0006e500 <cp905_capture_hook>:
   6e500:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
   6e504:	4c4b      	ldr	r4, [pc, #300]	@ (6e634 <cp905_capture_hook+0x134>)
   6e506:	4606      	mov	r6, r0
   6e508:	460d      	mov	r5, r1
   6e50a:	6fa3      	ldr	r3, [r4, #120]	@ 0x78
   6e50c:	3301      	adds	r3, #1
   6e50e:	67a3      	str	r3, [r4, #120]	@ 0x78
   6e510:	f8d0 a000 	ldr.w	sl, [r0]
   6e514:	f8b0 8004 	ldrh.w	r8, [r0, #4]
   6e518:	6f63      	ldr	r3, [r4, #116]	@ 0x74
   6e51a:	2b00      	cmp	r3, #0
   6e51c:	f040 8083 	bne.w	6e626 <cp905_capture_hook+0x126>
   6e520:	f10a 420d 	add.w	r2, sl, #2365587456	@ 0x8d000000
   6e524:	f5b2 0f80 	cmp.w	r2, #4194304	@ 0x400000
   6e528:	d27d      	bcs.n	6e626 <cp905_capture_hook+0x126>
   6e52a:	f1b8 0f00 	cmp.w	r8, #0
   6e52e:	d07a      	beq.n	6e626 <cp905_capture_hook+0x126>
   6e530:	f5b8 4fc0 	cmp.w	r8, #24576	@ 0x6000
   6e534:	46c3      	mov	fp, r8
   6e536:	f241 02e3 	movw	r2, #4323	@ 0x10e3
   6e53a:	9301      	str	r3, [sp, #4]
   6e53c:	bf28      	it	cs
   6e53e:	f44f 4bc0 	movcs.w	fp, #24576	@ 0x6000
   6e542:	2001      	movs	r0, #1
   6e544:	f10b 090f 	add.w	r9, fp, #15
   6e548:	f029 090f 	bic.w	r9, r9, #15
   6e54c:	f509 5180 	add.w	r1, r9, #4096	@ 0x1000
   6e550:	9100      	str	r1, [sp, #0]
   6e552:	4790      	blx	r2
   6e554:	9b01      	ldr	r3, [sp, #4]
   6e556:	4a38      	ldr	r2, [pc, #224]	@ (6e638 <cp905_capture_hook+0x138>)
   6e558:	4607      	mov	r7, r0
   6e55a:	9900      	ldr	r1, [sp, #0]
   6e55c:	2800      	cmp	r0, #0
   6e55e:	bf18      	it	ne
   6e560:	465b      	movne	r3, fp
   6e562:	6722      	str	r2, [r4, #112]	@ 0x70
   6e564:	f5b8 4fc0 	cmp.w	r8, #24576	@ 0x6000
   6e568:	f04f 0201 	mov.w	r2, #1
   6e56c:	6762      	str	r2, [r4, #116]	@ 0x74
   6e56e:	f04f 0210 	mov.w	r2, #16
   6e572:	67e0      	str	r0, [r4, #124]	@ 0x7c
   6e574:	f8c4 1080 	str.w	r1, [r4, #128]	@ 0x80
   6e578:	4631      	mov	r1, r6
   6e57a:	f8c4 a084 	str.w	sl, [r4, #132]	@ 0x84
   6e57e:	f8c4 8088 	str.w	r8, [r4, #136]	@ 0x88
   6e582:	f8c4 308c 	str.w	r3, [r4, #140]	@ 0x8c
   6e586:	bf94      	ite	ls
   6e588:	2300      	movls	r3, #0
   6e58a:	2301      	movhi	r3, #1
   6e58c:	482b      	ldr	r0, [pc, #172]	@ (6e63c <cp905_capture_hook+0x13c>)
   6e58e:	f8c4 5094 	str.w	r5, [r4, #148]	@ 0x94
   6e592:	f8c4 60a4 	str.w	r6, [r4, #164]	@ 0xa4
   6e596:	f8c4 30a8 	str.w	r3, [r4, #168]	@ 0xa8
   6e59a:	f000 f855 	bl	6e648 <copy_bytes>
   6e59e:	2220      	movs	r2, #32
   6e5a0:	4629      	mov	r1, r5
   6e5a2:	3010      	adds	r0, #16
   6e5a4:	f000 f850 	bl	6e648 <copy_bytes>
   6e5a8:	b127      	cbz	r7, 6e5b4 <cp905_capture_hook+0xb4>
   6e5aa:	465a      	mov	r2, fp
   6e5ac:	4651      	mov	r1, sl
   6e5ae:	4638      	mov	r0, r7
   6e5b0:	f000 f84a 	bl	6e648 <copy_bytes>
   6e5b4:	f3bf 8f4f 	dsb	sy
   6e5b8:	f3bf 8f6f 	isb	sy
   6e5bc:	4b20      	ldr	r3, [pc, #128]	@ (6e640 <cp905_capture_hook+0x140>)
   6e5be:	4629      	mov	r1, r5
   6e5c0:	4630      	mov	r0, r6
   6e5c2:	4798      	blx	r3
   6e5c4:	2220      	movs	r2, #32
   6e5c6:	4629      	mov	r1, r5
   6e5c8:	f8c4 0090 	str.w	r0, [r4, #144]	@ 0x90
   6e5cc:	4606      	mov	r6, r0
   6e5ce:	481d      	ldr	r0, [pc, #116]	@ (6e644 <cp905_capture_hook+0x144>)
   6e5d0:	f000 f83a 	bl	6e648 <copy_bytes>
   6e5d4:	69e9      	ldr	r1, [r5, #28]
   6e5d6:	792b      	ldrb	r3, [r5, #4]
   6e5d8:	796a      	ldrb	r2, [r5, #5]
   6e5da:	f8c4 1098 	str.w	r1, [r4, #152]	@ 0x98
   6e5de:	4293      	cmp	r3, r2
   6e5e0:	bf38      	it	cc
   6e5e2:	4613      	movcc	r3, r2
   6e5e4:	2200      	movs	r2, #0
   6e5e6:	f8c4 309c 	str.w	r3, [r4, #156]	@ 0x9c
   6e5ea:	f8c4 20a0 	str.w	r2, [r4, #160]	@ 0xa0
   6e5ee:	b167      	cbz	r7, 6e60a <cp905_capture_hook+0x10a>
   6e5f0:	f101 4260 	add.w	r2, r1, #3758096384	@ 0xe0000000
   6e5f4:	f5b2 1f80 	cmp.w	r2, #1048576	@ 0x100000
   6e5f8:	d207      	bcs.n	6e60a <cp905_capture_hook+0x10a>
   6e5fa:	011a      	lsls	r2, r3, #4
   6e5fc:	b12b      	cbz	r3, 6e60a <cp905_capture_hook+0x10a>
   6e5fe:	eb07 0009 	add.w	r0, r7, r9
   6e602:	f000 f821 	bl	6e648 <copy_bytes>
   6e606:	f8c4 20a0 	str.w	r2, [r4, #160]	@ 0xa0
   6e60a:	f3bf 8f4f 	dsb	sy
   6e60e:	f3bf 8f6f 	isb	sy
   6e612:	2302      	movs	r3, #2
   6e614:	6763      	str	r3, [r4, #116]	@ 0x74
   6e616:	f3bf 8f4f 	dsb	sy
   6e61a:	f3bf 8f6f 	isb	sy
   6e61e:	4630      	mov	r0, r6
   6e620:	b003      	add	sp, #12
   6e622:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
   6e626:	4629      	mov	r1, r5
   6e628:	4630      	mov	r0, r6
   6e62a:	4b05      	ldr	r3, [pc, #20]	@ (6e640 <cp905_capture_hook+0x140>)
   6e62c:	b003      	add	sp, #12
   6e62e:	e8bd 4ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
   6e632:	4718      	bx	r3
   6e634:	733d7500 	.word	0x733d7500
   6e638:	3930354f 	.word	0x3930354f
   6e63c:	733d75ac 	.word	0x733d75ac
   6e640:	00022519 	.word	0x00022519
   6e644:	733d75dc 	.word	0x733d75dc

0006e648 <copy_bytes>:
   6e648:	2300      	movs	r3, #0
   6e64a:	b510      	push	{r4, lr}
   6e64c:	4293      	cmp	r3, r2
   6e64e:	d100      	bne.n	6e652 <copy_bytes+0xa>
   6e650:	bd10      	pop	{r4, pc}
   6e652:	5ccc      	ldrb	r4, [r1, r3]
   6e654:	54c4      	strb	r4, [r0, r3]
   6e656:	3301      	adds	r3, #1
   6e658:	e7f8      	b.n	6e64c <copy_bytes+0x4>
