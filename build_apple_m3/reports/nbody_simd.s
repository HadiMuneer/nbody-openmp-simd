	.arch armv8.6-a
	.build_version macos,  26, 0
	.text
	.align	2
	.p2align 5,,15
__ZL12total_energyRK6Systemd:
LFB2711:
	ldr	w10, [x0]
	cmp	w10, 0
	ble	L10
	ldr	x11, [x0, 80]
	ldr	x5, [x0, 104]
	ldr	x4, [x0, 128]
	ldr	x3, [x0, 152]
	cmp	w10, 1
	beq	L11
	movi	d25, #0
	fmov	v27.2d, 5.0e-1
	lsr	w2, w10, 1
	mov	x1, 0
	lsl	x2, x2, 4
	lsr	w6, w10, 1
	.p2align 5,,15
L4:
	ldr	q31, [x5, x1]
	ldr	q29, [x4, x1]
	ldr	q30, [x3, x1]
	fmul	v31.2d, v31.2d, v31.2d
	ldr	q28, [x11, x1]
	add	x1, x1, 16
	fmul	v29.2d, v29.2d, v29.2d
	fmul	v30.2d, v30.2d, v30.2d
	fmul	v28.2d, v28.2d, v27.2d
	fadd	v31.2d, v31.2d, v29.2d
	fadd	v31.2d, v31.2d, v30.2d
	fmul	v31.2d, v31.2d, v28.2d
	dup	d30, v31.d[1]
	fadd	d31, d25, d31
	fadd	d25, d30, d31
	cmp	x2, x1
	bne	L4
	lsl	w1, w6, 1
	cmp	w1, w10
	beq	L5
L3:
	ldr	d29, [x5, w1, uxtw 3]
	fmov	d27, 5.0e-1
	ldr	d31, [x4, w1, uxtw 3]
	ldr	d30, [x3, w1, uxtw 3]
	fmul	d29, d29, d29
	ldr	d28, [x11, w1, uxtw 3]
	fmul	d31, d31, d31
	fmul	d30, d30, d30
	fmul	d28, d28, d27
	fadd	d31, d31, d29
	fadd	d31, d31, d30
	fmul	d31, d31, d28
	fadd	d25, d25, d31
	cmp	w10, 1
	beq	L12
L5:
	ldr	x14, [x0, 8]
	movi	d27, #0
	dup	v24.2d, v0.d[0]
	mov	x1, 0
	mov	w7, 1
	ldr	x13, [x0, 32]
	add	x15, x11, 8
	ldr	x12, [x0, 56]
	.p2align 5,,15
L6:
	sub	w8, w10, w7
	cmp	w8, 1
	ldr	d18, [x14, x1]
	ccmp	w10, w7, 4, ne
	ldr	d19, [x13, x1]
	ldr	d20, [x12, x1]
	ldr	d26, [x11, x1]
	ble	L13
	dup	v21.2d, v18.d[0]
	dup	v22.2d, v19.d[0]
	add	x9, x1, 8
	dup	v23.2d, v20.d[0]
	cmp	w10, w7
	csinc	w8, w8, wzr, gt
	lsr	w2, w8, 1
	mov	x0, 0
	lsl	x2, x2, 4
	lsr	w6, w8, 1
	add	x1, x15, x1
	add	x5, x14, x9
	add	x4, x13, x9
	add	x3, x12, x9
	.p2align 5,,15
L8:
	ldr	q28, [x5, x0]
	ldr	q31, [x4, x0]
	ldr	q29, [x3, x0]
	fsub	v28.2d, v28.2d, v21.2d
	ldr	q30, [x1, x0]
	add	x0, x0, 16
	fsub	v31.2d, v31.2d, v22.2d
	fsub	v29.2d, v29.2d, v23.2d
	fmul	v28.2d, v28.2d, v28.2d
	fmul	v30.2d, v30.2d, v26.d[0]
	fmul	v31.2d, v31.2d, v31.2d
	fmul	v29.2d, v29.2d, v29.2d
	fadd	v31.2d, v31.2d, v28.2d
	fadd	v31.2d, v31.2d, v29.2d
	fadd	v31.2d, v31.2d, v24.2d
	fsqrt	v31.2d, v31.2d
	fdiv	v31.2d, v30.2d, v31.2d
	dup	d30, v31.d[1]
	fsub	d31, d27, d31
	fsub	d27, d31, d30
	cmp	x2, x0
	bne	L8
	lsl	w0, w6, 1
	cmp	w0, w8
	beq	L9
	add	w0, w0, w7
L7:
	ldr	d29, [x14, w0, uxtw 3]
	ldr	d31, [x13, w0, uxtw 3]
	ldr	d30, [x12, w0, uxtw 3]
	fsub	d29, d29, d18
	ldr	d28, [x11, w0, uxtw 3]
	fsub	d31, d31, d19
	fsub	d30, d30, d20
	fmul	d29, d29, d29
	fmul	d26, d26, d28
	fmul	d31, d31, d31
	fmul	d30, d30, d30
	fadd	d31, d31, d29
	fadd	d31, d31, d30
	fadd	d31, d31, d0
	fsqrt	d31, d31
	fdiv	d26, d26, d31
	fsub	d27, d27, d26
L9:
	add	w7, w7, 1
	mov	x1, x9
	cmp	w7, w10
	bne	L6
L2:
	fadd	d0, d25, d27
	ret
L13:
	add	x9, x1, 8
	mov	w0, w7
	b	L7
L10:
	movi	d25, #0
	fmov	d27, d25
	b	L2
L12:
	movi	d27, #0
	b	L2
L11:
	movi	d25, #0
	mov	w1, 0
	b	L3
LFE2711:
	.align	2
	.p2align 5,,15
__ZL11forces_fullR6Systemd:
LFB2710:
	ldr	w7, [x0]
	cmp	w7, 0
	ble	L29
	ldr	x4, [x0, 8]
	fmov	d31, 1.0e+0
	dup	v30.2d, v0.d[0]
	fmov	v29.2d, 1.0e+0
	movi	d28, #0
	sub	sp, sp, #48
LCFI0:
	ldr	x3, [x0, 32]
	lsr	w6, w7, 1
	mov	x1, 0
	lsl	x6, x6, 4
	ubfiz	x15, x7, 3, 32
	ldr	x2, [x0, 56]
	mov	x14, sp
	add	x13, sp, 16
	add	x12, sp, 32
	and	w8, w7, -2
	ldr	x5, [x0, 80]
	ldr	x11, [x0, 176]
	ldr	x10, [x0, 200]
	ldr	x9, [x0, 224]
	.p2align 5,,15
L22:
	stp	xzr, xzr, [x14]
	stp	xzr, xzr, [x13]
	stp	xzr, xzr, [x12]
	ldr	d27, [x4, x1]
	ldr	d26, [x3, x1]
	ldr	d25, [x2, x1]
	cmp	w7, 1
	beq	L23
	movi	v21.4s, 0
	dup	v24.2d, v27.d[0]
	mov	x0, 0
	dup	v23.2d, v26.d[0]
	dup	v22.2d, v25.d[0]
	mov	v20.16b, v21.16b
	mov	v19.16b, v21.16b
	.p2align 5,,15
