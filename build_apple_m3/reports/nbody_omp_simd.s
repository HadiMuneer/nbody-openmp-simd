	.arch armv8.6-a
	.build_version macos,  26, 0
	.text
	.align	2
	.p2align 5,,15
_main._omp_fn.1:
LFB3539:
	stp	x29, x30, [sp, -48]!
LCFI0:
	mov	x29, sp
LCFI1:
	stp	x19, x20, [sp, 16]
LCFI2:
	mov	x20, x0
	str	x21, [sp, 32]
LCFI3:
	ldr	w21, [x0, 80]
	bl	_omp_get_num_threads
	mov	w19, w0
	bl	_omp_get_thread_num
	sdiv	w1, w21, w19
	msub	w2, w1, w19, w21
	cmp	w0, w2
	cinc	w1, w1, lt
	csel	w2, wzr, w2, lt
	madd	w0, w1, w0, w2
	add	w1, w1, w0
	cmp	w0, w1
	bge	L1
	ldr	x2, [x20, 72]
	fmov	d30, 5.0e-1
	sxtw	x0, w0
	ldp	x4, x3, [x20, 56]
	ldp	x5, x6, [x20, 40]
	ldr	d31, [x20]
	ldr	x9, [x3]
	ldr	x10, [x4]
	ldp	x3, x4, [x20, 8]
	ldr	x8, [x2]
	ldp	x2, x7, [x20, 24]
	.p2align 5,,15
L4:
	ldr	d6, [x10, x0, lsl 3]
	ldr	d5, [x7, x0, lsl 3]
	ldr	d4, [x3, x0, lsl 3]
	fadd	d5, d6, d5
	fmul	d5, d5, d30
	fmul	d5, d5, d31
	fadd	d4, d4, d5
	str	d4, [x3, x0, lsl 3]
	ldr	d3, [x9, x0, lsl 3]
	ldr	d2, [x5, x0, lsl 3]
	ldr	d1, [x4, x0, lsl 3]
	fadd	d2, d3, d2
	fmul	d2, d2, d30
	fmul	d2, d2, d31
	fadd	d1, d1, d2
	str	d1, [x4, x0, lsl 3]
	ldr	d0, [x8, x0, lsl 3]
	ldr	d28, [x6, x0, lsl 3]
	ldr	d29, [x2, x0, lsl 3]
	fadd	d28, d0, d28
	fmul	d28, d28, d30
	fmul	d28, d28, d31
	fadd	d29, d29, d28
	str	d29, [x2, x0, lsl 3]
	add	x0, x0, 1
	cmp	w1, w0
	bgt	L4
L1:
	ldr	x21, [sp, 32]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI4:
	ret
LFE3539:
	.align	2
	.p2align 5,,15
_main._omp_fn.0:
LFB3538:
	stp	x29, x30, [sp, -48]!
LCFI5:
	mov	x29, sp
LCFI6:
	stp	x19, x20, [sp, 16]
LCFI7:
	mov	x19, x0
	str	x21, [sp, 32]
LCFI8:
	ldr	w21, [x0, 104]
	bl	_omp_get_num_threads
	mov	w20, w0
	bl	_omp_get_thread_num
	sdiv	w1, w21, w20
	msub	w2, w1, w20, w21
	cmp	w0, w2
	cinc	w1, w1, lt
	csel	w2, wzr, w2, lt
	madd	w0, w1, w0, w2
	add	w1, w1, w0
	cmp	w0, w1
	bge	L9
	ldp	x3, x2, [x19, 88]
	fmov	d30, 5.0e-1
	sxtw	x0, w0
	ldp	x7, x4, [x19, 72]
	ldp	x5, x6, [x19, 8]
	ldp	x8, x9, [x19, 40]
	ldr	d31, [x19]
	ldr	x11, [x2]
	ldr	x12, [x3]
	ldp	x2, x3, [x19, 56]
	ldr	x13, [x4]
	ldp	x4, x10, [x19, 24]
	.p2align 5,,15
L12:
	ldr	d6, [x2, x0, lsl 3]
	ldr	d5, [x10, x0, lsl 3]
	ldr	d4, [x5, x0, lsl 3]
	fmul	d6, d6, d30
	fmul	d5, d31, d5
	fmul	d6, d6, d31
	fmul	d6, d6, d31
	fadd	d5, d6, d5
	fadd	d4, d4, d5
	str	d4, [x5, x0, lsl 3]
	ldr	d3, [x3, x0, lsl 3]
	ldr	d2, [x8, x0, lsl 3]
	ldr	d1, [x6, x0, lsl 3]
	fmul	d3, d3, d30
	fmul	d2, d31, d2
	fmul	d3, d3, d31
	fmul	d3, d3, d31
	fadd	d2, d3, d2
	fadd	d1, d1, d2
	str	d1, [x6, x0, lsl 3]
	ldr	d0, [x7, x0, lsl 3]
	ldr	d28, [x9, x0, lsl 3]
	ldr	d29, [x4, x0, lsl 3]
	fmul	d0, d0, d30
	fmul	d28, d31, d28
	fmul	d0, d0, d31
	fmul	d0, d0, d31
	fadd	d28, d0, d28
	fadd	d29, d29, d28
	str	d29, [x4, x0, lsl 3]
	ldr	d29, [x2, x0, lsl 3]
	str	d29, [x13, x0, lsl 3]
	ldr	d29, [x3, x0, lsl 3]
	str	d29, [x12, x0, lsl 3]
	ldr	d29, [x7, x0, lsl 3]
	str	d29, [x11, x0, lsl 3]
	add	x0, x0, 1
	cmp	w1, w0
	bgt	L12
L9:
	ldr	x21, [sp, 32]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI9:
	ret
LFE3538:
	.align	2
	.p2align 5,,15
__ZL11forces_fullR6Systemd._omp_fn.0:
LFB3540:
	stp	x29, x30, [sp, -96]!
LCFI10:
	mov	x29, sp
LCFI11:
	stp	x19, x20, [sp, 16]
LCFI12:
	ldr	w19, [x0, 64]
	str	x21, [sp, 32]
LCFI13:
	mov	x21, x0
	bl	_omp_get_num_threads
	mov	w20, w0
	bl	_omp_get_thread_num
	sdiv	w7, w19, w20
	msub	w1, w7, w20, w19
	cmp	w0, w1
	cinc	w7, w7, lt
	csel	w1, wzr, w1, lt
	madd	w1, w7, w0, w1
	add	w7, w7, w1
	cmp	w1, w7
	bge	L16
	ldr	d31, [x21]
	fmov	d30, 1.0e+0
	fmov	v28.2d, 1.0e+0
	ldp	x3, x4, [x21, 8]
	movi	d27, #0
	lsr	w6, w19, 1
	sxtw	x1, w1
	lsl	x6, x6, 4
	add	x14, x29, 48
	add	x13, x29, 64
	ldp	x2, x5, [x21, 24]
	add	x12, x29, 80
	and	w8, w19, -2
	dup	v29.2d, v31.d[0]
	ldp	x10, x11, [x21, 40]
	ldr	x9, [x21, 56]
	.p2align 5,,15
L20:
	stp	xzr, xzr, [x14]
	stp	xzr, xzr, [x13]
	stp	xzr, xzr, [x12]
	ldr	d26, [x3, x1, lsl 3]
	ldr	d25, [x4, x1, lsl 3]
	ldr	d24, [x2, x1, lsl 3]
	cmp	w19, 0
	ble	L31
	cmp	w19, 1
	beq	L25
	movi	v20.4s, 0
	dup	v23.2d, v26.d[0]
	mov	x0, 0
	dup	v22.2d, v25.d[0]
	dup	v21.2d, v24.d[0]
	mov	v19.16b, v20.16b
	mov	v18.16b, v20.16b
	.p2align 5,,15
L22:
	ldr	q1, [x3, x0]
	ldr	q16, [x4, x0]
	ldr	q7, [x2, x0]
	fsub	v1.2d, v1.2d, v23.2d
	ldr	q2, [x5, x0]
	add	x0, x0, 16
	fsub	v16.2d, v16.2d, v22.2d
	fsub	v7.2d, v7.2d, v21.2d
	fmul	v6.2d, v1.2d, v1.2d
	fmul	v0.2d, v16.2d, v16.2d
	fmul	v4.2d, v7.2d, v7.2d
	fadd	v0.2d, v6.2d, v0.2d
	fadd	v4.2d, v0.2d, v4.2d
	fadd	v4.2d, v4.2d, v29.2d
	fsqrt	v4.2d, v4.2d
	fdiv	v4.2d, v28.2d, v4.2d
	fmul	v2.2d, v2.2d, v4.2d
	fmul	v2.2d, v2.2d, v4.2d
	fmul	v2.2d, v2.2d, v4.2d
	fmul	v1.2d, v1.2d, v2.2d
	fmul	v16.2d, v16.2d, v2.2d
	fmul	v2.2d, v7.2d, v2.2d
	fadd	v20.2d, v20.2d, v1.2d
	fadd	v19.2d, v19.2d, v16.2d
	fadd	v18.2d, v18.2d, v2.2d
	cmp	x6, x0
	bne	L22
	stp	q18, q19, [x29, 48]
	str	q20, [x29, 80]
	mov	w0, w8
	cmp	w19, w8
	beq	L31
L21:
	ldr	d5, [x3, w0, uxtw 3]
	ldr	d3, [x4, w0, uxtw 3]
	ldr	d17, [x2, w0, uxtw 3]
	fsub	d5, d5, d26
	ldr	d2, [x5, w0, uxtw 3]
	fsub	d3, d3, d25
	ldr	d16, [x29, 80]
	fsub	d17, d17, d24
	fmul	d6, d5, d5
	fmul	d0, d3, d3
	fmul	d1, d17, d17
	fadd	d6, d0, d6
	ldr	d0, [x29, 64]
	fadd	d1, d6, d1
	fadd	d1, d1, d31
	fsqrt	d1, d1
	fdiv	d1, d30, d1
	fmul	d2, d1, d2
	fmul	d2, d2, d1
	fmul	d2, d2, d1
	ldr	d1, [x29, 48]
	fmul	d5, d2, d5
	fmul	d3, d2, d3
	fmul	d2, d2, d17
	fadd	d16, d16, d5
	fadd	d0, d0, d3
	fadd	d1, d1, d2
	str	d0, [x29, 64]
	str	d1, [x29, 48]
	str	d16, [x29, 80]
L23:
	ldr	d5, [x29, 88]
	fadd	d16, d16, d27
	fadd	d0, d0, d27
	fadd	d1, d1, d27
	ldr	d4, [x29, 72]
	ldr	d6, [x29, 56]
	fadd	d5, d5, d16
	fadd	d4, d0, d4
	fadd	d6, d1, d6
	str	d5, [x10, x1, lsl 3]
	str	d4, [x11, x1, lsl 3]
	str	d6, [x9, x1, lsl 3]
	add	x1, x1, 1
	cmp	w7, w1
	bgt	L20
L16:
	ldr	x21, [sp, 32]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 96
LCFI14:
	ret
	.p2align 2,,3
L31:
LCFI15:
	ldr	d1, [x29, 48]
	ldr	d0, [x29, 64]
	ldr	d16, [x29, 80]
	b	L23
L25:
	mov	w0, 0
	b	L21
LFE3540:
	.align	2
	.p2align 5,,15
__ZL12total_energyRK6Systemd:
LFB2718:
	ldr	w10, [x0]
	cmp	w10, 0
	ble	L41
	ldr	x11, [x0, 80]
	ldr	x5, [x0, 104]
	ldr	x4, [x0, 128]
	ldr	x3, [x0, 152]
	cmp	w10, 1
	beq	L42
	movi	d25, #0
	fmov	v27.2d, 5.0e-1
	lsr	w2, w10, 1
	mov	x1, 0
	lsl	x2, x2, 4
	lsr	w6, w10, 1
	.p2align 5,,15
L35:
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
	bne	L35
	lsl	w1, w6, 1
	cmp	w1, w10
	beq	L36
L34:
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
	beq	L43
L36:
	ldr	x14, [x0, 8]
	movi	d27, #0
	dup	v24.2d, v0.d[0]
	mov	x1, 0
	mov	w7, 1
	ldr	x13, [x0, 32]
	add	x15, x11, 8
	ldr	x12, [x0, 56]
	.p2align 5,,15
L37:
	sub	w8, w10, w7
	cmp	w8, 1
	ldr	d18, [x14, x1]
	ccmp	w10, w7, 4, ne
	ldr	d19, [x13, x1]
	ldr	d20, [x12, x1]
	ldr	d26, [x11, x1]
	ble	L44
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
L39:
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
	bne	L39
	lsl	w0, w6, 1
	cmp	w0, w8
	beq	L40
	add	w0, w0, w7
L38:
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
L40:
	add	w7, w7, 1
	mov	x1, x9
	cmp	w7, w10
	bne	L37
L33:
	fadd	d0, d25, d27
	ret
L44:
	add	x9, x1, 8
	mov	w0, w7
	b	L38
