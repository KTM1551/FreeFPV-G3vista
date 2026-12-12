
work/g3-sparrow2-plaintext-20261210T200248Z/l1c_BLLK.bin:     file format binary


Disassembly of section .data:

00024d0c <.data+0x24d0c>:
   24d0c:	e92d 4fff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
   24d10:	b095      	sub	sp, #84	@ 0x54
   24d12:	4692      	mov	sl, r2
   24d14:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24d16:	f7df ff41 	bl	0x4b9c
   24d1a:	2500      	movs	r5, #0
   24d1c:	4604      	mov	r4, r0
   24d1e:	46ab      	mov	fp, r5
   24d20:	950d      	str	r5, [sp, #52]	@ 0x34
   24d22:	f8ad 5038 	strh.w	r5, [sp, #56]	@ 0x38
   24d26:	950f      	str	r5, [sp, #60]	@ 0x3c
   24d28:	49fe      	ldr	r1, [pc, #1016]	@ (0x25124)
   24d2a:	f10a 061c 	add.w	r6, sl, #28
   24d2e:	9510      	str	r5, [sp, #64]	@ 0x40
   24d30:	f8ca 1004 	str.w	r1, [sl, #4]
   24d34:	72f5      	strb	r5, [r6, #11]
   24d36:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24d38:	f008 fbaa 	bl	0x2d490
   24d3c:	9013      	str	r0, [sp, #76]	@ 0x4c
   24d3e:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24d40:	f008 fa9e 	bl	0x2d280
   24d44:	4601      	mov	r1, r0
   24d46:	2001      	movs	r0, #1
   24d48:	7370      	strb	r0, [r6, #13]
   24d4a:	73b0      	strb	r0, [r6, #14]
   24d4c:	73f5      	strb	r5, [r6, #15]
   24d4e:	74f5      	strb	r5, [r6, #19]
   24d50:	f886 00e0 	strb.w	r0, [r6, #224]	@ 0xe0
   24d54:	f886 50f3 	strb.w	r5, [r6, #243]	@ 0xf3
   24d58:	f886 50f8 	strb.w	r5, [r6, #248]	@ 0xf8
   24d5c:	f88d 0034 	strb.w	r0, [sp, #52]	@ 0x34
   24d60:	f88d 5035 	strb.w	r5, [sp, #53]	@ 0x35
   24d64:	7808      	ldrb	r0, [r1, #0]
   24d66:	9012      	str	r0, [sp, #72]	@ 0x48
   24d68:	f018 ff86 	bl	0x3dc78
   24d6c:	9011      	str	r0, [sp, #68]	@ 0x44
   24d6e:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24d70:	f018 ff7c 	bl	0x3dc6c
   24d74:	b140      	cbz	r0, 0x24d88
   24d76:	2001      	movs	r0, #1
   24d78:	9010      	str	r0, [sp, #64]	@ 0x40
   24d7a:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24d7c:	f018 ff76 	bl	0x3dc6c
   24d80:	2806      	cmp	r0, #6
   24d82:	d001      	beq.n	0x24d88
   24d84:	f04f 0b01 	mov.w	fp, #1
   24d88:	f04f 0900 	mov.w	r9, #0
   24d8c:	a80d      	add	r0, sp, #52	@ 0x34
   24d8e:	4649      	mov	r1, r9
   24d90:	f810 0009 	ldrb.w	r0, [r0, r9]
   24d94:	2800      	cmp	r0, #0
   24d96:	d07d      	beq.n	0x24e94
   24d98:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24d9a:	f007 fd0b 	bl	0x2c7b4
   24d9e:	4680      	mov	r8, r0
   24da0:	eb06 0708 	add.w	r7, r6, r8
   24da4:	2101      	movs	r1, #1
   24da6:	2500      	movs	r5, #0
   24da8:	71f9      	strb	r1, [r7, #7]
   24daa:	f44f 7020 	mov.w	r0, #640	@ 0x280
   24dae:	f887 9009 	strb.w	r9, [r7, #9]
   24db2:	f887 52ee 	strb.w	r5, [r7, #750]	@ 0x2ee
   24db6:	f887 52f0 	strb.w	r5, [r7, #752]	@ 0x2f0
   24dba:	f8da 1254 	ldr.w	r1, [sl, #596]	@ 0x254
   24dbe:	fbb1 f2f0 	udiv	r2, r1, r0
   24dc2:	fb00 1012 	mls	r0, r0, r2, r1
   24dc6:	900f      	str	r0, [sp, #60]	@ 0x3c
   24dc8:	9811      	ldr	r0, [sp, #68]	@ 0x44
   24dca:	88c1      	ldrh	r1, [r0, #6]
   24dcc:	980f      	ldr	r0, [sp, #60]	@ 0x3c
   24dce:	4281      	cmp	r1, r0
   24dd0:	d11b      	bne.n	0x24e0a
   24dd2:	9810      	ldr	r0, [sp, #64]	@ 0x40
   24dd4:	b950      	cbnz	r0, 0x24dec
   24dd6:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24dd8:	f000 fa1a 	bl	0x25210
   24ddc:	eb04 0040 	add.w	r0, r4, r0, lsl #1
   24de0:	8841      	ldrh	r1, [r0, #2]
   24de2:	eb06 0048 	add.w	r0, r6, r8, lsl #1
   24de6:	8681      	strh	r1, [r0, #52]	@ 0x34
   24de8:	2003      	movs	r0, #3
   24dea:	e031      	b.n	0x24e50
   24dec:	f8b4 105d 	ldrh.w	r1, [r4, #93]	@ 0x5d
   24df0:	f1bb 0f00 	cmp.w	fp, #0
   24df4:	d0f5      	beq.n	0x24de2
   24df6:	eb06 0048 	add.w	r0, r6, r8, lsl #1
   24dfa:	8681      	strh	r1, [r0, #52]	@ 0x34
   24dfc:	eb06 0088 	add.w	r0, r6, r8, lsl #2
   24e00:	49c9      	ldr	r1, [pc, #804]	@ (0x25128)
   24e02:	63c1      	str	r1, [r0, #60]	@ 0x3c
   24e04:	f884 5058 	strb.w	r5, [r4, #88]	@ 0x58
   24e08:	e02f      	b.n	0x24e6a
   24e0a:	9811      	ldr	r0, [sp, #68]	@ 0x44
   24e0c:	8901      	ldrh	r1, [r0, #8]
   24e0e:	980f      	ldr	r0, [sp, #60]	@ 0x3c
   24e10:	4281      	cmp	r1, r0
   24e12:	d009      	beq.n	0x24e28
   24e14:	9811      	ldr	r0, [sp, #68]	@ 0x44
   24e16:	8941      	ldrh	r1, [r0, #10]
   24e18:	980f      	ldr	r0, [sp, #60]	@ 0x3c
   24e1a:	4281      	cmp	r1, r0
   24e1c:	d004      	beq.n	0x24e28
   24e1e:	9811      	ldr	r0, [sp, #68]	@ 0x44
   24e20:	8981      	ldrh	r1, [r0, #12]
   24e22:	980f      	ldr	r0, [sp, #60]	@ 0x3c
   24e24:	4281      	cmp	r1, r0
   24e26:	d118      	bne.n	0x24e5a
   24e28:	9810      	ldr	r0, [sp, #64]	@ 0x40
   24e2a:	2800      	cmp	r0, #0
   24e2c:	d1de      	bne.n	0x24dec
   24e2e:	eb06 0048 	add.w	r0, r6, r8, lsl #1
   24e32:	8aa1      	ldrh	r1, [r4, #20]
   24e34:	aa0b      	add	r2, sp, #44	@ 0x2c
   24e36:	8681      	strh	r1, [r0, #52]	@ 0x34
   24e38:	eb06 0188 	add.w	r1, r6, r8, lsl #2
   24e3c:	48ba      	ldr	r0, [pc, #744]	@ (0x25128)
   24e3e:	63c8      	str	r0, [r1, #60]	@ 0x3c
   24e40:	990f      	ldr	r1, [sp, #60]	@ 0x3c
   24e42:	9818      	ldr	r0, [sp, #96]	@ 0x60
   24e44:	f01a fc72 	bl	0x3f72c
   24e48:	f89d 002c 	ldrb.w	r0, [sp, #44]	@ 0x2c
   24e4c:	b118      	cbz	r0, 0x24e56
   24e4e:	2000      	movs	r0, #0
   24e50:	f884 0058 	strb.w	r0, [r4, #88]	@ 0x58
   24e54:	e009      	b.n	0x24e6a
   24e56:	2002      	movs	r0, #2
   24e58:	e7fa      	b.n	0x24e50
   24e5a:	2100      	movs	r1, #0
   24e5c:	f642 1309 	movw	r3, #10505	@ 0x2909
   24e60:	2001      	movs	r0, #1
   24e62:	f44f 7220 	mov.w	r2, #640	@ 0x280
   24e66:	f01f fdf3 	bl	0x44a50
   24e6a:	2000      	movs	r0, #0
   24e6c:	f887 0038 	strb.w	r0, [r7, #56]	@ 0x38
   24e70:	f887 003a 	strb.w	r0, [r7, #58]	@ 0x3a
   24e74:	f894 1058 	ldrb.w	r1, [r4, #88]	@ 0x58
   24e78:	4aac      	ldr	r2, [pc, #688]	@ (0x2512c)
   24e7a:	5c51      	ldrb	r1, [r2, r1]
   24e7c:	f887 1044 	strb.w	r1, [r7, #68]	@ 0x44
   24e80:	f886 0046 	strb.w	r0, [r6, #70]	@ 0x46
   24e84:	48aa      	ldr	r0, [pc, #680]	@ (0x25130)
   24e86:	f897 1044 	ldrb.w	r1, [r7, #68]	@ 0x44
   24e8a:	f830 1011 	ldrh.w	r1, [r0, r1, lsl #1]
   24e8e:	eb06 0048 	add.w	r0, r6, r8, lsl #1
   24e92:	e000      	b.n	0x24e96
   24e94:	e13b      	b.n	0x2510e
   24e96:	9003      	str	r0, [sp, #12]
   24e98:	eb06 0588 	add.w	r5, r6, r8, lsl #2
   24e9c:	f8a0 1048 	strh.w	r1, [r0, #72]	@ 0x48
   24ea0:	f896 0046 	ldrb.w	r0, [r6, #70]	@ 0x46
   24ea4:	eb00 0140 	add.w	r1, r0, r0, lsl #1
   24ea8:	eb01 00c0 	add.w	r0, r1, r0, lsl #3
   24eac:	f102 010c 	add.w	r1, r2, #12
   24eb0:	f897 2044 	ldrb.w	r2, [r7, #68]	@ 0x44
   24eb4:	eb01 0080 	add.w	r0, r1, r0, lsl #2
   24eb8:	f830 2012 	ldrh.w	r2, [r0, r2, lsl #1]
   24ebc:	85aa      	strh	r2, [r5, #44]	@ 0x2c
   24ebe:	f896 0046 	ldrb.w	r0, [r6, #70]	@ 0x46
   24ec2:	eb00 0240 	add.w	r2, r0, r0, lsl #1
   24ec6:	eb02 00c0 	add.w	r0, r2, r0, lsl #3
   24eca:	eb01 0080 	add.w	r0, r1, r0, lsl #2
   24ece:	f897 1044 	ldrb.w	r1, [r7, #68]	@ 0x44
   24ed2:	eb00 0041 	add.w	r0, r0, r1, lsl #1
   24ed6:	8ac0      	ldrh	r0, [r0, #22]
   24ed8:	85e8      	strh	r0, [r5, #46]	@ 0x2e
   24eda:	9810      	ldr	r0, [sp, #64]	@ 0x40
   24edc:	b1d8      	cbz	r0, 0x24f16
   24ede:	f8b4 0061 	ldrh.w	r0, [r4, #97]	@ 0x61
   24ee2:	4994      	ldr	r1, [pc, #592]	@ (0x25134)
   24ee4:	5c08      	ldrb	r0, [r1, r0]
   24ee6:	f805 0f4e 	strb.w	r0, [r5, #78]!
   24eea:	f003 fde3 	bl	0x28ab4
   24eee:	7228      	strb	r0, [r5, #8]
   24ef0:	f815 094e 	ldrb.w	r0, [r5], #-78
   24ef4:	f005 fc64 	bl	0x2a7c0
   24ef8:	f1bb 0f00 	cmp.w	fp, #0
   24efc:	f887 00e1 	strb.w	r0, [r7, #225]	@ 0xe1
   24f00:	d06d      	beq.n	0x24fde
   24f02:	f8b4 205f 	ldrh.w	r2, [r4, #95]	@ 0x5f
   24f06:	2000      	movs	r0, #0
   24f08:	fa22 f100 	lsr.w	r1, r2, r0
   24f0c:	07c9      	lsls	r1, r1, #31
   24f0e:	d061      	beq.n	0x24fd4
   24f10:	f885 00e3 	strb.w	r0, [r5, #227]	@ 0xe3
   24f14:	e07f      	b.n	0x25016
   24f16:	f894 0058 	ldrb.w	r0, [r4, #88]	@ 0x58
   24f1a:	2803      	cmp	r0, #3
   24f1c:	d01d      	beq.n	0x24f5a
   24f1e:	b1f8      	cbz	r0, 0x24f60
   24f20:	2802      	cmp	r0, #2
   24f22:	d01d      	beq.n	0x24f60
   24f24:	2100      	movs	r1, #0
   24f26:	f642 1320 	movw	r3, #10528	@ 0x2920
   24f2a:	2001      	movs	r0, #1
   24f2c:	f44f 7220 	mov.w	r2, #640	@ 0x280
   24f30:	f01f fd8e 	bl	0x44a50
   24f34:	f815 0f4e 	ldrb.w	r0, [r5, #78]!
   24f38:	f003 fdbc 	bl	0x28ab4
   24f3c:	7228      	strb	r0, [r5, #8]
   24f3e:	f815 094e 	ldrb.w	r0, [r5], #-78
   24f42:	f005 fc3d 	bl	0x2a7c0
   24f46:	f887 00e1 	strb.w	r0, [r7, #225]	@ 0xe1
   24f4a:	f894 1058 	ldrb.w	r1, [r4, #88]	@ 0x58
   24f4e:	2903      	cmp	r1, #3
   24f50:	d00b      	beq.n	0x24f6a
   24f52:	f894 1027 	ldrb.w	r1, [r4, #39]	@ 0x27
   24f56:	2000      	movs	r0, #0
   24f58:	e039      	b.n	0x24fce
   24f5a:	f894 0024 	ldrb.w	r0, [r4, #36]	@ 0x24
   24f5e:	e001      	b.n	0x24f64
   24f60:	f894 0025 	ldrb.w	r0, [r4, #37]	@ 0x25
   24f64:	f885 004e 	strb.w	r0, [r5, #78]	@ 0x4e
   24f68:	e7e4      	b.n	0x24f34
   24f6a:	f894 1027 	ldrb.w	r1, [r4, #39]	@ 0x27
   24f6e:	4288      	cmp	r0, r1
   24f70:	d907      	bls.n	0x24f82
   24f72:	2100      	movs	r1, #0
   24f74:	f642 1327 	movw	r3, #10535	@ 0x2927
   24f78:	2001      	movs	r0, #1
   24f7a:	f44f 7220 	mov.w	r2, #640	@ 0x280
   24f7e:	f01f fd67 	bl	0x44a50
   24f82:	2000      	movs	r0, #0
   24f84:	e007      	b.n	0x24f96
   24f86:	1821      	adds	r1, r4, r0
   24f88:	182a      	adds	r2, r5, r0
   24f8a:	1c40      	adds	r0, r0, #1
   24f8c:	f891 1028 	ldrb.w	r1, [r1, #40]	@ 0x28
   24f90:	b2c0      	uxtb	r0, r0
   24f92:	f882 10e3 	strb.w	r1, [r2, #227]	@ 0xe3
   24f96:	f897 10e1 	ldrb.w	r1, [r7, #225]	@ 0xe1
   24f9a:	4281      	cmp	r1, r0
   24f9c:	d8f3      	bhi.n	0x24f86
   24f9e:	e03a      	b.n	0x25016
   24fa0:	f894 205a 	ldrb.w	r2, [r4, #90]	@ 0x5a
   24fa4:	4282      	cmp	r2, r0
   24fa6:	d110      	bne.n	0x24fca
   24fa8:	4420      	add	r0, r4
   24faa:	f890 0028 	ldrb.w	r0, [r0, #40]	@ 0x28
   24fae:	f885 00e3 	strb.w	r0, [r5, #227]	@ 0xe3
   24fb2:	f894 005a 	ldrb.w	r0, [r4, #90]	@ 0x5a
   24fb6:	f894 1027 	ldrb.w	r1, [r4, #39]	@ 0x27
   24fba:	1c40      	adds	r0, r0, #1
   24fbc:	fbb0 f2f1 	udiv	r2, r0, r1
   24fc0:	fb01 0012 	mls	r0, r1, r2, r0
   24fc4:	f884 005a 	strb.w	r0, [r4, #90]	@ 0x5a
   24fc8:	e025      	b.n	0x25016
   24fca:	1c40      	adds	r0, r0, #1
   24fcc:	b2c0      	uxtb	r0, r0
   24fce:	4281      	cmp	r1, r0
   24fd0:	d8e6      	bhi.n	0x24fa0
   24fd2:	e020      	b.n	0x25016
   24fd4:	1c40      	adds	r0, r0, #1
   24fd6:	b2c0      	uxtb	r0, r0
   24fd8:	280c      	cmp	r0, #12
   24fda:	d395      	bcc.n	0x24f08
   24fdc:	e01b      	b.n	0x25016
   24fde:	2100      	movs	r1, #0
   24fe0:	4608      	mov	r0, r1
   24fe2:	f8b4 205f 	ldrh.w	r2, [r4, #95]	@ 0x5f
   24fe6:	40c2      	lsrs	r2, r0
   24fe8:	07d2      	lsls	r2, r2, #31
   24fea:	d004      	beq.n	0x24ff6
   24fec:	186a      	adds	r2, r5, r1
   24fee:	1c49      	adds	r1, r1, #1
   24ff0:	b2c9      	uxtb	r1, r1
   24ff2:	f882 00e3 	strb.w	r0, [r2, #227]	@ 0xe3
   24ff6:	1c40      	adds	r0, r0, #1
   24ff8:	b2c0      	uxtb	r0, r0
   24ffa:	280c      	cmp	r0, #12
   24ffc:	d3f1      	bcc.n	0x24fe2
   24ffe:	f897 00e1 	ldrb.w	r0, [r7, #225]	@ 0xe1
   25002:	4288      	cmp	r0, r1
   25004:	d007      	beq.n	0x25016
   25006:	2100      	movs	r1, #0
   25008:	f642 1356 	movw	r3, #10582	@ 0x2956
   2500c:	2001      	movs	r0, #1
   2500e:	f44f 7220 	mov.w	r2, #640	@ 0x280
   25012:	f01f fd1d 	bl	0x44a50
   25016:	9a18      	ldr	r2, [sp, #96]	@ 0x60
   25018:	f105 01eb 	add.w	r1, r5, #235	@ 0xeb
   2501c:	f105 00e3 	add.w	r0, r5, #227	@ 0xe3
   25020:	e88d 0007 	stmia.w	sp, {r0, r1, r2}
   25024:	9803      	ldr	r0, [sp, #12]
   25026:	4649      	mov	r1, r9
   25028:	f896 30e0 	ldrb.w	r3, [r6, #224]	@ 0xe0
   2502c:	8e82      	ldrh	r2, [r0, #52]	@ 0x34
   2502e:	f897 00e1 	ldrb.w	r0, [r7, #225]	@ 0xe1
   25032:	f000 ff3b 	bl	0x25eac
   25036:	2000      	movs	r0, #0
   25038:	f8a5 0118 	strh.w	r0, [r5, #280]	@ 0x118
   2503c:	f8d5 0118 	ldr.w	r0, [r5, #280]	@ 0x118
   25040:	4631      	mov	r1, r6
   25042:	f440 4040 	orr.w	r0, r0, #49152	@ 0xc000
   25046:	f8c5 0118 	str.w	r0, [r5, #280]	@ 0x118
   2504a:	9818      	ldr	r0, [sp, #96]	@ 0x60
   2504c:	e9cd 9000 	strd	r9, r0, [sp]
   25050:	9816      	ldr	r0, [sp, #88]	@ 0x58
   25052:	7800      	ldrb	r0, [r0, #0]
   25054:	f000 0301 	and.w	r3, r0, #1
   25058:	f8da 0000 	ldr.w	r0, [sl]
   2505c:	7802      	ldrb	r2, [r0, #0]
   2505e:	9815      	ldr	r0, [sp, #84]	@ 0x54
   25060:	f000 fd8e 	bl	0x25b80
   25064:	9818      	ldr	r0, [sp, #96]	@ 0x60
   25066:	464b      	mov	r3, r9
   25068:	9000      	str	r0, [sp, #0]
   2506a:	9816      	ldr	r0, [sp, #88]	@ 0x58
   2506c:	7800      	ldrb	r0, [r0, #0]
   2506e:	f000 0201 	and.w	r2, r0, #1
   25072:	f8da 0000 	ldr.w	r0, [sl]
   25076:	7801      	ldrb	r1, [r0, #0]
   25078:	4630      	mov	r0, r6
   2507a:	f014 fb45 	bl	0x39708
   2507e:	2000      	movs	r0, #0
   25080:	f8a5 0120 	strh.w	r0, [r5, #288]	@ 0x120
   25084:	f894 0058 	ldrb.w	r0, [r4, #88]	@ 0x58
   25088:	2803      	cmp	r0, #3
   2508a:	d008      	beq.n	0x2509e
   2508c:	f8d5 0120 	ldr.w	r0, [r5, #288]	@ 0x120
   25090:	f040 0001 	orr.w	r0, r0, #1
   25094:	f8c5 0120 	str.w	r0, [r5, #288]	@ 0x120
   25098:	2000      	movs	r0, #0
   2509a:	85a8      	strh	r0, [r5, #44]	@ 0x2c
   2509c:	85e8      	strh	r0, [r5, #46]	@ 0x2e
   2509e:	ebc8 00c8 	rsb	r0, r8, r8, lsl #3
   250a2:	eb06 1200 	add.w	r2, r6, r0, lsl #4
   250a6:	f8da 0000 	ldr.w	r0, [sl]
   250aa:	f502 72a8 	add.w	r2, r2, #336	@ 0x150
   250ae:	7801      	ldrb	r1, [r0, #0]
   250b0:	9818      	ldr	r0, [sp, #96]	@ 0x60
   250b2:	f7fc feed 	bl	0x21e90
   250b6:	2000      	movs	r0, #0
   250b8:	9000      	str	r0, [sp, #0]
   250ba:	f8da 0000 	ldr.w	r0, [sl]
   250be:	464b      	mov	r3, r9
   250c0:	9918      	ldr	r1, [sp, #96]	@ 0x60
   250c2:	7802      	ldrb	r2, [r0, #0]
   250c4:	4630      	mov	r0, r6
   250c6:	f7fc fdb9 	bl	0x21c3c
   250ca:	f895 30e4 	ldrb.w	r3, [r5, #228]	@ 0xe4
   250ce:	f10d 0c0c 	add.w	ip, sp, #12
   250d2:	f895 00e3 	ldrb.w	r0, [r5, #227]	@ 0xe3
   250d6:	9a10      	ldr	r2, [sp, #64]	@ 0x40
   250d8:	e9cd 0307 	strd	r0, r3, [sp, #28]
   250dc:	e9cd 2b09 	strd	r2, fp, [sp, #36]	@ 0x24
   250e0:	9903      	ldr	r1, [sp, #12]
   250e2:	f897 30e1 	ldrb.w	r3, [r7, #225]	@ 0xe1
   250e6:	f895 204e 	ldrb.w	r2, [r5, #78]	@ 0x4e
   250ea:	f897 0044 	ldrb.w	r0, [r7, #68]	@ 0x44
   250ee:	8e89      	ldrh	r1, [r1, #52]	@ 0x34
   250f0:	e88c 000f 	stmia.w	ip, {r0, r1, r2, r3}
   250f4:	f894 0058 	ldrb.w	r0, [r4, #88]	@ 0x58
   250f8:	230b      	movs	r3, #11
   250fa:	9a12      	ldr	r2, [sp, #72]	@ 0x48
   250fc:	2106      	movs	r1, #6
   250fe:	9200      	str	r2, [sp, #0]
   25100:	e9cd 9001 	strd	r9, r0, [sp, #4]
   25104:	9a18      	ldr	r2, [sp, #96]	@ 0x60
   25106:	f44f 508b 	mov.w	r0, #4448	@ 0x1160
   2510a:	f7e0 fddd 	bl	0x5cc8
   2510e:	f109 0001 	add.w	r0, r9, #1
   25112:	f000 09ff 	and.w	r9, r0, #255	@ 0xff
   25116:	f1b9 0f02 	cmp.w	r9, #2
   2511a:	f4ff ae37 	bcc.w	0x24d8c
   2511e:	2000      	movs	r0, #0
   25120:	e00a      	b.n	0x25138
   25122:	0000      	movs	r0, r0
   25124:	3ff8      	subs	r7, #248	@ 0xf8
   25126:	2000      	movs	r0, #0
   25128:	5ee0      	ldrsh	r0, [r4, r3]
   2512a:	fff8 7ff8 			@ <UNDEFINED> instruction: 0xfff87ff8
   2512e:	0004      	movs	r4, r0
   25130:	9294      	str	r2, [sp, #592]	@ 0x250
   25132:	0004      	movs	r4, r0
   25134:	a12c      	add	r1, pc, #176	@ (adr r1, 0x251e8)
   25136:	0004      	movs	r4, r0
   25138:	f886 0134 	strb.w	r0, [r6, #308]	@ 0x134
   2513c:	f886 0144 	strb.w	r0, [r6, #324]	@ 0x144
   25140:	f886 02ed 	strb.w	r0, [r6, #749]	@ 0x2ed
   25144:	482f      	ldr	r0, [pc, #188]	@ (0x25204)
   25146:	61f0      	str	r0, [r6, #28]
   25148:	482f      	ldr	r0, [pc, #188]	@ (0x25208)
   2514a:	6230      	str	r0, [r6, #32]
   2514c:	6270      	str	r0, [r6, #36]	@ 0x24
   2514e:	62b0      	str	r0, [r6, #40]	@ 0x28
   25150:	4630      	mov	r0, r6
   25152:	9918      	ldr	r1, [sp, #96]	@ 0x60
   25154:	f7fe fec6 	bl	0x23ee4
   25158:	9816      	ldr	r0, [sp, #88]	@ 0x58
   2515a:	4633      	mov	r3, r6
   2515c:	9918      	ldr	r1, [sp, #96]	@ 0x60
   2515e:	7800      	ldrb	r0, [r0, #0]
   25160:	f000 0201 	and.w	r2, r0, #1
   25164:	4650      	mov	r0, sl
   25166:	f7df fcf6 	bl	0x4b56
   2516a:	f894 0058 	ldrb.w	r0, [r4, #88]	@ 0x58
   2516e:	b108      	cbz	r0, 0x25174
   25170:	2802      	cmp	r0, #2
   25172:	d143      	bne.n	0x251fc
   25174:	9818      	ldr	r0, [sp, #96]	@ 0x60
   25176:	f01f fdf9 	bl	0x44d6c
   2517a:	6804      	ldr	r4, [r0, #0]
   2517c:	f1bb 0f00 	cmp.w	fp, #0
   25180:	9813      	ldr	r0, [sp, #76]	@ 0x4c
   25182:	6845      	ldr	r5, [r0, #4]
   25184:	d011      	beq.n	0x251aa
   25186:	9818      	ldr	r0, [sp, #96]	@ 0x60
   25188:	f018 fd70 	bl	0x3dc6c
   2518c:	4601      	mov	r1, r0
   2518e:	a80e      	add	r0, sp, #56	@ 0x38
   25190:	9000      	str	r0, [sp, #0]
   25192:	9818      	ldr	r0, [sp, #96]	@ 0x60
   25194:	ab0c      	add	r3, sp, #48	@ 0x30
   25196:	aa04      	add	r2, sp, #16
   25198:	f7df fd1e 	bl	0x4bd8
   2519c:	9818      	ldr	r0, [sp, #96]	@ 0x60
   2519e:	f018 fd65 	bl	0x3dc6c
   251a2:	2801      	cmp	r0, #1
   251a4:	d00c      	beq.n	0x251c0
   251a6:	2001      	movs	r0, #1
   251a8:	e00b      	b.n	0x251c2
   251aa:	a90b      	add	r1, sp, #44	@ 0x2c
   251ac:	a80e      	add	r0, sp, #56	@ 0x38
   251ae:	ab0c      	add	r3, sp, #48	@ 0x30
   251b0:	e9cd 0100 	strd	r0, r1, [sp]
   251b4:	990f      	ldr	r1, [sp, #60]	@ 0x3c
   251b6:	aa04      	add	r2, sp, #16
   251b8:	9818      	ldr	r0, [sp, #96]	@ 0x60
   251ba:	f01a fa7b 	bl	0x3f6b4
   251be:	e005      	b.n	0x251cc
   251c0:	2000      	movs	r0, #0
   251c2:	f243 0439 	movw	r4, #12345	@ 0x3039
   251c6:	250a      	movs	r5, #10
   251c8:	f88d 002c 	strb.w	r0, [sp, #44]	@ 0x2c
   251cc:	f8bd 2038 	ldrh.w	r2, [sp, #56]	@ 0x38
   251d0:	2a00      	cmp	r2, #0
   251d2:	d013      	beq.n	0x251fc
   251d4:	9918      	ldr	r1, [sp, #96]	@ 0x60
   251d6:	f8cd b00c 	str.w	fp, [sp, #12]
   251da:	9500      	str	r5, [sp, #0]
   251dc:	e9cd 4101 	strd	r4, r1, [sp, #4]
   251e0:	f89d 0010 	ldrb.w	r0, [sp, #16]
   251e4:	f647 0161 	movw	r1, #30817	@ 0x7861
   251e8:	fb10 f001 	smulbb	r0, r0, r1
   251ec:	4907      	ldr	r1, [pc, #28]	@ (0x2520c)
   251ee:	eb01 0380 	add.w	r3, r1, r0, lsl #2
   251f2:	f89d 102c 	ldrb.w	r1, [sp, #44]	@ 0x2c
   251f6:	980c      	ldr	r0, [sp, #48]	@ 0x30
   251f8:	f01f fb5a 	bl	0x448b0