L20:
	ldr	q2, [x4, x0]
	ldr	q17, [x3, x0]
	ldr	q16, [x2, x0]
	fsub	v2.2d, v2.2d, v24.2d
	ldr	q3, [x5, x0]
	add	x0, x0, 16
	fsub	v17.2d, v17.2d, v23.2d
	fsub	v16.2d, v16.2d, v22.2d
	fmul	v7.2d, v2.2d, v2.2d
	fmul	v1.2d, v17.2d, v17.2d
	fmul	v5.2d, v16.2d, v16.2d
	fadd	v1.2d, v7.2d, v1.2d
	fadd	v5.2d, v1.2d, v5.2d
	fadd	v5.2d, v5.2d, v30.2d
	fsqrt	v5.2d, v5.2d
	fdiv	v5.2d, v29.2d, v5.2d
	fmul	v3.2d, v3.2d, v5.2d
	fmul	v3.2d, v3.2d, v5.2d
	fmul	v3.2d, v3.2d, v5.2d
	fmul	v2.2d, v2.2d, v3.2d
	fmul	v17.2d, v17.2d, v3.2d
	fmul	v3.2d, v16.2d, v3.2d
	fadd	v21.2d, v21.2d, v2.2d
	fadd	v20.2d, v20.2d, v17.2d
	fadd	v19.2d, v19.2d, v3.2d
	cmp	x6, x0
	bne	L20
	stp	q19, q20, [sp]
	str	q21, [sp, 32]
	mov	w0, w8
	cmp	w7, w8
	beq	L32
L19:
	ldr	d6, [x4, w0, uxtw 3]
	ldr	d4, [x3, w0, uxtw 3]
	ldr	d18, [x2, w0, uxtw 3]
	fsub	d6, d6, d27
	ldr	d3, [x5, w0, uxtw 3]
	fsub	d4, d4, d26
	ldr	d17, [sp, 32]
	fsub	d18, d18, d25
	fmul	d1, d6, d6
	fmul	d7, d4, d4
	fmul	d2, d18, d18
	fadd	d7, d1, d7
	ldr	d1, [sp, 16]
	fadd	d2, d7, d2
	fadd	d2, d2, d0
	fsqrt	d2, d2
	fdiv	d2, d31, d2
	fmul	d3, d2, d3
	fmul	d3, d3, d2
	fmul	d3, d3, d2
	ldr	d2, [sp]
	fmul	d6, d6, d3
	fmul	d4, d4, d3
	fmul	d3, d18, d3
	fadd	d17, d17, d6
	fadd	d1, d1, d4
	fadd	d2, d2, d3
	str	d1, [sp, 16]
	str	d2, [sp]
	str	d17, [sp, 32]
L21:
	ldr	d6, [sp, 40]
	fadd	d17, d17, d28
	fadd	d1, d1, d28
	fadd	d2, d2, d28
	ldr	d5, [sp, 24]
	ldr	d7, [sp, 8]
	fadd	d6, d6, d17
	fadd	d5, d1, d5
	fadd	d7, d2, d7
	str	d6, [x11, x1]
	str	d5, [x10, x1]
	str	d7, [x9, x1]
	add	x1, x1, 8
	cmp	x15, x1
	bne	L22
	add	sp, sp, 48
LCFI1:
	ret
	.p2align 2,,3
L32:
LCFI2:
	ldr	d2, [sp]
	ldr	d1, [sp, 16]
	ldr	d17, [sp, 32]
	b	L21
	.p2align 2,,3
L23:
	mov	w0, 0
	b	L19
L29:
LCFI3:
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
LCFI4:
	mov	x29, sp
LCFI5:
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
LCFI6:
	mov	x29, sp
LCFI7:
	mov	x2, 1152921504606846975
	stp	x19, x20, [sp, 16]
LCFI8:
	cmp	x1, x2
	bhi	L43
	mov	x19, x0
	cbz	x1, L44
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
	beq	L38
	mov	x0, x3
	sub	x2, x2, #8
	str	x4, [x29, 40]
	mov	w1, 0
	bl	_memset
	ldr	x4, [x29, 40]
	add	x3, x4, x0
	sub	x3, x3, x20
	sub	x3, x3, #8
L38:
	str	x3, [x19, 8]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI9:
	ret
L44:
LCFI10:
	mov	x3, 0
	str	xzr, [x0]
	str	xzr, [x0, 16]
	b	L38
L43:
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
	.ascii "simd\0"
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
LCFI11:
	mov	x3, 4
	mov	w2, 30054
	stp	x29, x30, [sp, 80]
LCFI12:
	add	x29, sp, 80
LCFI13:
	movk	w2, 0x6c6c, lsl 16
	stp	x19, x20, [sp, 96]
LCFI14:
	mov	w20, w0
	add	x0, x29, 384
	stp	x0, x3, [x29, 368]
	add	x0, x29, 416
	stp	x21, x22, [sp, 112]
	stp	x23, x24, [sp, 128]
	stp	x25, x26, [sp, 144]
	stp	x27, x28, [sp, 160]
	stp	d8, d9, [sp, 176]
	stp	d10, d11, [sp, 192]
	str	w2, [x29, 384]
	strb	wzr, [x29, 388]
	stp	x0, xzr, [x29, 400]
	strb	wzr, [x29, 416]
	cmp	w20, 1