L41:
	movi	d25, #0
	fmov	d27, d25
	b	L33
L43:
	movi	d27, #0
	b	L33
L42:
	movi	d25, #0
	mov	w1, 0
	b	L34
LFE2718:
	.align	2
	.p2align 5,,15
__ZL10forces_symR6Systemd7SymMode._omp_fn.0:
LFB3541:
	stp	x29, x30, [sp, -96]!
LCFI16:
	mov	x29, sp
LCFI17:
	stp	x19, x20, [sp, 16]
LCFI18:
	mov	x20, x0
	str	x27, [sp, 80]
LCFI19:
	ldr	w27, [x0, 64]
	bl	_omp_get_thread_num
	cmp	w27, w0
	ble	L47
	stp	x21, x22, [x29, 32]
LCFI20:
	mov	w19, w0
	stp	x23, x24, [x29, 48]
LCFI21:
	stp	x25, x26, [x29, 64]
LCFI22:
	str	d15, [x29, 88]
LCFI23:
	ldr	d15, [x20]
	ldp	x25, x26, [x20, 8]
	ldp	x23, x24, [x20, 24]
	bl	_omp_get_num_threads
	ldp	x21, x22, [x20, 40]
	fmov	d31, 1.0e+0
	sxtw	x1, w19
	sxtw	x3, w0
	ldr	x20, [x20, 56]
	.p2align 5,,15
L50:
	add	w2, w1, 1
	add	x0, x1, 1
	cmp	w27, w2
	ble	L52
	.p2align 5,,15
L51:
	ldr	d20, [x25, x0, lsl 3]
	ldr	d19, [x26, x0, lsl 3]
	ldr	d29, [x25, x1, lsl 3]
	ldr	d27, [x26, x1, lsl 3]
	ldr	d18, [x23, x0, lsl 3]
	ldr	d25, [x23, x1, lsl 3]
	fsub	d29, d20, d29
	fsub	d27, d19, d27
	ldr	d24, [x24, x0, lsl 3]
	ldr	d4, [x21, x1, lsl 3]
	fsub	d25, d18, d25
	fmul	d17, d29, d29
	ldr	d30, [x24, x1, lsl 3]
	fmul	d16, d27, d27
	fmul	d7, d25, d25
	fadd	d16, d17, d16
	fadd	d7, d16, d7
	fadd	d7, d7, d15
	fsqrt	d7, d7
	fdiv	d7, d31, d7
	fmul	d6, d7, d7
	fmul	d6, d6, d7
	fmul	d24, d6, d24
	fmul	d30, d6, d30
	fmul	d5, d29, d24
	fmul	d28, d27, d24
	fmul	d24, d25, d24
	fmul	d29, d29, d30
	fmul	d27, d27, d30
	fmul	d30, d25, d30
	fadd	d4, d4, d5
	str	d4, [x21, x1, lsl 3]
	ldr	d3, [x22, x1, lsl 3]
	fadd	d3, d3, d28
	str	d3, [x22, x1, lsl 3]
	ldr	d2, [x20, x1, lsl 3]
	fadd	d2, d2, d24
	str	d2, [x20, x1, lsl 3]
	ldr	d1, [x21, x0, lsl 3]
	fsub	d1, d1, d29
	str	d1, [x21, x0, lsl 3]
	ldr	d0, [x22, x0, lsl 3]
	fsub	d0, d0, d27
	str	d0, [x22, x0, lsl 3]
	ldr	d26, [x20, x0, lsl 3]
	fsub	d26, d26, d30
	str	d26, [x20, x0, lsl 3]
	add	x0, x0, 1
	cmp	w27, w0
	bgt	L51
L52:
	add	x1, x1, x3
	cmp	w27, w1
	bgt	L50
	ldr	d15, [x29, 88]
LCFI24:
	ldp	x21, x22, [x29, 32]
LCFI25:
	ldp	x23, x24, [x29, 48]
LCFI26:
	ldp	x25, x26, [x29, 64]
LCFI27:
L47:
	ldp	x19, x20, [sp, 16]
	ldr	x27, [sp, 80]
	ldp	x29, x30, [sp], 96
LCFI28:
	ret
LFE3541:
	.align	2
	.p2align 5,,15
__ZL10forces_symR6Systemd7SymMode._omp_fn.1:
LFB3542:
	stp	x29, x30, [sp, -48]!
LCFI29:
	mov	x29, sp
LCFI30:
	stp	x19, x20, [sp, 16]
LCFI31:
	mov	x20, x0
	ldr	w19, [x0, 64]
	bl	_omp_get_thread_num
	cmp	w19, w0
	ble	L57
	str	d15, [x29, 40]
LCFI32:
	ldr	d15, [x20]
	str	x21, [x29, 32]
LCFI33:
	mov	w21, w0
	bl	_omp_get_num_threads
	ldr	x13, [x20, 56]
	fmov	d23, 1.0e+0
	sbfiz	x1, x21, 3, 32
	ldp	x11, x10, [x20, 8]
	add	w17, w21, 1
	sbfiz	x16, x0, 3, 32
	ldp	x9, x8, [x20, 24]
	add	x13, x13, 8
	add	x11, x11, 8
	add	x10, x10, 8
	ldp	x15, x14, [x20, 40]
	add	x11, x11, x1
	add	x10, x10, x1
	add	x13, x13, x1
	add	x9, x9, 8
	add	x8, x8, 8
	add	x9, x9, x1
	add	x8, x8, x1
	add	x15, x15, 8
	add	x14, x14, 8
	add	x15, x15, x1
	add	x14, x14, x1
	.p2align 5,,15
L60:
	cmp	w19, w17
	ble	L68
	sub	w12, w19, w17
	mov	x1, 0
	sub	x7, x15, #8
	lsl	x12, x12, 3
	sub	x6, x14, #8
	sub	x5, x13, #8
	.p2align 5,,15
L67:
	ldr	d31, [x10, -8]
	ldr	d26, [x11, -8]
	ldr	d27, [x11, x1]
	ldr	d28, [x10, x1]
	ldr	d29, [x9, -8]
	ldr	d30, [x9, x1]
	fsub	d27, d27, d26
	fsub	d28, d28, d31
	ldr	d26, [x8, x1]
	ldr	d25, [x8, -8]
	fsub	d30, d30, d29
	fmul	d31, d27, d27
	fmul	d24, d28, d28
	fmul	d29, d30, d30
	fadd	d31, d31, d24
	fadd	d31, d31, d29
	fadd	d31, d31, d15
	fsqrt	d31, d31
	fdiv	d31, d23, d31
	fmul	d29, d31, d31
	fmul	d31, d29, d31
	fmul	d29, d31, d26
	fmul	d31, d31, d25
	fmul	d26, d27, d29
	ldr	x2, [x7]
L61:
	fmov	d25, x2
	mov	x3, x2
	fadd	d25, d26, d25
	fmov	x4, d25
	cas	x3, x4, [x7]
	cmp	x2, x3
	bne	L69
	fmul	d26, d28, d29
	ldr	x2, [x6]
L62:
	fmov	d25, x2
	mov	x3, x2
	fadd	d25, d26, d25
	fmov	x4, d25
	cas	x3, x4, [x6]
	cmp	x2, x3
	bne	L70
	fmul	d29, d30, d29
	ldr	x2, [x5]
L63:
	fmov	d26, x2
	mov	x3, x2
	fadd	d26, d29, d26
	fmov	x4, d26
	cas	x3, x4, [x5]
	cmp	x2, x3
	bne	L71
	fmul	d27, d27, d31
	add	x4, x15, x1
	ldr	x2, [x4]
L64:
	fmov	d29, x2
	mov	x3, x2
	fsub	d29, d29, d27
	fmov	x20, d29
	cas	x3, x20, [x4]
	cmp	x2, x3
	bne	L72
	fmul	d28, d28, d31
	add	x4, x14, x1
	ldr	x2, [x4]
L65:
	fmov	d29, x2
	mov	x3, x2
	fsub	d29, d29, d28
	fmov	x20, d29
	cas	x3, x20, [x4]
	cmp	x2, x3
	bne	L73
	fmul	d30, d30, d31
	add	x4, x13, x1
	ldr	x2, [x4]
L66:
	fmov	d31, x2
	mov	x3, x2
	fsub	d31, d31, d30
	fmov	x20, d31
	cas	x3, x20, [x4]
	cmp	x2, x3
	bne	L74
	add	x1, x1, 8
	cmp	x12, x1
	bne	L67
L68:
	add	w17, w17, w0
	add	x13, x13, x16
	sub	w1, w17, #1
	add	x14, x14, x16
	add	x15, x15, x16
	add	x11, x11, x16
	add	x10, x10, x16
	add	x9, x9, x16
	add	x8, x8, x16
	cmp	w19, w1
	bgt	L60
	ldr	d15, [x29, 40]
LCFI34:
	ldr	x21, [x29, 32]
LCFI35:
L57:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI36:
	ret
L69:
LCFI37:
	mov	x2, x3
	b	L61
L74:
	mov	x2, x3
	b	L66
L73:
	mov	x2, x3
	b	L65
L72:
	mov	x2, x3
	b	L64
L71:
	mov	x2, x3
	b	L63
L70:
	mov	x2, x3
	b	L62
LFE3542:
	.align	2
	.p2align 5,,15
__ZL10forces_symR6Systemd7SymMode._omp_fn.2:
LFB3543:
	stp	x29, x30, [sp, -80]!
LCFI38:
	mov	x29, sp
LCFI39:
	stp	x19, x20, [sp, 16]
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
LCFI40:
	mov	x25, x0
	ldp	w19, w20, [x0, 72]
	ldp	x23, x22, [x0, 40]
	ldr	x21, [x0, 56]
	bl	_omp_get_thread_num
	mov	w24, w0
	bl	_omp_get_num_threads
	mov	w26, w0
	cmp	w19, w24
	ble	L79
	sxtw	x11, w0
	ldr	x0, [x25, 64]
	smull	x1, w24, w19
	ldp	x8, x9, [x25, 8]
	fmov	d30, 1.0e+0
	sbfiz	x4, x19, 3, 32
	sxtw	x2, w24
	add	x1, x1, x1, lsl 1
	ldp	x6, x7, [x25, 24]
	ldr	x0, [x0]
	ldr	d31, [x25]
	add	x3, x0, x1, lsl 3
	add	x5, x3, x4, lsl 1
	add	x4, x3, x4
	.p2align 5,,15
L81:
	add	w10, w2, 1
	add	x1, x2, 1
	cmp	w19, w10
	ble	L83
	.p2align 5,,15
L82:
	ldr	d20, [x8, x1, lsl 3]
	ldr	d19, [x9, x1, lsl 3]
	ldr	d28, [x8, x2, lsl 3]
	ldr	d26, [x9, x2, lsl 3]
	ldr	d18, [x6, x1, lsl 3]
	ldr	d24, [x6, x2, lsl 3]
	fsub	d28, d20, d28
	fsub	d26, d19, d26
	ldr	d23, [x7, x1, lsl 3]
	ldr	d4, [x3, x2, lsl 3]
	fsub	d24, d18, d24
	fmul	d17, d28, d28
	ldr	d29, [x7, x2, lsl 3]
	fmul	d16, d26, d26
	fmul	d7, d24, d24
	fadd	d16, d17, d16
	fadd	d7, d16, d7
	fadd	d7, d7, d31
	fsqrt	d7, d7
	fdiv	d7, d30, d7
	fmul	d6, d7, d7
	fmul	d6, d6, d7
	fmul	d23, d6, d23
	fmul	d29, d6, d29
	fmul	d5, d28, d23
	fmul	d27, d26, d23
	fmul	d23, d24, d23
	fmul	d28, d28, d29
	fmul	d26, d26, d29
	fmul	d29, d24, d29
	fadd	d4, d4, d5
	str	d4, [x3, x2, lsl 3]
	ldr	d3, [x4, x2, lsl 3]
	fadd	d3, d3, d27
	str	d3, [x4, x2, lsl 3]
	ldr	d2, [x5, x2, lsl 3]
	fadd	d2, d2, d23
	str	d2, [x5, x2, lsl 3]
	ldr	d1, [x3, x1, lsl 3]
	fsub	d1, d1, d28
	str	d1, [x3, x1, lsl 3]
	ldr	d0, [x4, x1, lsl 3]
	fsub	d0, d0, d26
	str	d0, [x4, x1, lsl 3]
	ldr	d25, [x5, x1, lsl 3]
	fsub	d25, d25, d29
	str	d25, [x5, x1, lsl 3]
	add	x1, x1, 1
	cmp	w19, w1
	bgt	L82
L83:
	add	x2, x2, x11
	cmp	w19, w2
	bgt	L81
L79:
	bl	_GOMP_barrier
	sdiv	w7, w19, w26
	msub	w0, w7, w26, w19
	cmp	w24, w0
	cinc	w7, w7, lt
	csel	w0, wzr, w0, lt
	madd	w5, w7, w24, w0
	add	w7, w7, w5
	cmp	w5, w7
	bge	L85
	sxtw	x6, w5
	sbfiz	x5, x5, 3, 32
	cmp	w20, 0
	ble	L87
	ldr	x0, [x25, 64]
	mov	w4, 24
	smull	x4, w19, w4
	ldr	x8, [x0]
	.p2align 5,,15
