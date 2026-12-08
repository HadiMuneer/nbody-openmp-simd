	.file	"nbody.cpp"
	.text
	.p2align 4
	.def	_ZL12total_energyRK6Systemd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL12total_energyRK6Systemd
_ZL12total_energyRK6Systemd:
.LFB2881:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$232, %rsp
	.seh_stackalloc	232
	vmovaps	%xmm6, 64(%rsp)
	.seh_savexmm	%xmm6, 64
	vmovaps	%xmm7, 80(%rsp)
	.seh_savexmm	%xmm7, 80
	vmovaps	%xmm8, 96(%rsp)
	.seh_savexmm	%xmm8, 96
	vmovaps	%xmm9, 112(%rsp)
	.seh_savexmm	%xmm9, 112
	vmovaps	%xmm10, 128(%rsp)
	.seh_savexmm	%xmm10, 128
	vmovaps	%xmm11, 144(%rsp)
	.seh_savexmm	%xmm11, 144
	vmovaps	%xmm12, 160(%rsp)
	.seh_savexmm	%xmm12, 160
	vmovaps	%xmm13, 176(%rsp)
	.seh_savexmm	%xmm13, 176
	vmovaps	%xmm14, 192(%rsp)
	.seh_savexmm	%xmm14, 192
	vmovaps	%xmm15, 208(%rsp)
	.seh_savexmm	%xmm15, 208
	.seh_endprologue
	movl	(%rcx), %eax
	movq	%rcx, %rdx
	movl	%eax, 32(%rsp)
	vmovapd	%xmm1, %xmm2
	vbroadcastsd	%xmm1, %ymm3
	testl	%eax, %eax
	jle	.L13
	leal	-1(%rax), %edi
	movq	80(%rcx), %r15
	movq	104(%rcx), %r10
	movl	%edi, 36(%rsp)
	movq	128(%rcx), %r9
	vbroadcastsd	.LC2(%rip), %ymm1
	movq	152(%rcx), %r8
	cmpl	$2, %edi
	jbe	.L14
	shrl	$2, %eax
	vmovapd	%ymm1, %ymm5
	vxorpd	%xmm8, %xmm8, %xmm8
	movl	%eax, %ecx
	xorl	%eax, %eax
	movq	%rcx, %r11
	salq	$5, %rcx
	.p2align 4
	.p2align 3
.L4:
	vmovupd	(%r10,%rax), %ymm0
	vmovupd	(%r9,%rax), %ymm7
	vmovupd	(%r8,%rax), %ymm6
	vmulpd	(%r15,%rax), %ymm5, %ymm4
	addq	$32, %rax
	vmulpd	%ymm0, %ymm0, %ymm0
	vmulpd	%ymm7, %ymm7, %ymm7
	vmulpd	%ymm6, %ymm6, %ymm6
	vaddpd	%ymm7, %ymm0, %ymm0
	vaddpd	%ymm6, %ymm0, %ymm0
	vmulpd	%ymm4, %ymm0, %ymm0
	vaddsd	%xmm0, %xmm8, %xmm4
	vunpckhpd	%xmm0, %xmm0, %xmm6
	vextractf128	$0x1, %ymm0, %xmm0
	vaddsd	%xmm6, %xmm4, %xmm4
	vaddsd	%xmm0, %xmm4, %xmm4
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm4, %xmm8
	cmpq	%rax, %rcx
	jne	.L4
	leal	0(,%r11,4), %eax
	vmovapd	%xmm8, %xmm4
	movl	%eax, %ecx
	cmpl	%eax, 32(%rsp)
	je	.L5
.L3:
	movl	32(%rsp), %r11d
	subl	%eax, %r11d
	cmpl	$1, %r11d
	je	.L6
	vmovupd	(%r10,%rax,8), %xmm0
	vmovupd	(%r9,%rax,8), %xmm6
	vmovupd	(%r8,%rax,8), %xmm5
	vmulpd	(%r15,%rax,8), %xmm1, %xmm1
	movl	%r11d, %eax
	vmulpd	%xmm0, %xmm0, %xmm0
	andl	$-2, %eax
	andb	$1, %r11b
	vmulpd	%xmm6, %xmm6, %xmm6
	vmulpd	%xmm5, %xmm5, %xmm5
	vaddpd	%xmm6, %xmm0, %xmm0
	vaddpd	%xmm5, %xmm0, %xmm0
	vmulpd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm4, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm4
	je	.L7
	addl	%eax, %ecx
.L6:
	movl	%ecx, %eax
	vmovsd	(%r10,%rax,8), %xmm0
	vmovsd	(%r9,%rax,8), %xmm5
	vmovsd	(%r8,%rax,8), %xmm1
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm5, %xmm5, %xmm5
	vmulsd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm5, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vmovsd	.LC2(%rip), %xmm1
	vmulsd	(%r15,%rax,8), %xmm1, %xmm1
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm4, %xmm4
.L7:
	cmpl	$1, 32(%rsp)
	je	.L15
.L5:
	movl	32(%rsp), %eax
	movq	8(%rdx), %r13
	vxorpd	%xmm1, %xmm1, %xmm1
	vmovapd	%ymm3, %ymm13
	movq	32(%rdx), %r12
	movq	56(%rdx), %r14
	movl	$1, %esi
	movl	$8, %r8d
	movq	%rax, 40(%rsp)
	vmovapd	%xmm3, 48(%rsp)
	vmovsd	%xmm2, 312(%rsp)
	.p2align 4
	.p2align 3
.L8:
	movl	32(%rsp), %ecx
	movl	$1, %eax
	movl	%esi, %edi
	vmovsd	-8(%r13,%r8), %xmm15
	vmovsd	-8(%r12,%r8), %xmm14
	vmovsd	-8(%r14,%r8), %xmm3
	movl	%ecx, %ebx
	vmovsd	-8(%r15,%r8), %xmm2
	vbroadcastsd	%xmm15, %ymm12
	subl	%esi, %ebx
	vbroadcastsd	%xmm14, %ymm11
	vbroadcastsd	%xmm3, %ymm10
	cmpl	%esi, %ecx
	cmovle	%eax, %ebx
	movl	36(%rsp), %eax
	vbroadcastsd	%xmm2, %ymm9
	subl	%esi, %eax
	cmpl	$2, %eax
	jbe	.L16
	cmpl	%esi, %ecx
	jle	.L16
	movl	%ebx, %ebp
	vmovapd	%ymm9, %ymm8
	leaq	(%r15,%r8), %r11
	xorl	%eax, %eax
	leaq	0(%r13,%r8), %r10
	vmovapd	%ymm12, %ymm7
	shrl	$2, %ebp
	leaq	(%r12,%r8), %r9
	movl	%ebp, %edx
	vmovapd	%ymm11, %ymm6
	leaq	(%r14,%r8), %rcx
	vmovsd	%xmm15, 8(%rsp)
	vmovapd	%ymm10, %ymm5
	salq	$5, %rdx
	vmovsd	%xmm14, 16(%rsp)
	vmovsd	%xmm2, 24(%rsp)
	.p2align 4
	.p2align 3
.L10:
	vmovupd	(%r10,%rax), %ymm0
	vmovupd	(%r9,%rax), %ymm14
	vmovupd	(%rcx,%rax), %ymm2
	vmulpd	(%r11,%rax), %ymm8, %ymm15
	addq	$32, %rax
	vsubpd	%ymm7, %ymm0, %ymm0
	vsubpd	%ymm6, %ymm14, %ymm14
	vsubpd	%ymm5, %ymm2, %ymm2
	vmulpd	%ymm14, %ymm14, %ymm14
	vmulpd	%ymm0, %ymm0, %ymm0
	vmulpd	%ymm2, %ymm2, %ymm2
	vaddpd	%ymm0, %ymm14, %ymm0
	vaddpd	%ymm2, %ymm0, %ymm0
	vaddpd	%ymm13, %ymm0, %ymm0
	vsqrtpd	%ymm0, %ymm0
	vdivpd	%ymm0, %ymm15, %ymm0
	vsubsd	%xmm0, %xmm1, %xmm14
	vunpckhpd	%xmm0, %xmm0, %xmm2
	vextractf128	$0x1, %ymm0, %xmm0
	vsubsd	%xmm2, %xmm14, %xmm2
	vsubsd	%xmm0, %xmm2, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vsubsd	%xmm0, %xmm1, %xmm1
	cmpq	%rax, %rdx
	jne	.L10
	sall	$2, %ebp
	vmovsd	8(%rsp), %xmm15
	vmovsd	16(%rsp), %xmm14
	vmovsd	24(%rsp), %xmm2
	addl	%ebp, %edi
	cmpl	%ebx, %ebp
	je	.L11
.L9:
	subl	%ebp, %ebx
	cmpl	$1, %ebx
	je	.L12
	addq	%rsi, %rbp
	movl	%ebx, %eax
	vmovupd	0(%r13,%rbp,8), %xmm0
	vmulpd	(%r15,%rbp,8), %xmm9, %xmm9
	andl	$-2, %eax
	andl	$1, %ebx
	vsubpd	%xmm12, %xmm0, %xmm12
	vmovupd	(%r12,%rbp,8), %xmm0
	vsubpd	%xmm11, %xmm0, %xmm11
	vmovupd	(%r14,%rbp,8), %xmm0
	vsubpd	%xmm10, %xmm0, %xmm10
	vmulpd	%xmm12, %xmm12, %xmm0
	vmulpd	%xmm11, %xmm11, %xmm11
	vmulpd	%xmm10, %xmm10, %xmm10
	vaddpd	%xmm11, %xmm0, %xmm0
	vaddpd	%xmm10, %xmm0, %xmm0
	vaddpd	48(%rsp), %xmm0, %xmm0
	vsqrtpd	%xmm0, %xmm0
	vdivpd	%xmm0, %xmm9, %xmm9
	vsubsd	%xmm9, %xmm1, %xmm1
	vunpckhpd	%xmm9, %xmm9, %xmm9
	vsubsd	%xmm9, %xmm1, %xmm1
	je	.L11
	addl	%eax, %edi