LCFI15:
	ble	L165
	mov	x22, x1
	adrp	x1, lC2@PAGE
	str	wzr, [x29, 248]
	adrp	x24, L.str.9@PAGE
	adrp	x0, lC3@PAGE
	ldr	d10, [x1, #lC2@PAGEOFF]
	add	x1, x24, L.str.9@PAGEOFF;
	mov	w25, 11565
	movk	w25, 0x7464, lsl 16
	mov	w26, 11565
	str	x1, [x29, 264]
	mov	x1, 10394
	add	w23, w25, 983040
	movk	x1, 0x135, lsl 16
	ldr	d8, [x0, #lC3@PAGEOFF]
	mov	w0, 1024
	mov	w19, 1
	add	x21, x29, 528
	movk	w26, 0x7065, lsl 16
	str	x1, [x29, 256]
	mov	w1, 100
	str	w0, [x29, 280]
	add	x0, x29, 512
	str	w1, [x29, 236]
	str	x0, [x29, 272]
	.p2align 5,,15
L88:
	sbfiz	x28, x19, 3, 32
	str	x21, [x29, 512]
	ldr	x27, [x22, x28]
	cbz	x27, L296
	mov	x0, x27
	bl	_strlen
	str	x0, [x29, 432]
	mov	x24, x0
	cmp	x0, 15
	bhi	L297
	cmp	x0, 1
	bne	L50
	ldrsb	w0, [x27]
	str	x24, [x29, 520]
	strb	wzr, [x29, 529]
	strb	w0, [x29, 528]
L51:
	adrp	x3, ___stderrp@GOTPAGE
	ldr	x3, [x3, ___stderrp@GOTPAGEOFF]
	adrp	x0, L.str.0@PAGE
	mov	x2, 194
	add	x0, x0, L.str.0@PAGEOFF;
	mov	x1, 1
	add	x24, x29, 368
	add	x27, x29, 400
	ldr	x3, [x3]
LEHB0:
	bl	_fwrite
LEHE0:
	ldr	x0, [x29, 272]
	mov	w25, 2
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.p2align 5,,15
L86:
	ldr	x0, [x29, 400]
	add	x1, x29, 416
	cmp	x0, x1
	beq	L139
	ldr	x1, [x29, 416]
	add	x1, x1, 1
	bl	__ZdlPvm
L139:
	ldr	x0, [x29, 368]
	add	x1, x29, 384
	cmp	x0, x1
	beq	L45
	ldr	x1, [x29, 384]
	add	x1, x1, 1
	bl	__ZdlPvm
L45:
	ldp	d8, d9, [sp, 176]
	mov	w0, w25
	ldp	x29, x30, [sp, 80]
	ldp	x19, x20, [sp, 96]
	ldp	x21, x22, [sp, 112]
	ldp	x23, x24, [sp, 128]
	ldp	x25, x26, [sp, 144]
	ldp	x27, x28, [sp, 160]
	ldp	d10, d11, [sp, 192]
	add	sp, sp, 848
LCFI16:
	ret
	.p2align 2,,3
L50:
LCFI17:
	cbnz	x0, L298
	str	xzr, [x29, 520]
	strb	wzr, [x29, 528]
	b	L51
	.p2align 2,,3
L297:
	ldr	x0, [x29, 272]
	mov	x2, 0
	add	x1, x29, 432
LEHB1:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
LEHE1:
	ldr	x1, [x29, 432]
	str	x0, [x29, 512]
	str	x1, [x29, 528]
L49:
	mov	x2, x24
	mov	x1, x27
	bl	_memcpy
	ldr	x2, [x29, 432]
	ldr	x0, [x29, 512]
	strb	wzr, [x0, x2]
	str	x2, [x29, 520]
	cmp	x2, 3
	beq	L299
	cmp	x2, 7
	beq	L300
	cmp	x2, 4
	beq	L301
	cmp	x2, 5
	bne	L302
	ldr	x0, [x29, 512]
	ldr	w1, [x0]
	cmp	w1, w26
	beq	L303
L70:
	ldr	x1, [x29, 264]
	mov	x2, 5
	bl	_memcmp
	cbnz	w0, L51
	add	w19, w19, 1
	cmp	w19, w20
	bge	L304
	add	x28, x22, x28
	add	x27, x29, 400
	ldr	x28, [x28, 8]
	add	x24, x29, 368
	mov	x0, x28
	bl	_strlen
	ldr	x2, [x29, 408]
	mov	x4, x0
	mov	x3, x28
	mov	x0, x27
	mov	x1, 0
LEHB2:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE2:
	b	L59
	.p2align 2,,3
L299:
	ldr	x0, [x29, 512]
	mov	w1, 11565
	ldrh	w2, [x0]
	cmp	w2, w1
	bne	L51
	ldrb	w0, [x0, 2]
	cmp	w0, 110
	bne	L51
	add	w19, w19, 1
	cmp	w19, w20
	bge	L305
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 280]
L59:
	ldr	x0, [x29, 512]
	cmp	x0, x21
	beq	L87
L161:
	ldr	x1, [x29, 528]
	add	x1, x1, 1
	bl	__ZdlPvm
L87:
	add	w19, w19, 1
	cmp	w19, w20
	blt	L88
	stp	d12, d13, [x29, 128]
LCFI18:
	stp	d14, d15, [x29, 144]
LCFI19:
L46:
	ldr	w1, [x29, 280]
	add	x2, x29, 520
	movi	v30.4s, 0
	mov	x23, 0
	mov	x28, 0
	str	x2, [x29, 432]
	add	x2, x29, 544
	add	x21, x29, 432
	mov	x19, 1152921504606846975
	str	x2, [x29, 440]
	add	x2, x29, 568
	sxtw	x0, w1
	str	w1, [x29, 512]
	sbfiz	x25, x1, 3, 32
	sub	x20, x0, #1
	str	x0, [x29, 264]
	add	x0, x29, 592
	stp	x2, x0, [x29, 448]
	add	x0, x29, 616
	str	x0, [x29, 464]
	add	x0, x29, 640
	str	x0, [x29, 472]
	add	x0, x29, 664
	str	x0, [x29, 480]
	add	x0, x29, 688
	str	x0, [x29, 488]
	add	x0, x29, 712
	str	x0, [x29, 496]
	add	x0, x29, 736
	str	x0, [x29, 504]
	add	x0, x29, 520
	str	q30, [x0]
	add	x0, x29, 536
	str	q30, [x0]
	add	x0, x29, 552
	str	q30, [x0]
	add	x0, x29, 584
	str	q30, [x2]
	str	q30, [x0]
	add	x0, x29, 600
	str	q30, [x0]
	add	x0, x29, 616
	str	q30, [x0]
	add	x0, x29, 632
	str	q30, [x0]
	add	x0, x29, 648
	str	q30, [x0]
	add	x0, x29, 664
	str	q30, [x0]
	add	x0, x29, 680
	str	q30, [x0]
	add	x0, x29, 696
	str	q30, [x0]
	add	x0, x29, 712
	str	q30, [x0]
	add	x0, x29, 728
	str	q30, [x0]
	add	x0, x29, 744
	str	q30, [x0]
	b	L96
	.p2align 2,,3
L307:
	cmp	x0, x19
	bhi	L306
	mov	x0, x25
LEHB3:
	bl	__Znwm
	mov	x2, x25
	mov	w1, 0
	mov	x28, x0
	bl	_memset
	add	x0, x28, x25
	stp	x28, x0, [x26]
	str	x0, [x26, 16]
	cbz	x23, L91
	mov	x1, x24
	mov	x0, x23
	bl	__ZdlPvm
L91:
	ldr	x0, [x29, 272]
	add	x21, x21, 8
	cmp	x0, x21
	beq	L95
L308:
	ldr	x0, [x21]
	ldp	x23, x28, [x0]
L96:
	ldr	x26, [x21]
	ldr	x0, [x29, 264]
	ldr	x24, [x26, 16]
	sub	x24, x24, x23
	cmp	x0, x24, asr 3
	bhi	L307
	sub	x2, x28, x23
	asr	x24, x2, 3
	cmp	x0, x24
	bls	L92
	cmp	x28, x23
	beq	L93
	mov	x0, x23
	mov	w1, 0
	bl	_memset
L93:
	sub	x24, x20, x24
	mov	x0, x28
	add	x2, x24, 1
	mov	w1, 0
	lsl	x2, x2, 3
	add	x28, x28, 8
	bl	_memset
	ldr	x0, [x29, 272]
	add	x24, x28, x24, lsl 3
	add	x21, x21, 8
	str	x24, [x26, 8]
	cmp	x0, x21
	bne	L308
L95:
	ldr	x2, [x29, 256]
	adrp	x21, __ZL8sm_state@PAGE
	fmul	d10, d10, d10
	ldr	w0, [x29, 280]
	ldr	x23, [x29, 520]
	str	x2, [x21, #__ZL8sm_state@PAGEOFF]
	ldr	x7, [x29, 544]
	ldr	x8, [x29, 568]
	ldr	x28, [x29, 616]
	ldr	x4, [x29, 640]
	ldr	x26, [x29, 664]
	cmp	w0, 0
	ble	L97
	scvtf	d30, w0
	fmov	d21, 1.0e+0
	mov	x0, 4368491638549381120
	adrp	x1, lC10@PAGE
	mov	x14, 31765
	ldr	x19, [x29, 592]
	fmov	d24, x0
	movk	x14, 0x7f4a, lsl 16
	mov	x12, 58809
	ldr	d23, [x1, #lC10@PAGEOFF]
	mov	x11, 4587
	mov	x20, 63530
	mov	x17, 29759
	mov	x16, 61524
	fmov	d22, 5.0e-1
	mov	x15, 27753
	mov	x13, 59518
	fdiv	d21, d21, d30
	movk	x14, 0x79b9, lsl 32
	movk	x12, 0x1ce4, lsl 16
	movk	x11, 0x1331, lsl 16
	movk	x20, 0xfe94, lsl 16
	movk	x17, 0x7ddf, lsl 16
	movk	x16, 0xfd29, lsl 16
	movk	x15, 0x7c74, lsl 16
	movk	x13, 0xfbbe, lsl 16
	movk	x14, 0x9e37, lsl 48
	movk	x12, 0x476d, lsl 32
	movk	x11, 0x49bb, lsl 32
	movk	x20, 0xf372, lsl 32
	movk	x17, 0x6d2c, lsl 32
	movk	x16, 0xe6e5, lsl 32
	movk	x15, 0x609f, lsl 32
	movk	x13, 0xda58, lsl 32
	mov	x9, 0
	add	x10, x2, x14
	movk	x12, 0xbf58, lsl 48
	movk	x11, 0x94d0, lsl 48
	movk	x20, 0x3c6e, lsl 48
	movk	x17, 0xdaa6, lsl 48
	movk	x16, 0x78dd, lsl 48
	movk	x15, 0x1715, lsl 48
	movk	x13, 0xb54c, lsl 48
	.p2align 5,,15
L98:
	add	x5, x10, x17
	add	x3, x10, x16
	eor	x5, x5, x5, lsr 30
	add	x2, x10, x15
	add	x1, x10, x14
	eor	x3, x3, x3, lsr 30
	add	x0, x10, x20
	eor	x2, x2, x2, lsr 30
	mul	x5, x5, x12
	mul	x3, x3, x12
	mul	x2, x2, x12
	eor	x5, x5, x5, lsr 27
	eor	x3, x3, x3, lsr 27
	eor	x2, x2, x2, lsr 27
	mul	x5, x5, x11
	mul	x3, x3, x11
	eor	x1, x1, x1, lsr 30
	eor	x5, x5, x5, lsr 31
	eor	x3, x3, x3, lsr 31
	mul	x2, x2, x11
	fmov	d31, x5
	mul	x1, x1, x12
	eor	x0, x0, x0, lsr 30
	eor	x2, x2, x2, lsr 31
	eor	x1, x1, x1, lsr 27
	mul	x0, x0, x12
	eor	x5, x10, x10, lsr 30
	add	x10, x10, x13
	mul	x1, x1, x11
	eor	x0, x0, x0, lsr 27
	ushr	d28, d31, 11
	fmov	d31, x3
	eor	x1, x1, x1, lsr 31
	mul	x0, x0, x11
	mul	x3, x5, x12
	eor	x0, x0, x0, lsr 31
	scvtf	d28, d28
	eor	x3, x3, x3, lsr 27
	ushr	d29, d31, 11
	fmov	d31, x2
	mul	x2, x3, x11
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
	str	d25, [x23, x9]
	str	d26, [x7, x9]
	str	d27, [x8, x9]
	str	d28, [x28, x9]
	str	d29, [x4, x9]
	str	d30, [x26, x9]
	str	d21, [x19, x9]
	add	x9, x9, 8
	cmp	x9, x25
	bne	L98
	ldr	x0, [x29, 256]
	add	x2, x0, x13
	ldr	w0, [x29, 280]
	sub	w0, w0, #1
	lsl	x1, x0, 3
	madd	x0, x0, x13, x2
	ldr	w2, [x29, 248]
	str	d30, [x26, x1]
	str	d21, [x19, x1]
	str	x0, [x21, #__ZL8sm_state@PAGEOFF]
	and	w3, w2, 1
	str	w3, [x29, 232]
	cbnz	w2, L102
L100:
	movi	d13, #0
	fmov	d9, d13
	str	d13, [x29, 160]
	str	d13, [x29, 208]
L101:
	ldr	x20, [x29, 264]
	add	x0, x29, 296
	str	x4, [x29, 224]
	ldr	x22, [x29, 688]
	stp	x8, x7, [x29, 240]
	mov	x1, x20
	ldr	x24, [x29, 712]
	str	xzr, [x29, 296]
	ldr	x27, [x29, 736]
	str	xzr, [x29, 312]
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE3:
	ldr	x2, [x29, 312]
	mov	x1, x20
	add	x0, x29, 320
	str	xzr, [x29, 320]
	ldr	x19, [x29, 296]
	str	xzr, [x29, 336]
	str	x2, [x29, 168]
LEHB4:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE4:
	ldr	x2, [x29, 336]
	mov	x1, x20
	add	x0, x29, 344
	str	xzr, [x29, 344]
	ldr	x20, [x29, 320]
	str	xzr, [x29, 360]
	str	x2, [x29, 176]
LEHB5:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE5:
	ldr	x0, [x29, 360]
	ldr	x21, [x29, 344]
	str	x0, [x29, 184]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 192]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 256]
	ldp	x2, x0, [x29, 368]
	cmp	x0, 4
	beq	L309
L104:
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	adrp	x1, L.str.11@PAGE
	add	x1, x1, L.str.11@PAGEOFF;
	str	x2, [sp]
	ldr	x0, [x0]
LEHB6:
	bl	_fprintf
L112:
	mov	w0, 2
	bl	_exit
	.p2align 2,,3
L300:
LCFI20:
	ldr	x0, [x29, 512]
	ldr	w1, [x0]
	cmp	w1, w23
	bne	L51
	ldrh	w2, [x0, 4]
	mov	w1, 28773
	cmp	w2, w1
	bne	L51
	ldrb	w0, [x0, 6]
	cmp	w0, 115
	bne	L51
	add	w19, w19, 1
	cmp	w19, w20
	bge	L310
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 236]
	b	L59
	.p2align 2,,3
L92:
LCFI21:
	cbz	x0, L94
	mov	x0, x23
	mov	x2, x25
	mov	w1, 0
	add	x23, x23, x25
	bl	_memset
L94:
	cmp	x23, x28
	beq	L91
	str	x23, [x26, 8]
	b	L91
	.p2align 2,,3
L301:
LCFI22:
	ldr	x0, [x29, 512]
	ldr	w0, [x0]
	cmp	w0, w25
	bne	L51
	add	w19, w19, 1
	cmp	w19, w20
	bge	L311
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d8, d0
	b	L59
	.p2align 2,,3
L302:
	cmp	x2, 6
	beq	L74
	cmp	x2, 9
	bne	L312
	adrp	x1, L.str.18@PAGE
	ldr	x0, [x29, 512]
	add	x1, x1, L.str.18@PAGEOFF;
	bl	_memcmp
	cbnz	w0, L51
	add	w19, w19, 1
	cmp	w19, w20
	bge	L313
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	b	L59
	.p2align 2,,3
L74:
	ldr	x0, [x29, 512]
	mov	w1, 11565
	movk	w1, 0x6573, lsl 16
	ldr	w2, [x0]
	cmp	w2, w1
	bne	L51
	ldrh	w1, [x0, 4]
	mov	w0, 25701
	cmp	w1, w0
	bne	L51
	add	w19, w19, 1
	cmp	w19, w20
	bge	L314
	add	x28, x22, x28
	mov	w2, 10
	ldr	x0, [x28, 8]
	mov	x1, 0
	bl	_strtoull
	str	x0, [x29, 256]
	b	L59
L303:
	ldrb	w1, [x0, 4]
	cmp	w1, 115
	bne	L70
	add	w19, w19, 1
	cmp	w19, w20
	bge	L315
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d10, d0
	b	L59
L309:
LCFI23:
	ldr	w0, [x2]
	mov	w1, w0
	mov	w0, 30054
	movk	w0, 0x6c6c, lsl 16
	str	w1, [x29, 200]
	cmp	w1, w0
	bne	L104
	ldr	x0, [x29, 272]
	fmov	d0, d10
	bl	__ZL11forces_fullR6Systemd
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 256]
	mov	x2, 225833675390976
	movi	d30, #0
	movk	x2, 0x41cd, lsl 48
	ldp	x8, x7, [x29, 240]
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
	ble	L106
	str	x26, [x29, 240]
	mov	x26, x20
	mov	x20, x28
	mov	x28, x19
	mov	x19, x23
	stp	x8, x7, [x29, 216]
	mov	x23, x21
	mov	x21, x4
	str	w1, [x29, 256]
	.p2align 5,,15
