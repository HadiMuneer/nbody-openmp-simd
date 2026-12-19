	.arch armv8.6-a
	.build_version macos,  26, 0
	.text
	.align	2
	.p2align 5,,15
__ZL12total_energyRK6Systemd:
LFB2711:
	ldr	w11, [x0]
	cmp	w11, 0
	ble	L6
	ldr	x10, [x0, 80]
	movi	d22, #0
	fmov	d27, 5.0e-1
	mov	x1, 0
	ubfiz	x5, x11, 3, 32
	ldr	x4, [x0, 104]
	ldr	x3, [x0, 128]
	ldr	x2, [x0, 152]
	.p2align 5,,15
L3:
	ldr	d31, [x4, x1]
	ldr	d29, [x3, x1]
	ldr	d30, [x2, x1]
	fmul	d31, d31, d31
	ldr	d28, [x10, x1]
	add	x1, x1, 8
	fmul	d29, d29, d29
	fmul	d30, d30, d30
	fmul	d28, d28, d27
	fadd	d31, d31, d29
	fadd	d31, d31, d30
	fmul	d31, d31, d28
	fadd	d22, d22, d31
	cmp	x5, x1
	bne	L3
	mov	w8, 0
	movi	d27, #0
	mov	x7, 0
	add	w8, w8, 1
	add	x6, x10, 8
	sub	w12, w11, #1
	cmp	w8, w11
	beq	L2
	.p2align 5,,15
L10:
	ldr	x9, [x0, 56]
	sub	w5, w12, w8
	mov	x1, 0
	add	x5, x5, 1
	ldr	x3, [x0, 8]
	ldr	x2, [x0, 32]
	ldr	d26, [x10, x7]
	add	x4, x3, x7
	ldr	d25, [x9, x7]
	add	x4, x4, 8
	ldr	d23, [x3, x7]
	add	x3, x2, x7
	add	x3, x3, 8
	ldr	d24, [x2, x7]
	add	x2, x9, x7
	add	x2, x2, 8
	.p2align 5,,15
L4:
	ldr	d31, [x4, x1, lsl 3]
	ldr	d29, [x3, x1, lsl 3]
	ldr	d30, [x2, x1, lsl 3]
	fsub	d31, d31, d23
	ldr	d28, [x6, x1, lsl 3]
	add	x1, x1, 1
	fsub	d29, d29, d24
	fsub	d30, d30, d25
	fmul	d31, d31, d31
	fmul	d28, d26, d28
	fmul	d29, d29, d29
	fmul	d30, d30, d30
	fadd	d31, d31, d29
	fadd	d31, d31, d30
	fadd	d31, d31, d0
	fsqrt	d31, d31
	fdiv	d31, d28, d31
	fsub	d27, d27, d31
	cmp	x5, x1
	bne	L4
	add	w8, w8, 1
	add	x7, x7, 8
	add	x6, x6, 8
	cmp	w8, w11
	bne	L10
L2:
	fadd	d0, d22, d27
	ret
L6:
	movi	d22, #0
	fmov	d27, d22
	b	L2
LFE2711:
	.align	2
	.p2align 5,,15
__ZL11forces_fullR6Systemd:
LFB2710:
	ldr	w1, [x0]
	cmp	w1, 0
	ble	L11
	ldr	x4, [x0, 8]
	fmov	d31, 1.0e+0
	mov	x5, 0
	ubfiz	x1, x1, 3, 32
	ldr	x3, [x0, 32]
	ldr	x2, [x0, 56]
	ldr	x6, [x0, 80]
	ldr	x9, [x0, 176]
	ldr	x8, [x0, 200]
	ldr	x7, [x0, 224]
	.p2align 5,,15
L14:
	movi	d27, #0
	mov	x0, 0
	ldr	d30, [x4, x5]
	ldr	d29, [x3, x5]
	fmov	d26, d27
	fmov	d25, d27
	ldr	d28, [x2, x5]
	.p2align 5,,15
L13:
	ldr	d24, [x4, x0]
	ldr	d23, [x3, x0]
	ldr	d22, [x2, x0]
	fsub	d24, d24, d30
	ldr	d20, [x6, x0]
	add	x0, x0, 8
	fsub	d23, d23, d29
	fsub	d22, d22, d28
	fmul	d2, d24, d24
	fmul	d1, d23, d23
	fmul	d21, d22, d22
	fadd	d1, d2, d1
	fadd	d21, d1, d21
	fadd	d21, d21, d0
	fsqrt	d21, d21
	fdiv	d21, d31, d21
	fmul	d20, d21, d20
	fmul	d20, d20, d21
	fmul	d20, d20, d21
	fmul	d24, d24, d20
	fmul	d23, d23, d20
	fmul	d20, d22, d20
	fadd	d25, d25, d24
	fadd	d26, d26, d23
	fadd	d27, d27, d20
	cmp	x1, x0
	bne	L13
	str	d25, [x9, x5]
	str	d26, [x8, x5]
	str	d27, [x7, x5]
	add	x5, x5, 8
	cmp	x1, x5
	bne	L14
L11:
	ret
LFE2710:
	.cstring
	.align	3
L.str.0:
	.ascii "usage: nbody [--n N] [--steps S] [--dt DT] [--eps EPS] [--seed SEED]\12             [--threads T] [--kernel full|sym-seq|sym-race|sym-atomic|sym-private]\12             [--out state.bin] [--energy]\12\0"
	.text
	.align	2
	.p2align 5,,15
__ZZ4mainENKUlvE_clEv.part.0:
LFB3531:
	adrp	x3, ___stderrp@GOTPAGE
	ldr	x3, [x3, ___stderrp@GOTPAGEOFF]
	adrp	x0, L.str.0@PAGE
	mov	x2, 194
	stp	x29, x30, [sp, -16]!
LCFI0:
	mov	x29, sp
LCFI1:
	add	x0, x0, L.str.0@PAGEOFF;
	mov	x1, 1
	ldr	x3, [x3]
	bl	_fwrite
	mov	w0, 2
	bl	_exit
LFE3531:
	.cstring
	.align	3
L.str.1:
	.ascii "cannot create std::vector larger than max_size()\0"
	.text
	.align	2
	.p2align 5,,15
__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0:
LFB3535:
	stp	x29, x30, [sp, -48]!
LCFI2:
	mov	x29, sp
LCFI3:
	mov	x2, 1152921504606846975
	stp	x19, x20, [sp, 16]
LCFI4:
	cmp	x1, x2
	bhi	L27
	mov	x19, x0
	cbz	x1, L28
	lsl	x2, x1, 3
	mov	x0, x2
	stp	x1, x2, [x29, 32]
	bl	__Znwm
	mov	x3, x0
	mov	x20, x0
	str	xzr, [x3], 8
	ldp	x1, x2, [x29, 32]
	str	x0, [x19]
	add	x4, x0, x2
	str	x4, [x19, 16]
	cmp	x1, 1
	beq	L22
	mov	x0, x3
	sub	x2, x2, #8
	str	x4, [x29, 40]
	mov	w1, 0
	bl	_memset
	ldr	x4, [x29, 40]
	add	x3, x4, x0
	sub	x3, x3, x20
	sub	x3, x3, #8
L22:
	str	x3, [x19, 8]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI5:
	ret
L28:
LCFI6:
	mov	x3, 0
	str	xzr, [x0]
	str	xzr, [x0, 16]
	b	L22
L27:
	adrp	x0, L.str.1@PAGE
	add	x0, x0, L.str.1@PAGEOFF;
	bl	__ZSt20__throw_length_errorPKc
LFE3535:
	.cstring
	.align	3
L.str.4:
	.ascii "basic_string: construction from null is not valid\0"
	.align	3
L.str.5:
	.ascii "--n\0"
	.align	3
L.str.6:
	.ascii "--steps\0"
	.align	3
L.str.7:
	.ascii "--eps\0"
	.align	3
L.str.8:
	.ascii "--seed\0"
	.align	3