.L12:
	movslq	%edi, %rdi
	vmovsd	0(%r13,%rdi,8), %xmm6
	vmovsd	(%r12,%rdi,8), %xmm0
	vmovsd	(%r14,%rdi,8), %xmm5
	vmulsd	(%r15,%rdi,8), %xmm2, %xmm2
	vsubsd	%xmm15, %xmm6, %xmm6
	vsubsd	%xmm14, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm5, %xmm3
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm6, %xmm6, %xmm6
	vmulsd	%xmm3, %xmm3, %xmm3
	vaddsd	%xmm6, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vaddsd	312(%rsp), %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm2, %xmm2
	vsubsd	%xmm2, %xmm1, %xmm1
.L11:
	addq	$1, %rsi
	addq	$8, %r8
	cmpq	40(%rsp), %rsi
	jne	.L8
.L2:
	vaddsd	%xmm1, %xmm4, %xmm0
	vzeroupper
	vmovaps	64(%rsp), %xmm6
	vmovaps	80(%rsp), %xmm7
	vmovaps	96(%rsp), %xmm8
	vmovaps	112(%rsp), %xmm9
	vmovaps	128(%rsp), %xmm10
	vmovaps	144(%rsp), %xmm11
	vmovaps	160(%rsp), %xmm12
	vmovaps	176(%rsp), %xmm13
	vmovaps	192(%rsp), %xmm14
	vmovaps	208(%rsp), %xmm15
	addq	$232, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L16:
	xorl	%ebp, %ebp
	jmp	.L9
.L13:
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovapd	%xmm4, %xmm1
	jmp	.L2
.L15:
	vxorpd	%xmm1, %xmm1, %xmm1
	jmp	.L2
.L14:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	vxorpd	%xmm4, %xmm4, %xmm4
	jmp	.L3
	.seh_endproc
	.p2align 4
	.def	_ZL11forces_fullR6Systemd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL11forces_fullR6Systemd
_ZL11forces_fullR6Systemd:
.LFB2880:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$296, %rsp
	.seh_stackalloc	296
	vmovaps	%xmm6, 128(%rsp)
	.seh_savexmm	%xmm6, 128
	vmovaps	%xmm7, 144(%rsp)
	.seh_savexmm	%xmm7, 144
	vmovaps	%xmm8, 160(%rsp)
	.seh_savexmm	%xmm8, 160
	vmovaps	%xmm9, 176(%rsp)
	.seh_savexmm	%xmm9, 176
	vmovaps	%xmm10, 192(%rsp)
	.seh_savexmm	%xmm10, 192
	vmovaps	%xmm11, 208(%rsp)
	.seh_savexmm	%xmm11, 208
	vmovaps	%xmm12, 224(%rsp)
	.seh_savexmm	%xmm12, 224
	vmovaps	%xmm13, 240(%rsp)
	.seh_savexmm	%xmm13, 240
	vmovaps	%xmm14, 256(%rsp)
	.seh_savexmm	%xmm14, 256
	vmovaps	%xmm15, 272(%rsp)
	.seh_savexmm	%xmm15, 272
	.seh_endprologue
	movl	(%rcx), %esi
	movq	%rcx, %rax
	vmovapd	%xmm1, %xmm3
	testl	%esi, %esi
	jle	.L36
	movl	%esi, %edi
	movq	56(%rax), %rdx
	movq	80(%rax), %r9
	leal	-1(%rsi), %r12d
	shrl	$2, %edi
	movq	8(%rcx), %r8
	movq	32(%rcx), %rcx
	vpxor	%xmm15, %xmm15, %xmm15
	movq	176(%rax), %r15
	movq	200(%rax), %r14
	movl	%edi, %r11d
	vbroadcastsd	%xmm1, %ymm11
	movq	224(%rax), %r13
	salq	$5, %r11
	movl	%esi, %eax
	sall	$2, %edi
	vbroadcastsd	.LC5(%rip), %ymm10
	salq	$3, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	.p2align 4
	.p2align 3
.L32:
	vmovsd	(%rcx,%rax), %xmm14
	vmovsd	(%r8,%rax), %xmm13
	vmovdqu	%ymm15, 32(%rsp)
	vmovsd	(%rdx,%rax), %xmm1
	vmovdqu	%ymm15, 64(%rsp)
	vmovdqu	%ymm15, 96(%rsp)
	cmpl	$2, %r12d
	jbe	.L33
	vbroadcastsd	%xmm13, %ymm9
	vxorpd	%xmm6, %xmm6, %xmm6
	vxorpd	%xmm4, %xmm4, %xmm4
	xorl	%r10d, %r10d
	vbroadcastsd	%xmm14, %ymm8
	vbroadcastsd	%xmm1, %ymm7
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovsd	%xmm13, (%rsp)
	vmovsd	%xmm14, 8(%rsp)
	vmovsd	%xmm1, 16(%rsp)
	jmp	.L30
	.p2align 4,,10
	.p2align 3
.L34:
	vmovapd	%ymm1, %ymm6
	vmovapd	%ymm5, %ymm4
	vmovapd	%ymm13, %ymm2
.L30:
	vmovupd	(%r8,%r10), %ymm1
	vmovupd	(%rcx,%r10), %ymm5
	vmovupd	(%rdx,%r10), %ymm13
	vsubpd	%ymm9, %ymm1, %ymm1
	vsubpd	%ymm8, %ymm5, %ymm5
	vsubpd	%ymm7, %ymm13, %ymm13
	vmulpd	%ymm1, %ymm1, %ymm14
	vmulpd	%ymm5, %ymm5, %ymm0
	vaddpd	%ymm0, %ymm14, %ymm0
	vmulpd	%ymm13, %ymm13, %ymm14
	vaddpd	%ymm14, %ymm0, %ymm0
	vaddpd	%ymm11, %ymm0, %ymm0
	vsqrtpd	%ymm0, %ymm0
	vdivpd	%ymm0, %ymm10, %ymm0
	vmulpd	(%r9,%r10), %ymm0, %ymm14
	addq	$32, %r10
	vmulpd	%ymm0, %ymm14, %ymm14
	vmulpd	%ymm0, %ymm14, %ymm14
	vmulpd	%ymm14, %ymm1, %ymm1
	vmulpd	%ymm14, %ymm5, %ymm5
	vmulpd	%ymm14, %ymm13, %ymm13
	vaddpd	%ymm6, %ymm1, %ymm1
	vaddpd	%ymm4, %ymm5, %ymm5
	vaddpd	%ymm2, %ymm13, %ymm13
	cmpq	%r10, %r11
	jne	.L34
	vmovapd	%ymm1, %ymm6
	vmovapd	%ymm13, %ymm2
	vmovsd	8(%rsp), %xmm14
	movl	%edi, %ebx
	vmovsd	16(%rsp), %xmm1
	vmovsd	(%rsp), %xmm13
	vmovupd	%ymm6, 96(%rsp)
	vmovupd	%ymm5, 64(%rsp)
	vmovupd	%ymm2, 32(%rsp)
	cmpl	%edi, %esi
	je	.L31