L105:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 248]
	ldr	w0, [x29, 280]
	cmp	w0, 0
	ble	L107
	ldr	x1, [x29, 240]
	mov	x0, 0
	ldp	x8, x7, [x29, 216]
	.p2align 5,,15
L108:
	ldr	d30, [x22, x0]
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
	ldr	d28, [x7, x0]
	fmul	d30, d30, d11
	fmul	d27, d8, d27
	fmul	d30, d30, d8
	fmul	d30, d30, d8
	fadd	d30, d30, d27
	fadd	d30, d28, d30
	str	d30, [x7, x0]
	ldr	d30, [x27, x0]
	ldr	d27, [x1, x0]
	ldr	d28, [x8, x0]
	fmul	d30, d30, d11
	fmul	d27, d8, d27
	fmul	d30, d30, d8
	fmul	d30, d30, d8
	fadd	d30, d30, d27
	fadd	d30, d28, d30
	str	d30, [x8, x0]
	ldr	d30, [x22, x0]
	str	d30, [x28, x0]
	ldr	d30, [x24, x0]
	str	d30, [x26, x0]
	ldr	d30, [x27, x0]
	str	d30, [x23, x0]
	add	x0, x0, 8
	cmp	x25, x0
	bne	L108
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 248]
	sub	x0, x0, x1
	scvtf	d30, x0
	fdiv	d30, d30, d12
	fadd	d15, d15, d30
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x9, [x29, 376]
	mov	x2, x0
