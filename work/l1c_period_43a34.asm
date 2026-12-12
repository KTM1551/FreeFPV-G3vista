
work/g3-sparrow2-plaintext-20261210T200248Z/l1c_BLLK.bin:     file format binary


Disassembly of section .data:

00043a34 <.data+0x43a34>:
   43a34:	48dc      	ldr	r0, [pc, #880]	@ (0x43da8)
   43a36:	b0ac      	sub	sp, #176	@ 0xb0
   43a38:	f04f 0b00 	mov.w	fp, #0
   43a3c:	465d      	mov	r5, fp
   43a3e:	e9d0 1002 	ldrd	r1, r0, [r0, #8]
   43a42:	f8cd b088 	str.w	fp, [sp, #136]	@ 0x88
   43a46:	e9cd 1026 	strd	r1, r0, [sp, #152]	@ 0x98
   43a4a:	f7c1 fb6d 	bl	0x5128
   43a4e:	4628      	mov	r0, r5
   43a50:	f7c1 fb6f 	bl	0x5132
   43a54:	1c6d      	adds	r5, r5, #1
   43a56:	b2ed      	uxtb	r5, r5
   43a58:	2d02      	cmp	r5, #2
   43a5a:	d3f8      	bcc.n	0x43a4e
   43a5c:	200d      	movs	r0, #13
   43a5e:	f7be f8bd 	bl	0x1bdc
   43a62:	f8df 8348 	ldr.w	r8, [pc, #840]	@ 0x43dac
   43a66:	f10d 098c 	add.w	r9, sp, #140	@ 0x8c
   43a6a:	a826      	add	r0, sp, #152	@ 0x98
   43a6c:	f7bd fcc0 	bl	0x13f0
   43a70:	4606      	mov	r6, r0
   43a72:	9022      	str	r0, [sp, #136]	@ 0x88
   43a74:	8900      	ldrh	r0, [r0, #8]
   43a76:	f8ad 0064 	strh.w	r0, [sp, #100]	@ 0x64
   43a7a:	8970      	ldrh	r0, [r6, #10]
   43a7c:	f8ad 0066 	strh.w	r0, [sp, #102]	@ 0x66
   43a80:	89b0      	ldrh	r0, [r6, #12]
   43a82:	f8ad 0068 	strh.w	r0, [sp, #104]	@ 0x68
   43a86:	89f0      	ldrh	r0, [r6, #14]
   43a88:	f8ad 006a 	strh.w	r0, [sp, #106]	@ 0x6a
   43a8c:	8ab0      	ldrh	r0, [r6, #20]
   43a8e:	f8ad 0070 	strh.w	r0, [sp, #112]	@ 0x70
   43a92:	f7c1 fb53 	bl	0x513c
   43a96:	8ab4      	ldrh	r4, [r6, #20]
   43a98:	2100      	movs	r1, #0
   43a9a:	b2e0      	uxtb	r0, r4
   43a9c:	f7e7 fb57 	bl	0x2b14e
   43aa0:	2c02      	cmp	r4, #2
   43aa2:	d27d      	bcs.n	0x43ba0
   43aa4:	4631      	mov	r1, r6
   43aa6:	b2e0      	uxtb	r0, r4
   43aa8:	f7f3 fedc 	bl	0x37864
   43aac:	9822      	ldr	r0, [sp, #136]	@ 0x88
   43aae:	b110      	cbz	r0, 0x43ab6
   43ab0:	a822      	add	r0, sp, #136	@ 0x88
   43ab2:	f7bd f9eb 	bl	0xe8c
   43ab6:	f7f3 fce3 	bl	0x37480
   43aba:	f7c1 fb44 	bl	0x5146
   43abe:	2100      	movs	r1, #0
   43ac0:	b2e0      	uxtb	r0, r4
   43ac2:	f7e7 fb43 	bl	0x2b14c
   43ac6:	f7f4 ffdf 	bl	0x38a88
   43aca:	f7e7 fe7d 	bl	0x2b7c8
   43ace:	2700      	movs	r7, #0
   43ad0:	4606      	mov	r6, r0
   43ad2:	e0ad      	b.n	0x43c30
   43ad4:	4639      	mov	r1, r7
   43ad6:	f7f4 ffb7 	bl	0x38a48
   43ada:	4605      	mov	r5, r0
   43adc:	f7e2 f9be 	bl	0x25e5c
   43ae0:	9002      	str	r0, [sp, #8]
   43ae2:	4628      	mov	r0, r5
   43ae4:	f7e7 f9c6 	bl	0x2ae74
   43ae8:	4682      	mov	sl, r0
   43aea:	f818 0005 	ldrb.w	r0, [r8, r5]
   43aee:	2801      	cmp	r0, #1
   43af0:	d104      	bne.n	0x43afc
   43af2:	4628      	mov	r0, r5
   43af4:	f7ec faec 	bl	0x300d0
   43af8:	f808 b005 	strb.w	fp, [r8, r5]
   43afc:	2101      	movs	r1, #1
   43afe:	b2e0      	uxtb	r0, r4
   43b00:	f7e7 fb25 	bl	0x2b14e
   43b04:	4631      	mov	r1, r6
   43b06:	4628      	mov	r0, r5
   43b08:	f7c1 fb22 	bl	0x5150
   43b0c:	2101      	movs	r1, #1
   43b0e:	b2e0      	uxtb	r0, r4
   43b10:	f7e7 fb1c 	bl	0x2b14c
   43b14:	aa1d      	add	r2, sp, #116	@ 0x74
   43b16:	4629      	mov	r1, r5
   43b18:	a819      	add	r0, sp, #100	@ 0x64
   43b1a:	f7c1 fb1e 	bl	0x515a
   43b1e:	2801      	cmp	r0, #1
   43b20:	d167      	bne.n	0x43bf2
   43b22:	2000      	movs	r0, #0
   43b24:	f64f 71ff 	movw	r1, #65535	@ 0xffff
   43b28:	f829 1010 	strh.w	r1, [r9, r0, lsl #1]
   43b2c:	1c40      	adds	r0, r0, #1
   43b2e:	b280      	uxth	r0, r0
   43b30:	2806      	cmp	r0, #6
   43b32:	d3f9      	bcc.n	0x43b28
   43b34:	2120      	movs	r1, #32
   43b36:	a811      	add	r0, sp, #68	@ 0x44
   43b38:	f7bf f981 	bl	0x2e3e
   43b3c:	2102      	movs	r1, #2
   43b3e:	f88d b044 	strb.w	fp, [sp, #68]	@ 0x44
   43b42:	b2e0      	uxtb	r0, r4
   43b44:	f7e7 fb03 	bl	0x2b14e
   43b48:	ab11      	add	r3, sp, #68	@ 0x44
   43b4a:	4629      	mov	r1, r5
   43b4c:	aa23      	add	r2, sp, #140	@ 0x8c
   43b4e:	a81d      	add	r0, sp, #116	@ 0x74
   43b50:	f7c1 fb08 	bl	0x5164
   43b54:	2102      	movs	r1, #2
   43b56:	9003      	str	r0, [sp, #12]
   43b58:	b2e0      	uxtb	r0, r4
   43b5a:	f7e7 faf7 	bl	0x2b14c
   43b5e:	9903      	ldr	r1, [sp, #12]
   43b60:	ab23      	add	r3, sp, #140	@ 0x8c
   43b62:	aa11      	add	r2, sp, #68	@ 0x44
   43b64:	4628      	mov	r0, r5
   43b66:	f7dc fcef 	bl	0x20548
   43b6a:	f89d 0054 	ldrb.w	r0, [sp, #84]	@ 0x54
   43b6e:	b118      	cbz	r0, 0x43b78
   43b70:	9902      	ldr	r1, [sp, #8]
   43b72:	f881 b004 	strb.w	fp, [r1, #4]
   43b76:	e022      	b.n	0x43bbe
   43b78:	2103      	movs	r1, #3
   43b7a:	b2e0      	uxtb	r0, r4
   43b7c:	f7e7 fae7 	bl	0x2b14e
   43b80:	a911      	add	r1, sp, #68	@ 0x44
   43b82:	9b03      	ldr	r3, [sp, #12]
   43b84:	a81d      	add	r0, sp, #116	@ 0x74
   43b86:	4632      	mov	r2, r6
   43b88:	e9cd 9100 	strd	r9, r1, [sp]
   43b8c:	4629      	mov	r1, r5
   43b8e:	f7dc ff2b 	bl	0x209e8
   43b92:	2103      	movs	r1, #3
   43b94:	b2e0      	uxtb	r0, r4
   43b96:	f7e7 fad9 	bl	0x2b14c
   43b9a:	2104      	movs	r1, #4
   43b9c:	b2e0      	uxtb	r0, r4
   43b9e:	e000      	b.n	0x43ba2
   43ba0:	e0fa      	b.n	0x43d98
   43ba2:	f7e7 fad4 	bl	0x2b14e
   43ba6:	4982      	ldr	r1, [pc, #520]	@ (0x43db0)
   43ba8:	aa11      	add	r2, sp, #68	@ 0x44
   43baa:	9802      	ldr	r0, [sp, #8]
   43bac:	f7c1 fadf 	bl	0x516e
   43bb0:	487f      	ldr	r0, [pc, #508]	@ (0x43db0)
   43bb2:	f7ed fbe7 	bl	0x31384
   43bb6:	2104      	movs	r1, #4
   43bb8:	b2e0      	uxtb	r0, r4
   43bba:	f7e7 fac7 	bl	0x2b14c
   43bbe:	2e02      	cmp	r6, #2
   43bc0:	d114      	bne.n	0x43bec
   43bc2:	f89a 0001 	ldrb.w	r0, [sl, #1]
   43bc6:	2801      	cmp	r0, #1
   43bc8:	d110      	bne.n	0x43bec
   43bca:	f89d 0086 	ldrb.w	r0, [sp, #134]	@ 0x86
   43bce:	2804      	cmp	r0, #4
   43bd0:	d30c      	bcc.n	0x43bec
   43bd2:	2101      	movs	r1, #1
   43bd4:	462a      	mov	r2, r5
   43bd6:	f808 1005 	strb.w	r1, [r8, r5]
   43bda:	e9cd 1000 	strd	r1, r0, [sp]
   43bde:	2302      	movs	r3, #2
   43be0:	f241 0011 	movw	r0, #4113	@ 0x1011
   43be4:	2104      	movs	r1, #4
   43be6:	f7c2 f86f 	bl	0x5cc8
   43bea:	e002      	b.n	0x43bf2
   43bec:	4628      	mov	r0, r5
   43bee:	f7ec fa6f 	bl	0x300d0
   43bf2:	2107      	movs	r1, #7
   43bf4:	b2e0      	uxtb	r0, r4
   43bf6:	f7e7 faaa 	bl	0x2b14e
   43bfa:	9b02      	ldr	r3, [sp, #8]
   43bfc:	aa19      	add	r2, sp, #100	@ 0x64
   43bfe:	a91d      	add	r1, sp, #116	@ 0x74
   43c00:	4628      	mov	r0, r5
   43c02:	f7c1 fab9 	bl	0x5178
   43c06:	2107      	movs	r1, #7
   43c08:	b2e0      	uxtb	r0, r4
   43c0a:	f7e7 fa9f 	bl	0x2b14c
   43c0e:	b945      	cbnz	r5, 0x43c22
   43c10:	2001      	movs	r0, #1
   43c12:	f7c0 ff05 	bl	0x4a20
   43c16:	2801      	cmp	r0, #1
   43c18:	d103      	bne.n	0x43c22
   43c1a:	2000      	movs	r0, #0
   43c1c:	a919      	add	r1, sp, #100	@ 0x64
   43c1e:	f7c1 fab0 	bl	0x5182
   43c22:	9802      	ldr	r0, [sp, #8]
   43c24:	aa28      	add	r2, sp, #160	@ 0xa0
   43c26:	4629      	mov	r1, r5
   43c28:	f7e2 fc5c 	bl	0x264e4
   43c2c:	1c7f      	adds	r7, r7, #1
   43c2e:	b2bf      	uxth	r7, r7
   43c30:	4620      	mov	r0, r4
   43c32:	f7f4 ff9f 	bl	0x38b74
   43c36:	42b8      	cmp	r0, r7
   43c38:	b2e0      	uxtb	r0, r4
   43c3a:	f63f af4b 	bhi.w	0x43ad4
   43c3e:	2108      	movs	r1, #8
   43c40:	f7e7 fa85 	bl	0x2b14e
   43c44:	f7ec fa7e 	bl	0x30144
   43c48:	2108      	movs	r1, #8
   43c4a:	b2e0      	uxtb	r0, r4
   43c4c:	f7e7 fa7e 	bl	0x2b14c
   43c50:	4958      	ldr	r1, [pc, #352]	@ (0x43db4)
   43c52:	6848      	ldr	r0, [r1, #4]
   43c54:	f8d0 c3c4 	ldr.w	ip, [r0, #964]	@ 0x3c4
   43c58:	f8d0 73c0 	ldr.w	r7, [r0, #960]	@ 0x3c0
   43c5c:	4a56      	ldr	r2, [pc, #344]	@ (0x43db8)
   43c5e:	6850      	ldr	r0, [r2, #4]
   43c60:	6d46      	ldr	r6, [r0, #84]	@ 0x54
   43c62:	6d03      	ldr	r3, [r0, #80]	@ 0x50
   43c64:	e9cd 7c08 	strd	r7, ip, [sp, #32]
   43c68:	e9cd 3606 	strd	r3, r6, [sp, #24]
   43c6c:	6cc3      	ldr	r3, [r0, #76]	@ 0x4c
   43c6e:	6808      	ldr	r0, [r1, #0]
   43c70:	f8d0 13c4 	ldr.w	r1, [r0, #964]	@ 0x3c4
   43c74:	f8d0 63c0 	ldr.w	r6, [r0, #960]	@ 0x3c0
   43c78:	6810      	ldr	r0, [r2, #0]
   43c7a:	6d42      	ldr	r2, [r0, #84]	@ 0x54
   43c7c:	e9cd 1304 	strd	r1, r3, [sp, #16]
   43c80:	e9cd 2602 	strd	r2, r6, [sp, #8]
   43c84:	6d01      	ldr	r1, [r0, #80]	@ 0x50
   43c86:	6cc0      	ldr	r0, [r0, #76]	@ 0x4c
   43c88:	230a      	movs	r3, #10
   43c8a:	462a      	mov	r2, r5
   43c8c:	e9cd 0100 	strd	r0, r1, [sp]
   43c90:	2101      	movs	r1, #1
   43c92:	f246 0031 	movw	r0, #24625	@ 0x6031
   43c96:	f7c2 f817 	bl	0x5cc8
   43c9a:	4848      	ldr	r0, [pc, #288]	@ (0x43dbc)
   43c9c:	f890 0111 	ldrb.w	r0, [r0, #273]	@ 0x111
   43ca0:	2801      	cmp	r0, #1
   43ca2:	d102      	bne.n	0x43caa
   43ca4:	4846      	ldr	r0, [pc, #280]	@ (0x43dc0)
   43ca6:	7d00      	ldrb	r0, [r0, #20]
   43ca8:	b130      	cbz	r0, 0x43cb8
   43caa:	4845      	ldr	r0, [pc, #276]	@ (0x43dc0)
   43cac:	7d01      	ldrb	r1, [r0, #20]
   43cae:	2901      	cmp	r1, #1
   43cb0:	d104      	bne.n	0x43cbc
   43cb2:	7dc0      	ldrb	r0, [r0, #23]
   43cb4:	2802      	cmp	r0, #2
   43cb6:	d101      	bne.n	0x43cbc
   43cb8:	f7c1 fa68 	bl	0x518c
   43cbc:	4620      	mov	r0, r4
   43cbe:	f7f4 ff59 	bl	0x38b74
   43cc2:	2800      	cmp	r0, #0
   43cc4:	f43f aed1 	beq.w	0x43a6a
   43cc8:	f8bd 0066 	ldrh.w	r0, [sp, #102]	@ 0x66
   43ccc:	0680      	lsls	r0, r0, #26
   43cce:	d10c      	bne.n	0x43cea
   43cd0:	f8bd 006a 	ldrh.w	r0, [sp, #106]	@ 0x6a
   43cd4:	b948      	cbnz	r0, 0x43cea
   43cd6:	f8bd 0070 	ldrh.w	r0, [sp, #112]	@ 0x70
   43cda:	f7fd fb9f 	bl	0x4141c
   43cde:	4839      	ldr	r0, [pc, #228]	@ (0x43dc4)
   43ce0:	4a39      	ldr	r2, [pc, #228]	@ (0x43dc8)
   43ce2:	6801      	ldr	r1, [r0, #0]
   43ce4:	6011      	str	r1, [r2, #0]
   43ce6:	f8c0 b000 	str.w	fp, [r0]
   43cea:	f8bd 0066 	ldrh.w	r0, [sp, #102]	@ 0x66
   43cee:	f010 0fff 	tst.w	r0, #255	@ 0xff
   43cf2:	f47f aeba 	bne.w	0x43a6a
   43cf6:	f8bd 006a 	ldrh.w	r0, [sp, #106]	@ 0x6a
   43cfa:	2800      	cmp	r0, #0
   43cfc:	d1f9      	bne.n	0x43cf2
   43cfe:	4833      	ldr	r0, [pc, #204]	@ (0x43dcc)
   43d00:	2330      	movs	r3, #48	@ 0x30
   43d02:	225f      	movs	r2, #95	@ 0x5f
   43d04:	8801      	ldrh	r1, [r0, #0]
   43d06:	2001      	movs	r0, #1
   43d08:	e9cd 0301 	strd	r0, r3, [sp, #4]
   43d0c:	2049      	movs	r0, #73	@ 0x49
   43d0e:	9000      	str	r0, [sp, #0]
   43d10:	2305      	movs	r3, #5
   43d12:	e9cd 2103 	strd	r2, r1, [sp, #12]
   43d16:	2106      	movs	r1, #6
   43d18:	462a      	mov	r2, r5
   43d1a:	f44f 5080 	mov.w	r0, #4096	@ 0x1000
   43d1e:	f7c1 ffd3 	bl	0x5cc8
   43d22:	4628      	mov	r0, r5
   43d24:	f7e9 fbb4 	bl	0x2d490
   43d28:	4604      	mov	r4, r0
   43d2a:	2001      	movs	r0, #1
   43d2c:	f7bc fe16 	bl	0x95c
   43d30:	4927      	ldr	r1, [pc, #156]	@ (0x43dd0)
   43d32:	0a80      	lsrs	r0, r0, #10
   43d34:	780a      	ldrb	r2, [r1, #0]
   43d36:	4927      	ldr	r1, [pc, #156]	@ (0x43dd4)
   43d38:	780b      	ldrb	r3, [r1, #0]
   43d3a:	f8b4 106a 	ldrh.w	r1, [r4, #106]	@ 0x6a
   43d3e:	e9cd 130d 	strd	r1, r3, [sp, #52]	@ 0x34
   43d42:	e9cd 200f 	strd	r2, r0, [sp, #60]	@ 0x3c
   43d46:	69a0      	ldr	r0, [r4, #24]
   43d48:	f8b4 1068 	ldrh.w	r1, [r4, #104]	@ 0x68
   43d4c:	f8b4 3062 	ldrh.w	r3, [r4, #98]	@ 0x62
   43d50:	0c02      	lsrs	r2, r0, #16
   43d52:	b280      	uxth	r0, r0
   43d54:	e9cd 210b 	strd	r2, r1, [sp, #44]	@ 0x2c
   43d58:	e9cd 3009 	strd	r3, r0, [sp, #36]	@ 0x24
   43d5c:	6960      	ldr	r0, [r4, #20]
   43d5e:	f8b4 1060 	ldrh.w	r1, [r4, #96]	@ 0x60
   43d62:	f8b4 3042 	ldrh.w	r3, [r4, #66]	@ 0x42
   43d66:	0c02      	lsrs	r2, r0, #16
   43d68:	9305      	str	r3, [sp, #20]
   43d6a:	b280      	uxth	r0, r0
   43d6c:	9108      	str	r1, [sp, #32]
   43d6e:	e9cd 0206 	strd	r0, r2, [sp, #24]
   43d72:	f8b4 2040 	ldrh.w	r2, [r4, #64]	@ 0x40
   43d76:	6860      	ldr	r0, [r4, #4]
   43d78:	8f63      	ldrh	r3, [r4, #58]	@ 0x3a
   43d7a:	8f26      	ldrh	r6, [r4, #56]	@ 0x38
   43d7c:	0c01      	lsrs	r1, r0, #16
   43d7e:	e9cd 3203 	strd	r3, r2, [sp, #12]
   43d82:	b280      	uxth	r0, r0
   43d84:	462a      	mov	r2, r5
   43d86:	e88d 0043 	stmia.w	sp, {r0, r1, r6}
   43d8a:	2311      	movs	r3, #17
   43d8c:	f241 0010 	movw	r0, #4112	@ 0x1010
   43d90:	2106      	movs	r1, #6
   43d92:	f7c1 ff99 	bl	0x5cc8
   43d96:	e668      	b.n	0x43a6a
   43d98:	9822      	ldr	r0, [sp, #136]	@ 0x88
   43d9a:	2800      	cmp	r0, #0
   43d9c:	d0fb      	beq.n	0x43d96
   43d9e:	a822      	add	r0, sp, #136	@ 0x88
   43da0:	f7bd f874 	bl	0xe8c
   43da4:	e661      	b.n	0x43a6a
	...