L.str.9:
	.ascii "--out\0"
	.align	3
L.str.11:
	.ascii "kernel '%s' not available in this build\12\0"
	.align	3
L.str.12:
	.ascii "wb\0"
	.align	3
L.str.13:
	.ascii "cannot write %s\12\0"
	.align	3
L.str.14:
	.ascii "{\"variant\":\"%s\",\"kernel\":\"%s\",\"n\":%d,\"steps\":%d,\"threads\":%d,\"t_total\":%.6f,\"t_force\":%.6f,\"t_update\":%.6f,\"interactions\":%.0f,\"checksum\":%.17g\0"
	.align	3
L.str.15:
	.ascii "scalar\0"
	.align	3
L.str.16:
	.ascii ",\"e0\":%.17g,\"e1\":%.17g,\"p0\":[%.6e,%.6e,%.6e],\"p1\":[%.6e,%.6e,%.6e]\0"
	.align	3
L.str.17:
	.ascii "}\0"
	.align	3
L.str.18:
	.ascii "--threads\0"
	.section __TEXT,__text_startup,regular,pure_instructions
	.align	2
	.p2align 5,,15
	.globl _main
_main:
LFB2715:
	sub	sp, sp, #848
LCFI7:
	mov	x3, 4
	mov	w2, 30054
	stp	x29, x30, [sp, 80]
LCFI8:
	add	x29, sp, 80
LCFI9:
	movk	w2, 0x6c6c, lsl 16
	stp	x19, x20, [sp, 96]
LCFI10:
	mov	w20, w0
	add	x0, x29, 392
	stp	x0, x3, [x29, 376]
	add	x0, x29, 424
	stp	x21, x22, [sp, 112]
	stp	x23, x24, [sp, 128]
	stp	x25, x26, [sp, 144]
	stp	x27, x28, [sp, 160]
	stp	d8, d9, [sp, 176]
	str	w2, [x29, 392]
	strb	wzr, [x29, 396]
	stp	x0, xzr, [x29, 408]
	strb	wzr, [x29, 424]
	cmp	w20, 1