.L29:
	movl	%ebx, %r10d
	vmovsd	.LC5(%rip), %xmm7
	leal	1(%rbx), %ebp
	vmovsd	(%r8,%r10,8), %xmm5
	vmovsd	(%rcx,%r10,8), %xmm4
	vmovsd	(%rdx,%r10,8), %xmm2
	vsubsd	%xmm13, %xmm5, %xmm5
	vsubsd	%xmm14, %xmm4, %xmm4
	vsubsd	%xmm1, %xmm2, %xmm2
	vmulsd	%xmm4, %xmm4, %xmm6
	vmulsd	%xmm5, %xmm5, %xmm0
	vaddsd	%xmm6, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm2, %xmm6
	vaddsd	%xmm6, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm7, %xmm0
	vmulsd	(%r9,%r10,8), %xmm0, %xmm6
	vmulsd	%xmm0, %xmm6, %xmm6
	vmulsd	%xmm0, %xmm6, %xmm0
	vmulsd	%xmm0, %xmm5, %xmm5
	vmulsd	%xmm0, %xmm4, %xmm4
	vaddsd	96(%rsp), %xmm5, %xmm5
	vmulsd	%xmm0, %xmm2, %xmm2
	vaddsd	64(%rsp), %xmm4, %xmm4
	vaddsd	32(%rsp), %xmm2, %xmm2
	vmovsd	%xmm5, 96(%rsp)
	vmovsd	%xmm4, 64(%rsp)
	vmovsd	%xmm2, 32(%rsp)
	cmpl	%ebp, %esi
	jle	.L31
	vmovsd	8(%r8,%r10,8), %xmm8
	vmovsd	8(%rcx,%r10,8), %xmm7
	addl	$2, %ebx
	vmovsd	8(%rdx,%r10,8), %xmm6
	vsubsd	%xmm13, %xmm8, %xmm8
	vsubsd	%xmm14, %xmm7, %xmm7
	vsubsd	%xmm1, %xmm6, %xmm6
	vmulsd	%xmm7, %xmm7, %xmm9
	vmulsd	%xmm8, %xmm8, %xmm0
	vaddsd	%xmm9, %xmm0, %xmm0
	vmulsd	%xmm6, %xmm6, %xmm9
	vaddsd	%xmm9, %xmm0, %xmm0
	vmovsd	.LC5(%rip), %xmm9
	vaddsd	%xmm3, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm9, %xmm0
	vmulsd	8(%r9,%r10,8), %xmm0, %xmm9
	vmulsd	%xmm0, %xmm9, %xmm9
	vmulsd	%xmm0, %xmm9, %xmm0
	vmulsd	%xmm0, %xmm8, %xmm8
	vmulsd	%xmm0, %xmm7, %xmm7
	vmulsd	%xmm0, %xmm6, %xmm6
	vaddsd	%xmm5, %xmm8, %xmm8
	vaddsd	%xmm4, %xmm7, %xmm7
	vaddsd	%xmm2, %xmm6, %xmm6
	vmovsd	%xmm8, 96(%rsp)
	vmovsd	%xmm7, 64(%rsp)
	vmovsd	%xmm6, 32(%rsp)
	cmpl	%ebx, %esi
	jle	.L31
	vmovsd	16(%r8,%r10,8), %xmm2
	vmovsd	16(%rcx,%r10,8), %xmm4
	vmovsd	16(%rdx,%r10,8), %xmm0
	vsubsd	%xmm13, %xmm2, %xmm2
	vsubsd	%xmm14, %xmm4, %xmm4
	vsubsd	%xmm1, %xmm0, %xmm1
	vmulsd	%xmm4, %xmm4, %xmm5
	vmulsd	%xmm2, %xmm2, %xmm0
	vaddsd	%xmm5, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm5
	vaddsd	%xmm5, %xmm0, %xmm0
	vmovsd	.LC5(%rip), %xmm5
	vaddsd	%xmm3, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm5, %xmm0
	vmulsd	16(%r9,%r10,8), %xmm0, %xmm5
	vmulsd	%xmm0, %xmm5, %xmm5
	vmulsd	%xmm0, %xmm5, %xmm0
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm4, %xmm4
	vmulsd	%xmm0, %xmm1, %xmm1
	vaddsd	%xmm8, %xmm2, %xmm2
	vaddsd	%xmm7, %xmm4, %xmm4
	vaddsd	%xmm6, %xmm1, %xmm1
	vmovsd	%xmm2, 96(%rsp)
	vmovsd	%xmm4, 64(%rsp)
	vmovsd	%xmm1, 32(%rsp)
.L31:
	vxorpd	%xmm0, %xmm0, %xmm0
	vaddsd	32(%rsp), %xmm0, %xmm1
	vaddsd	64(%rsp), %xmm0, %xmm2
	vaddsd	40(%rsp), %xmm1, %xmm1
	vaddsd	72(%rsp), %xmm2, %xmm2
	vaddsd	48(%rsp), %xmm1, %xmm1
	vaddsd	80(%rsp), %xmm2, %xmm2
	vaddsd	56(%rsp), %xmm1, %xmm1
	vaddsd	88(%rsp), %xmm2, %xmm2
	vaddsd	96(%rsp), %xmm0, %xmm0
	vaddsd	104(%rsp), %xmm0, %xmm0
	vaddsd	112(%rsp), %xmm0, %xmm0
	vaddsd	120(%rsp), %xmm0, %xmm0
	vmovsd	%xmm0, (%r15,%rax)
	vmovsd	%xmm2, (%r14,%rax)
	vmovsd	%xmm1, 0(%r13,%rax)
	addq	$8, %rax
	cmpq	%rax, 24(%rsp)
	jne	.L32
	vzeroupper
.L36:
	vmovaps	128(%rsp), %xmm6
	vmovaps	144(%rsp), %xmm7
	vmovaps	160(%rsp), %xmm8
	vmovaps	176(%rsp), %xmm9
	vmovaps	192(%rsp), %xmm10
	vmovaps	208(%rsp), %xmm11
	vmovaps	224(%rsp), %xmm12
	vmovaps	240(%rsp), %xmm13
	vmovaps	256(%rsp), %xmm14
	vmovaps	272(%rsp), %xmm15
	addq	$296, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L33:
	xorl	%ebx, %ebx
	jmp	.L29
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC7:
	.ascii "cannot create std::vector larger than max_size()\0"
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB8:
	.text
.LHOTB8:
	.align 2
	.p2align 4
	.def	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0:
.LFB3702:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rdx, %rax
	movq	%rcx, %rbx
	shrq	$60, %rax
	jne	.L44
	testq	%rdx, %rdx
	je	.L45
	leaq	0(,%rdx,8), %r8
	movq	%rdx, 72(%rsp)
	movq	%r8, %rcx
	movq	%r8, 32(%rsp)
	call	_Znwy
	movq	32(%rsp), %r8
	movq	%rax, (%rbx)
	leaq	8(%rax), %rcx
	leaq	(%rax,%r8), %r10
	movq	$0x000000000, (%rax)
	movq	%r10, 16(%rbx)
	cmpq	$1, 72(%rsp)
	je	.L40
	subq	$8, %r8
	xorl	%edx, %edx
	movq	%r10, 40(%rsp)
	movq	%rax, 32(%rsp)
	call	memset
	movq	40(%rsp), %r10
	leaq	-8(%r10,%rax), %rcx
	subq	32(%rsp), %rcx
.L40:
	movq	%rcx, 8(%rbx)
	addq	$48, %rsp
	popq	%rbx
	ret
.L45:
	xorl	%eax, %eax
	movq	%rax, (%rcx)
	movq	%rax, 16(%rcx)
	xorl	%ecx, %ecx
	jmp	.L40
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold
	.seh_stackalloc	56
	.seh_savereg	%rbx, 48
	.seh_endprologue