L89:
	movi	d22, #0
	add	w2, w6, w19, lsl 1
	add	w3, w19, w6
	sxtw	x3, w3
	mov	w1, 0
	sxtw	x2, w2
	add	x0, x8, x5
	sub	x3, x3, x6
	sub	x2, x2, x6
	fmov	d21, d22
	fmov	d31, d22
	.p2align 5,,15
L88:
	ldr	d0, [x0, x3, lsl 3]
	add	w1, w1, 1
	ldr	d30, [x0, x2, lsl 3]
	ldr	d1, [x0]
	add	x0, x0, x4
	fadd	d21, d21, d0
	fadd	d22, d22, d30
	fadd	d31, d31, d1
	cmp	w20, w1
	bne	L88
	str	d31, [x23, x5]
	add	x6, x6, 1
	str	d21, [x22, x5]
	str	d22, [x21, x5]
	add	x5, x5, 8
	cmp	w7, w6
	bgt	L89
L85:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 80
LCFI41:
	b	_GOMP_barrier
L87:
LCFI42:
	str	xzr, [x23, x5]
	add	x1, x6, 1
	add	x0, x5, 8
	str	xzr, [x22, x5]
	cmp	w7, w1
	add	x6, x6, 2
	str	xzr, [x21, x5]
	add	x5, x5, 16
	ble	L85
	str	xzr, [x23, x0]
	str	xzr, [x22, x0]
	str	xzr, [x21, x0]
	cmp	w7, w6
	bgt	L87
	b	L85
LFE3543:
	.cstring
	.align	3
L.str.0:
	.ascii "usage: nbody [--n N] [--steps S] [--dt DT] [--eps EPS] [--seed SEED]\12             [--threads T] [--kernel full|sym-seq|sym-race|sym-atomic|sym-private]\12             [--out state.bin] [--energy]\12\0"
	.text
	.align	2
	.p2align 5,,15
__ZZ4mainENKUlvE_clEv.part.0:
LFB3544:
	adrp	x3, ___stderrp@GOTPAGE
	ldr	x3, [x3, ___stderrp@GOTPAGEOFF]
	adrp	x0, L.str.0@PAGE
	mov	x2, 194
	stp	x29, x30, [sp, -16]!
LCFI43:
	mov	x29, sp
LCFI44:
	add	x0, x0, L.str.0@PAGEOFF;
	mov	x1, 1
	ldr	x3, [x3]
	bl	_fwrite
	mov	w0, 2
	bl	_exit
LFE3544:
	.cstring
	.align	3
L.str.1:
	.ascii "cannot create std::vector larger than max_size()\0"
	.text
	.align	2
	.p2align 5,,15
__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0:
LFB3549:
	stp	x29, x30, [sp, -48]!
LCFI45:
	mov	x29, sp
LCFI46:
	mov	x2, 1152921504606846975
	stp	x19, x20, [sp, 16]
LCFI47:
	cmp	x1, x2
	bhi	L108
	mov	x19, x0
	cbz	x1, L109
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
	beq	L103
	mov	x0, x3
	sub	x2, x2, #8
	str	x4, [x29, 40]
	mov	w1, 0
	bl	_memset
	ldr	x4, [x29, 40]
	add	x3, x4, x0
	sub	x3, x3, x20
	sub	x3, x3, #8
L103:
	str	x3, [x19, 8]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI48:
	ret
L109:
LCFI49:
	mov	x3, 0
	str	xzr, [x0]
	str	xzr, [x0, 16]
	b	L103
L108:
	adrp	x0, L.str.1@PAGE
	add	x0, x0, L.str.1@PAGEOFF;
	bl	__ZSt20__throw_length_errorPKc
LFE3549:
	.align	2
	.p2align 5,,15
__ZL10forces_symR6Systemd7SymMode.constprop.1:
LFB3551:
	stp	x29, x30, [sp, -224]!
LCFI50:
	mov	x29, sp
LCFI51:
	stp	x19, x20, [sp, 16]
LCFI52:
	mov	x19, x0
	stp	x21, x22, [sp, 32]
	stp	x23, x24, [sp, 48]
	stp	x25, x26, [sp, 64]
	stp	x27, x28, [sp, 80]
LCFI53:
	ldr	x27, [x0, 8]
	ldr	x26, [x0, 32]
	ldr	x25, [x0, 56]
	ldr	x24, [x0, 80]
	ldr	x21, [x0, 200]
	ldr	x20, [x0, 224]
	ldr	w23, [x0]
	str	d15, [sp, 96]
LCFI54:
	fmov	d15, d0
	ldp	x22, x2, [x0, 176]
	cmp	x22, x2
	beq	L111
	sub	x2, x2, x22
	mov	w1, 0
	mov	x0, x22
	bl	_memset
L111:
	ldr	x2, [x19, 208]
	cmp	x21, x2
	beq	L112
	sub	x2, x2, x21
	mov	w1, 0
	mov	x0, x21
	bl	_memset
L112:
	ldr	x2, [x19, 232]
	cmp	x20, x2
	beq	L113
	sub	x2, x2, x20
	mov	w1, 0
	mov	x0, x20
	bl	_memset
L113:
	bl	_omp_get_max_threads
	mov	w28, w0
	smull	x0, w0, w23
	mov	x1, 1152921504606846975
	add	x19, x0, x0, lsl 1
	cmp	x19, x1
	bhi	L122
	cbz	x0, L123
	lsl	x0, x19, 3
	bl	__Znwm
	lsl	x2, x19, 3
	add	x19, x0, x19, lsl 3
	mov	w1, 0
	str	x0, [x29, 120]
	str	x19, [x29, 136]
	bl	_memset
L116:
	add	x4, x29, 120
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.2@PAGE
	str	x19, [x29, 128]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.2@PAGEOFF;
	mov	w3, 0
	str	d15, [x29, 144]
	mov	w2, 0
	add	x1, x29, 144
	stp	x27, x26, [x29, 152]
	stp	x25, x24, [x29, 168]
	stp	x22, x21, [x29, 184]
	stp	x20, x4, [x29, 200]
	stp	w23, w28, [x29, 216]
	bl	_GOMP_parallel
	ldr	x0, [x29, 120]
	cbz	x0, L110
	ldr	x1, [x29, 136]
	sub	x1, x1, x0
	bl	__ZdlPvm
L110:
	ldr	d15, [sp, 96]
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x27, x28, [sp, 80]
	ldp	x29, x30, [sp], 224
LCFI55:
	ret
	.p2align 2,,3
L123:
LCFI56:
	mov	x19, 0
	str	xzr, [x29, 120]
	str	xzr, [x29, 136]
	b	L116
L122:
	adrp	x0, L.str.1@PAGE
	add	x0, x0, L.str.1@PAGEOFF;
	bl	__ZSt20__throw_length_errorPKc
LFE3551:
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
	.ascii "sym-seq\0"
	.align	3
L.str.12:
	.ascii "sym-atomic\0"
	.align	3
L.str.13:
	.ascii "sym-private\0"
	.align	3
L.str.14:
	.ascii "kernel '%s' not available in this build\12\0"
	.align	3
L.str.15:
	.ascii "wb\0"
	.align	3
L.str.16:
	.ascii "cannot write %s\12\0"
	.align	3
L.str.17:
	.ascii "{\"variant\":\"%s\",\"kernel\":\"%s\",\"n\":%d,\"steps\":%d,\"threads\":%d,\"t_total\":%.6f,\"t_force\":%.6f,\"t_update\":%.6f,\"interactions\":%.0f,\"checksum\":%.17g\0"
	.align	3
L.str.18:
	.ascii "omp_simd\0"
	.align	3
L.str.19:
	.ascii ",\"e0\":%.17g,\"e1\":%.17g,\"p0\":[%.6e,%.6e,%.6e],\"p1\":[%.6e,%.6e,%.6e]\0"
	.align	3
L.str.20:
	.ascii "}\0"
	.align	3
L.str.21:
	.ascii "--threads\0"
	.section __TEXT,__text_startup,regular,pure_instructions
	.align	2
	.p2align 5,,15
	.globl _main
_main:
LFB2722:
	sub	sp, sp, #848
LCFI57:
	mov	x3, 4
	mov	w2, 30054
	stp	x29, x30, [sp, 80]
LCFI58:
	add	x29, sp, 80
LCFI59:
	movk	w2, 0x6c6c, lsl 16
	stp	x19, x20, [sp, 96]
LCFI60:
	mov	w20, w0
	add	x0, x29, 352
	stp	x0, x3, [x29, 336]
	add	x0, x29, 384
	stp	x21, x22, [sp, 112]
	stp	x23, x24, [sp, 128]
	stp	x25, x26, [sp, 144]
	stp	x27, x28, [sp, 160]
	stp	d10, d11, [sp, 192]
	stp	d14, d15, [sp, 224]
	str	w2, [x29, 352]
	strb	wzr, [x29, 356]
	stp	x0, xzr, [x29, 368]
	strb	wzr, [x29, 384]
	cmp	w20, 1
