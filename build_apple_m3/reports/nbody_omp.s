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
	stp	x29, x30, [sp, -48]!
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
	ldr	x8, [x21, 56]
	sxtw	x1, w1
	ldp	x10, x9, [x21, 40]
	cmp	w19, 0
	ble	L20
	fmov	d30, 1.0e+0
	sbfiz	x5, x19, 3, 32
	ldp	x3, x4, [x21, 8]
	ldp	x2, x6, [x21, 24]
	ldr	d31, [x21]
	.p2align 5,,15
L22:
	movi	d26, #0
	mov	x0, 0
	ldr	d29, [x3, x1, lsl 3]
	ldr	d28, [x4, x1, lsl 3]
	fmov	d25, d26
	fmov	d24, d26
	ldr	d27, [x2, x1, lsl 3]
	.p2align 5,,15
L21:
	ldr	d23, [x3, x0]
	ldr	d22, [x4, x0]
	ldr	d21, [x2, x0]
	fsub	d23, d23, d29
	ldr	d19, [x6, x0]
	add	x0, x0, 8
	fsub	d22, d22, d28
	fsub	d21, d21, d27
	fmul	d1, d23, d23
	fmul	d0, d22, d22
	fmul	d20, d21, d21
	fadd	d0, d1, d0
	fadd	d20, d0, d20
	fadd	d20, d20, d31
	fsqrt	d20, d20
	fdiv	d20, d30, d20
	fmul	d19, d20, d19
	fmul	d19, d19, d20
	fmul	d19, d19, d20
	fmul	d23, d23, d19
	fmul	d22, d22, d19
	fmul	d19, d21, d19
	fadd	d24, d24, d23
	fadd	d25, d25, d22
	fadd	d26, d26, d19
	cmp	x5, x0
	bne	L21
	str	d24, [x10, x1, lsl 3]
	str	d25, [x9, x1, lsl 3]
	str	d26, [x8, x1, lsl 3]
	add	x1, x1, 1
	cmp	w7, w1
	bgt	L22
L16:
	ldr	x21, [sp, 32]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI14:
	ret
L28:
LCFI15:
	str	xzr, [x10, x0, lsl 3]
	str	xzr, [x9, x0, lsl 3]
	str	xzr, [x8, x0, lsl 3]
	cmp	w7, w1
	ble	L16
L20:
	str	xzr, [x10, x1, lsl 3]
	add	x0, x1, 1
	str	xzr, [x9, x1, lsl 3]
	str	xzr, [x8, x1, lsl 3]
	add	x1, x1, 2
	cmp	w7, w0
	bgt	L28
	b	L16
LFE3540:
	.align	2
	.p2align 5,,15
__ZL12total_energyRK6Systemd:
LFB2718:
	ldr	w11, [x0]
	cmp	w11, 0
	ble	L34
	ldr	x10, [x0, 80]
	movi	d22, #0
	fmov	d27, 5.0e-1
	mov	x1, 0
	ubfiz	x5, x11, 3, 32
	ldr	x4, [x0, 104]
	ldr	x3, [x0, 128]
	ldr	x2, [x0, 152]
	.p2align 5,,15
L31:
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
	bne	L31
	mov	w8, 0
	movi	d27, #0
	mov	x7, 0
	add	w8, w8, 1
	add	x6, x10, 8
	sub	w12, w11, #1
	cmp	w8, w11
	beq	L30
	.p2align 5,,15
L37:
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
L32:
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
	bne	L32
	add	w8, w8, 1
	add	x7, x7, 8
	add	x6, x6, 8
	cmp	w8, w11
	bne	L37
L30:
	fadd	d0, d22, d27
	ret
L34:
	movi	d22, #0
	fmov	d27, d22
	b	L30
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
	ble	L38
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
L41:
	add	w2, w1, 1
	add	x0, x1, 1
	cmp	w27, w2
	ble	L43
	.p2align 5,,15
L42:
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
	bgt	L42
L43:
	add	x1, x1, x3
	cmp	w27, w1
	bgt	L41
	ldr	d15, [x29, 88]
LCFI24:
	ldp	x21, x22, [x29, 32]
LCFI25:
	ldp	x23, x24, [x29, 48]
LCFI26:
	ldp	x25, x26, [x29, 64]
LCFI27:
L38:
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
	ble	L48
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
L51:
	cmp	w19, w17
	ble	L59
	sub	w12, w19, w17
	mov	x1, 0
	sub	x7, x15, #8
	lsl	x12, x12, 3
	sub	x6, x14, #8
	sub	x5, x13, #8
	.p2align 5,,15
L58:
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
L52:
	fmov	d25, x2
	mov	x3, x2
	fadd	d25, d26, d25
	fmov	x4, d25
	cas	x3, x4, [x7]
	cmp	x2, x3
	bne	L60
	fmul	d26, d28, d29
	ldr	x2, [x6]
L53:
	fmov	d25, x2
	mov	x3, x2
	fadd	d25, d26, d25
	fmov	x4, d25
	cas	x3, x4, [x6]
	cmp	x2, x3
	bne	L61
	fmul	d29, d30, d29
	ldr	x2, [x5]
L54:
	fmov	d26, x2
	mov	x3, x2
	fadd	d26, d29, d26
	fmov	x4, d26
	cas	x3, x4, [x5]
	cmp	x2, x3
	bne	L62
	fmul	d27, d27, d31
	add	x4, x15, x1
	ldr	x2, [x4]
L55:
	fmov	d29, x2
	mov	x3, x2
	fsub	d29, d29, d27
	fmov	x20, d29
	cas	x3, x20, [x4]
	cmp	x2, x3
	bne	L63
	fmul	d28, d28, d31
	add	x4, x14, x1
	ldr	x2, [x4]
L56:
	fmov	d29, x2
	mov	x3, x2
	fsub	d29, d29, d28
	fmov	x20, d29
	cas	x3, x20, [x4]
	cmp	x2, x3
	bne	L64
	fmul	d30, d30, d31
	add	x4, x13, x1
	ldr	x2, [x4]
L57:
	fmov	d31, x2
	mov	x3, x2
	fsub	d31, d31, d30
	fmov	x20, d31
	cas	x3, x20, [x4]
	cmp	x2, x3
	bne	L65
	add	x1, x1, 8
	cmp	x12, x1
	bne	L58
L59:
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
	bgt	L51
	ldr	d15, [x29, 40]
LCFI34:
	ldr	x21, [x29, 32]
LCFI35:
L48:
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI36:
	ret
L60:
LCFI37:
	mov	x2, x3
	b	L52
L65:
	mov	x2, x3
	b	L57
L64:
	mov	x2, x3
	b	L56
L63:
	mov	x2, x3
	b	L55
L62:
	mov	x2, x3
	b	L54
L61:
	mov	x2, x3
	b	L53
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
	ble	L70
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
L72:
	add	w10, w2, 1
	add	x1, x2, 1
	cmp	w19, w10
	ble	L74
	.p2align 5,,15
L73:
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
	bgt	L73
L74:
	add	x2, x2, x11
	cmp	w19, w2
	bgt	L72
L70:
	bl	_GOMP_barrier
	sdiv	w7, w19, w26
	msub	w0, w7, w26, w19
	cmp	w24, w0
	cinc	w7, w7, lt
	csel	w0, wzr, w0, lt
	madd	w5, w7, w24, w0
	add	w7, w7, w5
	cmp	w5, w7
	bge	L76
	sxtw	x6, w5
	sbfiz	x5, x5, 3, 32
	cmp	w20, 0
	ble	L78
	ldr	x0, [x25, 64]
	mov	w4, 24
	smull	x4, w19, w4
	ldr	x8, [x0]
	.p2align 5,,15
L80:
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
L79:
	ldr	d0, [x0, x3, lsl 3]
	add	w1, w1, 1
	ldr	d30, [x0, x2, lsl 3]
	ldr	d1, [x0]
	add	x0, x0, x4
	fadd	d21, d21, d0
	fadd	d22, d22, d30
	fadd	d31, d31, d1
	cmp	w20, w1
	bne	L79
	str	d31, [x23, x5]
	add	x6, x6, 1
	str	d21, [x22, x5]
	str	d22, [x21, x5]
	add	x5, x5, 8
	cmp	w7, w6
	bgt	L80