LCFI11:
	ble	L148
	mov	x22, x1
	adrp	x1, lC2@PAGE
	str	wzr, [x29, 248]
	adrp	x0, lC3@PAGE
	mov	w26, 11565
	ldr	d9, [x1, #lC2@PAGEOFF]
	mov	x1, 10394
	adrp	x24, L.str.9@PAGE
	movk	x1, 0x135, lsl 16
	movk	w26, 0x7464, lsl 16
	ldr	d8, [x0, #lC3@PAGEOFF]
	mov	w0, 1024
	add	x24, x24, L.str.9@PAGEOFF;
	add	w23, w26, 983040
	mov	w19, 1
	str	x1, [x29, 256]
	add	x21, x29, 536
	mov	w1, 100
	str	w0, [x29, 280]
	add	x0, x29, 520
	str	w1, [x29, 236]
	str	x0, [x29, 272]
	.p2align 5,,15
L72:
	sbfiz	x28, x19, 3, 32
	str	x21, [x29, 520]
	ldr	x25, [x22, x28]
	cbz	x25, L278
	mov	x0, x25
	bl	_strlen
	str	x0, [x29, 440]
	mov	x27, x0
	cmp	x0, 15
	bhi	L279
	cmp	x0, 1
	bne	L34
	ldrsb	w0, [x25]
	str	x27, [x29, 528]
	strb	wzr, [x29, 537]
	strb	w0, [x29, 536]
L35:
	adrp	x3, ___stderrp@GOTPAGE
	ldr	x3, [x3, ___stderrp@GOTPAGEOFF]
	adrp	x0, L.str.0@PAGE
	mov	x2, 194
	add	x0, x0, L.str.0@PAGEOFF;
	mov	x1, 1
	add	x25, x29, 376
	add	x27, x29, 408
	ldr	x3, [x3]
LEHB0:
	bl	_fwrite
LEHE0:
	ldr	x0, [x29, 272]
	mov	w27, 2
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.p2align 5,,15
L70:
	ldr	x0, [x29, 408]
	add	x1, x29, 424
	cmp	x0, x1
	beq	L122
	ldr	x1, [x29, 424]
	add	x1, x1, 1
	bl	__ZdlPvm
L122:
	ldr	x0, [x29, 376]
	add	x1, x29, 392
	cmp	x0, x1
	beq	L29
	ldr	x1, [x29, 392]
	add	x1, x1, 1
	bl	__ZdlPvm
L29:
	ldp	d8, d9, [sp, 176]
	mov	w0, w27
	ldp	x29, x30, [sp, 80]
	ldp	x19, x20, [sp, 96]
	ldp	x21, x22, [sp, 112]
	ldp	x23, x24, [sp, 128]
	ldp	x25, x26, [sp, 144]
	ldp	x27, x28, [sp, 160]
	add	sp, sp, 848
LCFI12:
	ret
	.p2align 2,,3
L34:
LCFI13:
	cbnz	x0, L280
	str	xzr, [x29, 528]
	strb	wzr, [x29, 536]
	b	L35
	.p2align 2,,3
L279:
	ldr	x0, [x29, 272]
	mov	x2, 0
	add	x1, x29, 440
LEHB1:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
LEHE1:
	ldr	x1, [x29, 440]
	str	x0, [x29, 520]
	str	x1, [x29, 536]
L33:
	mov	x2, x27
	mov	x1, x25
	bl	_memcpy
	ldr	x2, [x29, 440]
	ldr	x0, [x29, 520]
	strb	wzr, [x0, x2]
	str	x2, [x29, 528]
	cmp	x2, 3
	beq	L281
	cmp	x2, 7
	beq	L282
	cmp	x2, 4
	beq	L283
	cmp	x2, 5
	bne	L284
	ldr	x0, [x29, 520]
	mov	w2, 11565
	movk	w2, 0x7065, lsl 16
	ldr	w1, [x0]
	cmp	w1, w2
	beq	L285
L54:
	mov	x2, 5
	mov	x1, x24
	bl	_memcmp
	cbnz	w0, L35
	add	w19, w19, 1
	cmp	w19, w20
	bge	L286
	add	x28, x22, x28
	add	x27, x29, 408
	ldr	x28, [x28, 8]
	add	x25, x29, 376
	mov	x0, x28
	bl	_strlen
	ldr	x2, [x29, 416]
	mov	x4, x0
	mov	x3, x28
	mov	x0, x27
	mov	x1, 0
LEHB2:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE2:
	b	L43
	.p2align 2,,3
L281:
	ldr	x0, [x29, 520]
	mov	w1, 11565
	ldrh	w2, [x0]
	cmp	w2, w1
	bne	L35
	ldrb	w0, [x0, 2]
	cmp	w0, 110
	bne	L35
	add	w19, w19, 1
	cmp	w19, w20
	bge	L287
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 280]
L43:
	ldr	x0, [x29, 520]
	cmp	x0, x21
	beq	L71
L144:
	ldr	x1, [x29, 536]
	add	x1, x1, 1
	bl	__ZdlPvm
L71:
	add	w19, w19, 1
	cmp	w19, w20
	blt	L72
	stp	d10, d11, [x29, 112]
LCFI14:
	stp	d12, d13, [x29, 128]
LCFI15:
	stp	d14, d15, [x29, 144]
LCFI16:
L30:
	ldr	w1, [x29, 280]
	add	x2, x29, 592
	add	x3, x29, 624
	add	x4, x29, 656
	add	x5, x29, 688
	add	x6, x29, 720
	add	x23, x29, 528
	mov	x19, 0
	mov	x28, 0
	add	x26, x29, 440
	mov	x20, 1152921504606846975
	sxtw	x0, w1
	sbfiz	x27, x1, 3, 32
	str	w1, [x29, 520]
	sub	x21, x0, #1
	add	x1, x29, 560
	str	x0, [x29, 264]
	add	x0, x29, 528
	stp	xzr, xzr, [x0]
	stp	xzr, xzr, [x0, 16]
	add	x0, x29, 600
	stp	xzr, xzr, [x1]
	stp	xzr, xzr, [x1, 16]
	add	x1, x29, 552
	stp	xzr, xzr, [x2]
	stp	xzr, xzr, [x2, 16]
	stp	xzr, xzr, [x3]
	stp	xzr, xzr, [x3, 16]
	stp	xzr, xzr, [x4]
	stp	xzr, xzr, [x4, 16]
	stp	xzr, xzr, [x5]
	stp	xzr, xzr, [x5, 16]
	stp	xzr, xzr, [x6]
	stp	xzr, xzr, [x6, 16]
	stp	x23, x1, [x29, 440]
	add	x1, x29, 576
	stp	x1, x0, [x29, 456]
	add	x0, x29, 624
	str	x0, [x29, 472]
	add	x0, x29, 648
	str	xzr, [x29, 752]
	str	x0, [x29, 480]
	add	x0, x29, 672
	str	xzr, [x29, 760]
	str	x0, [x29, 488]
	add	x0, x29, 696
	str	x0, [x29, 496]
	add	x0, x29, 720
	str	x0, [x29, 504]
	add	x0, x29, 744
	str	x0, [x29, 512]
	b	L80
	.p2align 2,,3
L289:
	cmp	x0, x20
	bhi	L288
	mov	x0, x27
LEHB3:
	bl	__Znwm
	mov	x2, x27
	mov	w1, 0
	mov	x28, x0
	bl	_memset
	add	x0, x28, x27
	stp	x28, x0, [x23]
	str	x0, [x23, 16]
	cbz	x19, L75
	mov	x1, x24
	mov	x0, x19
	bl	__ZdlPvm
L75:
	ldr	x0, [x29, 272]
	add	x26, x26, 8
	cmp	x0, x26
	beq	L79
L290:
	ldr	x23, [x26]
	ldp	x19, x28, [x23]
L80:
	ldr	x24, [x23, 16]
	ldr	x0, [x29, 264]
	sub	x24, x24, x19
	cmp	x0, x24, asr 3
	bhi	L289
	sub	x2, x28, x19
	asr	x24, x2, 3
	cmp	x0, x24
	bls	L76
	cmp	x28, x19
	beq	L77
	mov	x0, x19
	mov	w1, 0
	bl	_memset
L77:
	sub	x24, x21, x24
	mov	x0, x28
	add	x2, x24, 1
	mov	w1, 0
	lsl	x2, x2, 3
	add	x28, x28, 8
	bl	_memset
	ldr	x0, [x29, 272]
	add	x24, x28, x24, lsl 3
	add	x26, x26, 8
	str	x24, [x23, 8]
	cmp	x0, x26
	bne	L290
L79:
	ldr	x2, [x29, 256]
	adrp	x5, __ZL8sm_state@PAGE
	fmul	d9, d9, d9
	ldr	w0, [x29, 280]
	ldr	x23, [x29, 528]
	str	x2, [x5, #__ZL8sm_state@PAGEOFF]
	ldr	x8, [x29, 552]
	ldr	x9, [x29, 576]
	ldr	x28, [x29, 624]
	ldr	x4, [x29, 648]
	ldr	x26, [x29, 672]
	cbz	w0, L81
	scvtf	d30, w0
	fmov	d21, 1.0e+0
	mov	x0, 4368491638549381120
	adrp	x1, lC10@PAGE
	mov	x16, 31765
	ldr	x14, [x29, 600]
	fmov	d24, x0
	movk	x16, 0x7f4a, lsl 16
	mov	x13, 58809
	ldr	d23, [x1, #lC10@PAGEOFF]
	mov	x12, 4587
	mov	x21, 63530
	mov	x20, 29759
	mov	x19, 61524
	fmov	d22, 5.0e-1
	mov	x17, 27753
	mov	x15, 59518
	fdiv	d21, d21, d30
	movk	x16, 0x79b9, lsl 32
	movk	x13, 0x1ce4, lsl 16
	movk	x12, 0x1331, lsl 16
	movk	x21, 0xfe94, lsl 16
	movk	x20, 0x7ddf, lsl 16
	movk	x19, 0xfd29, lsl 16
	movk	x17, 0x7c74, lsl 16
	movk	x15, 0xfbbe, lsl 16
	movk	x16, 0x9e37, lsl 48
	movk	x13, 0x476d, lsl 32
	movk	x12, 0x49bb, lsl 32
	movk	x21, 0xf372, lsl 32
	movk	x20, 0x6d2c, lsl 32
	movk	x19, 0xe6e5, lsl 32
	movk	x17, 0x609f, lsl 32
	movk	x15, 0xda58, lsl 32
	mov	x10, 0
	add	x11, x2, x16
	movk	x13, 0xbf58, lsl 48
	movk	x12, 0x94d0, lsl 48
	movk	x21, 0x3c6e, lsl 48
	movk	x20, 0xdaa6, lsl 48
	movk	x19, 0x78dd, lsl 48
	movk	x17, 0x1715, lsl 48
	movk	x15, 0xb54c, lsl 48
	.p2align 5,,15
L82:
	add	x6, x11, x20
	add	x3, x11, x19
	eor	x6, x6, x6, lsr 30
	add	x2, x11, x17
	add	x1, x11, x16
	eor	x3, x3, x3, lsr 30
	add	x0, x11, x21
	eor	x2, x2, x2, lsr 30
	mul	x6, x6, x13
	mul	x3, x3, x13
	mul	x2, x2, x13
	eor	x6, x6, x6, lsr 27
	eor	x3, x3, x3, lsr 27
	eor	x2, x2, x2, lsr 27
	mul	x6, x6, x12
	mul	x3, x3, x12
	eor	x1, x1, x1, lsr 30
	eor	x6, x6, x6, lsr 31
	eor	x3, x3, x3, lsr 31
	mul	x2, x2, x12
	fmov	d31, x6
	mul	x1, x1, x13
	eor	x0, x0, x0, lsr 30
	eor	x2, x2, x2, lsr 31
	eor	x1, x1, x1, lsr 27
	mul	x0, x0, x13
	eor	x6, x11, x11, lsr 30
	add	x11, x11, x15
	mul	x1, x1, x12
	eor	x0, x0, x0, lsr 27
	ushr	d28, d31, 11
	fmov	d31, x3
	eor	x1, x1, x1, lsr 31
	mul	x0, x0, x12
	mul	x3, x6, x13
	eor	x0, x0, x0, lsr 31
	scvtf	d28, d28
	eor	x3, x3, x3, lsr 27
	ushr	d29, d31, 11
	fmov	d31, x2
	mul	x2, x3, x12
	fmul	d28, d28, d24
	eor	x2, x2, x2, lsr 31
	scvtf	d29, d29
	fsub	d28, d28, d22
	ushr	d30, d31, 11
	fmov	d31, x1
	fmul	d29, d29, d24
	scvtf	d30, d30
	fmul	d28, d28, d23
	fsub	d29, d29, d22
	ushr	d26, d31, 11
	fmov	d31, x0
	fmul	d30, d30, d24
	scvtf	d26, d26
	fmul	d29, d29, d23
	fsub	d30, d30, d22
	ushr	d27, d31, 11
	fmov	d31, x2
	fmul	d26, d26, d24
	scvtf	d27, d27
	fmul	d30, d30, d23
	ushr	d25, d31, 11
	fmul	d27, d27, d24
	scvtf	d25, d25
	fmul	d25, d25, d24
	str	d25, [x23, x10]
	str	d26, [x8, x10]
	str	d27, [x9, x10]
	str	d28, [x28, x10]
	str	d29, [x4, x10]
	str	d30, [x26, x10]
	str	d21, [x14, x10]
	add	x10, x10, 8
	cmp	x27, x10
	bne	L82
	ldr	x0, [x29, 256]
	add	x2, x0, x15
	ldr	w0, [x29, 280]
	sub	w0, w0, #1
	lsl	x1, x0, 3
	madd	x0, x0, x15, x2
	ldr	w2, [x29, 248]
	str	d30, [x26, x1]
	str	d21, [x14, x1]
	str	x0, [x5, #__ZL8sm_state@PAGEOFF]
	and	w3, w2, 1
	str	w3, [x29, 232]
	cbnz	w2, L86
L84:
	movi	d13, #0
	fmov	d10, d13
	str	d13, [x29, 160]
	str	d13, [x29, 208]
L85:
	ldr	x20, [x29, 264]
	add	x0, x29, 304
	str	x4, [x29, 224]
	ldr	x25, [x29, 696]
	stp	x9, x8, [x29, 240]
	mov	x1, x20
	ldr	x24, [x29, 720]
	str	xzr, [x29, 304]
	ldr	x22, [x29, 744]
	str	xzr, [x29, 320]
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE3:
	ldr	x2, [x29, 320]
	mov	x1, x20
	add	x0, x29, 328
	str	xzr, [x29, 328]
	ldr	x19, [x29, 304]
	str	xzr, [x29, 344]
	str	x2, [x29, 168]
LEHB4:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE4:
	ldr	x2, [x29, 344]
	mov	x1, x20
	add	x0, x29, 352
	str	xzr, [x29, 352]
	ldr	x20, [x29, 328]
	str	xzr, [x29, 368]
	str	x2, [x29, 176]
LEHB5:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE5:
	ldr	x0, [x29, 368]
	ldr	x21, [x29, 352]
	str	x0, [x29, 184]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 192]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 256]
	ldp	x2, x0, [x29, 376]
	cmp	x0, 4
	beq	L291
L88:
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	adrp	x1, L.str.11@PAGE
	add	x1, x1, L.str.11@PAGEOFF;
	str	x2, [sp]
	ldr	x0, [x0]
LEHB6:
	bl	_fprintf
L96:
	mov	w0, 2
	bl	_exit
	.p2align 2,,3
L282:
LCFI17:
	ldr	x0, [x29, 520]
	ldr	w1, [x0]
	cmp	w1, w23
	bne	L35
	ldrh	w2, [x0, 4]
	mov	w1, 28773
	cmp	w2, w1
	bne	L35
	ldrb	w0, [x0, 6]
	cmp	w0, 115
	bne	L35
	add	w19, w19, 1
	cmp	w19, w20
	bge	L292
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 236]
	b	L43
	.p2align 2,,3
L76:
LCFI18:
	cbz	x0, L78
	mov	x0, x19
	mov	x2, x27
	mov	w1, 0
	add	x19, x19, x27
	bl	_memset
L78:
	cmp	x19, x28
	beq	L75
	str	x19, [x23, 8]
	b	L75
	.p2align 2,,3
L283:
LCFI19:
	ldr	x0, [x29, 520]
	ldr	w0, [x0]
	cmp	w0, w26
	bne	L35
	add	w19, w19, 1
	cmp	w19, w20
	bge	L293
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d8, d0
	b	L43
	.p2align 2,,3
L284:
	cmp	x2, 6
	beq	L58
	cmp	x2, 9
	bne	L294
	adrp	x1, L.str.18@PAGE
	ldr	x0, [x29, 520]
	add	x1, x1, L.str.18@PAGEOFF;
	bl	_memcmp
	cbnz	w0, L35
	add	w19, w19, 1
	cmp	w19, w20
	bge	L295
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	b	L43
	.p2align 2,,3
L58:
	ldr	x0, [x29, 520]
	mov	w1, 11565
	movk	w1, 0x6573, lsl 16
	ldr	w2, [x0]
	cmp	w2, w1
	bne	L35
	ldrh	w1, [x0, 4]
	mov	w0, 25701
	cmp	w1, w0
	bne	L35
	add	w19, w19, 1
	cmp	w19, w20
	bge	L296
	add	x28, x22, x28
	mov	w2, 10
	ldr	x0, [x28, 8]
	mov	x1, 0
	bl	_strtoull
	str	x0, [x29, 256]
	b	L43
L285:
	ldrb	w1, [x0, 4]
	cmp	w1, 115
	bne	L54
	add	w19, w19, 1
	cmp	w19, w20
	bge	L297
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d9, d0
	b	L43
L291:
LCFI20:
	ldr	w0, [x2]
	mov	w1, w0
	mov	w0, 30054
	movk	w0, 0x6c6c, lsl 16
	str	w1, [x29, 200]
	cmp	w1, w0
	bne	L88
	ldr	x0, [x29, 272]
	fmov	d0, d9
	bl	__ZL11forces_fullR6Systemd
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 256]
	mov	x2, 225833675390976
	movi	d30, #0
	movk	x2, 0x41cd, lsl 48
	ldp	x9, x8, [x29, 240]
	fmov	d11, 5.0e-1
	fmov	d12, x2
	fmov	d15, d30
	sub	x0, x0, x1
	ldr	x4, [x29, 224]
	mov	w1, 0
	scvtf	d14, x0
	ldr	w0, [x29, 236]
	fdiv	d14, d14, d12
	fadd	d14, d14, d30
	cmp	w0, 0
	ble	L90
	str	x26, [x29, 240]
	mov	x26, x27
	mov	x27, x20
	mov	x20, x28
	mov	x28, x19
	stp	x9, x8, [x29, 216]
	mov	x19, x23
	mov	x23, x21
	mov	x21, x4
	str	w1, [x29, 256]
	.p2align 5,,15