LCFI61:
	ble	L293
	mov	x22, x1
	adrp	x1, lC2@PAGE
	str	wzr, [x29, 248]
	adrp	x25, L.str.9@PAGE
	adrp	x0, lC3@PAGE
	ldr	d15, [x1, #lC2@PAGEOFF]
	add	x1, x25, L.str.9@PAGEOFF;
	mov	w26, 11565
	movk	w26, 0x7464, lsl 16
	mov	w21, 1024
	ldr	d11, [x0, #lC3@PAGEOFF]
	add	w24, w26, 983040
	mov	w19, 1
	str	x1, [x29, 240]
	mov	x1, 10394
	add	x25, x29, 528
	movk	x1, 0x135, lsl 16
	str	x1, [x29, 216]
	mov	w1, 100
	stp	w1, wzr, [x29, 204]
	.p2align 5,,15
L167:
	sbfiz	x28, x19, 3, 32
	str	x25, [x29, 512]
	ldr	x27, [x22, x28]
	cbz	x27, L439
	mov	x0, x27
	bl	_strlen
	str	x0, [x29, 400]
	mov	x23, x0
	cmp	x0, 15
	bhi	L440
	cmp	x0, 1
	bne	L129
	ldrsb	w0, [x27]
	str	x23, [x29, 520]
	strb	wzr, [x29, 529]
	strb	w0, [x29, 528]
L130:
	adrp	x3, ___stderrp@GOTPAGE
	ldr	x3, [x3, ___stderrp@GOTPAGEOFF]
	adrp	x0, L.str.0@PAGE
	mov	x2, 194
	add	x0, x0, L.str.0@PAGEOFF;
	mov	x1, 1
	add	x28, x29, 336
	add	x23, x29, 368
	ldr	x3, [x3]
LEHB0:
	bl	_fwrite
LEHE0:
	add	x0, x29, 512
	mov	w21, 2
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.p2align 5,,15
L165:
	ldr	x0, [x29, 368]
	add	x1, x29, 384
	cmp	x0, x1
	beq	L268
	ldr	x1, [x29, 384]
	add	x1, x1, 1
	bl	__ZdlPvm
L268:
	ldr	x0, [x29, 336]
	add	x1, x29, 352
	cmp	x0, x1
	beq	L124
	ldr	x1, [x29, 352]
	add	x1, x1, 1
	bl	__ZdlPvm
L124:
	ldp	d10, d11, [sp, 192]
	mov	w0, w21
	ldp	x29, x30, [sp, 80]
	ldp	x19, x20, [sp, 96]
	ldp	x21, x22, [sp, 112]
	ldp	x23, x24, [sp, 128]
	ldp	x25, x26, [sp, 144]
	ldp	x27, x28, [sp, 160]
	ldp	d14, d15, [sp, 224]
	add	sp, sp, 848
LCFI62:
	ret
	.p2align 2,,3
L129:
LCFI63:
	cbnz	x0, L441
	str	xzr, [x29, 520]
	strb	wzr, [x29, 528]
	b	L130
	.p2align 2,,3
L440:
	mov	x2, 0
	add	x1, x29, 400
	add	x0, x29, 512
LEHB1:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
LEHE1:
	ldr	x1, [x29, 400]
	str	x0, [x29, 512]
	str	x1, [x29, 528]
L128:
	mov	x2, x23
	mov	x1, x27
	bl	_memcpy
	ldr	x2, [x29, 400]
	ldr	x0, [x29, 512]
	strb	wzr, [x0, x2]
	str	x2, [x29, 520]
	cmp	x2, 3
	beq	L442
	cmp	x2, 7
	beq	L443
	cmp	x2, 4
	beq	L444
	cmp	x2, 5
	bne	L445
	ldr	x0, [x29, 512]
	mov	w2, 11565
	movk	w2, 0x7065, lsl 16
	ldr	w1, [x0]
	cmp	w1, w2
	beq	L446
L149:
	ldr	x1, [x29, 240]
	mov	x2, 5
	bl	_memcmp
	cbnz	w0, L130
	add	w19, w19, 1
	cmp	w20, w19
	ble	L447
	add	x28, x22, x28
	add	x23, x29, 368
	ldr	x28, [x28, 8]
	mov	x0, x28
	bl	_strlen
	ldr	x2, [x29, 376]
	mov	x3, x28
	mov	x4, x0
	mov	x1, 0
	mov	x0, x23
	add	x28, x29, 336
LEHB2:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE2:
	b	L138
	.p2align 2,,3
L442:
	ldr	x0, [x29, 512]
	mov	w1, 11565
	ldrh	w2, [x0]
	cmp	w2, w1
	bne	L130
	ldrb	w0, [x0, 2]
	cmp	w0, 110
	bne	L130
	add	w19, w19, 1
	cmp	w20, w19
	ble	L448
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	mov	w21, w0
L138:
	ldr	x0, [x29, 512]
	cmp	x0, x25
	beq	L166
L289:
	ldr	x1, [x29, 528]
	add	x1, x1, 1
	bl	__ZdlPvm
L166:
	add	w19, w19, 1
	cmp	w19, w20
	blt	L167
	ldr	w0, [x29, 248]
	stp	d8, d9, [x29, 96]
LCFI64:
	stp	d12, d13, [x29, 128]
LCFI65:
	cmp	w0, 0
	ble	L125
	bl	_omp_set_num_threads
L125:
	bl	_omp_get_max_threads
	movi	v31.4s, 0
	str	w0, [x29, 188]
	add	x0, x29, 592
	str	w21, [x29, 512]
	sxtw	x1, w21
	mov	x24, 0
	str	x0, [x29, 424]
	add	x0, x29, 520
	mov	x27, 0
	sub	x22, x1, #1
	add	x23, x29, 400
	str	x1, [x29, 248]
	str	q31, [x0]
	add	x19, x29, 480
	mov	x20, 1152921504606846975
	str	x0, [x29, 400]
	add	x0, x29, 544
	str	x0, [x29, 408]
	sbfiz	x0, x21, 3, 32
	str	x0, [x29, 192]
	add	x0, x29, 568
	str	x0, [x29, 416]
	add	x0, x29, 616
	str	x0, [x29, 432]
	add	x0, x29, 640
	str	x0, [x29, 440]
	add	x0, x29, 664
	str	x0, [x29, 448]
	add	x0, x29, 688
	str	x0, [x29, 456]
	add	x0, x29, 712
	str	x0, [x29, 464]
	add	x0, x29, 736
	str	x0, [x29, 472]
	add	x0, x29, 536
	str	q31, [x0]
	add	x0, x29, 552
	str	q31, [x0]
	add	x0, x29, 568
	str	q31, [x0]
	add	x0, x29, 584
	str	q31, [x0]
	add	x0, x29, 600
	str	q31, [x0]
	add	x0, x29, 616
	str	q31, [x0]
	add	x0, x29, 632
	str	q31, [x0]
	add	x0, x29, 648
	str	q31, [x0]
	add	x0, x29, 664
	str	q31, [x0]
	add	x0, x29, 680
	str	q31, [x0]
	add	x0, x29, 696
	str	q31, [x0]
	add	x0, x29, 712
	str	q31, [x0]
	add	x0, x29, 728
	str	q31, [x0]
	add	x0, x29, 744
	str	q31, [x0]
	b	L177
	.p2align 2,,3
L450:
	cmp	x0, x20
	bhi	L449
	ldr	x28, [x29, 192]
	mov	x0, x28
LEHB3:
	bl	__Znwm
	mov	x2, x28
	mov	w1, 0
	mov	x27, x0
	bl	_memset
	add	x0, x27, x28
	stp	x27, x0, [x26]
	str	x0, [x26, 16]
	cbz	x24, L172
	mov	x1, x25
	mov	x0, x24
	bl	__ZdlPvm
L172:
	add	x23, x23, 8
	cmp	x19, x23
	beq	L176
L451:
	ldr	x0, [x23]
	ldp	x24, x27, [x0]
L177:
	ldr	x26, [x23]
	ldr	x0, [x29, 248]
	ldr	x25, [x26, 16]
	sub	x25, x25, x24
	cmp	x0, x25, asr 3
	bhi	L450
	sub	x2, x27, x24
	asr	x25, x2, 3
	cmp	x0, x25
	bls	L173
	cmp	x24, x27
	beq	L174
	mov	x0, x24
	mov	w1, 0
	bl	_memset
L174:
	sub	x25, x22, x25
	mov	x0, x27
	add	x27, x27, 8
	add	x2, x25, 1
	add	x25, x27, x25, lsl 3
	mov	w1, 0
	lsl	x2, x2, 3
	bl	_memset
	add	x23, x23, 8
	str	x25, [x26, 8]
	cmp	x19, x23
	bne	L451
L176:
	ldr	x2, [x29, 216]
	adrp	x24, __ZL8sm_state@PAGE
	fmul	d8, d15, d15
	ldr	x3, [x29, 616]
	ldr	x4, [x29, 640]
	str	x2, [x24, #__ZL8sm_state@PAGEOFF]
	ldr	x5, [x29, 664]
	ldr	x22, [x29, 520]
	stp	x4, x3, [x29, 224]
	str	x5, [x29, 240]
	ldr	x23, [x29, 544]
	ldr	x20, [x29, 568]
	cmp	w21, 0
	ble	L178
	scvtf	d31, w21
	fmov	d21, 1.0e+0
	mov	x0, 4368491638549381120
	mov	x13, 31765
	adrp	x1, lC10@PAGE
	ldr	x19, [x29, 592]
	fmov	d24, x0
	movk	x13, 0x7f4a, lsl 16
	mov	x11, 58809
	movk	x13, 0x79b9, lsl 32
	ldr	d23, [x1, #lC10@PAGEOFF]
	mov	x10, 4587
	movk	x13, 0x9e37, lsl 48
	mov	x17, 63530
	fmov	d22, 5.0e-1
	add	x9, x2, x13
	ldr	x2, [x29, 192]
	mov	x16, 29759
	fdiv	d21, d21, d31
	mov	x15, 61524
	mov	x14, 27753
	mov	x12, 59518
	movk	x11, 0x1ce4, lsl 16
	movk	x10, 0x1331, lsl 16
	movk	x17, 0xfe94, lsl 16
	movk	x16, 0x7ddf, lsl 16
	movk	x15, 0xfd29, lsl 16
	movk	x14, 0x7c74, lsl 16
	movk	x12, 0xfbbe, lsl 16
	movk	x11, 0x476d, lsl 32
	movk	x10, 0x49bb, lsl 32
	movk	x17, 0xf372, lsl 32
	movk	x16, 0x6d2c, lsl 32
	movk	x15, 0xe6e5, lsl 32
	movk	x14, 0x609f, lsl 32
	movk	x12, 0xda58, lsl 32
	mov	x8, 0
	movk	x11, 0xbf58, lsl 48
	movk	x10, 0x94d0, lsl 48
	movk	x17, 0x3c6e, lsl 48
	movk	x16, 0xdaa6, lsl 48
	movk	x15, 0x78dd, lsl 48
	movk	x14, 0x1715, lsl 48
	movk	x12, 0xb54c, lsl 48
	.p2align 5,,15
L179:
	add	x6, x9, x16
	add	x1, x9, x15
	eor	x6, x6, x6, lsr 30
	add	x7, x9, x14
	add	x25, x9, x13
	eor	x1, x1, x1, lsr 30
	add	x0, x9, x17
	eor	x7, x7, x7, lsr 30
	mul	x6, x6, x11
	mul	x1, x1, x11
	eor	x25, x25, x25, lsr 30
	eor	x6, x6, x6, lsr 27
	eor	x1, x1, x1, lsr 27
	mul	x7, x7, x11
	mul	x6, x6, x10
	mul	x1, x1, x10
	mul	x25, x25, x11
	eor	x6, x6, x6, lsr 31
	eor	x1, x1, x1, lsr 31
	eor	x7, x7, x7, lsr 27
	fmov	d31, x6
	eor	x25, x25, x25, lsr 27
	eor	x6, x9, x9, lsr 30
	add	x9, x9, x12
	mul	x7, x7, x10
	eor	x0, x0, x0, lsr 30
	eor	x7, x7, x7, lsr 31
	mul	x0, x0, x11
	ushr	d29, d31, 11
	fmov	d31, x1
	mul	x1, x6, x11
	mul	x6, x25, x10
	eor	x0, x0, x0, lsr 27
	eor	x1, x1, x1, lsr 27
	eor	x6, x6, x6, lsr 31
	scvtf	d29, d29
	mul	x0, x0, x10
	mul	x1, x1, x10
	fmov	d28, x6
	eor	x0, x0, x0, lsr 31
	ushr	d30, d31, 11
	fmov	d31, x7
	eor	x1, x1, x1, lsr 31
	fmul	d29, d29, d24
	fmov	d27, x1
	scvtf	d30, d30
	ushr	d26, d28, 11
	fmov	d28, x0
	fsub	d29, d29, d22
	ushr	d31, d31, 11
	fmul	d30, d30, d24
	scvtf	d26, d26
	ushr	d27, d27, 11
	scvtf	d31, d31
	fmul	d29, d29, d23
	ushr	d28, d28, 11
	scvtf	d27, d27
	fsub	d30, d30, d22
	fmul	d26, d26, d24
	fmul	d31, d31, d24
	scvtf	d28, d28
	fmul	d27, d27, d24
	fmul	d30, d30, d23
	fsub	d31, d31, d22
	fmul	d28, d28, d24
	str	d27, [x22, x8]
	str	d26, [x23, x8]
	fmul	d31, d31, d23
	str	d28, [x20, x8]
	str	d29, [x3, x8]
	str	d30, [x4, x8]
	str	d31, [x5, x8]
	str	d21, [x19, x8]
	add	x8, x8, 8
	cmp	x8, x2
	bne	L179
	ldr	x0, [x29, 216]
	add	x2, x0, x12
	sub	w0, w21, #1
	lsl	x1, x0, 3
	madd	x0, x0, x12, x2
	ldr	w2, [x29, 208]
	str	x0, [x24, #__ZL8sm_state@PAGEOFF]
	and	w3, w2, 1
	str	w3, [x29, 200]
	ldr	x3, [x29, 240]
	str	d31, [x3, x1]
	str	d21, [x19, x1]
	cbnz	w2, L183
L181:
	movi	d13, #0
	fmov	d10, d13
	fmov	d9, d13
	str	d13, [x29, 168]
L182:
	ldr	x19, [x29, 248]
	add	x0, x29, 264
	ldr	x26, [x29, 688]
	ldr	x25, [x29, 712]
	mov	x1, x19
	ldr	x28, [x29, 736]
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE3:
	mov	x1, x19
	add	x0, x29, 288
LEHB4:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE4:
	mov	x1, x19
	add	x0, x29, 312
LEHB5:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE5:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 176]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldp	x24, x2, [x29, 336]
	mov	x19, x0
	cmp	x2, 4
	beq	L452
	cmp	x2, 7
	beq	L453
	cmp	x2, 8
	beq	L454
	cmp	x2, 10
	bne	L203
	adrp	x1, L.str.12@PAGE
	mov	x0, x24
	add	x1, x1, L.str.12@PAGEOFF;
	bl	_memcmp
	cbz	w0, L455
L187:
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	adrp	x1, L.str.14@PAGE
	add	x1, x1, L.str.14@PAGEOFF;
	str	x24, [sp]
	ldr	x0, [x0]
LEHB6:
	bl	_fprintf
	b	L240
	.p2align 2,,3
L443:
LCFI66:
	ldr	x0, [x29, 512]
	ldr	w1, [x0]
	cmp	w1, w24
	bne	L130
	ldrh	w2, [x0, 4]
	mov	w1, 28773
	cmp	w2, w1
	bne	L130
	ldrb	w0, [x0, 6]
	cmp	w0, 115
	bne	L130
	add	w19, w19, 1
	cmp	w20, w19
	ble	L456
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 204]
	b	L138
	.p2align 2,,3
L173:
LCFI67:
	cbz	x0, L175
	ldr	x25, [x29, 192]
	mov	x0, x24
	mov	w1, 0
	mov	x2, x25
	add	x24, x24, x25
	bl	_memset
L175:
	cmp	x24, x27
	beq	L172
	str	x24, [x26, 8]
	b	L172
	.p2align 2,,3
L444:
LCFI68:
	ldr	x0, [x29, 512]
	ldr	w0, [x0]
	cmp	w0, w26
	bne	L130
	add	w19, w19, 1
	cmp	w20, w19
	ble	L457
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d11, d0
	b	L138
	.p2align 2,,3
L445:
	cmp	x2, 6
	beq	L153
	cmp	x2, 9
	bne	L458
	adrp	x1, L.str.21@PAGE
	ldr	x0, [x29, 512]
	add	x1, x1, L.str.21@PAGEOFF;
	bl	_memcmp
	cbnz	w0, L130
	add	w19, w19, 1
	cmp	w20, w19
	ble	L459
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 248]
	b	L138
L153:
	ldr	x0, [x29, 512]
	mov	w1, 11565
	movk	w1, 0x6573, lsl 16
	ldr	w2, [x0]
	cmp	w2, w1
	bne	L130
	ldrh	w1, [x0, 4]
	mov	w0, 25701
	cmp	w1, w0
	bne	L130
	add	w19, w19, 1
	cmp	w20, w19
	ble	L460
	add	x28, x22, x28
	mov	w2, 10
	ldr	x0, [x28, 8]
	mov	x1, 0
	bl	_strtoull
	str	x0, [x29, 216]
	b	L138
L446:
	ldrb	w1, [x0, 4]
	cmp	w1, 115
	bne	L149
	add	w19, w19, 1
	cmp	w20, w19
	ble	L461
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d15, d0
	b	L138
L453:
LCFI69:
	adrp	x1, L.str.11@PAGE
	mov	x0, x24
	add	x1, x1, L.str.11@PAGEOFF;
	bl	_memcmp
	cbnz	w0, L187
	ldr	x2, [x29, 696]
	ldr	x24, [x29, 592]
	cmp	x26, x2
	beq	L194
	sub	x2, x2, x26
	mov	w1, 0
	mov	x0, x26
	bl	_memset
L194:
	ldr	x2, [x29, 720]
	cmp	x25, x2
	beq	L195
	sub	x2, x2, x25
	mov	w1, 0
	mov	x0, x25
	bl	_memset
L195:
	ldr	x2, [x29, 744]
	cmp	x28, x2
	beq	L196
	sub	x2, x2, x28
	mov	w1, 0
	mov	x0, x28
	bl	_memset
L196:
	cmp	w21, 0
	ble	L190
	cmp	w21, 1
	beq	L190
	fmov	d24, 1.0e+0
	sub	w3, w21, #2
	mov	x2, 0
	.p2align 5,,15
L197:
	mov	x1, x2
	add	x2, x2, 1
	mov	x0, x2
	.p2align 5,,15
L198:
	ldr	d28, [x22, x0, lsl 3]
	ldr	d27, [x22, x1, lsl 3]
	ldr	d29, [x23, x0, lsl 3]
	ldr	d31, [x23, x1, lsl 3]
	ldr	d30, [x20, x0, lsl 3]
	fsub	d28, d28, d27
	ldr	d27, [x20, x1, lsl 3]
	fsub	d29, d29, d31
	ldr	d26, [x24, x0, lsl 3]
	fmul	d31, d28, d28
	ldr	d22, [x24, x1, lsl 3]
	fsub	d30, d30, d27
	ldr	d23, [x26, x1, lsl 3]
	fmul	d21, d29, d29
	fmul	d27, d30, d30
	fadd	d31, d31, d21
	fadd	d31, d31, d27
	fadd	d31, d31, d8
	fsqrt	d31, d31
	fdiv	d31, d24, d31
	fmul	d27, d31, d31
	fmul	d31, d27, d31
	fmul	d27, d31, d26
	fmul	d31, d31, d22
	fmul	d22, d28, d27
	fmul	d26, d29, d27
	fmul	d28, d28, d31
	fmul	d27, d30, d27
	fmul	d29, d29, d31
	fmul	d30, d30, d31
	fadd	d31, d23, d22
	str	d31, [x26, x1, lsl 3]
	ldr	d31, [x25, x1, lsl 3]
	fadd	d31, d31, d26
	str	d31, [x25, x1, lsl 3]
	ldr	d31, [x28, x1, lsl 3]
	fadd	d31, d31, d27
	str	d31, [x28, x1, lsl 3]
	ldr	d31, [x26, x0, lsl 3]
	fsub	d31, d31, d28
	str	d31, [x26, x0, lsl 3]
	ldr	d31, [x25, x0, lsl 3]
	fsub	d31, d31, d29
	str	d31, [x25, x0, lsl 3]
	ldr	d31, [x28, x0, lsl 3]
	fsub	d31, d31, d30
	str	d31, [x28, x0, lsl 3]
	add	x0, x0, 1
	cmp	w21, w0
	bgt	L198
	cmp	x3, x1
	bne	L197
	b	L190
L452:
	ldr	w1, [x24]
	mov	w0, 30054
	movk	w0, 0x6c6c, lsl 16
	cmp	w1, w0
	bne	L187
	ldr	x10, [x29, 592]
	adrp	x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGE
	mov	w3, 0
	add	x0, x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGEOFF;
	mov	w2, 0
	str	d8, [x29, 400]
	add	x1, x29, 400
	stp	x22, x23, [x29, 408]
	stp	x20, x10, [x29, 424]
L435:
	stp	x26, x25, [x29, 440]
	str	x28, [x29, 456]
	str	w21, [x29, 464]
	bl	_GOMP_parallel
L190:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	mov	x1, 225833675390976
	sub	x0, x0, x19
	movi	d15, #0
	movk	x1, 0x41cd, lsl 48
	scvtf	d14, x0
	ldr	w0, [x29, 204]
	fmov	d12, x1
	fdiv	d14, d14, d12
	fadd	d14, d14, d15
	cmp	w0, 0
	ble	L207
	mov	w24, 0
	.p2align 5,,15
L241:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x4, [x29, 232]
	mov	w2, 0
	add	x1, x29, 400
	str	x0, [x29, 216]
	adrp	x0, _main._omp_fn.0@PAGE
	mov	w3, 0
	add	x0, x0, _main._omp_fn.0@PAGEOFF;
	str	d11, [x29, 400]
	stp	x22, x23, [x29, 408]
	stp	x20, x4, [x29, 424]
	ldr	x4, [x29, 224]
	stp	x26, x25, [x29, 456]
	str	x28, [x29, 472]
	str	x4, [x29, 440]
	ldr	x4, [x29, 240]
	str	w21, [x29, 504]
	str	x4, [x29, 448]
	add	x4, x29, 264
	str	x4, [x29, 480]
	add	x4, x29, 288
	str	x4, [x29, 488]
	add	x4, x29, 312
	str	x4, [x29, 496]
	bl	_GOMP_parallel
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	mov	x19, x0
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 208]
	ldp	x2, x0, [x29, 336]
	cmp	x0, 4
	beq	L462
	cmp	x0, 7
	beq	L463
	cmp	x0, 8
	beq	L464
	cmp	x0, 10
	bne	L465
	ldr	x0, [x2]
	mov	x1, 31091
	movk	x1, 0x2d6d, lsl 16
	movk	x1, 0x7461, lsl 32
	movk	x1, 0x6d6f, lsl 48
	cmp	x0, x1
	beq	L466
L210:
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	adrp	x1, L.str.14@PAGE
	add	x1, x1, L.str.14@PAGEOFF;
	str	x2, [sp]
	ldr	x0, [x0]
	bl	_fprintf
L240:
	mov	w0, 2
	bl	_exit
L183:
	movi	d13, #0
	add	x0, x29, 512
	fmov	d0, d8
	bl	__ZL12total_energyRK6Systemd
	ldr	x1, [x29, 192]
	mov	x0, 0
	ldp	x3, x2, [x29, 224]
	fmov	d10, d13
	fmov	d9, d13
	str	d0, [x29, 168]
	ldr	x4, [x29, 240]
	.p2align 5,,15
L184:
	ldr	d31, [x19, x0]
	ldr	d29, [x2, x0]
	ldr	d30, [x3, x0]
	ldr	d28, [x4, x0]
	add	x0, x0, 8
	fmul	d29, d31, d29
	fmul	d30, d31, d30
	fmul	d31, d31, d28
	fadd	d9, d9, d29
	fadd	d10, d10, d30
	fadd	d13, d13, d31
	cmp	x0, x1
	bne	L184
	b	L182
L203:
	cmp	x2, 11
	bne	L187
	adrp	x1, L.str.13@PAGE
	mov	x0, x24
	add	x1, x1, L.str.13@PAGEOFF;
	bl	_memcmp
	cbnz	w0, L187
	fmov	d0, d8
	add	x0, x29, 512
	bl	__ZL10forces_symR6Systemd7SymMode.constprop.1
	b	L190
	.p2align 2,,3
L462:
	ldr	w1, [x2]
	mov	w0, 30054
	movk	w0, 0x6c6c, lsl 16
	cmp	w1, w0
	bne	L210
	ldr	x10, [x29, 592]
	adrp	x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGE
	mov	w3, 0
	add	x0, x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGEOFF;
	mov	w2, 0
	str	d8, [x29, 400]
	add	x1, x29, 400
	stp	x22, x23, [x29, 408]
	stp	x20, x10, [x29, 424]
L437:
	stp	x26, x25, [x29, 440]
	str	x28, [x29, 456]
	str	w21, [x29, 464]
	bl	_GOMP_parallel
L213:
	ldr	x0, [x29, 216]
	add	w24, w24, 1
	sub	x19, x19, x0
	scvtf	d31, x19
	fdiv	d31, d31, d12
	fadd	d15, d31, d15
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 208]
	sub	x0, x0, x1
	scvtf	d31, x0
	fdiv	d31, d31, d12
	fadd	d14, d14, d31
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldp	x4, x2, [x29, 224]
	mov	x19, x0
	adrp	x0, _main._omp_fn.1@PAGE
	add	x1, x29, 400
	add	x0, x0, _main._omp_fn.1@PAGEOFF;
	mov	w3, 0
	str	d11, [x29, 400]
	stp	x25, x28, [x29, 440]
	stp	x2, x4, [x29, 408]
	mov	w2, 0
	ldr	x4, [x29, 240]
	str	w21, [x29, 480]
	stp	x4, x26, [x29, 424]
	add	x4, x29, 264
	str	x4, [x29, 456]
	add	x4, x29, 288
	str	x4, [x29, 464]
	add	x4, x29, 312
	str	x4, [x29, 472]
	bl	_GOMP_parallel
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	sub	x0, x0, x19
	scvtf	d31, x0
	ldr	w0, [x29, 204]
	fdiv	d31, d31, d12
	fadd	d15, d15, d31
	cmp	w24, w0
	bne	L241