L76:
	ldp	x19, x20, [sp, 16]
	ldp	x21, x22, [sp, 32]
	ldp	x23, x24, [sp, 48]
	ldp	x25, x26, [sp, 64]
	ldp	x29, x30, [sp], 80
LCFI41:
	b	_GOMP_barrier
L78:
LCFI42:
	str	xzr, [x23, x5]
	add	x1, x6, 1
	add	x0, x5, 8
	str	xzr, [x22, x5]
	cmp	w7, w1
	add	x6, x6, 2
	str	xzr, [x21, x5]
	add	x5, x5, 16
	ble	L76
	str	xzr, [x23, x0]
	str	xzr, [x22, x0]
	str	xzr, [x21, x0]
	cmp	w7, w6
	bgt	L78
	b	L76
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
	bhi	L99
	mov	x19, x0
	cbz	x1, L100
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
	beq	L94
	mov	x0, x3
	sub	x2, x2, #8
	str	x4, [x29, 40]
	mov	w1, 0
	bl	_memset
	ldr	x4, [x29, 40]
	add	x3, x4, x0
	sub	x3, x3, x20
	sub	x3, x3, #8
L94:
	str	x3, [x19, 8]
	ldp	x19, x20, [sp, 16]
	ldp	x29, x30, [sp], 48
LCFI48:
	ret
L100:
LCFI49:
	mov	x3, 0
	str	xzr, [x0]
	str	xzr, [x0, 16]
	b	L94
L99:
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
	beq	L102
	sub	x2, x2, x22
	mov	w1, 0
	mov	x0, x22
	bl	_memset
L102:
	ldr	x2, [x19, 208]
	cmp	x21, x2
	beq	L103
	sub	x2, x2, x21
	mov	w1, 0
	mov	x0, x21
	bl	_memset
L103:
	ldr	x2, [x19, 232]
	cmp	x20, x2
	beq	L104
	sub	x2, x2, x20
	mov	w1, 0
	mov	x0, x20
	bl	_memset
L104:
	bl	_omp_get_max_threads
	mov	w28, w0
	smull	x0, w0, w23
	mov	x1, 1152921504606846975
	add	x19, x0, x0, lsl 1
	cmp	x19, x1
	bhi	L113
	cbz	x0, L114
	lsl	x0, x19, 3
	bl	__Znwm
	lsl	x2, x19, 3
	add	x19, x0, x19, lsl 3
	mov	w1, 0
	str	x0, [x29, 120]
	str	x19, [x29, 136]
	bl	_memset
L107:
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
	cbz	x0, L101
	ldr	x1, [x29, 136]
	sub	x1, x1, x0
	bl	__ZdlPvm
L101:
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
L114:
LCFI56:
	mov	x19, 0
	str	xzr, [x29, 120]
	str	xzr, [x29, 136]
	b	L107
L113:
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
	.ascii "omp\0"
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
	add	x0, x29, 360
	stp	x0, x3, [x29, 344]
	add	x0, x29, 392
	stp	x21, x22, [sp, 112]
	stp	x23, x24, [sp, 128]
	stp	x25, x26, [sp, 144]
	stp	x27, x28, [sp, 160]
	stp	d10, d11, [sp, 192]
	stp	d14, d15, [sp, 224]
	str	w2, [x29, 360]
	strb	wzr, [x29, 364]
	stp	x0, xzr, [x29, 376]
	strb	wzr, [x29, 392]
	cmp	w20, 1