L160:
	ldr	x0, [x29, 368]
	cmp	x9, 4
	beq	L316
L109:
	adrp	x1, L.str.11@PAGE
	str	x0, [sp]
	mov	x19, x28
	adrp	x2, ___stderrp@GOTPAGE
	ldr	x2, [x2, ___stderrp@GOTPAGEOFF]
	add	x1, x1, L.str.11@PAGEOFF;
	mov	x20, x26
	mov	x21, x23
	ldr	x0, [x2]
	bl	_fprintf
	b	L112
	.p2align 2,,3
L316:
	ldr	w9, [x0]
	ldr	w1, [x29, 200]
	cmp	w9, w1
	bne	L109
	ldr	x0, [x29, 272]
	fmov	d0, d10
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
	cmp	w1, 0
	ble	L111
	ldr	x1, [x29, 240]
	.p2align 5,,15
L110:
	ldr	d27, [x22, x0]
	ldr	d30, [x28, x0]
	ldr	d28, [x20, x0]
	fadd	d30, d30, d27
	fmul	d30, d30, d11
	fmul	d30, d30, d8
	fadd	d30, d28, d30
	str	d30, [x20, x0]
	ldr	d27, [x24, x0]
	ldr	d30, [x26, x0]
	ldr	d28, [x21, x0]
	fadd	d30, d30, d27
	fmul	d30, d30, d11
	fmul	d30, d30, d8
	fadd	d30, d28, d30
	str	d30, [x21, x0]
	ldr	d30, [x23, x0]
	ldr	d27, [x27, x0]
	ldr	d28, [x1, x0]
	fadd	d30, d30, d27
	fmul	d30, d30, d11
	fmul	d30, d30, d8
	fadd	d30, d28, d30
	str	d30, [x1, x0]
	add	x0, x0, 8
	cmp	x0, x25
	bne	L110
L111:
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
	bne	L105
	mov	x4, x21
	ldp	x8, x7, [x29, 216]
	mov	x21, x23
	mov	x23, x19
	mov	x19, x28
	mov	x28, x20
	mov	x20, x26
	ldr	x26, [x29, 240]
L106:
	stp	x4, x8, [x29, 240]
	str	x7, [x29, 256]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 216]
	ldr	x0, [x29, 592]
	ldp	x4, x8, [x29, 240]
	str	x0, [x29, 224]
	ldr	w0, [x29, 232]
	ldr	x7, [x29, 256]
	ldr	x1, [x29, 408]
	cbnz	w0, L317
	movi	d8, #0
	fmov	d10, d8
	fmov	d12, d8
	fmov	d11, d8
	cbnz	x1, L117
L119:
	ldr	w0, [x29, 280]
	cmp	w0, 0
	ble	L171
L164:
	ldr	w2, [x29, 280]
	cmp	w2, 1
	beq	L172
	movi	d30, #0
	lsr	w1, w2, 1
	mov	x0, 0
	lsl	x1, x1, 4
	lsr	w2, w2, 1
	.p2align 5,,15
L124:
	ldr	q31, [x7, x0]
	ldr	q28, [x23, x0]
	ldr	q29, [x8, x0]
	add	x0, x0, 16
	fadd	v31.2d, v31.2d, v28.2d
	fadd	v31.2d, v31.2d, v29.2d
	fadd	d30, d30, d31
	dup	d29, v31.d[1]
	fadd	d30, d29, d30
	cmp	x0, x1
	bne	L124
	ldr	w1, [x29, 280]
	lsl	w0, w2, 1
	cmp	w1, w0
	beq	L118
L123:
	ldr	d31, [x7, w0, uxtw 3]
	ldr	d27, [x23, w0, uxtw 3]
	ldr	d29, [x8, w0, uxtw 3]
	fadd	d31, d31, d27
	fadd	d31, d31, d29
	fadd	d30, d30, d31
L118:
	ldr	x2, [x29, 192]
	mov	x1, 225833675390976
	fmov	d25, 1.0e+0
	stp	x4, x8, [x29, 256]
	movk	x1, 0x41cd, lsl 48
	ldr	x0, [x29, 216]
	fmov	d27, x1
	adrp	x1, L.str.15@PAGE
	ldr	w4, [x29, 236]
	add	x1, x1, L.str.15@PAGEOFF;
	str	d30, [sp, 72]
	ldr	x3, [x29, 368]
	sub	x0, x0, x2
	str	x7, [x29, 272]
	ldr	w2, [x29, 280]
	scvtf	d31, w4
	scvtf	d29, x0
	adrp	x0, L.str.14@PAGE
	add	x0, x0, L.str.14@PAGEOFF;
	str	w4, [sp, 24]
	stp	x1, x3, [sp]
	scvtf	d26, w2
	str	w2, [sp, 16]
	mov	w2, 1
	fadd	d31, d31, d25
	fdiv	d30, d29, d27
	str	w2, [sp, 32]
	fmul	d31, d31, d26
	fmul	d31, d31, d26
	stp	d30, d14, [sp, 40]
	stp	d15, d31, [sp, 56]
	bl	_printf
	ldr	w0, [x29, 232]
	ldp	x4, x8, [x29, 256]
	ldr	x7, [x29, 272]
	cbz	w0, L125
	fmov	x2, d11
	adrp	x0, L.str.16@PAGE
	ldr	d31, [x29, 208]
	add	x0, x0, L.str.16@PAGEOFF;
	stp	d13, d8, [sp, 32]
	ldr	x1, [x29, 160]
	stp	d10, d12, [sp, 48]
	stp	x4, x8, [x29, 264]
	stp	x1, x2, [sp]
	stp	d9, d31, [sp, 16]
	str	x7, [x29, 280]
	bl	_printf
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L125:
	adrp	x0, L.str.17@PAGE
	add	x0, x0, L.str.17@PAGEOFF;
	stp	x4, x8, [x29, 264]
	str	x7, [x29, 280]
	bl	_puts
	ldr	x7, [x29, 280]
	mov	w25, 0
	ldp	x4, x8, [x29, 264]