L207:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 208]
	ldr	w0, [x29, 200]
	ldr	x24, [x29, 376]
	ldr	x19, [x29, 592]
	cbnz	w0, L467
	movi	d8, #0
	str	d8, [x29, 160]
	fmov	d11, d8
	fmov	d12, d8
	cbnz	x24, L246
L248:
	cmp	w21, 0
	ble	L298
L292:
	cmp	w21, 1
	beq	L299
	movi	d30, #0
	lsr	w1, w21, 1
	mov	x0, 0
	lsl	x1, x1, 4
	lsr	w2, w21, 1
	.p2align 5,,15
L253:
	ldr	q31, [x22, x0]
	ldr	q28, [x23, x0]
	ldr	q29, [x20, x0]
	add	x0, x0, 16
	fadd	v31.2d, v31.2d, v28.2d
	fadd	v31.2d, v31.2d, v29.2d
	fadd	d30, d30, d31
	dup	d29, v31.d[1]
	fadd	d30, d29, d30
	cmp	x0, x1
	bne	L253
	lsl	w0, w2, 1
	cmp	w0, w21
	beq	L247
L252:
	ldr	d31, [x22, w0, uxtw 3]
	ldr	d27, [x23, w0, uxtw 3]
	ldr	d29, [x20, w0, uxtw 3]
	fadd	d31, d31, d27
	fadd	d31, d31, d29
	fadd	d30, d30, d31
L247:
	ldr	x2, [x29, 176]
	mov	x1, 225833675390976
	fmov	d25, 1.0e+0
	movk	x1, 0x41cd, lsl 48
	scvtf	d26, w21
	str	d30, [sp, 72]
	ldr	x0, [x29, 208]
	fmov	d27, x1
	adrp	x1, L.str.18@PAGE
	ldr	w3, [x29, 204]
	add	x1, x1, L.str.18@PAGEOFF;
	str	w21, [sp, 16]
	sub	x0, x0, x2
	ldr	x2, [x29, 336]
	scvtf	d31, w3
	scvtf	d29, x0
	adrp	x0, L.str.17@PAGE
	add	x0, x0, L.str.17@PAGEOFF;
	str	w3, [sp, 24]
	stp	x1, x2, [sp]
	fadd	d31, d31, d25
	fdiv	d30, d29, d27
	ldr	w1, [x29, 188]
	str	w1, [sp, 32]
	fmul	d31, d31, d26
	fmul	d31, d31, d26
	stp	d30, d14, [sp, 40]
	stp	d15, d31, [sp, 56]
	bl	_printf
	ldr	w0, [x29, 200]
	cbz	w0, L254
	ldp	x2, x1, [x29, 160]
	adrp	x0, L.str.19@PAGE
	add	x0, x0, L.str.19@PAGEOFF;
	stp	d9, d10, [sp, 16]
	stp	d13, d8, [sp, 32]
	stp	x1, x2, [sp]
	stp	d11, d12, [sp, 48]
	bl	_printf