L89:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 248]
	ldr	w0, [x29, 280]
	cbz	w0, L91
	ldr	x1, [x29, 240]
	mov	x0, 0
	ldp	x9, x8, [x29, 216]
	.p2align 5,,15
L92:
	ldr	d30, [x25, x0]
	ldr	d27, [x20, x0]
	ldr	d28, [x19, x0]
	fmul	d30, d30, d11
	fmul	d27, d8, d27
	fmul	d30, d30, d8
	fmul	d30, d30, d8
	fadd	d30, d30, d27
	fadd	d30, d28, d30
	str	d30, [x19, x0]
	ldr	d30, [x24, x0]
	ldr	d27, [x21, x0]
	ldr	d28, [x8, x0]
	fmul	d30, d30, d11
	fmul	d27, d8, d27
	fmul	d30, d30, d8
	fmul	d30, d30, d8
	fadd	d30, d30, d27
	fadd	d30, d28, d30
	str	d30, [x8, x0]
	ldr	d30, [x22, x0]
	ldr	d27, [x1, x0]
	ldr	d28, [x9, x0]
	fmul	d30, d30, d11
	fmul	d27, d8, d27
	fmul	d30, d30, d8
	fmul	d30, d30, d8
	fadd	d30, d30, d27
	fadd	d30, d28, d30
	str	d30, [x9, x0]
	ldr	d30, [x25, x0]
	str	d30, [x28, x0]
	ldr	d30, [x24, x0]
	str	d30, [x27, x0]
	ldr	d30, [x22, x0]
	str	d30, [x23, x0]
	add	x0, x0, 8
	cmp	x0, x26
	bne	L92
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 248]
	sub	x0, x0, x1
	scvtf	d30, x0
	fdiv	d30, d30, d12
	fadd	d15, d15, d30
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x7, [x29, 384]
	mov	x2, x0
L143:
	ldr	x0, [x29, 376]
	cmp	x7, 4
	beq	L298
L93:
	adrp	x1, L.str.11@PAGE
	str	x0, [sp]
	mov	x19, x28
	adrp	x2, ___stderrp@GOTPAGE
	ldr	x2, [x2, ___stderrp@GOTPAGEOFF]
	add	x1, x1, L.str.11@PAGEOFF;
	mov	x20, x27
	mov	x21, x23
	ldr	x0, [x2]
	bl	_fprintf
	b	L96
	.p2align 2,,3