LCFI61:
	ble	L281
	mov	x22, x1
	adrp	x1, lC2@PAGE
	str	wzr, [x29, 224]
	adrp	x0, lC3@PAGE
	adrp	x25, L.str.9@PAGE
	str	wzr, [x29, 240]
	ldr	d15, [x1, #lC2@PAGEOFF]
	add	x1, x25, L.str.9@PAGEOFF;
	mov	w26, 11565
	movk	w26, 0x7464, lsl 16
	mov	w23, 1024
	ldr	d11, [x0, #lC3@PAGEOFF]
	add	w24, w26, 983040
	mov	w19, 1
	str	x1, [x29, 232]
	mov	x1, 10394
	add	x21, x29, 536
	movk	x1, 0x135, lsl 16
	str	x1, [x29, 248]
	mov	w1, 100
	str	w1, [x29, 196]
	.p2align 5,,15
L158:
	sbfiz	x28, x19, 3, 32
	str	x21, [x29, 520]
	ldr	x25, [x22, x28]
	cbz	x25, L418
	mov	x0, x25
	bl	_strlen
	str	x0, [x29, 408]
	mov	x27, x0
	cmp	x0, 15
	bhi	L419
	cmp	x0, 1
	bne	L120
	ldrsb	w0, [x25]
	str	x27, [x29, 528]
	strb	wzr, [x29, 537]
	strb	w0, [x29, 536]
L121:
	adrp	x3, ___stderrp@GOTPAGE
	ldr	x3, [x3, ___stderrp@GOTPAGEOFF]
	adrp	x0, L.str.0@PAGE
	mov	x2, 194
	add	x0, x0, L.str.0@PAGEOFF;
	mov	x1, 1
	add	x28, x29, 344
	add	x25, x29, 376
	ldr	x3, [x3]
LEHB0:
	bl	_fwrite
LEHE0:
	add	x0, x29, 520
	mov	w20, 2
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.p2align 5,,15
L156:
	ldr	x0, [x29, 376]
	add	x1, x29, 392
	cmp	x0, x1
	beq	L256
	ldr	x1, [x29, 392]
	add	x1, x1, 1
	bl	__ZdlPvm
L256:
	ldr	x0, [x29, 344]
	add	x1, x29, 360
	cmp	x0, x1
	beq	L115
	ldr	x1, [x29, 360]
	add	x1, x1, 1
	bl	__ZdlPvm
L115:
	ldp	d10, d11, [sp, 192]
	mov	w0, w20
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
L120:
LCFI63:
	cbnz	x0, L420
	str	xzr, [x29, 528]
	strb	wzr, [x29, 536]
	b	L121
	.p2align 2,,3
L419:
	mov	x2, 0
	add	x1, x29, 408
	add	x0, x29, 520
LEHB1:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm
LEHE1:
	ldr	x1, [x29, 408]
	str	x0, [x29, 520]
	str	x1, [x29, 536]
L119:
	mov	x2, x27
	mov	x1, x25
	bl	_memcpy
	ldr	x2, [x29, 408]
	ldr	x0, [x29, 520]
	strb	wzr, [x0, x2]
	str	x2, [x29, 528]
	cmp	x2, 3
	beq	L421
	cmp	x2, 7
	beq	L422
	cmp	x2, 4
	beq	L423
	cmp	x2, 5
	bne	L424
	ldr	x0, [x29, 520]
	mov	w2, 11565
	movk	w2, 0x7065, lsl 16
	ldr	w1, [x0]
	cmp	w1, w2
	beq	L425
L140:
	ldr	x1, [x29, 232]
	mov	x2, 5
	bl	_memcmp
	cbnz	w0, L121
	add	w19, w19, 1
	cmp	w20, w19
	ble	L426
	add	x28, x22, x28
	add	x25, x29, 376
	ldr	x28, [x28, 8]
	mov	x0, x28
	bl	_strlen
	ldr	x2, [x29, 384]
	mov	x3, x28
	mov	x4, x0
	mov	x1, 0
	mov	x0, x25
	add	x28, x29, 344
LEHB2:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE2:
	b	L129
	.p2align 2,,3
L421:
	ldr	x0, [x29, 520]
	mov	w1, 11565
	ldrh	w2, [x0]
	cmp	w2, w1
	bne	L121
	ldrb	w0, [x0, 2]
	cmp	w0, 110
	bne	L121
	add	w19, w19, 1
	cmp	w20, w19
	ble	L427
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	mov	w23, w0
L129:
	ldr	x0, [x29, 520]
	cmp	x0, x21
	beq	L157
L277:
	ldr	x1, [x29, 536]
	add	x1, x1, 1
	bl	__ZdlPvm
L157:
	add	w19, w19, 1
	cmp	w19, w20
	blt	L158
	ldr	w0, [x29, 240]
	stp	d8, d9, [x29, 96]
LCFI64:
	stp	d12, d13, [x29, 128]
LCFI65:
	cmp	w0, 0
	ble	L116
	bl	_omp_set_num_threads
L116:
	bl	_omp_get_max_threads
	sxtw	x1, w23
	add	x2, x29, 528
	str	w0, [x29, 180]
	add	x0, x29, 528
	sub	x28, x1, #1
	str	w23, [x29, 520]
	str	x1, [x29, 240]
	add	x1, x29, 560
	mov	x24, x2
	str	x2, [x29, 408]
	add	x2, x29, 592
	add	x3, x29, 624
	stp	xzr, xzr, [x0]
	add	x4, x29, 656
	add	x5, x29, 688
	add	x6, x29, 720
	mov	x19, 0
	mov	x27, 0
	add	x26, x29, 408
	stp	xzr, xzr, [x0, 16]
	add	x0, x29, 600
	sbfiz	x20, x23, 3, 32
	add	x21, x29, 488
	mov	x22, 1152921504606846975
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
	str	x1, [x29, 416]
	add	x1, x29, 576
	str	xzr, [x29, 752]
	stp	x1, x0, [x29, 424]
	add	x0, x29, 624
	str	x0, [x29, 440]
	add	x0, x29, 648
	str	xzr, [x29, 760]
	str	x0, [x29, 448]
	add	x0, x29, 672
	str	x0, [x29, 456]
	add	x0, x29, 696
	str	x0, [x29, 464]
	add	x0, x29, 720
	str	x0, [x29, 472]
	add	x0, x29, 744
	str	x0, [x29, 480]
	b	L168
	.p2align 2,,3
L429:
	cmp	x0, x22
	bhi	L428
	mov	x0, x20
LEHB3:
	bl	__Znwm
	mov	x2, x20
	mov	w1, 0
	mov	x27, x0
	bl	_memset
	add	x0, x27, x20
	stp	x27, x0, [x24]
	str	x0, [x24, 16]
	cbz	x19, L163
	mov	x1, x25
	mov	x0, x19
	bl	__ZdlPvm
L163:
	add	x26, x26, 8
	cmp	x21, x26
	beq	L167
L430:
	ldr	x24, [x26]
	ldp	x19, x27, [x24]
L168:
	ldr	x25, [x24, 16]
	ldr	x0, [x29, 240]
	sub	x25, x25, x19
	cmp	x0, x25, asr 3
	bhi	L429
	sub	x2, x27, x19
	asr	x25, x2, 3
	cmp	x0, x25
	bls	L164
	cmp	x19, x27
	beq	L165
	mov	x0, x19
	mov	w1, 0
	bl	_memset
L165:
	sub	x25, x28, x25
	mov	x0, x27
	add	x27, x27, 8
	add	x2, x25, 1
	add	x25, x27, x25, lsl 3
	mov	w1, 0
	lsl	x2, x2, 3
	bl	_memset
	add	x26, x26, 8
	str	x25, [x24, 8]
	cmp	x21, x26
	bne	L430
L167:
	ldr	x4, [x29, 248]
	adrp	x14, __ZL8sm_state@PAGE
	fmul	d8, d15, d15
	ldr	x2, [x29, 528]
	ldr	x15, [x29, 552]
	str	x4, [x14, #__ZL8sm_state@PAGEOFF]
	ldr	x16, [x29, 576]
	str	x2, [x29, 216]
	ldr	x26, [x29, 624]
	ldr	x27, [x29, 648]
	stp	x16, x15, [x29, 200]
	ldr	x21, [x29, 672]
	cmp	w23, 0
	ble	L169
	scvtf	d31, w23
	fmov	d21, 1.0e+0
	mov	x0, 4368491638549381120
	adrp	x1, lC10@PAGE
	mov	x8, 31765
	ldr	x13, [x29, 600]
	fmov	d24, x0
	movk	x8, 0x7f4a, lsl 16
	mov	x6, 58809
	ldr	d23, [x1, #lC10@PAGEOFF]
	mov	x5, 4587
	mov	x12, 63530
	mov	x11, 29759
	mov	x10, 61524
	fmov	d22, 5.0e-1
	mov	x9, 27753
	mov	x7, 59518
	fdiv	d21, d21, d31
	movk	x8, 0x79b9, lsl 32
	movk	x6, 0x1ce4, lsl 16
	movk	x5, 0x1331, lsl 16
	movk	x12, 0xfe94, lsl 16
	movk	x11, 0x7ddf, lsl 16
	movk	x10, 0xfd29, lsl 16
	movk	x9, 0x7c74, lsl 16
	movk	x7, 0xfbbe, lsl 16
	movk	x8, 0x9e37, lsl 48
	movk	x6, 0x476d, lsl 32
	movk	x5, 0x49bb, lsl 32
	movk	x12, 0xf372, lsl 32
	movk	x11, 0x6d2c, lsl 32
	movk	x10, 0xe6e5, lsl 32
	movk	x9, 0x609f, lsl 32
	movk	x7, 0xda58, lsl 32
	mov	x3, 0
	add	x4, x4, x8
	movk	x6, 0xbf58, lsl 48
	movk	x5, 0x94d0, lsl 48
	movk	x12, 0x3c6e, lsl 48
	movk	x11, 0xdaa6, lsl 48
	movk	x10, 0x78dd, lsl 48
	movk	x9, 0x1715, lsl 48
	movk	x7, 0xb54c, lsl 48
	.p2align 5,,15
L170:
	add	x17, x4, x11
	add	x1, x4, x10
	eor	x17, x17, x17, lsr 30
	add	x19, x4, x9
	add	x22, x4, x8
	eor	x1, x1, x1, lsr 30
	add	x0, x4, x12
	eor	x19, x19, x19, lsr 30
	mul	x17, x17, x6
	mul	x1, x1, x6
	mul	x19, x19, x6
	eor	x17, x17, x17, lsr 27
	eor	x1, x1, x1, lsr 27
	eor	x19, x19, x19, lsr 27
	mul	x17, x17, x5
	mul	x1, x1, x5
	eor	x22, x22, x22, lsr 30
	eor	x17, x17, x17, lsr 31
	eor	x1, x1, x1, lsr 31
	mul	x19, x19, x5
	fmov	d31, x17
	mul	x22, x22, x6
	eor	x17, x4, x4, lsr 30
	add	x4, x4, x7
	eor	x19, x19, x19, lsr 31
	eor	x22, x22, x22, lsr 27
	eor	x0, x0, x0, lsr 30
	mul	x0, x0, x6
	ushr	d26, d31, 11
	fmov	d31, x1
	mul	x1, x17, x6
	mul	x17, x22, x5
	eor	x0, x0, x0, lsr 27
	eor	x1, x1, x1, lsr 27
	eor	x17, x17, x17, lsr 31
	scvtf	d26, d26
	mul	x0, x0, x5
	mul	x1, x1, x5
	eor	x0, x0, x0, lsr 31
	ushr	d27, d31, 11
	fmov	d31, x19
	eor	x1, x1, x1, lsr 31
	fmul	d26, d26, d24
	scvtf	d27, d27
	fsub	d26, d26, d22
	ushr	d28, d31, 11
	fmov	d31, x17
	fmul	d27, d27, d24
	scvtf	d28, d28
	fmul	d26, d26, d23
	fsub	d27, d27, d22
	ushr	d29, d31, 11
	fmov	d31, x0
	fmul	d28, d28, d24
	scvtf	d29, d29
	fmul	d27, d27, d23
	fsub	d28, d28, d22
	ushr	d30, d31, 11
	fmov	d31, x1
	fmul	d29, d29, d24
	scvtf	d30, d30
	fmul	d28, d28, d23
	ushr	d31, d31, 11
	fmul	d30, d30, d24
	scvtf	d31, d31
	fmul	d31, d31, d24
	str	d31, [x2, x3]
	str	d29, [x15, x3]
	str	d30, [x16, x3]
	str	d26, [x26, x3]
	str	d27, [x27, x3]
	str	d28, [x21, x3]
	str	d21, [x13, x3]
	add	x3, x3, 8
	cmp	x20, x3
	bne	L170
	ldr	x0, [x29, 248]
	add	x2, x0, x7
	sub	w0, w23, #1
	lsl	x1, x0, 3
	madd	x0, x0, x7, x2
	ldr	w2, [x29, 224]
	str	d28, [x21, x1]
	str	d21, [x13, x1]
	str	x0, [x14, #__ZL8sm_state@PAGEOFF]
	and	w3, w2, 1
	str	w3, [x29, 192]
	cbnz	w2, L174
L172:
	movi	d13, #0
	fmov	d10, d13
	fmov	d9, d13
	str	d13, [x29, 160]
L173:
	ldr	x19, [x29, 240]
	ldr	x0, [x29, 696]
	ldr	x22, [x29, 720]
	mov	x1, x19
	ldr	x24, [x29, 744]
	str	x0, [x29, 248]
	add	x0, x29, 272
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE3:
	mov	x1, x19
	add	x0, x29, 296
LEHB4:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE4:
	mov	x1, x19
	add	x0, x29, 320
LEHB5:
	bl	__ZNSt6vectorIdSaIdEEC1EmRKS0_.isra.0
LEHE5:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 168]
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldp	x25, x2, [x29, 344]
	mov	x19, x0
	cmp	x2, 4
	beq	L431
	cmp	x2, 7
	beq	L432
	cmp	x2, 8
	beq	L433
	cmp	x2, 10
	bne	L193
	adrp	x1, L.str.12@PAGE
	mov	x0, x25
	add	x1, x1, L.str.12@PAGEOFF;
	bl	_memcmp
	cbz	w0, L434
L178:
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	adrp	x1, L.str.14@PAGE
	add	x1, x1, L.str.14@PAGEOFF;
	str	x25, [sp]
	ldr	x0, [x0]
LEHB6:
	bl	_fprintf
	b	L229
	.p2align 2,,3
L422:
LCFI66:
	ldr	x0, [x29, 520]
	ldr	w1, [x0]
	cmp	w1, w24
	bne	L121
	ldrh	w2, [x0, 4]
	mov	w1, 28773
	cmp	w2, w1
	bne	L121
	ldrb	w0, [x0, 6]
	cmp	w0, 115
	bne	L121
	add	w19, w19, 1
	cmp	w20, w19
	ble	L435
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 196]
	b	L129
	.p2align 2,,3
L164:
LCFI67:
	cbz	x0, L166
	mov	x0, x19
	mov	x2, x20
	mov	w1, 0
	add	x19, x19, x20
	bl	_memset
L166:
	cmp	x19, x27
	beq	L163
	str	x19, [x24, 8]
	b	L163
	.p2align 2,,3
L423:
LCFI68:
	ldr	x0, [x29, 520]
	ldr	w0, [x0]
	cmp	w0, w26
	bne	L121
	add	w19, w19, 1
	cmp	w20, w19
	ble	L436
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d11, d0
	b	L129
	.p2align 2,,3
L424:
	cmp	x2, 6
	beq	L144
	cmp	x2, 9
	bne	L437
	adrp	x1, L.str.21@PAGE
	ldr	x0, [x29, 520]
	add	x1, x1, L.str.21@PAGEOFF;
	bl	_memcmp
	cbnz	w0, L121
	add	w19, w19, 1
	cmp	w20, w19
	ble	L438
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atoi
	str	w0, [x29, 240]
	b	L129
L144:
	ldr	x0, [x29, 520]
	mov	w1, 11565
	movk	w1, 0x6573, lsl 16
	ldr	w2, [x0]
	cmp	w2, w1
	bne	L121
	ldrh	w1, [x0, 4]
	mov	w0, 25701
	cmp	w1, w0
	bne	L121
	add	w19, w19, 1
	cmp	w20, w19
	ble	L439
	add	x28, x22, x28
	mov	w2, 10
	ldr	x0, [x28, 8]
	mov	x1, 0
	bl	_strtoull
	str	x0, [x29, 248]
	b	L129
L425:
	ldrb	w1, [x0, 4]
	cmp	w1, 115
	bne	L140
	add	w19, w19, 1
	cmp	w20, w19
	ble	L440
	add	x28, x22, x28
	ldr	x0, [x28, 8]
	bl	_atof
	fmov	d15, d0
	b	L129
L432:
LCFI69:
	adrp	x1, L.str.11@PAGE
	mov	x0, x25
	add	x1, x1, L.str.11@PAGEOFF;
	bl	_memcmp
	mov	w28, w0
	cbnz	w0, L178
	ldr	x0, [x29, 248]
	ldr	x2, [x29, 704]
	ldr	x25, [x29, 600]
	cmp	x0, x2
	beq	L185
	sub	x2, x2, x0
	mov	w1, 0
	bl	_memset
L185:
	ldr	x2, [x29, 728]
	cmp	x22, x2
	beq	L186
	sub	x2, x2, x22
	mov	w1, 0
	mov	x0, x22
	bl	_memset
L186:
	ldr	x2, [x29, 752]
	cmp	x24, x2
	beq	L187
	sub	x2, x2, x24
	mov	w1, 0
	mov	x0, x24
	bl	_memset
L187:
	cmp	w23, 0
	ble	L181
	ldr	x0, [x29, 216]
	fmov	d24, 1.0e+0
	add	x25, x25, 8
	add	x2, x22, 8
	add	x1, x24, 8
	sub	w8, w23, #1
	add	x6, x0, 8
	ldr	x0, [x29, 208]
	add	x5, x0, 8
	ldr	x0, [x29, 200]
	add	x4, x0, 8
	ldr	x0, [x29, 248]
	add	x3, x0, 8
	.p2align 5,,15
L189:
	add	w28, w28, 1
	cmp	w23, w28
	beq	L181
	sub	w7, w8, w28
	mov	x0, 0
	add	x7, x7, 1
	.p2align 5,,15
L188:
	ldr	d31, [x5, -8]
	ldr	d26, [x6, -8]
	ldr	d28, [x6, x0, lsl 3]
	ldr	d29, [x5, x0, lsl 3]
	ldr	d27, [x4, -8]
	ldr	d30, [x4, x0, lsl 3]
	fsub	d28, d28, d26
	fsub	d29, d29, d31
	ldr	d26, [x25, x0, lsl 3]
	ldr	d22, [x25, -8]
	fsub	d30, d30, d27
	fmul	d31, d28, d28
	ldr	d23, [x3, -8]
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
	str	d31, [x3, -8]
	ldr	d31, [x2, -8]
	fadd	d31, d31, d26
	str	d31, [x2, -8]
	ldr	d31, [x1, -8]
	fadd	d31, d31, d27
	str	d31, [x1, -8]
	ldr	d31, [x3, x0, lsl 3]
	fsub	d31, d31, d28
	str	d31, [x3, x0, lsl 3]
	ldr	d31, [x2, x0, lsl 3]
	fsub	d31, d31, d29
	str	d31, [x2, x0, lsl 3]
	ldr	d31, [x1, x0, lsl 3]
	fsub	d31, d31, d30
	str	d31, [x1, x0, lsl 3]
	add	x0, x0, 1
	cmp	x7, x0
	bne	L188
	add	x6, x6, 8
	add	x5, x5, 8
	add	x4, x4, 8
	add	x25, x25, 8
	add	x3, x3, 8
	add	x2, x2, 8
	add	x1, x1, 8
	b	L189
L431:
	ldr	w1, [x25]
	mov	w0, 30054
	movk	w0, 0x6c6c, lsl 16
	cmp	w1, w0
	bne	L178
	ldr	x5, [x29, 216]
	adrp	x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGE
	mov	w3, 0
	add	x0, x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGEOFF;
	mov	w2, 0
	str	d8, [x29, 408]
	ldr	x4, [x29, 600]
	add	x1, x29, 408
	str	x5, [x29, 416]
	ldr	x5, [x29, 208]
	str	x5, [x29, 424]
	ldr	x5, [x29, 200]
	stp	x5, x4, [x29, 432]
L414:
	ldr	x4, [x29, 248]
	str	x24, [x29, 464]
	str	w23, [x29, 472]
	stp	x4, x22, [x29, 448]
	bl	_GOMP_parallel
L181:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	mov	x1, 225833675390976
	sub	x0, x0, x19
	movi	d15, #0
	movk	x1, 0x41cd, lsl 48
	scvtf	d14, x0
	ldr	w0, [x29, 196]
	fmov	d12, x1
	fdiv	d14, d14, d12
	fadd	d14, d14, d15
	cmp	w0, 0
	ble	L197
	mov	w25, 0
	.p2align 5,,15
L230:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldp	x4, x2, [x29, 208]
	add	x1, x29, 408
	mov	w3, 0
	str	x0, [x29, 232]
	adrp	x0, _main._omp_fn.0@PAGE
	add	x0, x0, _main._omp_fn.0@PAGEOFF;
	str	d11, [x29, 408]
	stp	x2, x4, [x29, 416]
	mov	w2, 0
	ldr	x4, [x29, 200]
	stp	x26, x27, [x29, 440]
	str	x21, [x29, 456]
	str	x4, [x29, 432]
	ldr	x4, [x29, 248]
	stp	x22, x24, [x29, 472]
	str	w23, [x29, 512]
	str	x4, [x29, 464]
	add	x4, x29, 272
	str	x4, [x29, 488]
	add	x4, x29, 296
	str	x4, [x29, 496]
	add	x4, x29, 320
	str	x4, [x29, 504]
	bl	_GOMP_parallel
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	mov	x19, x0
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 224]
	ldp	x2, x0, [x29, 344]
	cmp	x0, 4
	beq	L441
	cmp	x0, 7
	beq	L442
	cmp	x0, 8
	beq	L443
	cmp	x0, 10
	bne	L444
	ldr	x0, [x2]
	mov	x1, 31091
	movk	x1, 0x2d6d, lsl 16
	movk	x1, 0x7461, lsl 32
	movk	x1, 0x6d6f, lsl 48
	cmp	x0, x1
	beq	L445
L200:
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	adrp	x1, L.str.14@PAGE
	add	x1, x1, L.str.14@PAGEOFF;
	str	x2, [sp]
	ldr	x0, [x0]
	bl	_fprintf
L229:
	mov	w0, 2
	bl	_exit
L174:
	movi	d13, #0
	add	x0, x29, 520
	fmov	d0, d8
	bl	__ZL12total_energyRK6Systemd
	mov	x0, 0
	str	d0, [x29, 160]
	fmov	d10, d13
	fmov	d9, d13
	.p2align 5,,15
L175:
	ldr	d31, [x13, x0]
	ldr	d29, [x26, x0]
	ldr	d30, [x27, x0]
	ldr	d28, [x21, x0]
	add	x0, x0, 8
	fmul	d29, d31, d29
	fmul	d30, d31, d30
	fmul	d31, d31, d28
	fadd	d9, d9, d29
	fadd	d10, d10, d30
	fadd	d13, d13, d31
	cmp	x20, x0
	bne	L175
	b	L173
L193:
	cmp	x2, 11
	bne	L178
	adrp	x1, L.str.13@PAGE
	mov	x0, x25
	add	x1, x1, L.str.13@PAGEOFF;
	bl	_memcmp
	cbnz	w0, L178
	fmov	d0, d8
	add	x0, x29, 520
	bl	__ZL10forces_symR6Systemd7SymMode.constprop.1
	b	L181
	.p2align 2,,3
L441:
	ldr	w1, [x2]
	mov	w0, 30054
	movk	w0, 0x6c6c, lsl 16
	cmp	w1, w0
	bne	L200
	ldr	x5, [x29, 216]
	adrp	x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGE
	mov	w3, 0
	add	x0, x0, __ZL11forces_fullR6Systemd._omp_fn.0@PAGEOFF;
	mov	w2, 0
	str	d8, [x29, 408]
	ldr	x4, [x29, 600]
	add	x1, x29, 408
	str	x5, [x29, 416]
	ldr	x5, [x29, 208]
	str	x5, [x29, 424]
	ldr	x5, [x29, 200]
	stp	x5, x4, [x29, 432]
L416:
	ldr	x4, [x29, 248]
	str	x24, [x29, 464]
	str	w23, [x29, 472]
	stp	x4, x22, [x29, 448]
	bl	_GOMP_parallel
L203:
	ldr	x0, [x29, 232]
	add	w25, w25, 1
	sub	x19, x19, x0
	scvtf	d31, x19
	fdiv	d31, d31, d12
	fadd	d15, d31, d15
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x1, [x29, 224]
	sub	x0, x0, x1
	scvtf	d31, x0
	fdiv	d31, d31, d12
	fadd	d14, d14, d31
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	ldr	x4, [x29, 248]
	mov	x19, x0
	adrp	x0, _main._omp_fn.1@PAGE
	add	x1, x29, 408
	add	x0, x0, _main._omp_fn.1@PAGEOFF;
	str	d11, [x29, 408]
	mov	w3, 0
	mov	w2, 0
	stp	x26, x27, [x29, 416]
	stp	x21, x4, [x29, 432]
	add	x4, x29, 272
	str	x4, [x29, 464]
	add	x4, x29, 296
	stp	x22, x24, [x29, 448]
	str	x4, [x29, 472]
	add	x4, x29, 320
	str	w23, [x29, 488]
	str	x4, [x29, 480]
	bl	_GOMP_parallel
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	sub	x0, x0, x19
	scvtf	d31, x0
	ldr	w0, [x29, 196]
	fdiv	d31, d31, d12
	fadd	d15, d15, d31
	cmp	w25, w0
	bne	L230
L197:
	bl	__ZNSt6chrono3_V212steady_clock3nowEv
	str	x0, [x29, 224]
	ldr	w0, [x29, 192]
	ldr	x13, [x29, 384]
	ldr	x19, [x29, 600]
	cbnz	w0, L446
	movi	d8, #0
	str	d8, [x29, 184]
	fmov	d11, d8
	fmov	d12, d8
	cbnz	x13, L235
L237:
	cmp	w23, 0
	ble	L286
L280:
	ldr	x1, [x29, 216]
	movi	d30, #0
	mov	x0, 0
	ldp	x3, x2, [x29, 200]
	.p2align 5,,15
L241:
	ldr	d31, [x1, x0]
	ldr	d28, [x2, x0]
	ldr	d29, [x3, x0]
	add	x0, x0, 8
	fadd	d31, d31, d28
	fadd	d31, d31, d29
	fadd	d30, d30, d31
	cmp	x20, x0
	bne	L241
L236:
	ldr	x2, [x29, 168]
	mov	x1, 225833675390976
	fmov	d25, 1.0e+0
	movk	x1, 0x41cd, lsl 48
	scvtf	d26, w23
	str	d30, [sp, 72]
	ldr	x0, [x29, 224]
	fmov	d27, x1
	adrp	x1, L.str.18@PAGE
	ldr	w3, [x29, 196]
	add	x1, x1, L.str.18@PAGEOFF;
	str	w23, [sp, 16]
	sub	x0, x0, x2
	ldr	x2, [x29, 344]
	scvtf	d31, w3
	scvtf	d29, x0
	adrp	x0, L.str.17@PAGE
	add	x0, x0, L.str.17@PAGEOFF;
	str	w3, [sp, 24]
	stp	x1, x2, [sp]
	fadd	d31, d31, d25
	fdiv	d30, d29, d27
	ldr	w1, [x29, 180]
	str	w1, [sp, 32]
	fmul	d31, d31, d26
	fmul	d31, d31, d26
	stp	d30, d14, [sp, 40]
	stp	d15, d31, [sp, 56]
	bl	_printf
	ldr	w0, [x29, 192]
	cbz	w0, L242
	ldr	x1, [x29, 160]
	adrp	x0, L.str.19@PAGE
	add	x0, x0, L.str.19@PAGEOFF;
	stp	d9, d10, [sp, 16]
	ldr	x2, [x29, 184]
	stp	d13, d8, [sp, 32]
	stp	d11, d12, [sp, 48]
	stp	x1, x2, [sp]
	bl	_printf
L242:
	adrp	x0, L.str.20@PAGE
	add	x0, x0, L.str.20@PAGEOFF;
	bl	_puts
	mov	w20, 0
L239:
	ldr	x0, [x29, 320]
	cbz	x0, L243
	ldr	x1, [x29, 336]
	sub	x1, x1, x0
	bl	__ZdlPvm
L243:
	ldr	x0, [x29, 296]
	cbz	x0, L244
	ldr	x1, [x29, 312]
	sub	x1, x1, x0
	bl	__ZdlPvm
L244:
	ldr	x0, [x29, 272]
	cbz	x0, L245
	ldr	x1, [x29, 288]
	sub	x1, x1, x0
	bl	__ZdlPvm
L245:
	cbz	x24, L246
	ldr	x1, [x29, 760]
	mov	x0, x24
	sub	x1, x1, x24
	bl	__ZdlPvm
L246:
	cbz	x22, L247
	ldr	x1, [x29, 736]
	mov	x0, x22
	sub	x1, x1, x22
	bl	__ZdlPvm
L247:
	ldr	x0, [x29, 248]
	cbz	x0, L248
	ldr	x1, [x29, 712]
	sub	x1, x1, x0
	bl	__ZdlPvm
L248:
	cbz	x21, L249
	ldr	x1, [x29, 688]
	mov	x0, x21
	sub	x1, x1, x21
	bl	__ZdlPvm
L249:
	cbz	x27, L250
	ldr	x1, [x29, 664]
	mov	x0, x27
	sub	x1, x1, x27
	bl	__ZdlPvm
L250:
	cbz	x26, L251
	ldr	x1, [x29, 640]
	mov	x0, x26
	sub	x1, x1, x26
	bl	__ZdlPvm
L251:
	cbz	x19, L252
	ldr	x1, [x29, 616]
	mov	x0, x19
	sub	x1, x1, x19
	bl	__ZdlPvm
L252:
	ldr	x0, [x29, 200]
	cbz	x0, L253
	ldr	x1, [x29, 592]
	sub	x1, x1, x0
	bl	__ZdlPvm
L253:
	ldr	x0, [x29, 208]
	cbz	x0, L254
	ldr	x1, [x29, 568]
	sub	x1, x1, x0
	bl	__ZdlPvm
L254:
	ldr	x0, [x29, 216]
	cbz	x0, L413
	ldr	x1, [x29, 544]
	sub	x1, x1, x0
	bl	__ZdlPvm
	ldp	d8, d9, [x29, 96]
LCFI70:
	ldp	d12, d13, [x29, 128]
LCFI71:
	b	L156
	.p2align 2,,3
L442:
LCFI72:
	ldr	w1, [x2]
	mov	w0, 31091
	movk	w0, 0x2d6d, lsl 16
	cmp	w1, w0
	bne	L200
	ldrh	w1, [x2, 4]
	mov	w0, 25971
	cmp	w1, w0
	bne	L200
	ldrb	w0, [x2, 6]
	cmp	w0, 113
	bne	L200
	ldr	x0, [x29, 248]
	mov	w8, 0
	ldr	x2, [x29, 704]
	ldr	x28, [x29, 600]
	cmp	x0, x2
	beq	L209
	sub	x2, x2, x0
	mov	w1, 0
	str	w8, [x29, 184]
	bl	_memset
	ldr	w8, [x29, 184]
L209:
	ldr	x2, [x29, 728]
	cmp	x22, x2
	beq	L210
	sub	x2, x2, x22
	mov	w1, 0
	str	w8, [x29, 184]
	mov	x0, x22
	bl	_memset
	ldr	w8, [x29, 184]
L210:
	ldr	x2, [x29, 752]
	cmp	x24, x2
	beq	L211
	sub	x2, x2, x24
	mov	w1, 0
	str	w8, [x29, 184]
	mov	x0, x24
	bl	_memset
	ldr	w8, [x29, 184]
L211:
	cmp	w23, 0
	ble	L203
	ldr	x0, [x29, 216]
	fmov	d24, 1.0e+0
	add	x28, x28, 8
	add	x2, x22, 8
	add	x1, x24, 8
	sub	w9, w23, #1
	add	x6, x0, 8
	ldr	x0, [x29, 208]
	add	x5, x0, 8
	ldr	x0, [x29, 200]
	add	x4, x0, 8
	ldr	x0, [x29, 248]
	add	x3, x0, 8
	.p2align 5,,15
L213:
	add	w8, w8, 1
	cmp	w23, w8
	beq	L203
	sub	w7, w9, w8
	mov	x0, 0
	add	x7, x7, 1
	.p2align 5,,15
L212:
	ldr	d31, [x5, -8]
	ldr	d26, [x6, -8]
	ldr	d28, [x6, x0, lsl 3]
	ldr	d29, [x5, x0, lsl 3]
	ldr	d27, [x4, -8]
	ldr	d30, [x4, x0, lsl 3]
	fsub	d28, d28, d26
	fsub	d29, d29, d31
	ldr	d26, [x28, x0, lsl 3]
	ldr	d22, [x28, -8]
	fsub	d30, d30, d27
	fmul	d31, d28, d28
	ldr	d23, [x3, -8]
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
	str	d31, [x3, -8]
	ldr	d31, [x2, -8]
	fadd	d31, d31, d26
	str	d31, [x2, -8]
	ldr	d31, [x1, -8]
	fadd	d31, d31, d27
	str	d31, [x1, -8]
	ldr	d31, [x3, x0, lsl 3]
	fsub	d31, d31, d28
	str	d31, [x3, x0, lsl 3]
	ldr	d31, [x2, x0, lsl 3]
	fsub	d31, d31, d29
	str	d31, [x2, x0, lsl 3]
	ldr	d31, [x1, x0, lsl 3]
	fsub	d31, d31, d30
	str	d31, [x1, x0, lsl 3]
	add	x0, x0, 1
	cmp	x0, x7
	bne	L212
	add	x6, x6, 8
	add	x5, x5, 8
	add	x4, x4, 8
	add	x28, x28, 8
	add	x3, x3, 8
	add	x2, x2, 8
	add	x1, x1, 8
	b	L213
L444:
	cmp	x0, 11
	bne	L200
	ldr	x0, [x2]
	mov	x1, 31091
	movk	x1, 0x2d6d, lsl 16
	movk	x1, 0x7270, lsl 32
	movk	x1, 0x7669, lsl 48
	cmp	x0, x1
	bne	L200
	ldrh	w1, [x2, 8]
	mov	w0, 29793
	cmp	w1, w0
	bne	L200
	ldrb	w0, [x2, 10]
	cmp	w0, 101
	bne	L200
	fmov	d0, d8
	add	x0, x29, 520
	bl	__ZL10forces_symR6Systemd7SymMode.constprop.1
	b	L203
	.p2align 2,,3
L443:
	ldr	x0, [x2]
	mov	x1, 31091
	movk	x1, 0x2d6d, lsl 16
	movk	x1, 0x6172, lsl 32
	movk	x1, 0x6563, lsl 48
	cmp	x0, x1
	bne	L200
	ldr	x0, [x29, 248]
	ldr	x2, [x29, 704]
	ldr	x28, [x29, 600]
	cmp	x0, x2
	beq	L217
	sub	x2, x2, x0
	mov	w1, 0
	bl	_memset
L217:
	ldr	x2, [x29, 728]
	cmp	x22, x2
	beq	L218
	sub	x2, x2, x22
	mov	w1, 0
	mov	x0, x22
	bl	_memset
L218:
	ldr	x2, [x29, 752]
	cmp	x24, x2
	beq	L219
	sub	x2, x2, x24
	mov	w1, 0
	mov	x0, x24
	bl	_memset
L219:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGE
	mov	w3, 0
	str	d8, [x29, 408]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGEOFF;
L417:
	ldp	x4, x1, [x29, 208]
	mov	w2, 0
	stp	x1, x4, [x29, 416]
	add	x1, x29, 408
	ldr	x4, [x29, 200]
	stp	x4, x28, [x29, 432]
	b	L416
L413:
	ldp	d8, d9, [x29, 96]
LCFI73:
	ldp	d12, d13, [x29, 128]
LCFI74:
	b	L156
L445:
LCFI75:
	ldrh	w1, [x2, 8]
	mov	w0, 25449
	cmp	w1, w0
	bne	L200
	ldr	x0, [x29, 248]
	ldr	x2, [x29, 704]
	ldr	x28, [x29, 600]
	cmp	x0, x2
	beq	L224
	sub	x2, x2, x0
	mov	w1, 0
	bl	_memset
L224:
	ldr	x2, [x29, 728]
	cmp	x22, x2
	beq	L225
	sub	x2, x2, x22
	mov	w1, 0
	mov	x0, x22
	bl	_memset
L225:
	ldr	x2, [x29, 752]
	cmp	x24, x2
	beq	L226
	sub	x2, x2, x24
	mov	w1, 0
	mov	x0, x24
	bl	_memset
L226:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGE
	mov	w3, 0
	str	d8, [x29, 408]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGEOFF;
	b	L417
L446:
	fmov	d0, d8
	add	x0, x29, 520
	bl	__ZL12total_energyRK6Systemd
	str	d0, [x29, 184]
	cmp	w23, 0
	ble	L232
	movi	d12, #0
	mov	x0, 0
	fmov	d11, d12
	fmov	d8, d12
	.p2align 5,,15
L233:
	ldr	d31, [x19, x0]
	ldr	d29, [x26, x0]
	ldr	d30, [x27, x0]
	ldr	d27, [x21, x0]
	add	x0, x0, 8
	fmul	d29, d31, d29
	fmul	d30, d31, d30
	fmul	d31, d31, d27
	fadd	d8, d8, d29
	fadd	d11, d11, d30
	fadd	d12, d12, d31
	cmp	x0, x20
	bne	L233
	cbz	x13, L280
L235:
	adrp	x1, L.str.15@PAGE
	ldr	x0, [x29, 376]
	add	x1, x1, L.str.15@PAGEOFF;
	bl	_fopen
	str	x0, [x29, 232]
	cbz	x0, L447
	ldr	x3, [x29, 232]
	mov	x2, 1
	mov	x1, 4
	add	x0, x29, 268
	str	w23, [x29, 268]
	bl	_fwrite
	add	x0, x29, 528
	add	x28, x29, 408
	add	x25, x29, 480
	str	x0, [x29, 408]
	add	x0, x29, 552
	str	x0, [x29, 416]
	add	x0, x29, 576
	str	x0, [x29, 424]
	add	x0, x29, 624
	str	x0, [x29, 432]
	add	x0, x29, 648
	str	x0, [x29, 440]
	add	x0, x29, 672
	str	x0, [x29, 448]
	add	x0, x29, 696
	str	x0, [x29, 456]
	add	x0, x29, 720
	str	x0, [x29, 464]
	add	x0, x29, 744
	str	x0, [x29, 472]
	.p2align 5,,15
L240:
	ldr	x0, [x28]
	mov	x1, 8
	ldp	x3, x2, [x29, 232]
	ldr	x0, [x0]
	bl	_fwrite
	add	x28, x28, 8
	cmp	x28, x25
	bne	L240
	ldr	x0, [x29, 232]
	bl	_fclose
LEHE6:
	b	L237
L433:
	ldr	x1, [x25]
	mov	x0, 31091
	movk	x0, 0x2d6d, lsl 16
	movk	x0, 0x6172, lsl 32
	movk	x0, 0x6563, lsl 48
	cmp	x1, x0
	bne	L178
	ldr	x0, [x29, 248]
	ldr	x2, [x29, 704]
	ldr	x25, [x29, 600]
	cmp	x0, x2
	beq	L190
	sub	x2, x2, x0
	mov	w1, 0
	bl	_memset
L190:
	ldr	x2, [x29, 728]
	cmp	x22, x2
	beq	L191
	sub	x2, x2, x22
	mov	w1, 0
	mov	x0, x22
	bl	_memset
L191:
	ldr	x2, [x29, 752]
	cmp	x24, x2
	beq	L192
	sub	x2, x2, x24
	mov	w1, 0
	mov	x0, x24
	bl	_memset
L192:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGE
	mov	w3, 0
	str	d8, [x29, 408]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.0@PAGEOFF;
L415:
	ldp	x4, x1, [x29, 208]
	mov	w2, 0
	stp	x1, x4, [x29, 416]
	add	x1, x29, 408
	ldr	x4, [x29, 200]
	stp	x4, x25, [x29, 432]
	b	L414
L437:
LCFI76:
	cmp	x2, 8
	bne	L121
	ldr	x0, [x29, 520]
	mov	x2, 11565
	movk	x2, 0x656b, lsl 16
	movk	x2, 0x6e72, lsl 32
	movk	x2, 0x6c65, lsl 48
	ldr	x1, [x0]
	cmp	x1, x2
	beq	L448
	mov	x2, 11565
	movk	x2, 0x6e65, lsl 16
	movk	x2, 0x7265, lsl 32
	movk	x2, 0x7967, lsl 48
	cmp	x1, x2
	bne	L121
	cmp	x0, x21
	beq	L287
	mov	w1, 1
	str	w1, [x29, 224]
	b	L277
L448:
	add	w19, w19, 1
	cmp	w20, w19
	ble	L449
	add	x28, x22, x28
	ldr	x25, [x28, 8]
	add	x28, x29, 344
	mov	x0, x25
	bl	_strlen
	ldr	x2, [x29, 352]
	mov	x3, x25
	mov	x4, x0
	mov	x1, 0
	mov	x0, x28
	add	x25, x29, 376
LEHB7:
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm
LEHE7:
	b	L129
L434:
LCFI77:
	ldr	x0, [x29, 248]
	ldr	x2, [x29, 704]
	ldr	x25, [x29, 600]
	cmp	x0, x2
	beq	L194
	sub	x2, x2, x0
	mov	w1, 0
	bl	_memset
L194:
	ldr	x2, [x29, 728]
	cmp	x22, x2
	beq	L195
	sub	x2, x2, x22
	mov	w1, 0
	mov	x0, x22
	bl	_memset
L195:
	ldr	x2, [x29, 752]
	cmp	x24, x2
	beq	L196
	sub	x2, x2, x24
	mov	w1, 0
	mov	x0, x24
	bl	_memset
L196:
	adrp	x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGE
	mov	w3, 0
	str	d8, [x29, 408]
	add	x0, x0, __ZL10forces_symR6Systemd7SymMode._omp_fn.1@PAGEOFF;
	b	L415
L169:
	ldr	w0, [x29, 224]
	and	w1, w0, 1
	str	w1, [x29, 192]
	cbz	w0, L172
	movi	d13, #0
	fmov	d0, d8
	add	x0, x29, 520
	bl	__ZL12total_energyRK6Systemd
	str	d0, [x29, 160]
	fmov	d10, d13
	fmov	d9, d13
	b	L173
L447:
	ldr	x2, [x29, 376]
	adrp	x1, L.str.16@PAGE
	add	x1, x1, L.str.16@PAGEOFF;
	adrp	x0, ___stderrp@GOTPAGE
	ldr	x0, [x0, ___stderrp@GOTPAGEOFF]
	str	x2, [sp]
	ldr	x0, [x0]
LEHB8:
	bl	_fprintf
LEHE8:
	mov	w20, 1
	b	L239
L286:
	movi	d30, #0
	b	L236
L281:
LCFI78:
	adrp	x0, lC3@PAGE
	mov	w23, 1024
	stp	d8, d9, [x29, 96]
LCFI79:
	stp	d12, d13, [x29, 128]
LCFI80:
	ldr	d11, [x0, #lC3@PAGEOFF]
	mov	x0, 10394
	movk	x0, 0x135, lsl 16
	str	wzr, [x29, 224]
	str	x0, [x29, 248]
	adrp	x0, lC2@PAGE
	ldr	d15, [x0, #lC2@PAGEOFF]
	mov	w0, 100
	str	w0, [x29, 196]
	b	L116
L232:
	movi	d8, #0
	fmov	d11, d8
	fmov	d12, d8
	cbnz	x13, L235
	fmov	d30, d8
	b	L236
L287:
LCFI81:
	mov	w0, 1
	str	w0, [x29, 224]
	b	L157
L449:
	add	x28, x29, 344
	add	x25, x29, 376
LEHB9:
	bl	__ZZ4mainENKUlvE_clEv.part.0
L438:
	add	x28, x29, 344
	add	x25, x29, 376
	bl	__ZZ4mainENKUlvE_clEv.part.0
L420:
	mov	x0, x21
	b	L119
L426:
	add	x28, x29, 344
	add	x25, x29, 376
	bl	__ZZ4mainENKUlvE_clEv.part.0
L436:
	add	x28, x29, 344
	add	x25, x29, 376
	bl	__ZZ4mainENKUlvE_clEv.part.0
L427:
	add	x28, x29, 344
	add	x25, x29, 376
	bl	__ZZ4mainENKUlvE_clEv.part.0
L440:
	add	x28, x29, 344
	add	x25, x29, 376
	bl	__ZZ4mainENKUlvE_clEv.part.0
L435:
	add	x28, x29, 344
	add	x25, x29, 376
	bl	__ZZ4mainENKUlvE_clEv.part.0
L439:
	add	x28, x29, 344
	add	x25, x29, 376
	bl	__ZZ4mainENKUlvE_clEv.part.0
LEHE9:
L293:
LCFI82:
	ldr	x1, [x29, 320]
	mov	x19, x0
	cbz	x1, L262
	ldr	x2, [x29, 336]
	mov	x0, x1
	sub	x1, x2, x1
	bl	__ZdlPvm
L262:
	ldr	x0, [x29, 296]
	cbz	x0, L264
	ldr	x1, [x29, 312]
	sub	x1, x1, x0
	bl	__ZdlPvm
L264:
	ldr	x0, [x29, 272]
	cbz	x0, L266
	ldr	x1, [x29, 288]
	sub	x1, x1, x0
	bl	__ZdlPvm
L266:
	ldr	x0, [x29, 744]
	cbz	x0, L267
	ldr	x1, [x29, 760]
	sub	x1, x1, x0
	bl	__ZdlPvm
L267:
	ldr	x0, [x29, 720]
	cbz	x0, L268
	ldr	x1, [x29, 736]
	sub	x1, x1, x0
	bl	__ZdlPvm
L268:
	ldr	x0, [x29, 696]
	cbz	x0, L269
	ldr	x1, [x29, 712]
	sub	x1, x1, x0
	bl	__ZdlPvm
L269:
	ldr	x0, [x29, 672]
	cbz	x0, L270
	ldr	x1, [x29, 688]
	sub	x1, x1, x0
	bl	__ZdlPvm
L270:
	ldr	x0, [x29, 648]
	cbz	x0, L271
	ldr	x1, [x29, 664]
	sub	x1, x1, x0
	bl	__ZdlPvm
L271:
	ldr	x0, [x29, 624]
	cbz	x0, L272
	ldr	x1, [x29, 640]
	sub	x1, x1, x0
	bl	__ZdlPvm
L272:
	ldr	x0, [x29, 600]
	cbz	x0, L273
	ldr	x1, [x29, 616]
	sub	x1, x1, x0
	bl	__ZdlPvm
L273:
	ldr	x0, [x29, 576]
	cbz	x0, L274
	ldr	x1, [x29, 592]
	sub	x1, x1, x0
	bl	__ZdlPvm
L274:
	ldr	x0, [x29, 552]
	cbz	x0, L275
	ldr	x1, [x29, 568]
	sub	x1, x1, x0
	bl	__ZdlPvm
L275:
	ldr	x0, [x29, 528]
	cbz	x0, L276
	ldr	x1, [x29, 544]
	sub	x1, x1, x0
	bl	__ZdlPvm
L276:
	add	x28, x29, 344
	add	x25, x29, 376
L259:
	mov	x0, x25
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x28
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	mov	x0, x19
LEHB10:
	bl	__Unwind_Resume
LEHE10:
L289:
LCFI83:
	add	x28, x29, 344
	mov	x19, x0
	stp	d8, d9, [x29, 96]
LCFI84:
	add	x25, x29, 376
	stp	d12, d13, [x29, 128]
LCFI85:
	b	L259
L292:
	mov	x19, x0
	b	L262
L291:
	mov	x19, x0
	b	L264
L428:
	adrp	x0, L.str.1@PAGE
	add	x0, x0, L.str.1@PAGEOFF;
LEHB11:
	bl	__ZSt20__throw_length_errorPKc
LEHE11:
L290:
	mov	x19, x0
	b	L266
L418:
LCFI86:
	adrp	x0, L.str.4@PAGE
	add	x0, x0, L.str.4@PAGEOFF;
LEHB12:
	bl	__ZSt19__throw_logic_errorPKc
LEHE12:
L288:
	mov	x19, x0
	add	x0, x29, 520
	bl	__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	stp	d8, d9, [x29, 96]
LCFI87:
	stp	d12, d13, [x29, 128]
LCFI88:
	b	L259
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
	.uleb128 L288-LFB2722
	.uleb128 0
	.uleb128 LEHB1-LFB2722
	.uleb128 LEHE1-LEHB1
	.uleb128 L289-LFB2722
	.uleb128 0
	.uleb128 LEHB2-LFB2722
	.uleb128 LEHE2-LEHB2
	.uleb128 L288-LFB2722
	.uleb128 0
	.uleb128 LEHB3-LFB2722
	.uleb128 LEHE3-LEHB3
	.uleb128 L290-LFB2722
	.uleb128 0
	.uleb128 LEHB4-LFB2722
	.uleb128 LEHE4-LEHB4
	.uleb128 L291-LFB2722
	.uleb128 0
	.uleb128 LEHB5-LFB2722
	.uleb128 LEHE5-LEHB5
	.uleb128 L292-LFB2722
	.uleb128 0
	.uleb128 LEHB6-LFB2722
	.uleb128 LEHE6-LEHB6
	.uleb128 L293-LFB2722
	.uleb128 0
	.uleb128 LEHB7-LFB2722
	.uleb128 LEHE7-LEHB7
	.uleb128 L288-LFB2722
	.uleb128 0
	.uleb128 LEHB8-LFB2722
	.uleb128 LEHE8-LEHB8
	.uleb128 L293-LFB2722
	.uleb128 0
	.uleb128 LEHB9-LFB2722
	.uleb128 LEHE9-LEHB9
	.uleb128 L288-LFB2722
	.uleb128 0
	.uleb128 LEHB10-LFB2722
	.uleb128 LEHE10-LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 LEHB11-LFB2722
	.uleb128 LEHE11-LEHB11
	.uleb128 L290-LFB2722
	.uleb128 0
	.uleb128 LEHB12-LFB2722
	.uleb128 LEHE12-LEHB12
	.uleb128 L289-LFB2722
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
	.uleb128 0x30
	.byte	0x9d
	.uleb128 0x6
	.byte	0x9e
	.uleb128 0x5
	.byte	0x4
	.set L$set$18,LCFI11-LCFI10
	.long L$set$18
	.byte	0xd
	.uleb128 0x1d
	.byte	0x4
	.set L$set$19,LCFI12-LCFI11
	.long L$set$19
	.byte	0x93
	.uleb128 0x4
	.byte	0x94
	.uleb128 0x3
	.byte	0x4
	.set L$set$20,LCFI13-LCFI12
	.long L$set$20
	.byte	0x95
	.uleb128 0x2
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