L254:
	adrp	x0, L.str.20@PAGE
	add	x0, x0, L.str.20@PAGEOFF;
	bl	_puts
	mov	w21, 0
L250:
	ldr	x0, [x29, 312]
	cbz	x0, L255
	ldr	x1, [x29, 328]
	sub	x1, x1, x0
	bl	__ZdlPvm
L255:
	ldr	x0, [x29, 288]
	cbz	x0, L256
	ldr	x1, [x29, 304]
	sub	x1, x1, x0
	bl	__ZdlPvm
L256:
	ldr	x0, [x29, 264]
	cbz	x0, L257
	ldr	x1, [x29, 280]
	sub	x1, x1, x0
	bl	__ZdlPvm
L257:
	cbz	x28, L258
	ldr	x1, [x29, 752]
	mov	x0, x28
	sub	x1, x1, x28
	bl	__ZdlPvm
L258:
	cbz	x25, L259
	ldr	x1, [x29, 728]
	mov	x0, x25
	sub	x1, x1, x25
	bl	__ZdlPvm
L259:
	cbz	x26, L260
	ldr	x1, [x29, 704]
	mov	x0, x26
	sub	x1, x1, x26
	bl	__ZdlPvm
L260:
	ldr	x0, [x29, 240]
	cbz	x0, L261
	ldr	x1, [x29, 680]
	sub	x1, x1, x0
	bl	__ZdlPvm
L261:
	ldr	x0, [x29, 224]
	cbz	x0, L262
	ldr	x1, [x29, 656]
	sub	x1, x1, x0
	bl	__ZdlPvm
L262:
	ldr	x0, [x29, 232]
	cbz	x0, L263
	ldr	x1, [x29, 632]
	sub	x1, x1, x0
	bl	__ZdlPvm
L263:
	cbz	x19, L264
	ldr	x1, [x29, 608]
	mov	x0, x19
	sub	x1, x1, x19
	bl	__ZdlPvm
L264:
	cbz	x20, L265
	ldr	x1, [x29, 584]
	mov	x0, x20
	sub	x1, x1, x20
	bl	__ZdlPvm
L265:
	cbz	x23, L266
	ldr	x1, [x29, 560]
	mov	x0, x23
	sub	x1, x1, x23
	bl	__ZdlPvm
L266:
	cbz	x22, L434
	ldr	x1, [x29, 536]
	mov	x0, x22
	sub	x1, x1, x22
	bl	__ZdlPvm
	ldp	d8, d9, [x29, 96]
LCFI70:
	ldp	d12, d13, [x29, 128]
LCFI71:
	b	L165
	.p2align 2,,3
L463:
LCFI72:
	ldr	w1, [x2]
	mov	w0, 31091
	movk	w0, 0x2d6d, lsl 16
	cmp	w1, w0
	bne	L210
	ldrh	w1, [x2, 4]
	mov	w0, 25971
	cmp	w1, w0
	bne	L210
	ldrb	w0, [x2, 6]
	cmp	w0, 113
	bne	L210
	ldr	x2, [x29, 696]
	ldr	x27, [x29, 592]
	cmp	x26, x2
	beq	L219
	sub	x2, x2, x26
	mov	w1, 0
	mov	x0, x26
	bl	_memset
L219:
	ldr	x2, [x29, 720]
	cmp	x25, x2
	beq	L220
	sub	x2, x2, x25
	mov	w1, 0
	mov	x0, x25
	bl	_memset
L220:
	ldr	x2, [x29, 744]
	cmp	x28, x2
	beq	L221
	sub	x2, x2, x28
	mov	w1, 0
	mov	x0, x28
	bl	_memset
L221:
	cmp	w21, 0
	ble	L213
	cmp	w21, 1
	beq	L213
	fmov	d24, 1.0e+0
	sub	w3, w21, #2
	mov	x2, 0
	.p2align 5,,15
L222:
	mov	x1, x2
	add	x2, x2, 1
	mov	x0, x2
	.p2align 5,,15
L223:
	ldr	d28, [x22, x0, lsl 3]
	ldr	d27, [x22, x1, lsl 3]
	ldr	d29, [x23, x0, lsl 3]
	ldr	d31, [x23, x1, lsl 3]
	ldr	d30, [x20, x0, lsl 3]
	fsub	d28, d28, d27
	ldr	d27, [x20, x1, lsl 3]
	fsub	d29, d29, d31
	ldr	d26, [x27, x0, lsl 3]
	fmul	d31, d28, d28
	ldr	d22, [x27, x1, lsl 3]
	fsub	d30, d30, d27
	ldr	d23, [x26, x1, lsl 3]
	fmul	d21, d29, d29
	fmul	d27, d30, d30
	fadd	d31, d31, d21
	fadd	d31, d31, d27
	fadd	d31, d31, d8
	fsqrt	d31, d31
	fdiv	d31, d24, d31
	fmul	d27, d31, d31
	fmul	d31, d27, d31
	fmul	d27, d31, d26
	fmul	d31, d31, d22
	fmul	d22, d28, d27
	fmul	d26, d29, d27
	fmul	d28, d28, d31
	fmul	d27, d30, d27
	fmul	d29, d29, d31
	fmul	d30, d30, d31
	fadd	d31, d23, d22
	str	d31, [x26, x1, lsl 3]
	ldr	d31, [x25, x1, lsl 3]
	fadd	d31, d31, d26
	str	d31, [x25, x1, lsl 3]
	ldr	d31, [x28, x1, lsl 3]
	fadd	d31, d31, d27
	str	d31, [x28, x1, lsl 3]
	ldr	d31, [x26, x0, lsl 3]
	fsub	d31, d31, d28
	str	d31, [x26, x0, lsl 3]
	ldr	d31, [x25, x0, lsl 3]
	fsub	d31, d31, d29
	str	d31, [x25, x0, lsl 3]
	ldr	d31, [x28, x0, lsl 3]
	fsub	d31, d31, d30
	str	d31, [x28, x0, lsl 3]
	add	x0, x0, 1
	cmp	w21, w0
	bgt	L223
	cmp	x1, x3
	bne	L222
	b	L213
L465:
	cmp	x0, 11
	bne	L210
	ldr	x0, [x2]
	mov	x1, 31091
	movk	x1, 0x2d6d, lsl 16
	movk	x1, 0x7270, lsl 32
	movk	x1, 0x7669, lsl 48
	cmp	x0, x1
	bne	L210
	ldrh	w1, [x2, 8]
	mov	w0, 29793
	cmp	w1, w0
	bne	L210
	ldrb	w0, [x2, 10]
	cmp	w0, 101
	bne	L210
	fmov	d0, d8
	add	x0, x29, 512
	bl	__ZL10forces_symR6Systemd7SymMode.constprop.1
	b	L213
	.p2align 2,,3
L464:
	ldr	x0, [x2]
	mov	x1, 31091
	movk	x1, 0x2d6d, lsl 16
	movk	x1, 0x6172, lsl 32
	movk	x1, 0x6563, lsl 48
	cmp	x0, x1
	bne	L210
	ldr	x2, [x29, 696]
	ldr	x27, [x29, 592]
	cmp	x26, x2
	beq	L228
	sub	x2, x2, x26
	mov	w1, 0
	mov	x0, x26
	bl	_memset
L228:
	ldr	x2, [x29, 720]
	cmp	x25, x2
	beq	L229
	sub	x2, x2, x25
	mov	w1, 0
	mov	x0, x25
	bl	_memset
L229:
	ldr	x2, [x29, 744]
	cmp	x28, x2
	beq	L230
	sub	x2, x2, x28
	mov	w1, 0
	mov	x0, x28
	bl	_memset
L230:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGE
	mov	w3, 0
	str	d8, [x29, 400]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGEOFF;
L438:
	mov	w2, 0
	add	x1, x29, 400
	stp	x22, x23, [x29, 408]
	stp	x20, x27, [x29, 424]
	b	L437
L434:
	ldp	d8, d9, [x29, 96]
LCFI73:
	ldp	d12, d13, [x29, 128]
LCFI74:
	b	L165
L466:
LCFI75:
	ldrh	w1, [x2, 8]
	mov	w0, 25449
	cmp	w1, w0
	bne	L210
	ldr	x2, [x29, 696]
	ldr	x27, [x29, 592]
	cmp	x26, x2
	beq	L235
	sub	x2, x2, x26
	mov	w1, 0
	mov	x0, x26
	bl	_memset
L235:
	ldr	x2, [x29, 720]
	cmp	x25, x2
	beq	L236
	sub	x2, x2, x25
	mov	w1, 0
	mov	x0, x25
	bl	_memset
L236:
	ldr	x2, [x29, 744]
	cmp	x28, x2
	beq	L237
	sub	x2, x2, x28
	mov	w1, 0
	mov	x0, x28
	bl	_memset
L237:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGE
	mov	w3, 0
	str	d8, [x29, 400]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGEOFF;
	b	L438
L467:
	fmov	d0, d8
	add	x0, x29, 512
	bl	__ZL12total_energyRK6Systemd
	str	d0, [x29, 160]
	cmp	w21, 0
	ble	L243
	movi	d12, #0
	ldr	x1, [x29, 192]
	mov	x0, 0
	ldp	x3, x2, [x29, 224]
	fmov	d11, d12
	fmov	d8, d12
	ldr	x4, [x29, 240]
	.p2align 5,,15
L244:
	ldr	d31, [x19, x0]
	ldr	d29, [x2, x0]
	ldr	d30, [x3, x0]
	ldr	d27, [x4, x0]
	add	x0, x0, 8
	fmul	d29, d31, d29
	fmul	d30, d31, d30
	fmul	d31, d31, d27
	fadd	d8, d8, d29
	fadd	d11, d11, d30
	fadd	d12, d12, d31
	cmp	x1, x0
	bne	L244
	cbz	x24, L292
L246:
	adrp	x1, L.str.15@PAGE
	ldr	x0, [x29, 368]
	add	x1, x1, L.str.15@PAGEOFF;
	bl	_fopen
	str	x0, [x29, 216]
	cbz	x0, L468
	ldr	x3, [x29, 216]
	mov	x2, 1
	mov	x1, 4
	add	x0, x29, 260
	str	w21, [x29, 260]
	bl	_fwrite
	add	x0, x29, 520
	add	x27, x29, 400
	add	x24, x29, 472
	str	x0, [x29, 400]
	add	x0, x29, 544
	str	x0, [x29, 408]
	add	x0, x29, 568
	str	x0, [x29, 416]
	add	x0, x29, 616
	str	x0, [x29, 424]
	add	x0, x29, 640
	str	x0, [x29, 432]
	add	x0, x29, 664
	str	x0, [x29, 440]
	add	x0, x29, 688
	str	x0, [x29, 448]
	add	x0, x29, 712
	str	x0, [x29, 456]
	add	x0, x29, 736
	str	x0, [x29, 464]
	.p2align 5,,15
L251:
	ldr	x0, [x27]
	mov	x1, 8
	ldr	x3, [x29, 216]
	ldr	x2, [x29, 248]
	ldr	x0, [x0]
	bl	_fwrite
	add	x27, x27, 8
	cmp	x27, x24
	bne	L251
	ldr	x0, [x29, 216]
	bl	_fclose
LEHE6:
	b	L248
L454:
	ldr	x1, [x24]
	mov	x0, 31091
	movk	x0, 0x2d6d, lsl 16
	movk	x0, 0x6172, lsl 32
	movk	x0, 0x6563, lsl 48
	cmp	x1, x0
	bne	L187
	ldr	x2, [x29, 696]
	ldr	x24, [x29, 592]
	cmp	x26, x2
	beq	L200
	sub	x2, x2, x26
	mov	w1, 0
	mov	x0, x26
	bl	_memset
L200:
	ldr	x2, [x29, 720]
	cmp	x25, x2
	beq	L201
	sub	x2, x2, x25
	mov	w1, 0
	mov	x0, x25
	bl	_memset
L201:
	ldr	x2, [x29, 744]
	cmp	x28, x2
	beq	L202
	sub	x2, x2, x28
	mov	w1, 0
	mov	x0, x28
	bl	_memset
L202:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGE
	mov	w3, 0
	str	d8, [x29, 400]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGEOFF;
L436:
	mov	w2, 0
	add	x1, x29, 400
	stp	x22, x23, [x29, 408]
	stp	x20, x24, [x29, 424]
	b	L435
L458:
LCFI76:
	cmp	x2, 8
	bne	L130
	ldr	x0, [x29, 512]
	mov	x2, 11565
	movk	x2, 0x656b, lsl 16
	movk	x2, 0x6e72, lsl 32
	movk	x2, 0x6c65, lsl 48
	ldr	x1, [x0]
	cmp	x1, x2
	beq	L469
	mov	x2, 11565
	movk	x2, 0x6e65, lsl 16
	movk	x2, 0x7265, lsl 32
	movk	x2, 0x7967, lsl 48
	cmp	x1, x2
	bne	L130
	cmp	x0, x25
	beq	L300
	mov	w1, 1
	str	w1, [x29, 208]
	b	L289