_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold:
.L44:
	leaq	.LC7(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE8:
	.text
.LHOTE8:
	.section .rdata,"dr"
	.align 8
.LC9:
	.ascii "usage: nbody [--n N] [--steps S] [--dt DT] [--eps EPS] [--seed SEED]\12             [--threads T] [--kernel full|sym-seq|sym-race|sym-atomic|sym-private]\12             [--out state.bin] [--energy]\12\0"
	.text
	.align 2
	.p2align 4
	.def	_ZZ4mainENKUlvE_clEv.part.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZZ4mainENKUlvE_clEv.part.0
_ZZ4mainENKUlvE_clEv.part.0:
.LFB3698:
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	$2, %ecx
	call	*__imp___acrt_iob_func(%rip)
	leaq	.LC9(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC12:
	.ascii "basic_string: construction from null is not valid\0"
.LC13:
	.ascii "--n\0"
.LC14:
	.ascii "--steps\0"
.LC15:
	.ascii "--eps\0"
.LC16:
	.ascii "--seed\0"
.LC17:
	.ascii "--out\0"
	.align 8
.LC21:
	.ascii "kernel '%s' not available in this build\12\0"
.LC22:
	.ascii "wb\0"
.LC23:
	.ascii "cannot write %s\12\0"
.LC24:
	.ascii "simd\0"
	.align 8
.LC25:
	.ascii "{\"variant\":\"%s\",\"kernel\":\"%s\",\"n\":%d,\"steps\":%d,\"threads\":%d,\"t_total\":%.6f,\"t_force\":%.6f,\"t_update\":%.6f,\"interactions\":%.0f,\"checksum\":%.17g\0"
	.align 8
.LC26:
	.ascii ",\"e0\":%.17g,\"e1\":%.17g,\"p0\":[%.6e,%.6e,%.6e],\"p1\":[%.6e,%.6e,%.6e]\0"
.LC27:
	.ascii "}\12\0"
.LC28:
	.ascii "--threads\0"
	.section	.text.unlikely,"x"
.LCOLDB31:
	.section	.text.startup,"x"
.LHOTB31:
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB2885:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$984, %rsp
	.seh_stackalloc	984
	vmovaps	%xmm6, 816(%rsp)
	.seh_savexmm	%xmm6, 816
	vmovaps	%xmm7, 832(%rsp)
	.seh_savexmm	%xmm7, 832
	vmovaps	%xmm8, 848(%rsp)
	.seh_savexmm	%xmm8, 848
	vmovaps	%xmm9, 864(%rsp)
	.seh_savexmm	%xmm9, 864
	vmovaps	%xmm10, 880(%rsp)
	.seh_savexmm	%xmm10, 880
	vmovaps	%xmm11, 896(%rsp)
	.seh_savexmm	%xmm11, 896
	vmovaps	%xmm12, 912(%rsp)
	.seh_savexmm	%xmm12, 912
	vmovaps	%xmm13, 928(%rsp)
	.seh_savexmm	%xmm13, 928
	vmovaps	%xmm14, 944(%rsp)
	.seh_savexmm	%xmm14, 944
	vmovaps	%xmm15, 960(%rsp)
	.seh_savexmm	%xmm15, 960
	.seh_endprologue
	movl	%ecx, %esi
	movq	%rdx, %rdi
	call	__main
	leaq	432(%rsp), %rax
	movl	$1819047270, 432(%rsp)
	vmovsd	.LC10(%rip), %xmm11
	movq	%rax, 416(%rsp)
	leaq	464(%rsp), %rax
	vmovsd	.LC11(%rip), %xmm12
	movb	$0, 436(%rsp)
	movq	$4, 424(%rsp)
	movq	%rax, 448(%rsp)
	movb	$0, 464(%rsp)
	movq	$0, 456(%rsp)
	movb	$0, 239(%rsp)
	movq	$20261018, 184(%rsp)
	movl	$100, 232(%rsp)
	movl	$1024, 160(%rsp)
	cmpl	$1, %esi
	jle	.L175
	leaq	560(%rsp), %rax
	movl	$1, %ebx
	leaq	576(%rsp), %rbp
	movq	%rax, 96(%rsp)
	.p2align 4
	.p2align 3
.L90:
	movslq	%ebx, %r12
	movq	%rbp, 560(%rsp)
	movq	(%rdi,%r12,8), %r14
	testq	%r14, %r14
	je	.L305
	movq	%r14, %rcx
	call	strlen
	movq	%rax, 480(%rsp)
	movq	%rax, %r13
	cmpq	$15, %rax
	ja	.L327
	cmpq	$1, %rax
	jne	.L52
	movzbl	(%r14), %eax
	movb	$0, 577(%rsp)
	movq	$1, 568(%rsp)
	movb	%al, 576(%rsp)
.L53:
	movl	$2, %ecx
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
.LEHB0:
	call	*__imp___acrt_iob_func(%rip)
	leaq	.LC9(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE0:
	movq	96(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, 160(%rsp)
	.p2align 4
	.p2align 3
.L88:
	movq	448(%rsp), %rcx
	leaq	464(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L150
	movq	464(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L150:
	movq	416(%rsp), %rcx
	leaq	432(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L47
	movq	432(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L47:
	vmovaps	816(%rsp), %xmm6
	movl	160(%rsp), %eax
	vmovaps	832(%rsp), %xmm7
	vmovaps	848(%rsp), %xmm8
	vmovaps	864(%rsp), %xmm9
	vmovaps	880(%rsp), %xmm10
	vmovaps	896(%rsp), %xmm11
	vmovaps	912(%rsp), %xmm12
	vmovaps	928(%rsp), %xmm13
	vmovaps	944(%rsp), %xmm14
	vmovaps	960(%rsp), %xmm15
	addq	$984, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4,,10
	.p2align 3
.L52:
	testq	%rax, %rax
	jne	.L328
	xorl	%eax, %eax
	movb	$0, 576(%rsp)
	movq	%rax, 568(%rsp)
	jmp	.L53
	.p2align 4,,10
	.p2align 3
.L327:
	movq	96(%rsp), %rcx
	xorl	%r8d, %r8d
	leaq	480(%rsp), %rdx
.LEHB1:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE1:
	movq	%rax, 560(%rsp)
	movq	%rax, %rcx
	movq	480(%rsp), %rax
	movq	%rax, 576(%rsp)
.L51:
	movq	%r14, %rdx
	movq	%r13, %r8
	call	memcpy
	movq	480(%rsp), %rax
	movq	560(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 568(%rsp)
	cmpq	$3, %rax
	je	.L329
	cmpq	$7, %rax
	je	.L330
	cmpq	$4, %rax
	je	.L331
	cmpq	$5, %rax
	jne	.L332
	movq	560(%rsp), %rcx
	cmpl	$1885678893, (%rcx)
	je	.L333
.L72:
	movl	$5, %r8d
	leaq	.LC17(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L53
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L334
	movq	8(%rdi,%r12,8), %r14
	leaq	448(%rsp), %r13
	leaq	416(%rsp), %r12
	movq	%r14, %rcx
	call	strlen
	movq	%r14, %r9
	xorl	%edx, %edx
	movq	%r13, %rcx
	movq	%rax, 32(%rsp)
	movq	456(%rsp), %r8
.LEHB2:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE2:
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L329:
	movq	560(%rsp), %rax
	cmpw	$11565, (%rax)
	jne	.L53
	cmpb	$110, 2(%rax)
	jne	.L53
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L335
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	movl	%eax, 160(%rsp)
.L61:
	movq	560(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L89
.L172:
	movq	576(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L89:
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jl	.L90
.L48:
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	616(%rsp), %rsi
	leaq	640(%rsp), %rax
	movl	160(%rsp), %edi
	vmovq	%rsi, %xmm2
	xorl	%r12d, %r12d
	xorl	%r14d, %r14d
	vmovdqu	%ymm0, 568(%rsp)
	vmovdqu	%ymm0, 600(%rsp)
	leaq	592(%rsp), %rdx
	leaq	480(%rsp), %rbx
	vmovdqu	%ymm0, 632(%rsp)
	vmovdqu	%ymm0, 664(%rsp)
	vmovdqu	%ymm0, 696(%rsp)
	vmovdqu	%ymm0, 728(%rsp)
	vmovdqu	%ymm0, 760(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, 792(%rsp)
	vpinsrq	$1, %rax, %xmm2, %xmm0
	leaq	568(%rsp), %rax
	vmovq	%rax, %xmm2
	leaq	712(%rsp), %rax
	movl	%edi, 560(%rsp)
	vmovq	%rax, %xmm5
	leaq	736(%rsp), %rax
	vpinsrq	$1, %rdx, %xmm2, %xmm2
	vpinsrq	$1, %rax, %xmm5, %xmm1
	vinserti128	$0x1, %xmm0, %ymm2, %ymm0
	leaq	664(%rsp), %rax
	vmovdqa	%xmm2, 272(%rsp)
	vmovdqu	%ymm0, 480(%rsp)
	vmovq	%rax, %xmm2
	leaq	688(%rsp), %rax
	vpinsrq	$1, %rax, %xmm2, %xmm0
	leaq	760(%rsp), %rax
	vinserti128	$0x1, %xmm1, %ymm0, %ymm0
	vmovq	%rax, %xmm5
	leaq	784(%rsp), %rax
	vmovdqu	%ymm0, 512(%rsp)
	vpinsrq	$1, %rax, %xmm5, %xmm0
	movslq	%edi, %rax
	movabsq	$1152921504606846975, %rdi
	movq	%rax, 168(%rsp)
	leaq	0(,%rax,8), %r9
	leaq	-1(%rax), %rbp
	vmovdqa	%xmm0, 544(%rsp)
	vzeroupper
	jmp	.L98
	.p2align 4,,10
	.p2align 3
.L336:
	cmpq	%rdx, %rdi
	jb	.L306
	movq	%r9, %rcx
	movq	%r9, 128(%rsp)
.LEHB3:
	call	_Znwy
	movq	128(%rsp), %r8
	movq	%rax, %rcx
	xorl	%edx, %edx
	call	memset
	movq	128(%rsp), %r9
	movq	%rax, 0(%r13)
	leaq	(%rax,%r9), %rcx
	movq	%rcx, 8(%r13)
	movq	%rcx, 16(%r13)
	testq	%r12, %r12
	je	.L93
	movq	%rsi, %rdx
	movq	%r12, %rcx
	call	_ZdlPvy
	movq	128(%rsp), %r9
.L93:
	addq	$8, %rbx
	cmpq	%rbx, 96(%rsp)
	je	.L97
.L337:
	movq	(%rbx), %rax
	movq	8(%rax), %r14
	movq	(%rax), %r12
.L98:
	movq	(%rbx), %r13
	movq	168(%rsp), %rdx
	movq	16(%r13), %rsi
	subq	%r12, %rsi
	movq	%rsi, %rax
	sarq	$3, %rax
	cmpq	%rdx, %rax
	jb	.L336
	movq	%r14, %r8
	subq	%r12, %r8
	movq	%r8, %rsi
	sarq	$3, %rsi
	cmpq	168(%rsp), %rsi
	jnb	.L94
	cmpq	%r12, %r14
	je	.L95
	xorl	%edx, %edx
	movq	%r12, %rcx
	movq	%r9, 128(%rsp)
	call	memset
	movq	128(%rsp), %r9
.L95:
	movq	%rbp, %r12
	xorl	%edx, %edx
	movq	%r14, %rcx
	movq	%r9, 128(%rsp)
	subq	%rsi, %r12
	addq	$8, %rbx
	leaq	8(,%r12,8), %r8
	call	memset
	leaq	8(%r14,%r12,8), %rax
	movq	128(%rsp), %r9
	movq	%rax, 8(%r13)
	cmpq	%rbx, 96(%rsp)
	jne	.L337
.L97:
	movq	592(%rsp), %rdi
	vmulsd	%xmm11, %xmm11, %xmm11
	movq	184(%rsp), %rax
	vxorps	%xmm15, %xmm15, %xmm15
	movq	568(%rsp), %r10
	movq	664(%rsp), %r11
	movq	%rdi, 224(%rsp)
	movq	616(%rsp), %rdi
	movq	%rax, _ZL8sm_state(%rip)
	movq	688(%rsp), %rsi
	movq	%rdi, 176(%rsp)
	movl	160(%rsp), %edi
	movq	712(%rsp), %rbx
	testl	%edi, %edi
	jle	.L99
	vmovsd	.LC5(%rip), %xmm5
	vcvtsi2sdl	%edi, %xmm15, %xmm0
	movabsq	$-7046029254386353131, %rbp
	movq	640(%rsp), %r13
	vmovsd	.LC18(%rip), %xmm1
	vmovsd	.LC2(%rip), %xmm4
	leaq	(%rax,%rbp), %rdx
	xorl	%eax, %eax
	vdivsd	%xmm0, %xmm5, %xmm5
	vmovsd	.LC19(%rip), %xmm3
	movabsq	$-4658895280553007687, %r14
	movabsq	$-7723592293110705685, %r8
	movabsq	$8709371129873690708, %r15
	movabsq	$-5382687378899015554, %rdi
	.p2align 4
	.p2align 3
.L100:
	movq	%rdx, %r12
	shrq	$30, %r12
	xorq	%rdx, %r12
	imulq	%r14, %r12
	movq	%r12, %rcx
	shrq	$27, %rcx
	xorq	%r12, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r12
	shrq	$31, %r12
	xorq	%rcx, %r12
	leaq	(%rdx,%rbp), %rcx
	shrq	$11, %r12
	vcvtsi2sdq	%r12, %xmm15, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %r12
	shrq	$30, %r12
	xorq	%rcx, %r12
	imulq	%r14, %r12
	vmovsd	%xmm0, (%r10,%rax)
	movq	%r12, %rcx
	shrq	$27, %rcx
	xorq	%r12, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r12
	shrq	$31, %r12
	xorq	%rcx, %r12
	movq	224(%rsp), %rcx
	shrq	$11, %r12
	vcvtsi2sdq	%r12, %xmm15, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	movabsq	$4354685564936845354, %rcx
	addq	%rdx, %rcx
	movq	%rcx, %r12
	shrq	$30, %r12
	xorq	%rcx, %r12
	imulq	%r14, %r12
	movq	%r12, %rcx
	shrq	$27, %rcx
	xorq	%r12, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r12
	shrq	$31, %r12
	xorq	%rcx, %r12
	movq	176(%rsp), %rcx
	shrq	$11, %r12
	vcvtsi2sdq	%r12, %xmm15, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	movabsq	$-2691343689449507777, %rcx
	addq	%rdx, %rcx
	movq	%rcx, %r12
	shrq	$30, %r12
	xorq	%rcx, %r12
	imulq	%r14, %r12
	movq	%r12, %rcx
	shrq	$27, %rcx
	xorq	%r12, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r12
	shrq	$31, %r12
	xorq	%rcx, %r12
	leaq	(%rdx,%r15), %rcx
	shrq	$11, %r12
	vcvtsi2sdq	%r12, %xmm15, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %r12
	shrq	$30, %r12
	xorq	%rcx, %r12
	imulq	%r14, %r12
	vsubsd	%xmm4, %xmm0, %xmm0
	movq	%r12, %rcx
	shrq	$27, %rcx
	vmulsd	%xmm3, %xmm0, %xmm0
	xorq	%r12, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r12
	shrq	$31, %r12
	vmovsd	%xmm0, (%r11,%rax)
	xorq	%rcx, %r12
	movabsq	$1663341875487337577, %rcx
	addq	%rdx, %rcx
	shrq	$11, %r12
	addq	%rdi, %rdx
	vcvtsi2sdq	%r12, %xmm15, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %r12
	shrq	$30, %r12
	xorq	%rcx, %r12
	imulq	%r14, %r12
	vsubsd	%xmm4, %xmm0, %xmm0
	movq	%r12, %rcx
	shrq	$27, %rcx
	vmulsd	%xmm3, %xmm0, %xmm0
	xorq	%r12, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r12
	shrq	$31, %r12
	vmovsd	%xmm0, (%rsi,%rax)
	xorq	%rcx, %r12
	shrq	$11, %r12
	vcvtsi2sdq	%r12, %xmm15, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm4, %xmm0, %xmm0
	vmulsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%rbx,%rax)
	vmovsd	%xmm5, 0(%r13,%rax)
	addq	$8, %rax
	cmpq	%r9, %rax
	jne	.L100
	movl	160(%rsp), %eax
	movq	184(%rsp), %rdx
	subl	$1, %eax
	addq	%rdi, %rdx
	imulq	%rax, %rdi
	vmovsd	%xmm0, (%rbx,%rax,8)
	vmovsd	%xmm5, 0(%r13,%rax,8)
	addq	%rdx, %rdi
	movq	%rdi, _ZL8sm_state(%rip)
	cmpb	$0, 239(%rsp)
	jne	.L104
.L102:
	vxorpd	%xmm10, %xmm10, %xmm10
	vmovapd	%xmm10, %xmm9
	vmovapd	%xmm10, %xmm8
	vmovsd	%xmm10, 240(%rsp)
.L103:
	movq	168(%rsp), %r14
	leaq	320(%rsp), %rcx
	movq	%r11, 200(%rsp)
	movq	%r10, 192(%rsp)
	movq	736(%rsp), %rdi
	movq	%r14, %rdx
	movq	%r9, 184(%rsp)
	movq	760(%rsp), %r15
	movq	$0, 320(%rsp)
	movq	784(%rsp), %rbp
	movq	$0, 336(%rsp)
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE3:
	movq	336(%rsp), %rax
	movq	%r14, %rdx
	leaq	352(%rsp), %rcx
	movq	$0, 352(%rsp)
	movq	$0, 368(%rsp)
	movq	320(%rsp), %r12
	movq	%rax, 288(%rsp)
.LEHB4:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE4:
	movq	368(%rsp), %rax
	movq	%r14, %rdx
	leaq	384(%rsp), %rcx
	movq	$0, 384(%rsp)
	movq	$0, 400(%rsp)
	movq	352(%rsp), %r13
	movq	%rax, 264(%rsp)
.LEHB5:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE5:
	movq	400(%rsp), %rax
	movq	384(%rsp), %r14
	movq	%rax, 256(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	%rax, 248(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	416(%rsp), %r8
	movq	%rax, 128(%rsp)
	cmpq	$4, 424(%rsp)
	je	.L338
.L108:
	movq	%r8, 160(%rsp)
	movl	$2, %ecx
.LEHB6:
	call	*__imp___acrt_iob_func(%rip)
.L324:
	movq	160(%rsp), %r8
	leaq	.LC21(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
	.p2align 4,,10
	.p2align 3
.L330:
	movq	560(%rsp), %rax
	cmpl	$1953705261, (%rax)
	jne	.L53
	cmpl	$1936745844, 3(%rax)
	jne	.L53
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L339
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	movl	%eax, 232(%rsp)
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L94:
	cmpq	$0, 168(%rsp)
	je	.L96
	movq	%r9, %r8
	movq	%r12, %rcx
	xorl	%edx, %edx
	movq	%r9, 128(%rsp)
	call	memset
	movq	128(%rsp), %r9
	addq	%r9, %r12
.L96:
	cmpq	%r14, %r12
	je	.L93
	movq	%r12, 8(%r13)
	jmp	.L93
	.p2align 4,,10
	.p2align 3
.L331:
	movq	560(%rsp), %rax
	cmpl	$1952722221, (%rax)
	jne	.L53
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L340
	movq	8(%rdi,%r12,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm12
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L332:
	cmpq	$6, %rax
	je	.L76
	cmpq	$9, %rax
	jne	.L341
	movq	560(%rsp), %rcx
	movl	$9, %r8d
	leaq	.LC28(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L53
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L342
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	jmp	.L61
	.p2align 4,,10
	.p2align 3
.L76:
	movq	560(%rsp), %rax
	cmpl	$1702047021, (%rax)
	jne	.L53
	cmpw	$25701, 4(%rax)
	jne	.L53
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L343
	movq	8(%rdi,%r12,8), %rcx
	movl	$10, %r8d
	xorl	%edx, %edx
	call	strtoull
	movq	%rax, 184(%rsp)
	jmp	.L61
.L333:
	cmpb	$115, 4(%rcx)
	jne	.L72
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L344
	movq	8(%rdi,%r12,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm11
	jmp	.L61
.L338:
	cmpl	$1819047270, (%r8)
	jne	.L108
	movq	96(%rsp), %rcx
	vmovapd	%xmm11, %xmm1
	call	_ZL11forces_fullR6Systemd
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	vmovsd	.LC20(%rip), %xmm7
	subq	128(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm15, %xmm0
	movl	232(%rsp), %r10d
	vmovsd	.LC2(%rip), %xmm13
	vdivsd	%xmm7, %xmm0, %xmm14
	vxorpd	%xmm0, %xmm0, %xmm0
	movq	184(%rsp), %r9
	movq	200(%rsp), %r11
	testl	%r10d, %r10d
	vmovapd	%xmm0, %xmm6
	movq	192(%rsp), %r10
	vaddsd	%xmm0, %xmm14, %xmm14
	jle	.L110
	movl	$0, 128(%rsp)
	movq	%r9, 216(%rsp)
	movq	%r14, 200(%rsp)
	movq	224(%rsp), %r14
	movq	%r12, 184(%rsp)
	movq	%rbx, %r12
	movq	%r11, %rbx
	movq	%r13, 192(%rsp)
	movq	%r10, %r13
	.p2align 4
	.p2align 3
.L109:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movl	160(%rsp), %r9d
	movq	%rax, 208(%rsp)
	testl	%r9d, %r9d
	jle	.L325
	movq	184(%rsp), %r10
	movq	192(%rsp), %r11
	xorl	%eax, %eax
	movq	216(%rsp), %r9
	movq	200(%rsp), %r8
	movq	176(%rsp), %rdx
	.p2align 4
	.p2align 3
.L112:
	vmulsd	(%rdi,%rax), %xmm13, %xmm0
	vmulsd	(%rbx,%rax), %xmm12, %xmm1
	vmulsd	%xmm12, %xmm0, %xmm0
	vmulsd	%xmm12, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	0(%r13,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, 0(%r13,%rax)
	vmulsd	(%r15,%rax), %xmm13, %xmm0
	vmulsd	(%rsi,%rax), %xmm12, %xmm1
	vmulsd	%xmm12, %xmm0, %xmm0
	vmulsd	%xmm12, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	(%r14,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%r14,%rax)
	vmulsd	0(%rbp,%rax), %xmm13, %xmm0
	vmulsd	(%r12,%rax), %xmm12, %xmm1
	vmulsd	%xmm12, %xmm0, %xmm0
	vmulsd	%xmm12, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	(%rdx,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%rdx,%rax)
	vmovsd	(%rdi,%rax), %xmm0
	vmovsd	%xmm0, (%r10,%rax)
	vmovsd	(%r15,%rax), %xmm0
	vmovsd	%xmm0, (%r11,%rax)
	vmovsd	0(%rbp,%rax), %xmm0
	vmovsd	%xmm0, (%r8,%rax)
	addq	$8, %rax
	cmpq	%rax, %r9
	jne	.L112
.L325:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	208(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm15, %xmm0
	vdivsd	%xmm7, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm6, %xmm6
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	416(%rsp), %rcx
	movq	%rax, 208(%rsp)
	movq	424(%rsp), %rax
	cmpq	$4, %rax
	je	.L345
.L113:
	movq	%rcx, 160(%rsp)
	movq	184(%rsp), %r12
	movl	$2, %ecx
	movq	192(%rsp), %r13
	movq	200(%rsp), %r14
	call	*__imp___acrt_iob_func(%rip)
	jmp	.L324
	.p2align 4,,10
	.p2align 3
.L345:
	cmpl	$1819047270, (%rcx)
	jne	.L113
	movq	96(%rsp), %rcx
	vmovapd	%xmm11, %xmm1
	call	_ZL11forces_fullR6Systemd
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	208(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm15, %xmm0
	vdivsd	%xmm7, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm14, %xmm14
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movl	160(%rsp), %r8d
	movq	%rax, 208(%rsp)
	xorl	%eax, %eax
	testl	%r8d, %r8d
	jle	.L115
	movq	184(%rsp), %r10
	movq	192(%rsp), %r11
	movq	216(%rsp), %r9
	movq	200(%rsp), %r8
	.p2align 4
	.p2align 3
.L114:
	vmovsd	(%r10,%rax), %xmm0
	vaddsd	(%rdi,%rax), %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vmulsd	%xmm12, %xmm0, %xmm0
	vaddsd	(%rbx,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%rbx,%rax)
	vmovsd	(%r11,%rax), %xmm0
	vaddsd	(%r15,%rax), %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vmulsd	%xmm12, %xmm0, %xmm0
	vaddsd	(%rsi,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%rsi,%rax)
	vmovsd	(%r8,%rax), %xmm0
	vaddsd	0(%rbp,%rax), %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vmulsd	%xmm12, %xmm0, %xmm0
	vaddsd	(%r12,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%r12,%rax)
	addq	$8, %rax
	cmpq	%rax, %r9
	jne	.L114
.L115:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	208(%rsp), %rax
	addl	$1, 128(%rsp)
	vcvtsi2sdq	%rax, %xmm15, %xmm0
	vdivsd	%xmm7, %xmm0, %xmm0
	movl	232(%rsp), %edx
	vaddsd	%xmm0, %xmm6, %xmm6
	cmpl	%edx, 128(%rsp)
	jne	.L109
	movq	%r13, %r10
	movq	%rbx, %r11
	movq	%r12, %rbx
	movq	200(%rsp), %r14
	movq	192(%rsp), %r13
	movq	184(%rsp), %r12
.L110:
	movq	%r11, 184(%rsp)
	movq	%r10, 128(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	cmpb	$0, 239(%rsp)
	movq	456(%rsp), %rdx
	movq	%rax, 208(%rsp)
	movq	640(%rsp), %rax
	movq	128(%rsp), %r10
	movq	184(%rsp), %r11
	movq	%rax, 200(%rsp)
	jne	.L346
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovapd	%xmm11, %xmm12
	vmovapd	%xmm11, %xmm13
	vmovsd	%xmm11, 216(%rsp)
	testq	%rdx, %rdx
	jne	.L124
.L127:
	movl	160(%rsp), %eax
	vxorpd	%xmm0, %xmm0, %xmm0
	leal	-1(%rax), %r8d
	testl	%eax, %eax
	jle	.L125
.L131:
	cmpl	$2, %r8d
	jbe	.L183
.L126:
	movl	160(%rsp), %ecx
	movq	224(%rsp), %r8
	xorl	%eax, %eax
	vxorpd	%xmm0, %xmm0, %xmm0
	movq	176(%rsp), %r9
	shrl	$2, %ecx
	movl	%ecx, %edx
	salq	$5, %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L134:
	vmovupd	(%r10,%rax), %ymm1
	vaddpd	(%r8,%rax), %ymm1, %ymm1
	vaddpd	(%r9,%rax), %ymm1, %ymm1
	addq	$32, %rax
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm3
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm0, %xmm3, %xmm3
	vaddsd	%xmm3, %xmm1, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	cmpq	%rdx, %rax
	jne	.L134
	sall	$2, %ecx
	movl	%ecx, %eax
	cmpl	%ecx, 160(%rsp)
	je	.L321
.L133:
	movl	160(%rsp), %edx
	subl	%ecx, %edx
	cmpl	$1, %edx
	je	.L135
	movq	224(%rsp), %r9
	vmovupd	(%r10,%rcx,8), %xmm1
	vaddpd	(%r9,%rcx,8), %xmm1, %xmm1
	movq	176(%rsp), %r9
	vaddpd	(%r9,%rcx,8), %xmm1, %xmm1
	movl	%edx, %ecx
	andl	$-2, %ecx
	andb	$1, %dl
	vaddsd	%xmm0, %xmm1, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	je	.L321
	addl	%ecx, %eax
.L135:
	movq	224(%rsp), %rdx
	vmovsd	(%rdx,%rax,8), %xmm1
	movq	176(%rsp), %rdx
	vaddsd	(%r10,%rax,8), %xmm1, %xmm1
	vaddsd	(%rdx,%rax,8), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vzeroupper
.L125:
	movq	208(%rsp), %rax
	subq	248(%rsp), %rax
	vmovsd	%xmm0, 80(%rsp)
	leaq	.LC25(%rip), %rcx
	vcvtsi2sdq	%rax, %xmm15, %xmm2
	vdivsd	%xmm7, %xmm2, %xmm2
	movl	232(%rsp), %edx
	movl	160(%rsp), %r9d
	movl	$1, 40(%rsp)
	movq	416(%rsp), %r8
	vcvtsi2sdl	%edx, %xmm15, %xmm0
	vcvtsi2sdl	%r9d, %xmm15, %xmm1
	movl	%edx, 32(%rsp)
	vaddsd	.LC5(%rip), %xmm0, %xmm0
	vmovsd	%xmm6, 64(%rsp)
	leaq	.LC24(%rip), %rdx
	vmovsd	%xmm14, 56(%rsp)
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%r11, 128(%rsp)
	movq	%r10, 96(%rsp)
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, 72(%rsp)
	vmovsd	%xmm2, 48(%rsp)
	call	__mingw_printf
	cmpb	$0, 239(%rsp)
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
	je	.L136
	vmovsd	%xmm13, 64(%rsp)
	vmovapd	%xmm8, %xmm3
	vmovsd	216(%rsp), %xmm2
	vmovsd	240(%rsp), %xmm1
	vmovsd	%xmm12, 56(%rsp)
	vmovq	%xmm8, %r9
	leaq	.LC26(%rip), %rcx
	vmovsd	%xmm11, 48(%rsp)
	vmovq	%xmm2, %r8
	vmovq	%xmm1, %rdx
	vmovsd	%xmm10, 40(%rsp)
	vmovsd	%xmm9, 32(%rsp)
	movq	%r11, 96(%rsp)
	movq	%r10, 160(%rsp)
	call	__mingw_printf
	movq	96(%rsp), %r11
	movq	160(%rsp), %r10
.L136:
	leaq	.LC27(%rip), %rcx
	movq	%r11, 128(%rsp)
	movq	%r10, 96(%rsp)
	call	__mingw_printf
	movl	$0, 160(%rsp)
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
.L132:
	testq	%r14, %r14
	je	.L137
	movq	256(%rsp), %rdx
	movq	%r14, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r14, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L137:
	testq	%r13, %r13
	je	.L138
	movq	264(%rsp), %rdx
	movq	%r13, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r13, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L138:
	testq	%r12, %r12
	je	.L139
	movq	288(%rsp), %rdx
	movq	%r12, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r12, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L139:
	testq	%rbp, %rbp
	je	.L140
	movq	800(%rsp), %rdx
	movq	%rbp, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rbp, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L140:
	testq	%r15, %r15
	je	.L141
	movq	776(%rsp), %rdx
	movq	%r15, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r15, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L141:
	testq	%rdi, %rdi
	je	.L142
	movq	752(%rsp), %rdx
	movq	%rdi, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rdi, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L142:
	testq	%rbx, %rbx
	je	.L143
	movq	728(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rbx, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L143:
	testq	%rsi, %rsi
	je	.L144
	movq	704(%rsp), %rdx
	movq	%rsi, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rsi, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L144:
	testq	%r11, %r11
	je	.L145
	movq	680(%rsp), %rdx
	movq	%r11, %rcx
	movq	%r10, 96(%rsp)
	subq	%r11, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L145:
	movq	200(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L146
	movq	656(%rsp), %rdx
	movq	%r10, 96(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L146:
	movq	176(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L147
	movq	632(%rsp), %rdx
	movq	%r10, 96(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L147:
	movq	224(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L148
	movq	608(%rsp), %rdx
	movq	%r10, 96(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L148:
	testq	%r10, %r10
	je	.L88
	movq	584(%rsp), %rdx
	movq	%r10, %rcx
	subq	%r10, %rdx
	call	_ZdlPvy
	jmp	.L88
.L321:
	vzeroupper
	jmp	.L125
.L346:
	movq	96(%rsp), %rcx
	vmovapd	%xmm11, %xmm1
	movq	%r11, 192(%rsp)
	movq	%r10, 184(%rsp)
	movq	%rdx, 128(%rsp)
	call	_ZL12total_energyRK6Systemd
	movl	160(%rsp), %eax
	movq	128(%rsp), %rdx
	movq	184(%rsp), %r10
	movq	192(%rsp), %r11
	vmovsd	%xmm0, 216(%rsp)
	testl	%eax, %eax
	jle	.L118
	leal	-1(%rax), %r8d
	cmpl	$2, %r8d
	jbe	.L179
	shrl	$2, %eax
	vxorpd	%xmm13, %xmm13, %xmm13
	movq	%r12, 96(%rsp)
	movq	200(%rsp), %r12
	movl	%eax, %ecx
	vmovapd	%xmm13, %xmm12
	vmovapd	%xmm13, %xmm11
	xorl	%eax, %eax
	movq	%rcx, %r9
	salq	$5, %rcx
	.p2align 4
	.p2align 3
.L120:
	vmovupd	(%r12,%rax), %ymm0
	vmulpd	(%r11,%rax), %ymm0, %ymm1
	vaddsd	%xmm1, %xmm11, %xmm11
	vunpckhpd	%xmm1, %xmm1, %xmm3
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm11, %xmm3, %xmm3
	vaddsd	%xmm3, %xmm1, %xmm11
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm11, %xmm11
	vmulpd	(%rsi,%rax), %ymm0, %ymm1
	vmulpd	(%rbx,%rax), %ymm0, %ymm0
	addq	$32, %rax
	vaddsd	%xmm1, %xmm12, %xmm12
	vunpckhpd	%xmm1, %xmm1, %xmm3
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm0, %xmm13, %xmm13
	vaddsd	%xmm12, %xmm3, %xmm3
	vaddsd	%xmm3, %xmm1, %xmm12
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm12, %xmm12
	vunpckhpd	%xmm0, %xmm0, %xmm1
	vextractf128	$0x1, %ymm0, %xmm0
	vaddsd	%xmm13, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm13
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm13, %xmm13
	cmpq	%rax, %rcx
	jne	.L120
	movq	96(%rsp), %r12
	leal	0(,%r9,4), %eax
	cmpl	160(%rsp), %eax
	je	.L121
	movl	%eax, 96(%rsp)
.L119:
	movl	160(%rsp), %ecx
	subl	%eax, %ecx
	cmpl	$1, %ecx
	je	.L122
	movq	200(%rsp), %r9
	vmovupd	(%r9,%rax,8), %xmm0
	vmulpd	(%r11,%rax,8), %xmm0, %xmm1
	vaddsd	%xmm11, %xmm1, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm3, %xmm11
	vmulpd	(%rsi,%rax,8), %xmm0, %xmm1
	vmulpd	(%rbx,%rax,8), %xmm0, %xmm0
	movl	%ecx, %eax
	andl	$-2, %eax
	andb	$1, %cl
	vaddsd	%xmm12, %xmm1, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm3, %xmm12
	vaddsd	%xmm13, %xmm0, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm13
	je	.L123
	addl	%eax, 96(%rsp)
.L122:
	movl	96(%rsp), %eax
	movq	200(%rsp), %rcx
	vmovsd	(%rcx,%rax,8), %xmm0
	vmulsd	(%r11,%rax,8), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm11, %xmm11
	vmulsd	(%rsi,%rax,8), %xmm0, %xmm1
	vmulsd	(%rbx,%rax,8), %xmm0, %xmm0
	vaddsd	%xmm1, %xmm12, %xmm12
	vaddsd	%xmm0, %xmm13, %xmm13
.L123:
	testq	%rdx, %rdx
	je	.L131
.L326:
	vzeroupper
.L124:
	movq	448(%rsp), %rcx
	leaq	.LC22(%rip), %rdx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	call	fopen
	testq	%rax, %rax
	movq	%rax, 192(%rsp)
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
	je	.L347
	leaq	616(%rsp), %rax
	movq	%r11, 296(%rsp)
	vmovdqa	272(%rsp), %xmm5
	leaq	316(%rsp), %rcx
	vmovq	%rax, %xmm2
	leaq	664(%rsp), %rax
	movq	%r10, 184(%rsp)
	movq	192(%rsp), %r9
	vpinsrq	$1, %rax, %xmm2, %xmm1
	movl	$1, %r8d
	movl	$4, %edx
	leaq	736(%rsp), %rax
	vinserti128	$0x1, %xmm1, %ymm5, %ymm1
	vmovdqu	%ymm1, 128(%rsp)
	vmovq	%rax, %xmm2
	leaq	760(%rsp), %rax
	vpinsrq	$1, %rax, %xmm2, %xmm3
	leaq	688(%rsp), %rax
	vmovq	%rax, %xmm5
	leaq	712(%rsp), %rax
	vpinsrq	$1, %rax, %xmm5, %xmm0
	movl	160(%rsp), %eax
	vinserti128	$0x1, %xmm3, %ymm0, %ymm0
	movl	%eax, 316(%rsp)
	vmovdqu	%ymm0, 96(%rsp)
	vzeroupper
	call	fwrite
	leaq	784(%rsp), %rax
	vmovdqu	96(%rsp), %ymm0
	vmovdqu	128(%rsp), %ymm1
	movq	%rax, 544(%rsp)
	leaq	480(%rsp), %rax
	movq	296(%rsp), %r11
	movq	%rax, 96(%rsp)
	movq	184(%rsp), %r10
	vmovdqu	%ymm1, 480(%rsp)
	vmovdqu	%ymm0, 512(%rsp)
	vzeroupper
	.p2align 4
	.p2align 3
.L130:
	movq	96(%rsp), %rax
	movq	192(%rsp), %r9
	movl	$8, %edx
	movq	%r11, 184(%rsp)
	movq	168(%rsp), %r8
	movq	%r10, 128(%rsp)
	movq	(%rax), %rax
	movq	(%rax), %rcx
	call	fwrite
	addq	$8, 96(%rsp)
	leaq	552(%rsp), %rdx
	cmpq	%rdx, 96(%rsp)
	movq	128(%rsp), %r10
	movq	184(%rsp), %r11
	jne	.L130
	movq	192(%rsp), %rcx
	movq	%r11, 128(%rsp)
	movq	%r10, 96(%rsp)
	call	fclose
.LEHE6:
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
	jmp	.L127
.L104:
	movq	96(%rsp), %rcx
	vmovapd	%xmm11, %xmm1
	movq	%r11, 192(%rsp)
	movq	%r10, 184(%rsp)
	movq	%r9, 128(%rsp)
	movl	%eax, 200(%rsp)
	call	_ZL12total_energyRK6Systemd
	cmpl	$2, 200(%rsp)
	movq	128(%rsp), %r9
	movq	184(%rsp), %r10
	movq	192(%rsp), %r11
	vmovsd	%xmm0, 240(%rsp)
	jbe	.L176
	movl	160(%rsp), %ecx
	vxorpd	%xmm10, %xmm10, %xmm10
	xorl	%eax, %eax
	vmovapd	%xmm10, %xmm9
	vmovapd	%xmm10, %xmm8
	shrl	$2, %ecx
	movl	%ecx, %edx
	salq	$5, %rdx
	.p2align 4
	.p2align 3
.L106:
	vmovupd	0(%r13,%rax), %ymm0
	vmulpd	(%r11,%rax), %ymm0, %ymm1
	vaddsd	%xmm1, %xmm8, %xmm8
	vunpckhpd	%xmm1, %xmm1, %xmm3
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm8, %xmm3, %xmm3
	vaddsd	%xmm3, %xmm1, %xmm8
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm8, %xmm8
	vmulpd	(%rsi,%rax), %ymm0, %ymm1
	vmulpd	(%rbx,%rax), %ymm0, %ymm0
	addq	$32, %rax
	vaddsd	%xmm1, %xmm9, %xmm9
	vunpckhpd	%xmm1, %xmm1, %xmm3
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm0, %xmm10, %xmm10
	vaddsd	%xmm9, %xmm3, %xmm3
	vaddsd	%xmm3, %xmm1, %xmm9
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm9, %xmm9
	vunpckhpd	%xmm0, %xmm0, %xmm1
	vextractf128	$0x1, %ymm0, %xmm0
	vaddsd	%xmm10, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm10
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm10, %xmm10
	cmpq	%rdx, %rax
	jne	.L106
	sall	$2, %ecx
	cmpl	160(%rsp), %ecx
	je	.L319
	movl	%ecx, %r8d
	vzeroupper
.L105:
	movl	160(%rsp), %eax
	subl	%ecx, %eax
	cmpl	$1, %eax
	je	.L107
	vmovupd	0(%r13,%rcx,8), %xmm0
	vmulpd	(%r11,%rcx,8), %xmm0, %xmm1
	movl	%eax, %edx
	andl	$-2, %edx
	vaddsd	%xmm8, %xmm1, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm3, %xmm8
	vmulpd	(%rsi,%rcx,8), %xmm0, %xmm1
	vmulpd	(%rbx,%rcx,8), %xmm0, %xmm0
	vaddsd	%xmm9, %xmm1, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm3, %xmm9
	vaddsd	%xmm10, %xmm0, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm10
	testb	$1, %al
	je	.L103
	addl	%edx, %r8d
.L107:
	movl	%r8d, %eax
	vmovsd	0(%r13,%rax,8), %xmm0
	vmulsd	(%r11,%rax,8), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm8, %xmm8
	vmulsd	(%rsi,%rax,8), %xmm0, %xmm1
	vmulsd	(%rbx,%rax,8), %xmm0, %xmm0
	vaddsd	%xmm1, %xmm9, %xmm9
	vaddsd	%xmm0, %xmm10, %xmm10
	jmp	.L103
.L121:
	testq	%rdx, %rdx
	je	.L126
	jmp	.L326
.L319:
	vzeroupper
	jmp	.L103
.L341:
	cmpq	$8, %rax
	jne	.L53
	movq	560(%rsp), %rcx
	movabsq	$7810770566350843181, %rdx
	movq	(%rcx), %rax
	cmpq	%rdx, %rax
	je	.L348
	movabsq	$8748086581159865645, %rdx
	cmpq	%rdx, %rax
	jne	.L53
	movb	$1, 239(%rsp)
	cmpq	%rbp, %rcx
	jne	.L172
	jmp	.L89
.L348:
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L349
	movq	8(%rdi,%r12,8), %r14
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	movq	%r14, %rcx
	call	strlen
	movq	%r14, %r9
	xorl	%edx, %edx
	movq	%r12, %rcx
	movq	%rax, 32(%rsp)
	movq	424(%rsp), %r8
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE7:
	jmp	.L61
.L99:
	cmpb	$0, 239(%rsp)
	je	.L102
	movq	96(%rsp), %rcx
	vmovapd	%xmm11, %xmm1
	movq	%r11, 192(%rsp)
	movq	%r10, 184(%rsp)
	movq	%r9, 128(%rsp)
	call	_ZL12total_energyRK6Systemd
	vxorpd	%xmm10, %xmm10, %xmm10
	movq	128(%rsp), %r9
	movq	184(%rsp), %r10
	movq	192(%rsp), %r11
	vmovapd	%xmm10, %xmm9
	vmovapd	%xmm10, %xmm8
	vmovsd	%xmm0, 240(%rsp)
	jmp	.L103
.L347:
	movq	448(%rsp), %r8
	movl	$2, %ecx
	movq	%r8, 160(%rsp)
.LEHB8:
	call	*__imp___acrt_iob_func(%rip)
	movq	160(%rsp), %r8
	leaq	.LC23(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE8:
	movl	$1, 160(%rsp)
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
	jmp	.L132
.L183:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	vxorpd	%xmm0, %xmm0, %xmm0
	jmp	.L133
.L175:
	leaq	560(%rsp), %rax
	movq	%rax, 96(%rsp)
	jmp	.L48
.L118:
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovapd	%xmm11, %xmm12
	vmovapd	%xmm11, %xmm13
	testq	%rdx, %rdx
	jne	.L124
	vmovapd	%xmm11, %xmm0
	jmp	.L125
.L176:
	vxorpd	%xmm10, %xmm10, %xmm10
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	vmovapd	%xmm10, %xmm9
	vmovapd	%xmm10, %xmm8
	jmp	.L105
.L179:
	vxorpd	%xmm13, %xmm13, %xmm13
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	movl	%ecx, 96(%rsp)
	vmovapd	%xmm13, %xmm12
	vmovapd	%xmm13, %xmm11
	jmp	.L119
.L349:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
.LEHB9:
	call	_ZZ4mainENKUlvE_clEv.part.0
.L343:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L342:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L344:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L334:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L328:
	movq	%rbp, %rcx
	jmp	.L51
.L340:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L339:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L335:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
	nop
.LEHE9:
.L303:
	jmp	.L304
.L185:
	movq	%rax, %rbx
	jmp	.L152
.L301:
	jmp	.L302
.L190:
	movq	%rax, %rbx
	jmp	.L154
.L189:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L156
.L188:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L158
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA2885:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2885-.LLSDACSB2885
.LLSDACSB2885:
	.uleb128 .LEHB0-.LFB2885
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L185-.LFB2885
	.uleb128 0
	.uleb128 .LEHB1-.LFB2885
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L301-.LFB2885
	.uleb128 0
	.uleb128 .LEHB2-.LFB2885
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L185-.LFB2885
	.uleb128 0
	.uleb128 .LEHB3-.LFB2885
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L303-.LFB2885
	.uleb128 0
	.uleb128 .LEHB4-.LFB2885
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L188-.LFB2885
	.uleb128 0
	.uleb128 .LEHB5-.LFB2885
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L189-.LFB2885
	.uleb128 0
	.uleb128 .LEHB6-.LFB2885
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L190-.LFB2885
	.uleb128 0
	.uleb128 .LEHB7-.LFB2885
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L185-.LFB2885
	.uleb128 0
	.uleb128 .LEHB8-.LFB2885
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L190-.LFB2885
	.uleb128 0
	.uleb128 .LEHB9-.LFB2885
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L185-.LFB2885
	.uleb128 0
.LLSDACSE2885:
	.section	.text.startup,"x"
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	main.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	main.cold
	.seh_stackalloc	1048
	.seh_savereg	%rbx, 984
	.seh_savereg	%rsi, 992
	.seh_savereg	%rdi, 1000
	.seh_savereg	%rbp, 1008
	.seh_savexmm	%xmm6, 816
	.seh_savexmm	%xmm7, 832
	.seh_savereg	%r12, 1016
	.seh_savereg	%r13, 1024
	.seh_savereg	%r14, 1032
	.seh_savereg	%r15, 1040
	.seh_savexmm	%xmm8, 848
	.seh_savexmm	%xmm9, 864
	.seh_savexmm	%xmm10, 880
	.seh_savexmm	%xmm11, 896
	.seh_savexmm	%xmm12, 912
	.seh_savexmm	%xmm13, 928
	.seh_savexmm	%xmm14, 944
	.seh_savexmm	%xmm15, 960
	.seh_endprologue
main.cold:
.L306:
	leaq	.LC7(%rip), %rcx
.LEHB10:
	call	_ZSt20__throw_length_errorPKc
.LEHE10:
.L187:
.L304:
	movq	%rax, %rbx
	vzeroupper
.L160:
	movq	784(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L161
	movq	800(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L161:
	movq	760(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L162
	movq	776(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L162:
	movq	736(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L163
	movq	752(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L163:
	movq	712(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L164
	movq	728(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L164:
	movq	688(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L165
	movq	704(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L165:
	movq	664(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L166
	movq	680(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L166:
	movq	640(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L167
	movq	656(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L167:
	movq	616(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L168
	movq	632(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L168:
	movq	592(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L169
	movq	608(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L169:
	movq	568(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L170
	movq	584(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L170:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
.L153:
	movq	%r13, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB11:
	call	_Unwind_Resume
.LEHE11:
.L305:
	leaq	.LC12(%rip), %rcx
.LEHB12:
	call	_ZSt19__throw_logic_errorPKc
.LEHE12:
.L152:
	movq	96(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L153
.L186:
.L302:
	movq	%rax, %rbx
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	vzeroupper
	jmp	.L153
.L154:
	testq	%r14, %r14
	je	.L322
	movq	256(%rsp), %rdx
	movq	%r14, %rcx
	subq	%r14, %rdx
	vzeroupper
	call	_ZdlPvy
.L156:
	testq	%r13, %r13
	je	.L158
	movq	264(%rsp), %rdx
	movq	%r13, %rcx
	subq	%r13, %rdx
	call	_ZdlPvy
.L158:
	testq	%r12, %r12
	je	.L160
	movq	288(%rsp), %rdx
	movq	%r12, %rcx
	subq	%r12, %rdx
	call	_ZdlPvy
	jmp	.L160
.L322:
	vzeroupper
	jmp	.L156
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDAC2885:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2885-.LLSDACSBC2885
.LLSDACSBC2885:
	.uleb128 .LEHB10-.LCOLDB31
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L187-.LCOLDB31
	.uleb128 0
	.uleb128 .LEHB11-.LCOLDB31
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LCOLDB31
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L186-.LCOLDB31
	.uleb128 0
.LLSDACSEC2885:
	.section	.text.unlikely,"x"
	.section	.text.startup,"x"
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE31:
	.section	.text.startup,"x"
.LHOTE31:
.lcomm _ZL8sm_state,8,8
	.section .rdata,"dr"
	.align 8
.LC2:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1072693248
	.align 8
.LC10:
	.long	1202590843
	.long	1065646817
	.align 8
.LC11:
	.long	-755914244
	.long	1062232653
	.align 8
.LC18:
	.long	0
	.long	1017118720
	.align 8
.LC19:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC20:
	.long	0
	.long	1104006501
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r3) 16.2.0"
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	_ZSt20__throw_length_errorPKc;	.scl	2;	.type	32;	.endef
	.def	exit;	.scl	2;	.type	32;	.endef
	.def	strlen;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv;	.scl	2;	.type	32;	.endef
	.def	_ZdlPvy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	memcmp;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy;	.scl	2;	.type	32;	.endef
	.def	atoi;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6chrono3_V212steady_clock3nowEv;	.scl	2;	.type	32;	.endef
	.def	atof;	.scl	2;	.type	32;	.endef
	.def	strtoull;	.scl	2;	.type	32;	.endef
	.def	fopen;	.scl	2;	.type	32;	.endef
	.def	fwrite;	.scl	2;	.type	32;	.endef
	.def	fclose;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	_ZSt19__throw_logic_errorPKc;	.scl	2;	.type	32;	.endef