L121:
	cbz	x21, L126
	stp	x4, x8, [x29, 264]
	ldr	x0, [x29, 184]
	str	x7, [x29, 280]
	sub	x1, x0, x21
	mov	x0, x21
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L126:
	cbz	x20, L127
	stp	x4, x8, [x29, 264]
	ldr	x0, [x29, 176]
	str	x7, [x29, 280]
	sub	x1, x0, x20
	mov	x0, x20
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L127:
	cbz	x19, L128
	stp	x4, x8, [x29, 264]
	ldr	x0, [x29, 168]
	str	x7, [x29, 280]
	sub	x1, x0, x19
	mov	x0, x19
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L128:
	cbz	x27, L129
	mov	x0, x27
	stp	x4, x8, [x29, 264]
	ldr	x1, [x29, 752]
	str	x7, [x29, 280]
	sub	x1, x1, x27
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L129:
	cbz	x24, L130
	mov	x0, x24
	stp	x4, x8, [x29, 264]
	ldr	x1, [x29, 728]
	str	x7, [x29, 280]
	sub	x1, x1, x24
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L130:
	cbz	x22, L131
	mov	x0, x22
	stp	x4, x8, [x29, 264]
	ldr	x1, [x29, 704]
	str	x7, [x29, 280]
	sub	x1, x1, x22
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L131:
	cbz	x26, L132
	mov	x0, x26
	stp	x4, x8, [x29, 264]
	ldr	x1, [x29, 680]
	str	x7, [x29, 280]
	sub	x1, x1, x26
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
	ldp	x4, x8, [x29, 264]
L132:
	cbz	x4, L133
	mov	x0, x4
	stp	x8, x7, [x29, 272]
	ldr	x1, [x29, 656]
	sub	x1, x1, x4
	bl	__ZdlPvm
	ldp	x8, x7, [x29, 272]
L133:
	cbz	x28, L134
	mov	x0, x28
	stp	x8, x7, [x29, 272]
	ldr	x1, [x29, 632]
	sub	x1, x1, x28
	bl	__ZdlPvm
	ldp	x8, x7, [x29, 272]
L134:
	ldr	x0, [x29, 224]
	cbz	x0, L135
	ldr	x1, [x29, 608]
	stp	x8, x7, [x29, 272]
	sub	x1, x1, x0
	bl	__ZdlPvm
	ldp	x8, x7, [x29, 272]
L135:
	cbz	x8, L136
	mov	x0, x8
	str	x7, [x29, 280]
	ldr	x1, [x29, 584]
	sub	x1, x1, x8
	bl	__ZdlPvm
	ldr	x7, [x29, 280]
L136:
	cbz	x7, L137
	ldr	x1, [x29, 560]
	mov	x0, x7
	sub	x1, x1, x7
	bl	__ZdlPvm
L137:
	cbz	x23, L295
	ldr	x1, [x29, 536]
	mov	x0, x23
	sub	x1, x1, x23
	bl	__ZdlPvm
	ldp	d12, d13, [x29, 128]
LCFI24:
	ldp	d14, d15, [x29, 144]
LCFI25:
	b	L86
	.p2align 2,,3
L107:
LCFI26:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 248]
	mov	x9, 225833675390976
	movk	x9, 0x41cd, lsl 48
	fmov	d28, x9
	sub	x0, x0, x1
	scvtf	d30, x0
	fdiv	d30, d30, d28
	fadd	d15, d15, d30
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x9, [x29, 376]
	mov	x2, x0
	b	L160
L295:
	ldp	d12, d13, [x29, 128]
LCFI27:
	ldp	d14, d15, [x29, 144]
LCFI28:
	b	L86
L317:
LCFI29:
	ldr	x0, [x29, 272]
	fmov	d0, d10
	str	x4, [x29, 200]
	stp	x8, x7, [x29, 240]
	str	x1, [x29, 256]
	bl	__ZL12total_energyRK6Systemd
	ldr	w0, [x29, 280]
	fmov	d11, d0
	ldp	x8, x7, [x29, 240]
	cmp	w0, 0
	ldr	x4, [x29, 200]
	ldr	x1, [x29, 256]
	ble	L114
	movi	d12, #0
	mov	x0, 0
	ldr	x2, [x29, 224]
	fmov	d10, d12
	fmov	d8, d12
	.p2align 5,,15
L115:
	ldr	d31, [x2, x0]
	ldr	d29, [x28, x0]
	ldr	d30, [x4, x0]
	ldr	d27, [x26, x0]
	add	x0, x0, 8
	fmul	d29, d31, d29
	fmul	d30, d31, d30
	fmul	d31, d31, d27
	fadd	d8, d8, d29
	fadd	d10, d10, d30
	fadd	d12, d12, d31
	cmp	x25, x0
	bne	L115
	cbz	x1, L164
L117:
	adrp	x1, L.str.12@PAGE
	ldr	x0, [x29, 400]
	add	x1, x1, L.str.12@PAGEOFF;
	stp	x4, x8, [x29, 248]
	str	x7, [x29, 272]
	bl	_fopen
	str	x0, [x29, 240]
	ldr	x7, [x29, 272]
	ldp	x4, x8, [x29, 248]
	cbz	x0, L318
	mov	x2, 1
	mov	x1, 4
	stp	x4, x8, [x29, 248]
	ldr	w0, [x29, 280]
	str	x7, [x29, 272]
	ldr	x3, [x29, 240]
	str	w0, [x29, 292]
	add	x0, x29, 292
	bl	_fwrite
	add	x0, x29, 520
	ldr	x7, [x29, 272]
	add	x25, x29, 432
	ldp	x4, x8, [x29, 248]
	str	x0, [x29, 432]
	add	x0, x29, 544
	str	x0, [x29, 440]
	add	x0, x29, 568
	str	x0, [x29, 448]
	add	x0, x29, 616
	str	x0, [x29, 456]
	add	x0, x29, 640
	str	x0, [x29, 464]
	add	x0, x29, 664
	str	x0, [x29, 472]
	add	x0, x29, 688
	str	x0, [x29, 480]
	add	x0, x29, 712
	str	x0, [x29, 488]
	add	x0, x29, 736
	str	x0, [x29, 496]
	.p2align 5,,15
L122:
	ldr	x0, [x25]
	mov	x1, 8
	str	x7, [x29, 272]
	ldr	x3, [x29, 240]
	ldr	x2, [x29, 264]
	ldr	x0, [x0]
	stp	x4, x8, [x29, 248]
	bl	_fwrite
	add	x25, x25, 8
	add	x0, x29, 504
	ldr	x7, [x29, 272]
	cmp	x25, x0
	ldp	x4, x8, [x29, 248]
	bne	L122
	stp	x4, x8, [x29, 256]
	ldr	x0, [x29, 240]
	bl	_fclose
LEHE6:
	ldr	x7, [x29, 272]
	ldp	x4, x8, [x29, 256]
	b	L119
L102:
	movi	d13, #0
	ldr	x0, [x29, 272]
	fmov	d0, d10
	stp	x4, x8, [x29, 240]
	str	x7, [x29, 256]
	fmov	d9, d13
	bl	__ZL12total_energyRK6Systemd
	ldr	x7, [x29, 256]
	mov	x0, 0
	ldp	x4, x8, [x29, 240]
	str	d0, [x29, 160]
	str	d13, [x29, 208]
	.p2align 5,,15
L103:
	ldr	d30, [x19, x0]
	ldr	d29, [x4, x0]
	ldr	d31, [x29, 208]
	ldr	d28, [x28, x0]
	fmul	d29, d30, d29
	ldr	d27, [x26, x0]
	add	x0, x0, 8
	fmul	d28, d30, d28
	fadd	d31, d31, d29
	fmul	d30, d30, d27
	fadd	d9, d9, d28
	str	d31, [x29, 208]
	fadd	d13, d13, d30
	cmp	x25, x0
	bne	L103
	b	L101