L469:
	add	w19, w19, 1
	cmp	w20, w19
	ble	L470
	add	x28, x22, x28
	ldr	x23, [x28, 8]
	add	x28, x29, 336
	mov	x0, x23
	bl	_strlen
	ldr	x2, [x29, 344]
	mov	x3, x23
	mov	x4, x0
	mov	x1, 0
	mov	x0, x28
	add	x23, x29, 368
LEHB7:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE7:
	b	L138
L455:
LCFI77:
	ldr	x2, [x29, 696]
	ldr	x24, [x29, 592]
	cmp	x26, x2
	beq	L204
	sub	x2, x2, x26
	mov	w1, 0
	mov	x0, x26
	bl	_memset
L204:
	ldr	x2, [x29, 720]
	cmp	x25, x2
	beq	L205
	sub	x2, x2, x25
	mov	w1, 0
	mov	x0, x25
	bl	_memset
L205:
	ldr	x2, [x29, 744]
	cmp	x28, x2
	beq	L206
	sub	x2, x2, x28
	mov	w1, 0
	mov	x0, x28
	bl	_memset
L206:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGE
	mov	w3, 0
	str	d8, [x29, 400]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGEOFF;
	b	L436
L178:
	ldr	w0, [x29, 208]
	and	w1, w0, 1
	str	w1, [x29, 200]
	cbz	w0, L181
	movi	d13, #0
	fmov	d0, d8
	add	x0, x29, 512
	bl	__ZL12total_energyRK6Systemd
	str	d0, [x29, 168]
	fmov	d10, d13
	fmov	d9, d13
	b	L182
L468:
	ldr	x2, [x29, 368]
	adrp	x1, L.str.16@PAGE
	add	x1, x1, L.str.16@PAGEOFF;
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	str	x2, [sp]
	ldr	x0, [x0]
LEHB8:
	bl	_fprintf
LEHE8:
	mov	w21, 1
	b	L250
L299:
	movi	d30, #0
	mov	w0, 0
	b	L252
L298:
	movi	d30, #0
	b	L247
L293:
LCFI78:
	adrp	x0, lC3@PAGE
	mov	w21, 1024
	stp	d8, d9, [x29, 96]
LCFI79:
	stp	d12, d13, [x29, 128]