L298:
	ldr	w7, [x0]
	ldr	w1, [x29, 200]
	cmp	w7, w1
	bne	L93
	ldr	x0, [x29, 272]
	fmov	d0, d9
	str	x2, [x29, 248]
	bl	__ZL11forces_fullR6Systemd
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x2, [x29, 248]
	sub	x0, x0, x2
	scvtf	d30, x0
	fdiv	d30, d30, d12
	fadd	d14, d14, d30
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	w1, [x29, 280]
	str	x0, [x29, 248]
	mov	x0, 0
	cbz	w1, L95
	ldr	x1, [x29, 240]
	.p2align 5,,15
L94:
	ldr	d27, [x25, x0]
	ldr	d30, [x28, x0]
	ldr	d28, [x20, x0]
	fadd	d30, d30, d27
	fmul	d30, d30, d11
	fmul	d30, d30, d8
	fadd	d30, d28, d30
	str	d30, [x20, x0]
	ldr	d27, [x24, x0]
	ldr	d30, [x27, x0]
	ldr	d28, [x21, x0]
	fadd	d30, d30, d27
	fmul	d30, d30, d11
	fmul	d30, d30, d8
	fadd	d30, d28, d30
	str	d30, [x21, x0]
	ldr	d30, [x23, x0]
	ldr	d27, [x22, x0]
	ldr	d28, [x1, x0]
	fadd	d30, d30, d27
	fmul	d30, d30, d11
	fmul	d30, d30, d8
	fadd	d30, d28, d30
	str	d30, [x1, x0]
	add	x0, x0, 8
	cmp	x26, x0
	bne	L94
L95:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x2, [x29, 248]
	ldr	w1, [x29, 256]
	sub	x0, x0, x2
	scvtf	d30, x0
	ldr	w0, [x29, 236]
	add	w1, w1, 1
	str	w1, [x29, 256]
	fdiv	d30, d30, d12
	fadd	d15, d15, d30
	cmp	w1, w0
	bne	L89
	mov	x4, x21
	ldp	x9, x8, [x29, 216]
	mov	x21, x23
	mov	x23, x19
	mov	x19, x28
	mov	x28, x20
	mov	x20, x27
	mov	x27, x26
	ldr	x26, [x29, 240]
L90:
	stp	x4, x9, [x29, 240]
	str	x8, [x29, 256]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 200]
	ldr	x0, [x29, 600]
	ldp	x4, x9, [x29, 240]
	str	x0, [x29, 216]
	ldr	w0, [x29, 232]
	ldr	x8, [x29, 256]
	ldr	x13, [x29, 416]
	cbnz	w0, L299
	movi	d8, #0
	fmov	d9, d8
	fmov	d12, d8
	fmov	d11, d8
	cbnz	x13, L101
L103:
	ldr	w0, [x29, 280]
	cbz	w0, L154
L147:
	movi	d30, #0
	mov	x0, 0
	.p2align 5,,15
L107:
	ldr	d31, [x23, x0]
	ldr	d28, [x8, x0]
	ldr	d29, [x9, x0]
	add	x0, x0, 8
	fadd	d31, d31, d28
	fadd	d31, d31, d29
	fadd	d30, d30, d31
	cmp	x27, x0
	bne	L107
L102:
	ldp	x2, x0, [x29, 192]
	mov	x1, 225833675390976
	fmov	d25, 1.0e+0
	movk	x1, 0x41cd, lsl 48
	stp	x4, x9, [x29, 256]
	sub	x0, x0, x2
	ldr	w4, [x29, 236]
	fmov	d27, x1
	scvtf	d29, x0
	adrp	x1, L.str.15@PAGE
	ldr	w2, [x29, 280]
	add	x1, x1, L.str.15@PAGEOFF;
	adrp	x0, L.str.14@PAGE
	str	d30, [sp, 72]
	add	x0, x0, L.str.14@PAGEOFF;
	ldr	x3, [x29, 376]
	scvtf	d31, w4
	str	w4, [sp, 24]
	str	x8, [x29, 272]
	scvtf	d26, w2
	str	w2, [sp, 16]
	mov	w2, 1
	stp	x1, x3, [sp]
	fdiv	d30, d29, d27
	fadd	d31, d31, d25
	str	w2, [sp, 32]
	fmul	d31, d31, d26
	fmul	d31, d31, d26
	stp	d30, d14, [sp, 40]
	stp	d15, d31, [sp, 56]
	bl	_printf
	ldr	w0, [x29, 232]
	ldp	x4, x9, [x29, 256]
	ldr	x8, [x29, 272]
	cbz	w0, L108
	fmov	x2, d11
	adrp	x0, L.str.16@PAGE
	ldr	d31, [x29, 208]
	add	x0, x0, L.str.16@PAGEOFF;
	stp	d13, d8, [sp, 32]
	ldr	x1, [x29, 160]
	stp	d9, d12, [sp, 48]
	stp	x4, x9, [x29, 264]
	stp	x1, x2, [sp]
	stp	d10, d31, [sp, 16]
	str	x8, [x29, 280]
	bl	_printf
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L108:
	adrp	x0, L.str.17@PAGE
	add	x0, x0, L.str.17@PAGEOFF;
	stp	x4, x9, [x29, 264]
	str	x8, [x29, 280]
	bl	_puts
	ldr	x8, [x29, 280]
	mov	w27, 0
	ldp	x4, x9, [x29, 264]
L105:
	cbz	x21, L109
	stp	x4, x9, [x29, 264]
	ldr	x0, [x29, 184]
	str	x8, [x29, 280]
	sub	x1, x0, x21
	mov	x0, x21
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L109:
	cbz	x20, L110
	stp	x4, x9, [x29, 264]
	ldr	x0, [x29, 176]
	str	x8, [x29, 280]
	sub	x1, x0, x20
	mov	x0, x20
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L110:
	cbz	x19, L111
	stp	x4, x9, [x29, 264]
	ldr	x0, [x29, 168]
	str	x8, [x29, 280]
	sub	x1, x0, x19
	mov	x0, x19
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L111:
	cbz	x22, L112
	mov	x0, x22
	stp	x4, x9, [x29, 264]
	ldr	x1, [x29, 760]
	str	x8, [x29, 280]
	sub	x1, x1, x22
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L112:
	cbz	x24, L113
	mov	x0, x24
	stp	x4, x9, [x29, 264]
	ldr	x1, [x29, 736]
	str	x8, [x29, 280]
	sub	x1, x1, x24
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L113:
	cbz	x25, L114
	mov	x0, x25
	stp	x4, x9, [x29, 264]
	ldr	x1, [x29, 712]
	str	x8, [x29, 280]
	sub	x1, x1, x25
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L114:
	cbz	x26, L115
	mov	x0, x26
	stp	x4, x9, [x29, 264]
	ldr	x1, [x29, 688]
	str	x8, [x29, 280]
	sub	x1, x1, x26
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
	ldp	x4, x9, [x29, 264]
L115:
	cbz	x4, L116
	mov	x0, x4
	stp	x9, x8, [x29, 272]
	ldr	x1, [x29, 664]
	sub	x1, x1, x4
	bl	__ZdlPvm
	ldp	x9, x8, [x29, 272]
L116:
	cbz	x28, L117
	mov	x0, x28
	stp	x9, x8, [x29, 272]
	ldr	x1, [x29, 640]
	sub	x1, x1, x28
	bl	__ZdlPvm
	ldp	x9, x8, [x29, 272]
L117:
	ldr	x0, [x29, 216]
	cbz	x0, L118
	ldr	x1, [x29, 616]
	stp	x9, x8, [x29, 272]
	sub	x1, x1, x0
	bl	__ZdlPvm
	ldp	x9, x8, [x29, 272]
L118:
	cbz	x9, L119
	mov	x0, x9
	str	x8, [x29, 280]
	ldr	x1, [x29, 592]
	sub	x1, x1, x9
	bl	__ZdlPvm
	ldr	x8, [x29, 280]
L119:
	cbz	x8, L120
	ldr	x1, [x29, 568]
	mov	x0, x8
	sub	x1, x1, x8
	bl	__ZdlPvm