L312:
LCFI30:
	cmp	x2, 8
	bne	L51
	ldr	x0, [x29, 512]
	mov	x2, 11565
	movk	x2, 0x656b, lsl 16
	movk	x2, 0x6e72, lsl 32
	movk	x2, 0x6c65, lsl 48
	ldr	x1, [x0]
	cmp	x1, x2
	beq	L319
	mov	x2, 11565
	movk	x2, 0x6e65, lsl 16
	movk	x2, 0x7265, lsl 32
	movk	x2, 0x7967, lsl 48
	cmp	x1, x2
	bne	L51
	cmp	x0, x21
	beq	L173
	mov	w1, 1
	str	w1, [x29, 248]
	b	L161
L319:
	add	w19, w19, 1
	cmp	w19, w20
	bge	L320
	add	x28, x22, x28
	add	x24, x29, 368
	ldr	x28, [x28, 8]
	add	x27, x29, 400
	mov	x0, x28
	bl	_strlen
	ldr	x2, [x29, 376]
	mov	x4, x0
	mov	x3, x28
	mov	x0, x24
	mov	x1, 0
LEHB7:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE7:
	b	L59
L97:
LCFI31:
	ldr	w0, [x29, 248]
	and	w1, w0, 1
	str	w1, [x29, 232]
	cbz	w0, L100
	movi	d13, #0
	ldr	x0, [x29, 272]
	fmov	d0, d10
	stp	x4, x8, [x29, 240]
	str	x7, [x29, 256]
	fmov	d9, d13
	bl	__ZL12total_energyRK6Systemd
	ldr	x7, [x29, 256]
	ldp	x4, x8, [x29, 240]
	str	d0, [x29, 160]
	str	d13, [x29, 208]
	b	L101
L318:
	ldr	x2, [x29, 400]
	adrp	x1, L.str.13@PAGE
	add	x1, x1, L.str.13@PAGEOFF;
	stp	x4, x8, [x29, 264]
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	str	x2, [sp]
	str	x7, [x29, 280]
	ldr	x0, [x0]
LEHB8:
	bl	_fprintf
LEHE8:
	ldr	x7, [x29, 280]
	mov	w25, 1
	ldp	x4, x8, [x29, 264]
	b	L121
L172:
	movi	d30, #0
	mov	w0, 0
	b	L123
L171:
	movi	d30, #0
	b	L118
L165:
LCFI32:
	adrp	x0, lC2@PAGE
	stp	d12, d13, [x29, 128]
LCFI33:
	stp	d14, d15, [x29, 144]