LCFI80:
	ldr	d11, [x0, #lC3@PAGEOFF]
	mov	x0, 10394
	movk	x0, 0x135, lsl 16
	str	x0, [x29, 216]
	adrp	x0, lC2@PAGE
	ldr	d15, [x0, #lC2@PAGEOFF]
	mov	w0, 100
	stp	w0, wzr, [x29, 204]
	b	L125
L243:
	movi	d8, #0
	fmov	d11, d8
	fmov	d12, d8
	cbnz	x24, L246
	fmov	d30, d8
	b	L247
L300:
LCFI81:
	mov	w0, 1
	str	w0, [x29, 208]
	b	L166
L470:
	add	x28, x29, 336
	add	x23, x29, 368
LEHB9:
	bl	__ZZ4mainENKUlvE_clEv.part.0
L459:
	add	x28, x29, 336
	add	x23, x29, 368
	bl	__ZZ4mainENKUlvE_clEv.part.0
L441:
	mov	x0, x25
	b	L128
L447:
	add	x28, x29, 336
	add	x23, x29, 368
	bl	__ZZ4mainENKUlvE_clEv.part.0
L457:
	add	x28, x29, 336
	add	x23, x29, 368
	bl	__ZZ4mainENKUlvE_clEv.part.0
L448:
	add	x28, x29, 336
	add	x23, x29, 368
	bl	__ZZ4mainENKUlvE_clEv.part.0
L461:
	add	x28, x29, 336
	add	x23, x29, 368
	bl	__ZZ4mainENKUlvE_clEv.part.0
L456:
	add	x28, x29, 336
	add	x23, x29, 368
	bl	__ZZ4mainENKUlvE_clEv.part.0
L460:
	add	x28, x29, 336
	add	x23, x29, 368
	bl	__ZZ4mainENKUlvE_clEv.part.0
LEHE9:
L306:
LCFI82:
	ldr	x1, [x29, 312]
	mov	x19, x0
	cbz	x1, L274
	ldr	x2, [x29, 328]
	mov	x0, x1
	sub	x1, x2, x1
	bl	__ZdlPvm
L274:
	ldr	x0, [x29, 288]
	cbz	x0, L276
	ldr	x1, [x29, 304]
	sub	x1, x1, x0
	bl	__ZdlPvm
L276:
	ldr	x0, [x29, 264]
	cbz	x0, L278
	ldr	x1, [x29, 280]
	sub	x1, x1, x0
	bl	__ZdlPvm
L278:
	ldr	x0, [x29, 736]
	cbz	x0, L279
	ldr	x1, [x29, 752]
	sub	x1, x1, x0
	bl	__ZdlPvm
L279:
	ldr	x0, [x29, 712]
	cbz	x0, L280
	ldr	x1, [x29, 728]
	sub	x1, x1, x0
	bl	__ZdlPvm
L280:
	ldr	x0, [x29, 688]
	cbz	x0, L281
	ldr	x1, [x29, 704]
	sub	x1, x1, x0
	bl	__ZdlPvm
L281:
	ldr	x0, [x29, 664]
	cbz	x0, L282
	ldr	x1, [x29, 680]
	sub	x1, x1, x0
	bl	__ZdlPvm
L282:
	ldr	x0, [x29, 640]
	cbz	x0, L283
	ldr	x1, [x29, 656]
	sub	x1, x1, x0
	bl	__ZdlPvm
L283:
	ldr	x0, [x29, 616]
	cbz	x0, L284
	ldr	x1, [x29, 632]
	sub	x1, x1, x0
	bl	__ZdlPvm
L284:
	ldr	x0, [x29, 592]
	cbz	x0, L285
	ldr	x1, [x29, 608]
	sub	x1, x1, x0
	bl	__ZdlPvm
L285:
	ldr	x0, [x29, 568]
	cbz	x0, L286
	ldr	x1, [x29, 584]
	sub	x1, x1, x0
	bl	__ZdlPvm
L286:
	ldr	x0, [x29, 544]
	cbz	x0, L287
	ldr	x1, [x29, 560]
	sub	x1, x1, x0
	bl	__ZdlPvm
L287:
	ldr	x0, [x29, 520]
	cbz	x0, L288
	ldr	x1, [x29, 536]
	sub	x1, x1, x0
	bl	__ZdlPvm
L288:
	add	x28, x29, 336
	add	x23, x29, 368
L271:
	mov	x0, x23
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x28
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x19
LEHB10:
	bl	__Unwind_Resume
LEHE10:
L302:
LCFI83:
	add	x28, x29, 336
	mov	x19, x0
	stp	d8, d9, [x29, 96]
LCFI84:
	add	x23, x29, 368
	stp	d12, d13, [x29, 128]
LCFI85:
	b	L271
L305:
	mov	x19, x0
	b	L274
L304:
	mov	x19, x0
	b	L276
L449:
	adrp	x0, L.str.1@PAGE
	add	x0, x0, L.str.1@PAGEOFF;
LEHB11:
	bl	__ZSt20__throw_length_errorPKc
LEHE11:
L303:
	mov	x19, x0
	b	L278
L439:
LCFI86:
	adrp	x0, L.str.4@PAGE
	add	x0, x0, L.str.4@PAGEOFF;
LEHB12:
	bl	__ZSt19__throw_logic_errorPKc
LEHE12:
L301:
	mov	x19, x0
	add	x0, x29, 512
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	stp	d8, d9, [x29, 96]
LCFI87:
	stp	d12, d13, [x29, 128]
LCFI88:
	b	L271
LFE2722:
	.section __TEXT,__gcc_except_tab
	.p2align	2
GCC_except_table0:
LLSDA2722:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 LLSDACSE2722-LLSDACSB2722
LLSDACSB2722:
	.uleb128 LEHB0-LFB2722
	.uleb128 LEHE0-LEHB0
	.uleb128 L301-LFB2722
	.uleb128 0
	.uleb128 LEHB1-LFB2722
	.uleb128 LEHE1-LEHB1
	.uleb128 L302-LFB2722
	.uleb128 0
	.uleb128 LEHB2-LFB2722
	.uleb128 LEHE2-LEHB2
	.uleb128 L301-LFB2722
	.uleb128 0
	.uleb128 LEHB3-LFB2722
	.uleb128 LEHE3-LEHB3
	.uleb128 L303-LFB2722
	.uleb128 0
	.uleb128 LEHB4-LFB2722
	.uleb128 LEHE4-LEHB4
	.uleb128 L304-LFB2722
	.uleb128 0
	.uleb128 LEHB5-LFB2722
	.uleb128 LEHE5-LEHB5
	.uleb128 L305-LFB2722
	.uleb128 0
	.uleb128 LEHB6-LFB2722
	.uleb128 LEHE6-LEHB6
	.uleb128 L306-LFB2722
	.uleb128 0
	.uleb128 LEHB7-LFB2722
	.uleb128 LEHE7-LEHB7
	.uleb128 L301-LFB2722
	.uleb128 0
	.uleb128 LEHB8-LFB2722
	.uleb128 LEHE8-LEHB8
	.uleb128 L306-LFB2722
	.uleb128 0
	.uleb128 LEHB9-LFB2722
	.uleb128 LEHE9-LEHB9
	.uleb128 L301-LFB2722
	.uleb128 0
	.uleb128 LEHB10-LFB2722
	.uleb128 LEHE10-LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 LEHB11-LFB2722
	.uleb128 LEHE11-LEHB11
	.uleb128 L303-LFB2722
	.uleb128 0
	.uleb128 LEHB12-LFB2722
	.uleb128 LEHE12-LEHB12
	.uleb128 L302-LFB2722
	.uleb128 0
LLSDACSE2722:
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
	.quad	LFB3539-.
	.set L$set$2,LFE3539-LFB3539
	.quad L$set$2
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$3,LCFI0-LFB3539
	.long L$set$3
	.byte	0xe
	.uleb128 0x30
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x4
	.set L$set$4,LCFI1-LCFI0
	.long L$set$4
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$5,LCFI2-LCFI1
	.long L$set$5
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x4
	.set L$set$6,LCFI3-LCFI2
	.long L$set$6
	.byte	0x95
	.uleb128 0x2
	.byte	0x4
	.set L$set$7,LCFI4-LCFI3
	.long L$set$7
	.byte	0xde
	.byte	0xdd
	.byte	0xd5
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.align	3
LEFDE1:
LSFDE3:
	.set L$set$8,LEFDE3-LASFDE3
	.long L$set$8
LASFDE3:
	.long	LASFDE3-EH_frame1
	.quad	LFB3538-.
	.set L$set$9,LFE3538-LFB3538
	.quad L$set$9
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$10,LCFI5-LFB3538
	.long L$set$10
	.byte	0xe
	.uleb128 0x30
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x4
	.set L$set$11,LCFI6-LCFI5
	.long L$set$11
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$12,LCFI7-LCFI6
	.long L$set$12
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x4
	.set L$set$13,LCFI8-LCFI7
	.long L$set$13
	.byte	0x95
	.uleb128 0x2
	.byte	0x4
	.set L$set$14,LCFI9-LCFI8
	.long L$set$14
	.byte	0xde
	.byte	0xdd
	.byte	0xd5
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.align	3
LEFDE3:
LSFDE5:
	.set L$set$15,LEFDE5-LASFDE5
	.long L$set$15
LASFDE5:
	.long	LASFDE5-EH_frame1
	.quad	LFB3540-.
	.set L$set$16,LFE3540-LFB3540
	.quad L$set$16
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$17,LCFI10-LFB3540
	.long L$set$17
	.byte	0xe
	.uleb128 0x60
	.byte	0x9d
	.uleb128 0xc
	.byte	0x9e
	.uleb128 0xb
	.byte	0x4
	.set L$set$18,LCFI11-LCFI10
	.long L$set$18
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$19,LCFI12-LCFI11
	.long L$set$19
	.byte	0x93
	.uleb128 0xa
	.byte	0x94
	.uleb128 0x9
	.byte	0x4
	.set L$set$20,LCFI13-LCFI12
	.long L$set$20
	.byte	0x95
	.uleb128 0x8
	.byte	0x4
	.set L$set$21,LCFI14-LCFI13
	.long L$set$21
	.byte	0xa
	.byte	0xde
	.byte	0xdd
	.byte	0xd5
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$22,LCFI15-LCFI14
	.long L$set$22
	.byte	0xb
	.align	3
LEFDE5:
LSFDE7:
	.set L$set$23,LEFDE7-LASFDE7
	.long L$set$23
LASFDE7:
	.long	LASFDE7-EH_frame1
	.quad	LFB2718-.
	.set L$set$24,LFE2718-LFB2718
	.quad L$set$24
	.uleb128 0x8
	.quad	0
	.align	3
LEFDE7:
LSFDE9:
	.set L$set$25,LEFDE9-LASFDE9
	.long L$set$25
LASFDE9:
	.long	LASFDE9-EH_frame1
	.quad	LFB3541-.
	.set L$set$26,LFE3541-LFB3541
	.quad L$set$26
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$27,LCFI16-LFB3541
	.long L$set$27
	.byte	0xe
	.uleb128 0x60
	.byte	0x9d
	.uleb128 0xc
	.byte	0x9e
	.uleb128 0xb
	.byte	0x4
	.set L$set$28,LCFI17-LCFI16
	.long L$set$28
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$29,LCFI18-LCFI17
	.long L$set$29
	.byte	0x93
	.uleb128 0xa
	.byte	0x94
	.uleb128 0x9
	.byte	0x4
	.set L$set$30,LCFI19-LCFI18
	.long L$set$30
	.byte	0x9b
	.uleb128 0x2
	.byte	0x4
	.set L$set$31,LCFI20-LCFI19
	.long L$set$31
	.byte	0x96
	.uleb128 0x7
	.byte	0x95
	.uleb128 0x8
	.byte	0x4
	.set L$set$32,LCFI21-LCFI20
	.long L$set$32
	.byte	0x98
	.uleb128 0x5
	.byte	0x97
	.uleb128 0x6
	.byte	0x4
	.set L$set$33,LCFI22-LCFI21
	.long L$set$33
	.byte	0x9a
	.uleb128 0x3
	.byte	0x99
	.uleb128 0x4
	.byte	0x4
	.set L$set$34,LCFI23-LCFI22
	.long L$set$34
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x1
	.byte	0x4
	.set L$set$35,LCFI24-LCFI23
	.long L$set$35
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$36,LCFI25-LCFI24
	.long L$set$36
	.byte	0xd6
	.byte	0xd5
	.byte	0x4
	.set L$set$37,LCFI26-LCFI25
	.long L$set$37
	.byte	0xd8
	.byte	0xd7
	.byte	0x4
	.set L$set$38,LCFI27-LCFI26
	.long L$set$38
	.byte	0xda
	.byte	0xd9
	.byte	0x4
	.set L$set$39,LCFI28-LCFI27
	.long L$set$39
	.byte	0xde
	.byte	0xdd
	.byte	0xdb
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.align	3
LEFDE9:
LSFDE11:
	.set L$set$40,LEFDE11-LASFDE11
	.long L$set$40
LASFDE11:
	.long	LASFDE11-EH_frame1
	.quad	LFB3542-.
	.set L$set$41,LFE3542-LFB3542
	.quad L$set$41
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$42,LCFI29-LFB3542
	.long L$set$42
	.byte	0xe
	.uleb128 0x30
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x4
	.set L$set$43,LCFI30-LCFI29
	.long L$set$43
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$44,LCFI31-LCFI30
	.long L$set$44
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x4
	.set L$set$45,LCFI32-LCFI31
	.long L$set$45
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x1
	.byte	0x4
	.set L$set$46,LCFI33-LCFI32
	.long L$set$46
	.byte	0x95
	.uleb128 0x2
	.byte	0x4
	.set L$set$47,LCFI34-LCFI33
	.long L$set$47
	.byte	0x6
	.uleb128 0x4f
	.byte	0x4
	.set L$set$48,LCFI35-LCFI34
	.long L$set$48
	.byte	0xd5
	.byte	0x4
	.set L$set$49,LCFI36-LCFI35
	.long L$set$49
	.byte	0xde
	.byte	0xdd
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$50,LCFI37-LCFI36
	.long L$set$50
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x30
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x95
	.uleb128 0x2
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x1
	.align	3
LEFDE11:
LSFDE13:
	.set L$set$51,LEFDE13-LASFDE13
	.long L$set$51
LASFDE13:
	.long	LASFDE13-EH_frame1
	.quad	LFB3543-.
	.set L$set$52,LFE3543-LFB3543
	.quad L$set$52
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$53,LCFI38-LFB3543
	.long L$set$53
	.byte	0xe
	.uleb128 0x50
	.byte	0x9d
	.uleb128 0xa
	.byte	0x9e
	.uleb128 0x9
	.byte	0x4
	.set L$set$54,LCFI39-LCFI38
	.long L$set$54
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$55,LCFI40-LCFI39
	.long L$set$55
	.byte	0x93
	.uleb128 0x8
	.byte	0x94
	.uleb128 0x7
	.byte	0x95
	.uleb128 0x6
	.byte	0x96
	.uleb128 0x5
	.byte	0x97
	.uleb128 0x4
	.byte	0x98
	.uleb128 0x3
	.byte	0x99
	.uleb128 0x2
	.byte	0x9a
	.uleb128 0x1
	.byte	0x4
	.set L$set$56,LCFI41-LCFI40
	.long L$set$56
	.byte	0xa
	.byte	0xde
	.byte	0xdd
	.byte	0xd9
	.byte	0xda
	.byte	0xd7
	.byte	0xd8
	.byte	0xd5
	.byte	0xd6
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$57,LCFI42-LCFI41
	.long L$set$57
	.byte	0xb
	.align	3
LEFDE13:
LSFDE15:
	.set L$set$58,LEFDE15-LASFDE15
	.long L$set$58
LASFDE15:
	.long	LASFDE15-EH_frame1
	.quad	LFB3544-.
	.set L$set$59,LFE3544-LFB3544
	.quad L$set$59
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$60,LCFI43-LFB3544
	.long L$set$60
	.byte	0xe
	.uleb128 0x10
	.byte	0x9d
	.uleb128 0x2
	.byte	0x9e
	.uleb128 0x1
	.byte	0x4
	.set L$set$61,LCFI44-LCFI43
	.long L$set$61
	.byte	0xd
	.uleb128 0x1d
	.align	3
LEFDE15:
LSFDE17:
	.set L$set$62,LEFDE17-LASFDE17
	.long L$set$62
LASFDE17:
	.long	LASFDE17-EH_frame1
	.quad	LFB3549-.
	.set L$set$63,LFE3549-LFB3549
	.quad L$set$63
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$64,LCFI45-LFB3549
	.long L$set$64
	.byte	0xe
	.uleb128 0x30
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x4
	.set L$set$65,LCFI46-LCFI45
	.long L$set$65
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$66,LCFI47-LCFI46
	.long L$set$66
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x4
	.set L$set$67,LCFI48-LCFI47
	.long L$set$67
	.byte	0xa
	.byte	0xde
	.byte	0xdd
	.byte	0xd3
	.byte	0xd4
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$68,LCFI49-LCFI48
	.long L$set$68
	.byte	0xb
	.align	3
LEFDE17:
LSFDE19:
	.set L$set$69,LEFDE19-LASFDE19
	.long L$set$69
LASFDE19:
	.long	LASFDE19-EH_frame1
	.quad	LFB3551-.
	.set L$set$70,LFE3551-LFB3551
	.quad L$set$70
	.uleb128 0x8
	.quad	0
	.byte	0x4
	.set L$set$71,LCFI50-LFB3551
	.long L$set$71
	.byte	0xe
	.uleb128 0xe0
	.byte	0x9d
	.uleb128 0x1c
	.byte	0x9e
	.uleb128 0x1b
	.byte	0x4
	.set L$set$72,LCFI51-LCFI50
	.long L$set$72
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$73,LCFI52-LCFI51
	.long L$set$73
	.byte	0x93
	.uleb128 0x1a
	.byte	0x94
	.uleb128 0x19
	.byte	0x4
	.set L$set$74,LCFI53-LCFI52
	.long L$set$74
	.byte	0x95
	.uleb128 0x18
	.byte	0x96
	.uleb128 0x17
	.byte	0x97
	.uleb128 0x16
	.byte	0x98
	.uleb128 0x15
	.byte	0x99
	.uleb128 0x14
	.byte	0x9a
	.uleb128 0x13
	.byte	0x9b
	.uleb128 0x12
	.byte	0x9c
	.uleb128 0x11
	.byte	0x4
	.set L$set$75,LCFI54-LCFI53
	.long L$set$75
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x10
	.byte	0x4
	.set L$set$76,LCFI55-LCFI54
	.long L$set$76
	.byte	0xa
	.byte	0xde
	.byte	0xdd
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
	.byte	0x6
	.uleb128 0x4f
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$77,LCFI56-LCFI55
	.long L$set$77
	.byte	0xb
	.align	3
LEFDE19:
LSFDE21:
	.set L$set$78,LEFDE21-LASFDE21
	.long L$set$78
LASFDE21:
	.long	LASFDE21-EH_frame1
	.quad	LFB2722-.
	.set L$set$79,LFE2722-LFB2722
	.quad L$set$79
	.uleb128 0x8
	.quad	LLSDA2722-.
	.byte	0x4
	.set L$set$80,LCFI57-LFB2722
	.long L$set$80
	.byte	0xe
	.uleb128 0x350
	.byte	0x4
	.set L$set$81,LCFI58-LCFI57
	.long L$set$81
	.byte	0x9d
	.uleb128 0x60
	.byte	0x9e
	.uleb128 0x5f
	.byte	0x4
	.set L$set$82,LCFI59-LCFI58
	.long L$set$82
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x300
	.byte	0x4
	.set L$set$83,LCFI60-LCFI59
	.long L$set$83
	.byte	0x93
	.uleb128 0x5e
	.byte	0x94
	.uleb128 0x5d
	.byte	0x4
	.set L$set$84,LCFI61-LCFI60
	.long L$set$84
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
	.uleb128 0x4a
	.uleb128 0x52
	.byte	0x5
	.uleb128 0x4b
	.uleb128 0x51
	.byte	0x5
	.uleb128 0x4e
	.uleb128 0x4e
	.byte	0x5
	.uleb128 0x4f
	.uleb128 0x4d
	.byte	0x4
	.set L$set$85,LCFI62-LCFI61
	.long L$set$85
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
	.uleb128 0x4e
	.byte	0x6
	.uleb128 0x4f
	.byte	0x6
	.uleb128 0x4a
	.byte	0x6
	.uleb128 0x4b
	.byte	0xc
	.uleb128 0x1f
	.uleb128 0
	.byte	0x4
	.set L$set$86,LCFI63-LCFI62
	.long L$set$86
	.byte	0xb
	.byte	0x4
	.set L$set$87,LCFI64-LCFI63
	.long L$set$87
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x4
	.set L$set$88,LCFI65-LCFI64
	.long L$set$88
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$89,LCFI66-LCFI65
	.long L$set$89
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x4
	.set L$set$90,LCFI67-LCFI66
	.long L$set$90
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x4
	.set L$set$91,LCFI68-LCFI67
	.long L$set$91
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x4
	.set L$set$92,LCFI69-LCFI68
	.long L$set$92
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x4
	.set L$set$93,LCFI70-LCFI69
	.long L$set$93
	.byte	0xa
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x48
	.byte	0x4
	.set L$set$94,LCFI71-LCFI70
	.long L$set$94
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4c
	.byte	0x4
	.set L$set$95,LCFI72-LCFI71
	.long L$set$95
	.byte	0xb
	.byte	0x4
	.set L$set$96,LCFI73-LCFI72
	.long L$set$96
	.byte	0xa
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x48
	.byte	0x4
	.set L$set$97,LCFI74-LCFI73
	.long L$set$97
	.byte	0x6
	.uleb128 0x4d
	.byte	0x6
	.uleb128 0x4c
	.byte	0x4
	.set L$set$98,LCFI75-LCFI74
	.long L$set$98
	.byte	0xb
	.byte	0x4
	.set L$set$99,LCFI76-LCFI75
	.long L$set$99
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x4
	.set L$set$100,LCFI77-LCFI76
	.long L$set$100
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x4
	.set L$set$101,LCFI78-LCFI77
	.long L$set$101
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x4
	.set L$set$102,LCFI79-LCFI78
	.long L$set$102
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x4
	.set L$set$103,LCFI80-LCFI79
	.long L$set$103
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$104,LCFI81-LCFI80
	.long L$set$104
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x4
	.set L$set$105,LCFI82-LCFI81
	.long L$set$105
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x4
	.set L$set$106,LCFI83-LCFI82
	.long L$set$106
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x4
	.set L$set$107,LCFI84-LCFI83
	.long L$set$107
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x4
	.set L$set$108,LCFI85-LCFI84
	.long L$set$108
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.byte	0x4
	.set L$set$109,LCFI86-LCFI85
	.long L$set$109
	.byte	0x6
	.uleb128 0x48
	.byte	0x6
	.uleb128 0x49
	.byte	0x6
	.uleb128 0x4c
	.byte	0x6
	.uleb128 0x4d
	.byte	0x4
	.set L$set$110,LCFI87-LCFI86
	.long L$set$110
	.byte	0x5
	.uleb128 0x49
	.uleb128 0x53
	.byte	0x5
	.uleb128 0x48
	.uleb128 0x54
	.byte	0x4
	.set L$set$111,LCFI88-LCFI87
	.long L$set$111
	.byte	0x5
	.uleb128 0x4d
	.uleb128 0x4f
	.byte	0x5
	.uleb128 0x4c
	.uleb128 0x50
	.align	3
LEFDE21:
	.ident	"GCC: (Homebrew GCC 16.1.0) 16.1.0"
	.subsections_via_symbols