L120:
	cbz	x23, L277
	ldr	x1, [x29, 544]
	mov	x0, x23
	sub	x1, x1, x23
	bl	__ZdlPvm
	ldp	d10, d11, [x29, 112]
LCFI21:
	ldp	d12, d13, [x29, 128]
LCFI22:
	ldp	d14, d15, [x29, 144]
LCFI23:
	b	L70
	.p2align 2,,3
L91:
LCFI24:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 248]
	mov	x7, 225833675390976
	movk	x7, 0x41cd, lsl 48
	fmov	d28, x7
	sub	x0, x0, x1
	scvtf	d30, x0
	fdiv	d30, d30, d28
	fadd	d15, d15, d30
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x7, [x29, 384]
	mov	x2, x0
	b	L143
L277:
	ldp	d10, d11, [x29, 112]
LCFI25:
	ldp	d12, d13, [x29, 128]
LCFI26:
	ldp	d14, d15, [x29, 144]
LCFI27:
	b	L70
L299:
LCFI28:
	ldr	x0, [x29, 272]
	fmov	d0, d9
	bl	__ZL12total_energyRK6Systemd
	ldr	w0, [x29, 280]
	fmov	d11, d0
	ldp	x4, x9, [x29, 240]
	ldr	x8, [x29, 256]
	cbz	w0, L98
	movi	d12, #0
	mov	x0, 0
	ldr	x1, [x29, 216]
	fmov	d9, d12
	fmov	d8, d12
	.p2align 5,,15
L99:
	ldr	d31, [x1, x0]
	ldr	d29, [x28, x0]
	ldr	d30, [x4, x0]
	ldr	d27, [x26, x0]
	add	x0, x0, 8
	fmul	d29, d31, d29
	fmul	d30, d31, d30
	fmul	d31, d31, d27
	fadd	d8, d8, d29
	fadd	d9, d9, d30
	fadd	d12, d12, d31
	cmp	x27, x0
	bne	L99
	cbz	x13, L147
L101:
	adrp	x1, L.str.12@PAGE
	ldr	x0, [x29, 408]
	add	x1, x1, L.str.12@PAGEOFF;
	stp	x4, x9, [x29, 248]
	str	x8, [x29, 272]
	bl	_fopen
	str	x0, [x29, 224]
	ldr	x8, [x29, 272]
	ldp	x4, x9, [x29, 248]
	cbz	x0, L300
	mov	x2, 1
	mov	x1, 4
	stp	x4, x9, [x29, 248]
	ldr	w0, [x29, 280]
	str	x8, [x29, 272]
	ldr	x3, [x29, 224]
	str	w0, [x29, 300]
	add	x0, x29, 300
	bl	_fwrite
	add	x0, x29, 528
	ldr	x8, [x29, 272]
	add	x5, x29, 440
	ldp	x4, x9, [x29, 248]
	str	x0, [x29, 440]
	add	x0, x29, 552
	str	x0, [x29, 448]
	add	x0, x29, 576
	str	x0, [x29, 456]
	add	x0, x29, 624
	str	x0, [x29, 464]
	add	x0, x29, 648
	str	x0, [x29, 472]
	add	x0, x29, 672
	str	x0, [x29, 480]
	add	x0, x29, 696
	str	x0, [x29, 488]
	add	x0, x29, 720
	str	x0, [x29, 496]
	add	x0, x29, 744
	str	x0, [x29, 504]
	.p2align 5,,15
L106:
	ldr	x0, [x5]
	mov	x1, 8
	str	x8, [x29, 256]
	ldr	x3, [x29, 224]
	str	x5, [x29, 272]
	ldr	x2, [x29, 264]
	ldr	x0, [x0]
	stp	x4, x9, [x29, 240]
	bl	_fwrite
	ldr	x5, [x29, 272]
	add	x0, x29, 512
	ldp	x4, x9, [x29, 240]
	add	x5, x5, 8
	ldr	x8, [x29, 256]
	cmp	x5, x0
	bne	L106
	ldr	x0, [x29, 224]
	stp	x4, x9, [x29, 256]
	str	x8, [x29, 272]
	bl	_fclose
LEHE6:
	ldr	x8, [x29, 272]
	ldp	x4, x9, [x29, 256]
	b	L103
L86:
	movi	d13, #0
	ldr	x0, [x29, 272]
	fmov	d0, d9
	stp	x4, x9, [x29, 240]
	str	x8, [x29, 256]
	fmov	d10, d13
	bl	__ZL12total_energyRK6Systemd
	ldr	x8, [x29, 256]
	mov	x0, 0
	ldp	x4, x9, [x29, 240]
	str	d0, [x29, 160]
	str	d13, [x29, 208]
	.p2align 5,,15
L87:
	ldr	d30, [x14, x0]
	ldr	d29, [x4, x0]
	ldr	d31, [x29, 208]
	ldr	d28, [x28, x0]
	fmul	d29, d30, d29
	ldr	d27, [x26, x0]
	add	x0, x0, 8
	fmul	d28, d30, d28
	fadd	d31, d31, d29
	fmul	d30, d30, d27
	fadd	d10, d10, d28
	str	d31, [x29, 208]
	fadd	d13, d13, d30
	cmp	x27, x0
	bne	L87
	b	L85
L294:
LCFI29:
	cmp	x2, 8
	bne	L35
	ldr	x0, [x29, 520]
	mov	x2, 11565
	movk	x2, 0x656b, lsl 16
	movk	x2, 0x6e72, lsl 32
	movk	x2, 0x6c65, lsl 48
	ldr	x1, [x0]
	cmp	x1, x2
	beq	L301
	mov	x2, 11565
	movk	x2, 0x6e65, lsl 16
	movk	x2, 0x7265, lsl 32
	movk	x2, 0x7967, lsl 48
	cmp	x1, x2
	bne	L35
	cmp	x0, x21
	beq	L155
	mov	w1, 1
	str	w1, [x29, 248]
	b	L144
L301:
	add	w19, w19, 1
	cmp	w19, w20
	bge	L302
	add	x28, x22, x28
	add	x25, x29, 376
	ldr	x28, [x28, 8]
	add	x27, x29, 408
	mov	x0, x28
	bl	_strlen
	ldr	x2, [x29, 384]
	mov	x4, x0
	mov	x3, x28
	mov	x0, x25
	mov	x1, 0
LEHB7:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE7:
	b	L43
L81:
LCFI30:
	ldr	w0, [x29, 248]
	and	w1, w0, 1
	str	w1, [x29, 232]
	cbz	w0, L84
	movi	d13, #0
	ldr	x0, [x29, 272]
	fmov	d0, d9
	stp	x4, x9, [x29, 240]
	str	x8, [x29, 256]
	fmov	d10, d13
	bl	__ZL12total_energyRK6Systemd
	ldr	x8, [x29, 256]
	ldp	x4, x9, [x29, 240]
	str	d0, [x29, 160]
	str	d13, [x29, 208]
	b	L85
L300:
	ldr	x2, [x29, 408]
	adrp	x1, L.str.13@PAGE
	add	x1, x1, L.str.13@PAGEOFF;
	stp	x4, x9, [x29, 264]
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	str	x2, [sp]
	str	x8, [x29, 280]
	ldr	x0, [x0]
LEHB8:
	bl	_fprintf
LEHE8:
	ldr	x8, [x29, 280]
	mov	w27, 1
	ldp	x4, x9, [x29, 264]
	b	L105
L154:
	movi	d30, #0
	b	L102
L148:
LCFI31:
	adrp	x0, lC2@PAGE
	stp	d10, d11, [x29, 112]
LCFI32:
	stp	d12, d13, [x29, 128]