LCFI34:
	ldr	d10, [x0, #lC2@PAGEOFF]
	mov	x0, 10394
	movk	x0, 0x135, lsl 16
	str	wzr, [x29, 248]
	str	x0, [x29, 256]
	adrp	x0, lC3@PAGE
	ldr	d8, [x0, #lC3@PAGEOFF]
	mov	w0, 100
	str	w0, [x29, 236]
	mov	w0, 1024
	str	w0, [x29, 280]
	add	x0, x29, 512
	str	x0, [x29, 272]
	b	L46
L114:
	movi	d8, #0
	fmov	d10, d8
	fmov	d12, d8
	cbnz	x1, L117
	fmov	d30, d8
	b	L118
L173:
LCFI35:
	mov	w0, 1
	str	w0, [x29, 248]
	b	L87
L298:
	mov	x0, x21
	b	L49
L310:
	add	x24, x29, 368
	add	x27, x29, 400
LEHB9:
	bl	__ZZ4mainENKUlvE_clEv.part.0
L314:
	add	x24, x29, 368
	add	x27, x29, 400
	bl	__ZZ4mainENKUlvE_clEv.part.0
L320:
	add	x24, x29, 368
	add	x27, x29, 400
	bl	__ZZ4mainENKUlvE_clEv.part.0
L311:
	add	x24, x29, 368
	add	x27, x29, 400
	bl	__ZZ4mainENKUlvE_clEv.part.0
L313:
	add	x24, x29, 368
	add	x27, x29, 400
	bl	__ZZ4mainENKUlvE_clEv.part.0
L305:
	add	x24, x29, 368
	add	x27, x29, 400
	bl	__ZZ4mainENKUlvE_clEv.part.0
L315:
	add	x24, x29, 368
	add	x27, x29, 400
	bl	__ZZ4mainENKUlvE_clEv.part.0
L304:
	add	x24, x29, 368
	add	x27, x29, 400
	bl	__ZZ4mainENKUlvE_clEv.part.0
LEHE9:
L177:
LCFI36:
	mov	x21, x0
L147:
	cbz	x19, L148
L321:
	ldr	x0, [x29, 168]
	sub	x1, x0, x19
	mov	x0, x19
	bl	__ZdlPvm
L148:
	mov	x19, x21
L149:
	ldr	x0, [x29, 736]
	cbz	x0, L150
	ldr	x1, [x29, 752]
	sub	x1, x1, x0
	bl	__ZdlPvm
L150:
	ldr	x0, [x29, 712]
	cbz	x0, L151
	ldr	x1, [x29, 728]
	sub	x1, x1, x0
	bl	__ZdlPvm
L151:
	ldr	x0, [x29, 688]
	cbz	x0, L152
	ldr	x1, [x29, 704]
	sub	x1, x1, x0
	bl	__ZdlPvm
L152:
	ldr	x0, [x29, 664]
	cbz	x0, L153
	ldr	x1, [x29, 680]
	sub	x1, x1, x0
	bl	__ZdlPvm
L153:
	ldr	x0, [x29, 640]
	cbz	x0, L154
	ldr	x1, [x29, 656]
	sub	x1, x1, x0
	bl	__ZdlPvm
L154:
	ldr	x0, [x29, 616]
	cbz	x0, L155
	ldr	x1, [x29, 632]
	sub	x1, x1, x0
	bl	__ZdlPvm
L155:
	ldr	x0, [x29, 592]
	cbz	x0, L156
	ldr	x1, [x29, 608]
	sub	x1, x1, x0
	bl	__ZdlPvm
L156:
	ldr	x0, [x29, 568]
	cbz	x0, L157
	ldr	x1, [x29, 584]
	sub	x1, x1, x0
	bl	__ZdlPvm
L157:
	ldr	x0, [x29, 544]
	cbz	x0, L158
	ldr	x1, [x29, 560]
	sub	x1, x1, x0
	bl	__ZdlPvm
L158:
	ldr	x0, [x29, 520]
	cbz	x0, L159
	ldr	x1, [x29, 536]
	sub	x1, x1, x0
	bl	__ZdlPvm
L159:
	add	x24, x29, 368
	add	x27, x29, 400
L142:
	mov	x0, x27
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x24
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x19
LEHB10:
	bl	__Unwind_Resume
LEHE10:
L176:
	mov	x19, x0
	b	L149
L306:
	adrp	x0, L.str.1@PAGE
	add	x0, x0, L.str.1@PAGEOFF;
LEHB11:
	bl	__ZSt20__throw_length_errorPKc
LEHE11:
L174:
LCFI37:
	mov	x19, x0
	ldr	x0, [x29, 272]
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	stp	d12, d13, [x29, 128]
LCFI38:
	stp	d14, d15, [x29, 144]
LCFI39:
	b	L142
L175:
LCFI40:
	add	x24, x29, 368
	mov	x19, x0
	stp	d12, d13, [x29, 128]
LCFI41:
	add	x27, x29, 400
	stp	d14, d15, [x29, 144]
LCFI42:
	b	L142
L178:
	mov	x21, x0
	cbz	x20, L147
L322:
	ldr	x0, [x29, 176]
	sub	x1, x0, x20
	mov	x0, x20
	bl	__ZdlPvm
	cbnz	x19, L321
	b	L148
L179:
	mov	x22, x0
	cbz	x21, L144
	ldr	x0, [x29, 184]
	sub	x1, x0, x21
	mov	x0, x21
	bl	__ZdlPvm
L144:
	mov	x21, x22
	cbnz	x20, L322
	b	L147
L296:
LCFI43:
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
	.uleb128 L174-LFB2715
	.uleb128 0
	.uleb128 LEHB1-LFB2715
	.uleb128 LEHE1-LEHB1
	.uleb128 L175-LFB2715
	.uleb128 0
	.uleb128 LEHB2-LFB2715
	.uleb128 LEHE2-LEHB2
	.uleb128 L174-LFB2715
	.uleb128 0
	.uleb128 LEHB3-LFB2715
	.uleb128 LEHE3-LEHB3
	.uleb128 L176-LFB2715
	.uleb128 0
	.uleb128 LEHB4-LFB2715
	.uleb128 LEHE4-LEHB4
	.uleb128 L177-LFB2715
	.uleb128 0
	.uleb128 LEHB5-LFB2715
	.uleb128 LEHE5-LEHB5
	.uleb128 L178-LFB2715
	.uleb128 0
	.uleb128 LEHB6-LFB2715
	.uleb128 LEHE6-LEHB6
	.uleb128 L179-LFB2715
	.uleb128 0
	.uleb128 LEHB7-LFB2715
	.uleb128 LEHE7-LEHB7
	.uleb128 L174-LFB2715
	.uleb128 0
	.uleb128 LEHB8-LFB2715
	.uleb128 LEHE8-LEHB8
	.uleb128 L179-LFB2715
	.uleb128 0
	.uleb128 LEHB9-LFB2715
	.uleb128 LEHE9-LEHB9
	.uleb128 L174-LFB2715
	.uleb128 0
	.uleb128 LEHB10-LFB2715
	.uleb128 LEHE10-LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 LEHB11-LFB2715
	.uleb128 LEHE11-LEHB11
	.uleb128 L176-LFB2715
	.uleb128 0
	.uleb128 LEHB12-LFB2715
	.uleb128 LEHE12-LEHB12
	.uleb128 L175-LFB2715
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
	.byte	0x4
	.set L$set$5,LCFI0-LFB2710
	.long L$set$5
	.byte	0xe
	.uleb128 0x30
	.byte	0x4
	.set L$set$6,LCFI1-LCFI0
	.long L$set$6
	.byte	0xa
	.byte	0xe
	.uleb128 0
	.byte	0x4
	.set L$set$7,LCFI2-LCFI1
	.long L$set$7
	.byte	0xb
	.byte	0x4
	.set L$set$8,LCFI3-LCFI2
	.long L$set$8
	.byte	0xe
	.uleb128 0
	.align	3
LEFDE3:
LSFDE5:
	.set L$set$9,LEFDE5-LASFDE5
	.long L$set$9
LASFDE5:
	.long	LASFDE5-EH_frame1
	.quad	LFB3531-.
	.set L$set$10,LFE3531-LFB3531
	.quad L$set$10
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$11,LCFI4-LFB3531
	.long L$set$11
	.byte	0xe
	.uleb128 0x10
	.byte	0x9d
	.uleb128 0x2
	.byte	0x9e
	.uleb128 0x1
	.byte	0x4
	.set L$set$12,LCFI5-LCFI4
	.long L$set$12
	.byte	0xd
	.uleb128 0x1d
	.align	3
LEFDE5:
LSFDE7:
	.set L$set$13,LEFDE7-LASFDE7
	.long L$set$13
LASFDE7:
	.long	LASFDE7-EH_frame1
	.quad	LFB3535-.
	.set L$set$14,LFE3535-LFB3535
	.quad L$set$14
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$15,LCFI6-LFB3535
	.long L$set$15
	.byte	0xe
	.uleb128 0x30
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x4
	.set L$set$16,LCFI7-LCFI6
	.long L$set$16
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$17,LCFI8-LCFI7
	.long L$set$17
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x4
	.set L$set$18,LCFI9-LCFI8
	.long L$set$18
	.byte	0xa
	.byte	0xde
	.byte	0xdd
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$19,LCFI10-LCFI9
	.long L$set$19
	.byte	0xb
	.align	3
LEFDE7:
LSFDE9:
	.set L$set$20,LEFDE9-LASFDE9
	.long L$set$20
LASFDE9:
	.long	LASFDE9-EH_frame1
	.quad	LFB2715-.
	.set L$set$21,LFE2715-LFB2715
	.quad L$set$21
	.uleb128 0x8
	.quad	LLSDA2715-.
	.byte	0x4
	.set L$set$22,LCFI11-LFB2715
	.long L$set$22
	.byte	0xe
	.uleb128 0x350
	.byte	0x4
	.set L$set$23,LCFI12-LCFI11
	.long L$set$23
	.byte	0x9d
	.uleb128 0x60
	.byte	0x9e
	.uleb128 0x5f
	.byte	0x4
	.set L$set$24,LCFI13-LCFI12
	.long L$set$24
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x300
	.byte	0x4
	.set L$set$25,LCFI14-LCFI13
	.long L$set$25
	.byte	0x93
	.uleb128 0x5e
	.byte	0x94
	.uleb128 0x5d
	.byte	0x4
	.set L$set$26,LCFI15-LCFI14
	.long L$set$26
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
	.byte	0x5
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x4
	.set L$set$27,LCFI16-LCFI15
	.long L$set$27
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
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$28,LCFI17-LCFI16
	.long L$set$28
	.byte	0xb
	.byte	0x4
	.set L$set$29,LCFI18-LCFI17
	.long L$set$29
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$30,LCFI19-LCFI18
	.long L$set$30
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x4
	.set L$set$31,LCFI20-LCFI19
	.long L$set$31
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$32,LCFI21-LCFI20
	.long L$set$32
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
	.set L$set$33,LCFI22-LCFI21
	.long L$set$33
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$34,LCFI23-LCFI22
	.long L$set$34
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
	.set L$set$35,LCFI24-LCFI23
	.long L$set$35
	.byte	0xa
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4c
	.byte	0x4
	.set L$set$36,LCFI25-LCFI24
	.long L$set$36
	.byte	0x6
	.uleb128 0x4f
	.byte	0x6
	.uleb128 0x4e
	.byte	0x4
	.set L$set$37,LCFI26-LCFI25
	.long L$set$37
	.byte	0xb
	.byte	0x4
	.set L$set$38,LCFI27-LCFI26
	.long L$set$38
	.byte	0xa
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4c
	.byte	0x4
	.set L$set$39,LCFI28-LCFI27
	.long L$set$39
	.byte	0x6
	.uleb128 0x4f
	.byte	0x6
	.uleb128 0x4e
	.byte	0x4
	.set L$set$40,LCFI29-LCFI28
	.long L$set$40
	.byte	0xb
	.byte	0x4
	.set L$set$41,LCFI30-LCFI29
	.long L$set$41
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$42,LCFI31-LCFI30
	.long L$set$42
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
	.set L$set$43,LCFI32-LCFI31
	.long L$set$43
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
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
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$50,LCFI39-LCFI38
	.long L$set$50
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x4
	.set L$set$51,LCFI40-LCFI39
	.long L$set$51
	.byte	0xb
	.byte	0x4
	.set L$set$52,LCFI41-LCFI40
	.long L$set$52
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$53,LCFI42-LCFI41
	.long L$set$53
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x4
	.set L$set$54,LCFI43-LCFI42
	.long L$set$54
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