LCFI33:
	ldr	d9, [x0, #lC2@PAGEOFF]
	mov	x0, 10394
	movk	x0, 0x135, lsl 16
	stp	d14, d15, [x29, 144]
LCFI34:
	str	wzr, [x29, 248]
	str	x0, [x29, 256]
	adrp	x0, lC3@PAGE
	ldr	d8, [x0, #lC3@PAGEOFF]
	mov	w0, 100
	str	w0, [x29, 236]
	mov	w0, 1024
	str	w0, [x29, 280]
	add	x0, x29, 520
	str	x0, [x29, 272]
	b	L30
L98:
	movi	d8, #0
	fmov	d9, d8
	fmov	d12, d8
	cbnz	x13, L101
	fmov	d30, d8
	b	L102
L155:
LCFI35:
	mov	w0, 1
	str	w0, [x29, 248]
	b	L71
L280:
	mov	x0, x21
	b	L33
L292:
	add	x25, x29, 376
	add	x27, x29, 408
LEHB9:
	bl	__ZZ4mainENKUlvE_clEv.part.0
L296:
	add	x25, x29, 376
	add	x27, x29, 408
	bl	__ZZ4mainENKUlvE_clEv.part.0
L302:
	add	x25, x29, 376
	add	x27, x29, 408
	bl	__ZZ4mainENKUlvE_clEv.part.0
L293:
	add	x25, x29, 376
	add	x27, x29, 408
	bl	__ZZ4mainENKUlvE_clEv.part.0
L295:
	add	x25, x29, 376
	add	x27, x29, 408
	bl	__ZZ4mainENKUlvE_clEv.part.0
L287:
	add	x25, x29, 376
	add	x27, x29, 408
	bl	__ZZ4mainENKUlvE_clEv.part.0
L297:
	add	x25, x29, 376
	add	x27, x29, 408
	bl	__ZZ4mainENKUlvE_clEv.part.0
L286:
	add	x25, x29, 376
	add	x27, x29, 408
	bl	__ZZ4mainENKUlvE_clEv.part.0
LEHE9:
L159:
LCFI36:
	mov	x21, x0
L130:
	cbz	x19, L131
L303:
	ldr	x0, [x29, 168]
	sub	x1, x0, x19
	mov	x0, x19
	bl	__ZdlPvm
L131:
	mov	x19, x21
L132:
	ldr	x0, [x29, 744]
	cbz	x0, L133
	ldr	x1, [x29, 760]
	sub	x1, x1, x0
	bl	__ZdlPvm
L133:
	ldr	x0, [x29, 720]
	cbz	x0, L134
	ldr	x1, [x29, 736]
	sub	x1, x1, x0
	bl	__ZdlPvm
L134:
	ldr	x0, [x29, 696]
	cbz	x0, L135
	ldr	x1, [x29, 712]
	sub	x1, x1, x0
	bl	__ZdlPvm
L135:
	ldr	x0, [x29, 672]
	cbz	x0, L136
	ldr	x1, [x29, 688]
	sub	x1, x1, x0
	bl	__ZdlPvm
L136:
	ldr	x0, [x29, 648]
	cbz	x0, L137
	ldr	x1, [x29, 664]
	sub	x1, x1, x0
	bl	__ZdlPvm
L137:
	ldr	x0, [x29, 624]
	cbz	x0, L138
	ldr	x1, [x29, 640]
	sub	x1, x1, x0
	bl	__ZdlPvm
L138:
	ldr	x0, [x29, 600]
	cbz	x0, L139
	ldr	x1, [x29, 616]
	sub	x1, x1, x0
	bl	__ZdlPvm
L139:
	ldr	x0, [x29, 576]
	cbz	x0, L140
	ldr	x1, [x29, 592]
	sub	x1, x1, x0
	bl	__ZdlPvm
L140:
	ldr	x0, [x29, 552]
	cbz	x0, L141
	ldr	x1, [x29, 568]
	sub	x1, x1, x0
	bl	__ZdlPvm
L141:
	ldr	x0, [x29, 528]
	cbz	x0, L142
	ldr	x1, [x29, 544]
	sub	x1, x1, x0
	bl	__ZdlPvm
L142:
	add	x25, x29, 376
	add	x27, x29, 408
L125:
	mov	x0, x27
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x25
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x19
LEHB10:
	bl	__Unwind_Resume
LEHE10:
L158:
	mov	x19, x0
	b	L132
L288:
	adrp	x0, L.str.1@PAGE
	add	x0, x0, L.str.1@PAGEOFF;
LEHB11:
	bl	__ZSt20__throw_length_errorPKc
LEHE11:
L156:
LCFI37:
	mov	x19, x0
	ldr	x0, [x29, 272]
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	stp	d10, d11, [x29, 112]
LCFI38:
	stp	d12, d13, [x29, 128]
LCFI39:
	stp	d14, d15, [x29, 144]
LCFI40:
	b	L125
L157:
LCFI41:
	add	x25, x29, 376
	mov	x19, x0
	stp	d10, d11, [x29, 112]
LCFI42:
	add	x27, x29, 408
	stp	d12, d13, [x29, 128]
LCFI43:
	stp	d14, d15, [x29, 144]
LCFI44:
	b	L125
L160:
	mov	x21, x0
	cbz	x20, L130
L304:
	ldr	x0, [x29, 176]
	sub	x1, x0, x20
	mov	x0, x20
	bl	__ZdlPvm
	cbnz	x19, L303
	b	L131
L161:
	mov	x22, x0
	cbz	x21, L127
	ldr	x0, [x29, 184]
	sub	x1, x0, x21
	mov	x0, x21
	bl	__ZdlPvm
L127:
	mov	x21, x22
	cbnz	x20, L304
	b	L130
L278:
LCFI45:
	adrp	x0, L.str.4@PAGE
	add	x0, x0, L.str.4@PAGEOFF;
LEHB12:
	bl	__ZSt19__throw_logic_errorPKc
LEHE12:
LFE2715:
	.section __TEXT,__gcc_except_tab
	.p2align	2
GCC_except_table0:
LLSDA2715:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 LLSDACSE2715-LLSDACSB2715
LLSDACSB2715:
	.uleb128 LEHB0-LFB2715
	.uleb128 LEHE0-LEHB0
	.uleb128 L156-LFB2715
	.uleb128 0
	.uleb128 LEHB1-LFB2715
	.uleb128 LEHE1-LEHB1
	.uleb128 L157-LFB2715
	.uleb128 0
	.uleb128 LEHB2-LFB2715
	.uleb128 LEHE2-LEHB2
	.uleb128 L156-LFB2715
	.uleb128 0
	.uleb128 LEHB3-LFB2715
	.uleb128 LEHE3-LEHB3
	.uleb128 L158-LFB2715
	.uleb128 0
	.uleb128 LEHB4-LFB2715
	.uleb128 LEHE4-LEHB4
	.uleb128 L159-LFB2715
	.uleb128 0
	.uleb128 LEHB5-LFB2715
	.uleb128 LEHE5-LEHB5
	.uleb128 L160-LFB2715
	.uleb128 0
	.uleb128 LEHB6-LFB2715
	.uleb128 LEHE6-LEHB6
	.uleb128 L161-LFB2715
	.uleb128 0
	.uleb128 LEHB7-LFB2715
	.uleb128 LEHE7-LEHB7
	.uleb128 L156-LFB2715
	.uleb128 0
	.uleb128 LEHB8-LFB2715
	.uleb128 LEHE8-LEHB8
	.uleb128 L161-LFB2715
	.uleb128 0
	.uleb128 LEHB9-LFB2715
	.uleb128 LEHE9-LEHB9
	.uleb128 L156-LFB2715
	.uleb128 0
	.uleb128 LEHB10-LFB2715
	.uleb128 LEHE10-LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 LEHB11-LFB2715
	.uleb128 LEHE11-LEHB11
	.uleb128 L158-LFB2715
	.uleb128 0
	.uleb128 LEHB12-LFB2715
	.uleb128 LEHE12-LEHB12
	.uleb128 L157-LFB2715
	.uleb128 0
LLSDACSE2715:
	.section __TEXT,__text_startup,regular,pure_instructions
	.zerofill __DATA,__bss,__ZL8sm_state,8,3
	.literal8
	.align	3
lC2:
	.word	1202590843
	.word	1065646817
	.align	3
lC3:
	.word	-755914244
	.word	1062232653
	.align	3
lC10:
	.word	-1717986918
	.word	1069128089
	.section __TEXT,__eh_frame,coalesced,no_toc+strip_static_syms+live_support
EH_frame1:
	.set L$set$0,LECIE1-LSCIE1
	.long L$set$0
LSCIE1:
	.long	0
	.byte	0x3
	.ascii "zPLR\0"
	.uleb128 0x1
	.sleb128 -8
	.uleb128 0x1e
	.uleb128 0x7
	.byte	0x9b
L_got_pcr0:
	.long	___gxx_personality_v0@GOT-L_got_pcr0
	.byte	0x10
	.byte	0x10
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.align	3
LECIE1:
LSFDE1:
	.set L$set$1,LEFDE1-LASFDE1
	.long L$set$1
LASFDE1:
	.long	LASFDE1-EH_frame1
	.quad	LFB2711-.
	.set L$set$2,LFE2711-LFB2711
	.quad L$set$2
	.uleb128 0x8
	.quad	0
	.align	3
LEFDE1:
LSFDE3:
	.set L$set$3,LEFDE3-LASFDE3
	.long L$set$3
LASFDE3:
	.long	LASFDE3-EH_frame1
	.quad	LFB2710-.
	.set L$set$4,LFE2710-LFB2710
	.quad L$set$4
	.uleb128 0x8
	.quad	0
	.align	3
LEFDE3:
LSFDE5:
	.set L$set$5,LEFDE5-LASFDE5
	.long L$set$5
LASFDE5:
	.long	LASFDE5-EH_frame1
	.quad	LFB3531-.
	.set L$set$6,LFE3531-LFB3531
	.quad L$set$6
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$7,LCFI0-LFB3531
	.long L$set$7
	.byte	0xe
	.uleb128 0x10
	.byte	0x9d
	.uleb128 0x2
	.byte	0x9e
	.uleb128 0x1
	.byte	0x4
	.set L$set$8,LCFI1-LCFI0
	.long L$set$8
	.byte	0xd
	.uleb128 0x1d
	.align	3
LEFDE5:
LSFDE7:
	.set L$set$9,LEFDE7-LASFDE7
	.long L$set$9
LASFDE7:
	.long	LASFDE7-EH_frame1
	.quad	LFB3535-.
	.set L$set$10,LFE3535-LFB3535
	.quad L$set$10
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$11,LCFI2-LFB3535
	.long L$set$11
	.byte	0xe
	.uleb128 0x30
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x4
	.set L$set$12,LCFI3-LCFI2
	.long L$set$12
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$13,LCFI4-LCFI3
	.long L$set$13
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x4
	.set L$set$14,LCFI5-LCFI4
	.long L$set$14
	.byte	0xa
	.byte	0xde
	.byte	0xdd
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$15,LCFI6-LCFI5
	.long L$set$15
	.byte	0xb
	.align	3
LEFDE7:
LSFDE9:
	.set L$set$16,LEFDE9-LASFDE9
	.long L$set$16
LASFDE9:
	.long	LASFDE9-EH_frame1
	.quad	LFB2715-.
	.set L$set$17,LFE2715-LFB2715
	.quad L$set$17
	.uleb128 0x8
	.quad	LLSDA2715-.
	.byte	0x4
	.set L$set$18,LCFI7-LFB2715
	.long L$set$18
	.byte	0xe
	.uleb128 0x350
	.byte	0x4
	.set L$set$19,LCFI8-LCFI7
	.long L$set$19
	.byte	0x9d
	.uleb128 0x60
	.byte	0x9e
	.uleb128 0x5f
	.byte	0x4
	.set L$set$20,LCFI9-LCFI8
	.long L$set$20
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x300
	.byte	0x4
	.set L$set$21,LCFI10-LCFI9
	.long L$set$21
	.byte	0x93
	.uleb128 0x5e
	.byte	0x94
	.uleb128 0x5d
	.byte	0x4
	.set L$set$22,LCFI11-LCFI10
	.long L$set$22
	.byte	0x95
	.uleb128 0x5c
	.byte	0x96
	.uleb128 0x5b
	.byte	0x97
	.uleb128 0x5a
	.byte	0x98
	.uleb128 0x59
	.byte	0x99
	.uleb128 0x58
	.byte	0x9a
	.uleb128 0x57
	.byte	0x9b
	.uleb128 0x56
	.byte	0x9c
	.uleb128 0x55
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x4
	.set L$set$23,LCFI12-LCFI11
	.long L$set$23
	.byte	0xa
	.byte	0xdb
	.byte	0xdc
	.byte	0xd9
	.byte	0xda
	.byte	0xd7
	.byte	0xd8
	.byte	0xd5
	.byte	0xd6
	.byte	0xd3
	.byte	0xd4
	.byte	0xdd
	.byte	0xde
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$24,LCFI13-LCFI12
	.long L$set$24
	.byte	0xb
	.byte	0x4
	.set L$set$25,LCFI14-LCFI13
	.long L$set$25
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x4
	.set L$set$26,LCFI15-LCFI14
	.long L$set$26
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$27,LCFI16-LCFI15
	.long L$set$27
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x4
	.set L$set$28,LCFI17-LCFI16
	.long L$set$28
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$29,LCFI18-LCFI17
	.long L$set$29
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x4
	.set L$set$30,LCFI19-LCFI18
	.long L$set$30
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$31,LCFI20-LCFI19
	.long L$set$31
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x4
	.set L$set$32,LCFI21-LCFI20
	.long L$set$32
	.byte	0xa
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4a
	.byte	0x4
	.set L$set$33,LCFI22-LCFI21
	.long L$set$33
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4c
	.byte	0x4
	.set L$set$34,LCFI23-LCFI22
	.long L$set$34
	.byte	0x6
	.uleb128 0x4f
	.byte	0x6
	.uleb128 0x4e
	.byte	0x4
	.set L$set$35,LCFI24-LCFI23
	.long L$set$35
	.byte	0xb
	.byte	0x4
	.set L$set$36,LCFI25-LCFI24
	.long L$set$36
	.byte	0xa
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4a
	.byte	0x4
	.set L$set$37,LCFI26-LCFI25
	.long L$set$37
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4c
	.byte	0x4
	.set L$set$38,LCFI27-LCFI26
	.long L$set$38
	.byte	0x6
	.uleb128 0x4f
	.byte	0x6
	.uleb128 0x4e
	.byte	0x4
	.set L$set$39,LCFI28-LCFI27
	.long L$set$39
	.byte	0xb
	.byte	0x4
	.set L$set$40,LCFI29-LCFI28
	.long L$set$40
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$41,LCFI30-LCFI29
	.long L$set$41
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x4
	.set L$set$42,LCFI31-LCFI30
	.long L$set$42
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$43,LCFI32-LCFI31
	.long L$set$43
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x4
	.set L$set$44,LCFI33-LCFI32
	.long L$set$44
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$45,LCFI34-LCFI33
	.long L$set$45
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x4
	.set L$set$46,LCFI35-LCFI34
	.long L$set$46
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$47,LCFI36-LCFI35
	.long L$set$47
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x4
	.set L$set$48,LCFI37-LCFI36
	.long L$set$48
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$49,LCFI38-LCFI37
	.long L$set$49
	.byte	0xa
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x4
	.set L$set$50,LCFI39-LCFI38
	.long L$set$50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$51,LCFI40-LCFI39
	.long L$set$51
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x4
	.set L$set$52,LCFI41-LCFI40
	.long L$set$52
	.byte	0xb
	.byte	0x4
	.set L$set$53,LCFI42-LCFI41
	.long L$set$53
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x4
	.set L$set$54,LCFI43-LCFI42
	.long L$set$54
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$55,LCFI44-LCFI43
	.long L$set$55
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x4
	.set L$set$56,LCFI45-LCFI44
	.long L$set$56
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.align	3
LEFDE9:
	.ident	"GCC: (Homebrew GCC 16.1.0) 16.1.0"
	.subsections_via_symbols
