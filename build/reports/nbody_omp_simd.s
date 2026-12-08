	.file	"nbody.cpp"
	.text
	.p2align 4
	.def	main._omp_fn.1;	.scl	3;	.type	32;	.endef
	.seh_proc	main._omp_fn.1
main._omp_fn.1:
.LFB3706:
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
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, %r12
	call	omp_get_num_threads
	movl	%eax, %ebx
	call	omp_get_thread_num
	movl	%eax, %r8d
	movl	80(%r12), %eax
	cltd
	idivl	%ebx
	cmpl	%edx, %r8d
	leal	1(%rax), %ecx
	cmovl	%ecx, %eax
	movl	$0, %ecx
	cmovge	%edx, %ecx
	imull	%eax, %r8d
	leal	(%r8,%rcx), %edx
	addl	%edx, %eax
	cmpl	%eax, %edx
	jge	.L7
	movq	56(%r12), %r10
	movq	48(%r12), %rbp
	movslq	%edx, %rdx
	movq	40(%r12), %rdi
	movq	32(%r12), %rsi
	movq	(%r10), %rbx
	movq	64(%r12), %r10
	movq	24(%r12), %r9
	movq	16(%r12), %r8
	movq	(%r10), %r11
	movq	72(%r12), %r10
	movq	8(%r12), %rcx
	vmovsd	(%r12), %xmm2
	movq	(%r10), %r10
	vmovsd	.LC0(%rip), %xmm1
	.p2align 4
	.p2align 3
.L4:
	vmovsd	(%rbx,%rdx,8), %xmm0
	vaddsd	(%rsi,%rdx,8), %xmm0, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vaddsd	(%rcx,%rdx,8), %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rdx,8)
	vmovsd	(%r11,%rdx,8), %xmm0
	vaddsd	(%rdi,%rdx,8), %xmm0, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vaddsd	(%r8,%rdx,8), %xmm0, %xmm0
	vmovsd	%xmm0, (%r8,%rdx,8)
	vmovsd	(%r10,%rdx,8), %xmm0
	vaddsd	0(%rbp,%rdx,8), %xmm0, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vaddsd	(%r9,%rdx,8), %xmm0, %xmm0
	vmovsd	%xmm0, (%r9,%rdx,8)
	addq	$1, %rdx
	cmpl	%edx, %eax
	jg	.L4
.L7:
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.seh_endproc
	.p2align 4
	.def	main._omp_fn.0;	.scl	3;	.type	32;	.endef
	.seh_proc	main._omp_fn.0
main._omp_fn.0:
.LFB3705:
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
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, %rsi
	call	omp_get_num_threads
	movl	%eax, %ebx
	call	omp_get_thread_num
	movl	%eax, %r8d
	movl	104(%rsi), %eax
	cltd
	idivl	%ebx
	cmpl	%edx, %r8d
	leal	1(%rax), %ecx
	cmovl	%ecx, %eax
	movl	$0, %ecx
	cmovge	%edx, %ecx
	imull	%eax, %r8d
	leal	(%r8,%rcx), %edx
	addl	%edx, %eax
	cmpl	%eax, %edx
	jge	.L15
	movq	80(%rsi), %rdi
	movq	72(%rsi), %rbx
	movslq	%edx, %rdx
	movq	64(%rsi), %r11
	movq	56(%rsi), %r10
	movq	48(%rsi), %r14
	movq	40(%rsi), %r13
	movq	32(%rsi), %r12
	movq	24(%rsi), %r9
	movq	16(%rsi), %r8
	movq	8(%rsi), %rcx
	vmovsd	(%rsi), %xmm1
	movq	(%rdi), %rbp
	movq	88(%rsi), %rdi
	movq	96(%rsi), %rsi
	vmovsd	.LC0(%rip), %xmm2
	movq	(%rdi), %rdi
	movq	(%rsi), %rsi
	.p2align 4
	.p2align 3
.L12:
	vmulsd	(%r10,%rdx,8), %xmm2, %xmm0
	vmulsd	(%r12,%rdx,8), %xmm1, %xmm3
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vaddsd	(%rcx,%rdx,8), %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rdx,8)
	vmulsd	(%r11,%rdx,8), %xmm2, %xmm0
	vmulsd	0(%r13,%rdx,8), %xmm1, %xmm3
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vaddsd	(%r8,%rdx,8), %xmm0, %xmm0
	vmovsd	%xmm0, (%r8,%rdx,8)
	vmulsd	(%rbx,%rdx,8), %xmm2, %xmm0
	vmulsd	(%r14,%rdx,8), %xmm1, %xmm3
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vaddsd	(%r9,%rdx,8), %xmm0, %xmm0
	vmovsd	%xmm0, (%r9,%rdx,8)
	vmovsd	(%r10,%rdx,8), %xmm0
	vmovsd	%xmm0, 0(%rbp,%rdx,8)
	vmovsd	(%r11,%rdx,8), %xmm0
	vmovsd	%xmm0, (%rdi,%rdx,8)
	vmovsd	(%rbx,%rdx,8), %xmm0
	vmovsd	%xmm0, (%rsi,%rdx,8)
	addq	$1, %rdx
	cmpl	%edx, %eax
	jg	.L12
.L15:
	addq	$32, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	ret
	.seh_endproc
	.p2align 4
	.def	_ZL11forces_fullR6Systemd._omp_fn.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL11forces_fullR6Systemd._omp_fn.0
_ZL11forces_fullR6Systemd._omp_fn.0:
.LFB3707:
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
	subq	$328, %rsp
	.seh_stackalloc	328
	vmovaps	%xmm6, 160(%rsp)
	.seh_savexmm	%xmm6, 160
	vmovaps	%xmm7, 176(%rsp)
	.seh_savexmm	%xmm7, 176
	vmovaps	%xmm8, 192(%rsp)
	.seh_savexmm	%xmm8, 192
	vmovaps	%xmm9, 208(%rsp)
	.seh_savexmm	%xmm9, 208
	vmovaps	%xmm10, 224(%rsp)
	.seh_savexmm	%xmm10, 224
	vmovaps	%xmm11, 240(%rsp)
	.seh_savexmm	%xmm11, 240
	vmovaps	%xmm12, 256(%rsp)
	.seh_savexmm	%xmm12, 256
	vmovaps	%xmm13, 272(%rsp)
	.seh_savexmm	%xmm13, 272
	vmovaps	%xmm14, 288(%rsp)
	.seh_savexmm	%xmm14, 288
	vmovaps	%xmm15, 304(%rsp)
	.seh_savexmm	%xmm15, 304
	.seh_endprologue
	movl	64(%rcx), %ebx
	movq	%rcx, %rsi
	call	omp_get_num_threads
	movl	%eax, %edi
	call	omp_get_thread_num
	movl	%eax, %ecx
	movl	%ebx, %eax
	cltd
	idivl	%edi
	cmpl	%edx, %ecx
	leal	1(%rax), %edi
	cmovge	%eax, %edi
	movl	$0, %eax
	cmovl	%eax, %edx
	imull	%edi, %ecx
	leal	(%rcx,%rdx), %eax
	addl	%eax, %edi
	cmpl	%edi, %eax
	jge	.L28
	vmovsd	(%rsi), %xmm3
	movq	56(%rsi), %r15
	movl	%ebx, %ebp
	cltq
	movq	48(%rsi), %r14
	movq	40(%rsi), %r13
	shrl	$2, %ebp
	vpxor	%xmm15, %xmm15, %xmm15
	movq	32(%rsi), %r9
	movq	24(%rsi), %r8
	movl	%ebp, %r10d
	vbroadcastsd	%xmm3, %ymm11
	movq	16(%rsi), %rcx
	movq	8(%rsi), %rdx
	leal	-1(%rbx), %esi
	salq	$5, %r10
	vbroadcastsd	.LC3(%rip), %ymm10
	movl	%esi, 52(%rsp)
	sall	$2, %ebp
	vmovsd	%xmm3, 56(%rsp)
	.p2align 4
	.p2align 3
.L20:
	vmovsd	(%rdx,%rax,8), %xmm13
	vmovsd	(%rcx,%rax,8), %xmm14
	vmovdqu	%ymm15, 64(%rsp)
	vmovsd	(%r8,%rax,8), %xmm1
	vmovdqu	%ymm15, 96(%rsp)
	vmovdqu	%ymm15, 128(%rsp)
	testl	%ebx, %ebx
	jle	.L23
	cmpl	$2, 52(%rsp)
	jbe	.L25
	vbroadcastsd	%xmm13, %ymm9
	vxorpd	%xmm6, %xmm6, %xmm6
	vxorpd	%xmm4, %xmm4, %xmm4
	xorl	%r11d, %r11d
	vbroadcastsd	%xmm14, %ymm8
	vbroadcastsd	%xmm1, %ymm7
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovsd	%xmm13, 32(%rsp)
	vmovsd	%xmm14, 40(%rsp)
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L26:
	vmovapd	%ymm3, %ymm6
	vmovapd	%ymm5, %ymm4
	vmovapd	%ymm13, %ymm2
.L22:
	vmovupd	(%rdx,%r11), %ymm3
	vmovupd	(%rcx,%r11), %ymm5
	vmovupd	(%r8,%r11), %ymm13
	vsubpd	%ymm9, %ymm3, %ymm3
	vsubpd	%ymm8, %ymm5, %ymm5
	vsubpd	%ymm7, %ymm13, %ymm13
	vmulpd	%ymm3, %ymm3, %ymm14
	vmulpd	%ymm5, %ymm5, %ymm0
	vaddpd	%ymm0, %ymm14, %ymm0
	vmulpd	%ymm13, %ymm13, %ymm14
	vaddpd	%ymm14, %ymm0, %ymm0
	vaddpd	%ymm11, %ymm0, %ymm0
	vsqrtpd	%ymm0, %ymm0
	vdivpd	%ymm0, %ymm10, %ymm0
	vmulpd	(%r9,%r11), %ymm0, %ymm14
	addq	$32, %r11
	vmulpd	%ymm0, %ymm14, %ymm14
	vmulpd	%ymm0, %ymm14, %ymm14
	vmulpd	%ymm14, %ymm3, %ymm3
	vmulpd	%ymm14, %ymm5, %ymm5
	vmulpd	%ymm14, %ymm13, %ymm13
	vaddpd	%ymm6, %ymm3, %ymm3
	vaddpd	%ymm4, %ymm5, %ymm5
	vaddpd	%ymm2, %ymm13, %ymm13
	cmpq	%r11, %r10
	jne	.L26
	vmovapd	%ymm13, %ymm2
	vmovsd	40(%rsp), %xmm14
	movl	%ebp, %esi
	vmovsd	32(%rsp), %xmm13
	vmovupd	%ymm3, 128(%rsp)
	vmovupd	%ymm5, 96(%rsp)
	vmovupd	%ymm2, 64(%rsp)
	cmpl	%ebp, %ebx
	je	.L23
.L21:
	movl	%esi, %r11d
	vmovsd	56(%rsp), %xmm3
	vmovsd	.LC3(%rip), %xmm7
	leal	1(%rsi), %r12d
	vmovsd	(%rdx,%r11,8), %xmm5
	vmovsd	(%rcx,%r11,8), %xmm4
	vmovsd	(%r8,%r11,8), %xmm2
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
	vmulsd	(%r9,%r11,8), %xmm0, %xmm6
	vmulsd	%xmm0, %xmm6, %xmm6
	vmulsd	%xmm0, %xmm6, %xmm0
	vmulsd	%xmm0, %xmm5, %xmm5
	vaddsd	128(%rsp), %xmm5, %xmm5
	vmulsd	%xmm0, %xmm4, %xmm4
	vmulsd	%xmm0, %xmm2, %xmm2
	vaddsd	96(%rsp), %xmm4, %xmm4
	vaddsd	64(%rsp), %xmm2, %xmm2
	vmovsd	%xmm5, 128(%rsp)
	vmovsd	%xmm4, 96(%rsp)
	vmovsd	%xmm2, 64(%rsp)
	cmpl	%r12d, %ebx
	jle	.L23
	vmovsd	8(%rdx,%r11,8), %xmm8
	vmovsd	8(%rcx,%r11,8), %xmm7
	addl	$2, %esi
	vmovsd	8(%r8,%r11,8), %xmm6
	vsubsd	%xmm13, %xmm8, %xmm8
	vsubsd	%xmm14, %xmm7, %xmm7
	vsubsd	%xmm1, %xmm6, %xmm6
	vmulsd	%xmm7, %xmm7, %xmm9
	vmulsd	%xmm8, %xmm8, %xmm0
	vaddsd	%xmm9, %xmm0, %xmm0
	vmulsd	%xmm6, %xmm6, %xmm9
	vaddsd	%xmm9, %xmm0, %xmm0
	vmovsd	.LC3(%rip), %xmm9
	vaddsd	%xmm3, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm9, %xmm0
	vmulsd	8(%r9,%r11,8), %xmm0, %xmm9
	vmulsd	%xmm0, %xmm9, %xmm9
	vmulsd	%xmm0, %xmm9, %xmm0
	vmulsd	%xmm0, %xmm8, %xmm8
	vmulsd	%xmm0, %xmm7, %xmm7
	vmulsd	%xmm0, %xmm6, %xmm6
	vaddsd	%xmm5, %xmm8, %xmm8
	vaddsd	%xmm4, %xmm7, %xmm7
	vaddsd	%xmm2, %xmm6, %xmm6
	vmovsd	%xmm8, 128(%rsp)
	vmovsd	%xmm7, 96(%rsp)
	vmovsd	%xmm6, 64(%rsp)
	cmpl	%esi, %ebx
	jle	.L23
	vmovsd	16(%rdx,%r11,8), %xmm2
	vmovsd	16(%rcx,%r11,8), %xmm4
	vmovsd	16(%r8,%r11,8), %xmm0
	vsubsd	%xmm13, %xmm2, %xmm2
	vsubsd	%xmm14, %xmm4, %xmm4
	vsubsd	%xmm1, %xmm0, %xmm1
	vmulsd	%xmm4, %xmm4, %xmm5
	vmulsd	%xmm2, %xmm2, %xmm0
	vaddsd	%xmm5, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm5
	vaddsd	%xmm5, %xmm0, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm0
	vmovsd	.LC3(%rip), %xmm3
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm3, %xmm0
	vmulsd	16(%r9,%r11,8), %xmm0, %xmm5
	vmulsd	%xmm0, %xmm5, %xmm5
	vmulsd	%xmm0, %xmm5, %xmm0
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm4, %xmm4
	vmulsd	%xmm0, %xmm1, %xmm1
	vaddsd	%xmm8, %xmm2, %xmm2
	vaddsd	%xmm7, %xmm4, %xmm4
	vaddsd	%xmm6, %xmm1, %xmm1
	vmovsd	%xmm2, 128(%rsp)
	vmovsd	%xmm4, 96(%rsp)
	vmovsd	%xmm1, 64(%rsp)
.L23:
	vxorpd	%xmm0, %xmm0, %xmm0
	vaddsd	64(%rsp), %xmm0, %xmm1
	vaddsd	96(%rsp), %xmm0, %xmm2
	vaddsd	72(%rsp), %xmm1, %xmm1
	vaddsd	104(%rsp), %xmm2, %xmm2
	vaddsd	80(%rsp), %xmm1, %xmm1
	vaddsd	112(%rsp), %xmm2, %xmm2
	vaddsd	88(%rsp), %xmm1, %xmm1
	vaddsd	120(%rsp), %xmm2, %xmm2
	vaddsd	128(%rsp), %xmm0, %xmm0
	vaddsd	136(%rsp), %xmm0, %xmm0
	vaddsd	144(%rsp), %xmm0, %xmm0
	vaddsd	152(%rsp), %xmm0, %xmm0
	vmovsd	%xmm0, 0(%r13,%rax,8)
	vmovsd	%xmm2, (%r14,%rax,8)
	vmovsd	%xmm1, (%r15,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %edi
	jg	.L20
	vzeroupper
.L28:
	vmovaps	160(%rsp), %xmm6
	vmovaps	176(%rsp), %xmm7
	vmovaps	192(%rsp), %xmm8
	vmovaps	208(%rsp), %xmm9
	vmovaps	224(%rsp), %xmm10
	vmovaps	240(%rsp), %xmm11
	vmovaps	256(%rsp), %xmm12
	vmovaps	272(%rsp), %xmm13
	vmovaps	288(%rsp), %xmm14
	vmovaps	304(%rsp), %xmm15
	addq	$328, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L25:
	xorl	%esi, %esi
	jmp	.L21
	.seh_endproc
	.p2align 4
	.def	_ZL12total_energyRK6Systemd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL12total_energyRK6Systemd
_ZL12total_energyRK6Systemd:
.LFB2888:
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
	jle	.L41
	leal	-1(%rax), %edi
	movq	80(%rcx), %r15
	movq	104(%rcx), %r10
	movl	%edi, 36(%rsp)
	movq	128(%rcx), %r9
	vbroadcastsd	.LC0(%rip), %ymm1
	movq	152(%rcx), %r8
	cmpl	$2, %edi
	jbe	.L42
	shrl	$2, %eax
	vmovapd	%ymm1, %ymm5
	vxorpd	%xmm8, %xmm8, %xmm8
	movl	%eax, %ecx
	xorl	%eax, %eax
	movq	%rcx, %r11
	salq	$5, %rcx
	.p2align 4
	.p2align 3
.L32:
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
	jne	.L32
	leal	0(,%r11,4), %eax
	vmovapd	%xmm8, %xmm4
	movl	%eax, %ecx
	cmpl	%eax, 32(%rsp)
	je	.L33
.L31:
	movl	32(%rsp), %r11d
	subl	%eax, %r11d
	cmpl	$1, %r11d
	je	.L34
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
	je	.L35
	addl	%eax, %ecx
.L34:
	movl	%ecx, %eax
	vmovsd	(%r10,%rax,8), %xmm0
	vmovsd	(%r9,%rax,8), %xmm5
	vmovsd	(%r8,%rax,8), %xmm1
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm5, %xmm5, %xmm5
	vmulsd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm5, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vmovsd	.LC0(%rip), %xmm1
	vmulsd	(%r15,%rax,8), %xmm1, %xmm1
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm4, %xmm4
.L35:
	cmpl	$1, 32(%rsp)
	je	.L43
.L33:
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
.L36:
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
	jbe	.L44
	cmpl	%esi, %ecx
	jle	.L44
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
.L38:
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
	jne	.L38
	sall	$2, %ebp
	vmovsd	8(%rsp), %xmm15
	vmovsd	16(%rsp), %xmm14
	vmovsd	24(%rsp), %xmm2
	addl	%ebp, %edi
	cmpl	%ebx, %ebp
	je	.L39
.L37:
	subl	%ebp, %ebx
	cmpl	$1, %ebx
	je	.L40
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
	je	.L39
	addl	%eax, %edi
.L40:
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
.L39:
	addq	$1, %rsi
	addq	$8, %r8
	cmpq	40(%rsp), %rsi
	jne	.L36
.L30:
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
.L44:
	xorl	%ebp, %ebp
	jmp	.L37
.L41:
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovapd	%xmm4, %xmm1
	jmp	.L30
.L43:
	vxorpd	%xmm1, %xmm1, %xmm1
	jmp	.L30
.L42:
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	vxorpd	%xmm4, %xmm4, %xmm4
	jmp	.L31
	.seh_endproc
	.p2align 4
	.def	_ZL10forces_symR6Systemd7SymMode._omp_fn.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10forces_symR6Systemd7SymMode._omp_fn.0
_ZL10forces_symR6Systemd7SymMode._omp_fn.0:
.LFB3708:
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
	subq	$88, %rsp
	.seh_stackalloc	88
	vmovaps	%xmm6, 48(%rsp)
	.seh_savexmm	%xmm6, 48
	vmovaps	%xmm7, 64(%rsp)
	.seh_savexmm	%xmm7, 64
	.seh_endprologue
	movl	64(%rcx), %r15d
	movq	%rcx, 40(%rsp)
	call	omp_get_thread_num
	cmpl	%eax, %r15d
	jle	.L62
	movq	40(%rsp), %rcx
	movl	%eax, 40(%rsp)
	movq	56(%rcx), %rdi
	movq	48(%rcx), %rsi
	movq	40(%rcx), %rbx
	movq	32(%rcx), %r14
	movq	24(%rcx), %r13
	movq	16(%rcx), %r12
	movq	8(%rcx), %rbp
	vmovsd	(%rcx), %xmm6
	call	omp_get_num_threads
	movslq	40(%rsp), %rdx
	vmovsd	.LC3(%rip), %xmm4
	movslq	%eax, %rcx
	.p2align 4
	.p2align 3
.L57:
	leal	1(%rdx), %r8d
	leaq	1(%rdx), %rax
	cmpl	%r8d, %r15d
	jle	.L59
	.p2align 4
	.p2align 3
.L58:
	vmovsd	(%r12,%rax,8), %xmm2
	vmovsd	0(%rbp,%rax,8), %xmm3
	vsubsd	(%r12,%rdx,8), %xmm2, %xmm5
	vsubsd	0(%rbp,%rdx,8), %xmm3, %xmm3
	vmovsd	0(%r13,%rax,8), %xmm1
	vsubsd	0(%r13,%rdx,8), %xmm1, %xmm1
	vmulsd	%xmm3, %xmm3, %xmm0
	vmulsd	%xmm5, %xmm5, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm6, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm4, %xmm0
	vmulsd	%xmm0, %xmm0, %xmm2
	vmulsd	%xmm0, %xmm2, %xmm0
	vmulsd	(%r14,%rax,8), %xmm0, %xmm2
	vmulsd	(%r14,%rdx,8), %xmm0, %xmm0
	vmulsd	%xmm2, %xmm3, %xmm7
	vaddsd	(%rbx,%rdx,8), %xmm7, %xmm7
	vmulsd	%xmm0, %xmm3, %xmm3
	vmovsd	%xmm7, (%rbx,%rdx,8)
	vmulsd	%xmm2, %xmm5, %xmm7
	vaddsd	(%rsi,%rdx,8), %xmm7, %xmm7
	vmulsd	%xmm2, %xmm1, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vmovsd	%xmm7, (%rsi,%rdx,8)
	vaddsd	(%rdi,%rdx,8), %xmm2, %xmm2
	vmovsd	%xmm2, (%rdi,%rdx,8)
	vmovsd	(%rbx,%rax,8), %xmm2
	vsubsd	%xmm3, %xmm2, %xmm2
	vmovsd	%xmm2, (%rbx,%rax,8)
	vmulsd	%xmm0, %xmm5, %xmm2
	vmovsd	(%rsi,%rax,8), %xmm3
	vsubsd	%xmm2, %xmm3, %xmm3
	vmovsd	%xmm3, (%rsi,%rax,8)
	vmovsd	(%rdi,%rax,8), %xmm0
	vsubsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rdi,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %r15d
	jg	.L58
.L59:
	addq	%rcx, %rdx
	cmpl	%edx, %r15d
	jg	.L57
.L62:
	vmovaps	48(%rsp), %xmm6
	vmovaps	64(%rsp), %xmm7
	addq	$88, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.seh_endproc
	.p2align 4
	.def	_ZL10forces_symR6Systemd7SymMode._omp_fn.1;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10forces_symR6Systemd7SymMode._omp_fn.1
_ZL10forces_symR6Systemd7SymMode._omp_fn.1:
.LFB3709:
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
	subq	$120, %rsp
	.seh_stackalloc	120
	vmovaps	%xmm6, 64(%rsp)
	.seh_savexmm	%xmm6, 64
	vmovaps	%xmm7, 80(%rsp)
	.seh_savexmm	%xmm7, 80
	vmovaps	%xmm8, 96(%rsp)
	.seh_savexmm	%xmm8, 96
	.seh_endprologue
	movq	%rcx, %r13
	movl	64(%rcx), %ecx
	movl	%ecx, 32(%rsp)
	call	omp_get_thread_num
	movl	%eax, %ebx
	cmpl	%eax, 32(%rsp)
	jle	.L83
	vmovsd	0(%r13), %xmm6
	call	omp_get_num_threads
	movq	56(%r13), %r8
	movl	32(%rsp), %ecx
	movslq	%eax, %rdx
	movl	%eax, 60(%rsp)
	leal	1(%rbx), %eax
	vmovsd	.LC3(%rip), %xmm5
	leaq	0(,%rdx,8), %r15
	movslq	%ebx, %rdx
	salq	$3, %rdx
	leaq	8(%r8,%rdx), %r14
	movq	48(%r13), %r8
	leaq	8(%r8,%rdx), %r12
	movq	40(%r13), %r8
	leaq	8(%r8,%rdx), %rbp
	movq	8(%r13), %r8
	leaq	8(%r8,%rdx), %rdi
	movq	16(%r13), %r8
	leaq	8(%r8,%rdx), %rsi
	movq	24(%r13), %r8
	leaq	8(%r8,%rdx), %rbx
	movq	32(%r13), %r8
	leaq	8(%r8,%rdx), %r11
	.p2align 4
	.p2align 3
.L66:
	cmpl	%eax, %ecx
	jle	.L74
	movl	%ecx, %r13d
	movl	%ecx, 44(%rsp)
	leaq	-8(%rbp), %r10
	leaq	-8(%r12), %r9
	movl	%eax, 56(%rsp)
	subl	%eax, %r13d
	leaq	-8(%r14), %r8
	xorl	%edx, %edx
	movq	%r15, 48(%rsp)
	salq	$3, %r13
	.p2align 4
	.p2align 3
.L73:
	vmovsd	(%rdi,%rdx), %xmm3
	vmovsd	(%rsi,%rdx), %xmm2
	vsubsd	-8(%rdi), %xmm3, %xmm3
	vsubsd	-8(%rsi), %xmm2, %xmm2
	vmovsd	(%rbx,%rdx), %xmm1
	vsubsd	-8(%rbx), %xmm1, %xmm1
	vmulsd	%xmm2, %xmm2, %xmm4
	vmulsd	%xmm3, %xmm3, %xmm0
	vaddsd	%xmm4, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm4
	vaddsd	%xmm4, %xmm0, %xmm0
	vaddsd	%xmm6, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm5, %xmm0
	vmulsd	%xmm0, %xmm0, %xmm4
	vmulsd	%xmm0, %xmm4, %xmm0
	vmulsd	(%r11,%rdx), %xmm0, %xmm4
	vmulsd	-8(%r11), %xmm0, %xmm0
	movq	(%r10), %rcx
	vmulsd	%xmm4, %xmm3, %xmm7
.L67:
	vmovq	%rcx, %xmm8
	movq	%rcx, %rax
	vaddsd	%xmm8, %xmm7, %xmm8
	vmovq	%xmm8, %r15
	lock cmpxchgq	%r15, (%r10)
	jne	.L75
	vmulsd	%xmm4, %xmm2, %xmm7
	movq	(%r9), %rcx
.L68:
	vmovq	%rcx, %xmm8
	movq	%rcx, %rax
	vaddsd	%xmm8, %xmm7, %xmm8
	vmovq	%xmm8, %r15
	lock cmpxchgq	%r15, (%r9)
	jne	.L76
	vmulsd	%xmm4, %xmm1, %xmm4
	movq	(%r8), %rcx
.L69:
	vmovq	%rcx, %xmm7
	movq	%rcx, %rax
	vaddsd	%xmm7, %xmm4, %xmm7
	vmovq	%xmm7, %r15
	lock cmpxchgq	%r15, (%r8)
	jne	.L77
	vmulsd	%xmm0, %xmm3, %xmm3
	leaq	0(%rbp,%rdx), %r15
	movq	(%r15), %rcx
	movq	%rdx, 32(%rsp)
.L70:
	vmovq	%rcx, %xmm7
	movq	%rcx, %rax
	vsubsd	%xmm3, %xmm7, %xmm4
	vmovq	%xmm4, %rdx
	lock cmpxchgq	%rdx, (%r15)
	cmpq	%rax, %rcx
	jne	.L78
	movq	32(%rsp), %rdx
	vmulsd	%xmm0, %xmm2, %xmm2
	leaq	(%r12,%rdx), %r15
	movq	(%r15), %rcx
.L71:
	vmovq	%rcx, %xmm3
	movq	%rcx, %rax
	vsubsd	%xmm2, %xmm3, %xmm3
	vmovq	%xmm3, %rdx
	lock cmpxchgq	%rdx, (%r15)
	cmpq	%rax, %rcx
	jne	.L79
	movq	32(%rsp), %rdx
	vmulsd	%xmm0, %xmm1, %xmm1
	leaq	(%r14,%rdx), %r15
	movq	(%r15), %rcx
.L72:
	vmovq	%rcx, %xmm2
	movq	%rcx, %rax
	vsubsd	%xmm1, %xmm2, %xmm0
	vmovq	%xmm0, %rdx
	lock cmpxchgq	%rdx, (%r15)
	cmpq	%rax, %rcx
	jne	.L80
	movq	32(%rsp), %rdx
	addq	$8, %rdx
	cmpq	%rdx, %r13
	jne	.L73
	movl	44(%rsp), %ecx
	movl	56(%rsp), %eax
	movq	48(%rsp), %r15
.L74:
	addl	60(%rsp), %eax
	addq	%r15, %r14
	addq	%r15, %r12
	addq	%r15, %rbp
	leal	-1(%rax), %edx
	addq	%r15, %rdi
	addq	%r15, %rsi
	addq	%r15, %rbx
	addq	%r15, %r11
	cmpl	%edx, %ecx
	jg	.L66
.L83:
	vmovaps	64(%rsp), %xmm6
	vmovaps	80(%rsp), %xmm7
	vmovaps	96(%rsp), %xmm8
	addq	$120, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
.L75:
	movq	%rax, %rcx
	jmp	.L67
.L80:
	movq	%rax, %rcx
	jmp	.L72
.L79:
	movq	%rax, %rcx
	jmp	.L71
.L78:
	movq	%rax, %rcx
	jmp	.L70
.L77:
	movq	%rax, %rcx
	jmp	.L69
.L76:
	movq	%rax, %rcx
	jmp	.L68
	.seh_endproc
	.p2align 4
	.def	_ZL10forces_symR6Systemd7SymMode._omp_fn.2;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10forces_symR6Systemd7SymMode._omp_fn.2
_ZL10forces_symR6Systemd7SymMode._omp_fn.2:
.LFB3710:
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
	subq	$104, %rsp
	.seh_stackalloc	104
	vmovaps	%xmm6, 64(%rsp)
	.seh_savexmm	%xmm6, 64
	vmovaps	%xmm7, 80(%rsp)
	.seh_savexmm	%xmm7, 80
	.seh_endprologue
	movq	56(%rcx), %rax
	movslq	72(%rcx), %r15
	movl	76(%rcx), %ebp
	movq	48(%rcx), %r14
	movq	40(%rcx), %r13
	movq	%r15, %rdi
	movq	%rcx, %r12
	movq	%rax, 48(%rsp)
	call	omp_get_thread_num
	movq	%r15, 56(%rsp)
	movl	%eax, 40(%rsp)
	movl	%eax, %ebx
	call	omp_get_num_threads
	movl	%eax, 36(%rsp)
	cmpl	%ebx, %r15d
	jle	.L85
	movslq	%ebx, %rdx
	movq	%r15, %rcx
	movq	64(%r12), %r8
	movl	%ebp, 44(%rsp)
	imulq	%rdx, %rcx
	movq	32(%r12), %rsi
	movq	24(%r12), %rbx
	movq	(%r8), %rax
	movq	16(%r12), %r11
	movq	8(%r12), %r10
	vmovsd	(%r12), %xmm5
	leaq	(%rcx,%rcx,2), %rcx
	vmovsd	.LC3(%rip), %xmm4
	leaq	(%rax,%rcx,8), %r9
	leaq	0(,%r15,8), %rcx
	movslq	36(%rsp), %r15
	leaq	(%r9,%rcx), %r8
	addq	%r8, %rcx
	.p2align 4
	.p2align 3
.L87:
	leal	1(%rdx), %ebp
	leaq	1(%rdx), %rax
	cmpl	%ebp, %edi
	jle	.L89
	.p2align 4
	.p2align 3
.L88:
	vmovsd	(%r11,%rax,8), %xmm2
	vmovsd	(%r10,%rax,8), %xmm3
	vsubsd	(%r11,%rdx,8), %xmm2, %xmm6
	vsubsd	(%r10,%rdx,8), %xmm3, %xmm3
	vmovsd	(%rbx,%rax,8), %xmm1
	vsubsd	(%rbx,%rdx,8), %xmm1, %xmm1
	vmulsd	%xmm3, %xmm3, %xmm0
	vmulsd	%xmm6, %xmm6, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm2
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm5, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm4, %xmm0
	vmulsd	%xmm0, %xmm0, %xmm2
	vmulsd	%xmm0, %xmm2, %xmm0
	vmulsd	(%rsi,%rax,8), %xmm0, %xmm2
	vmulsd	(%rsi,%rdx,8), %xmm0, %xmm0
	vmulsd	%xmm2, %xmm3, %xmm7
	vaddsd	(%r9,%rdx,8), %xmm7, %xmm7
	vmulsd	%xmm0, %xmm3, %xmm3
	vmovsd	%xmm7, (%r9,%rdx,8)
	vmulsd	%xmm2, %xmm6, %xmm7
	vaddsd	(%r8,%rdx,8), %xmm7, %xmm7
	vmulsd	%xmm2, %xmm1, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vmovsd	%xmm7, (%r8,%rdx,8)
	vaddsd	(%rcx,%rdx,8), %xmm2, %xmm2
	vmovsd	%xmm2, (%rcx,%rdx,8)
	vmovsd	(%r9,%rax,8), %xmm2
	vsubsd	%xmm3, %xmm2, %xmm2
	vmovsd	%xmm2, (%r9,%rax,8)
	vmulsd	%xmm0, %xmm6, %xmm2
	vmovsd	(%r8,%rax,8), %xmm3
	vsubsd	%xmm2, %xmm3, %xmm2
	vmovsd	%xmm2, (%r8,%rax,8)
	vmovsd	(%rcx,%rax,8), %xmm0
	vsubsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %edi
	jg	.L88
.L89:
	addq	%r15, %rdx
	cmpl	%edx, %edi
	jg	.L87
	movl	44(%rsp), %ebp
.L85:
	call	GOMP_barrier
	movl	%edi, %eax
	movl	40(%rsp), %esi
	cltd
	idivl	36(%rsp)
	cmpl	%edx, %esi
	leal	1(%rax), %ebx
	cmovge	%eax, %ebx
	movl	$0, %eax
	cmovl	%eax, %edx
	imull	%ebx, %esi
	leal	(%rsi,%rdx), %r9d
	addl	%r9d, %ebx
	cmpl	%ebx, %r9d
	jge	.L91
	movslq	%r9d, %r9
	leaq	0(,%r9,8), %r11
	testl	%ebp, %ebp
	jle	.L103
	movq	64(%r12), %rax
	movq	56(%rsp), %rcx
	leal	(%rdi,%rdi), %esi
	movq	48(%rsp), %r15
	leaq	(%rcx,%rcx,2), %r10
	movq	(%rax), %r12
	salq	$3, %r10
	.p2align 4
	.p2align 3
.L95:
	leal	(%rdi,%r9), %r8d
	leal	(%rsi,%r9), %ecx
	vxorpd	%xmm0, %xmm0, %xmm0
	xorl	%edx, %edx
	movslq	%r8d, %r8
	leaq	(%r12,%r11), %rax
	vmovapd	%xmm0, %xmm1
	movslq	%ecx, %rcx
	vmovapd	%xmm0, %xmm2
	subq	%r9, %r8
	subq	%r9, %rcx
	.p2align 5
	.p2align 4
	.p2align 3
.L94:
	addl	$1, %edx
	vaddsd	(%rax), %xmm2, %xmm2
	vaddsd	(%rax,%r8,8), %xmm1, %xmm1
	vaddsd	(%rax,%rcx,8), %xmm0, %xmm0
	addq	%r10, %rax
	cmpl	%edx, %ebp
	jne	.L94
	addq	$1, %r9
	vmovsd	%xmm2, 0(%r13,%r11)
	vmovsd	%xmm1, (%r14,%r11)
	vmovsd	%xmm0, (%r15,%r11)
	addq	$8, %r11
	cmpl	%r9d, %ebx
	jg	.L95
.L91:
	vmovaps	64(%rsp), %xmm6
	vmovaps	80(%rsp), %xmm7
	addq	$104, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	jmp	GOMP_barrier
.L103:
	movq	48(%rsp), %rax
.L93:
	movq	$0x000000000, 0(%r13,%r11)
	addq	$1, %r9
	movq	$0x000000000, (%r14,%r11)
	movq	$0x000000000, (%rax,%r11)
	addq	$8, %r11
	cmpl	%r9d, %ebx
	jg	.L93
	jmp	.L91
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC7:
	.ascii "usage: nbody [--n N] [--steps S] [--dt DT] [--eps EPS] [--seed SEED]\12             [--threads T] [--kernel full|sym-seq|sym-race|sym-atomic|sym-private]\12             [--out state.bin] [--energy]\12\0"
	.text
	.align 2
	.p2align 4
	.def	_ZZ4mainENKUlvE_clEv.part.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZZ4mainENKUlvE_clEv.part.0
_ZZ4mainENKUlvE_clEv.part.0:
.LFB3711:
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movl	$2, %ecx
	call	*__imp___acrt_iob_func(%rip)
	leaq	.LC7(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC8:
	.ascii "cannot create std::vector larger than max_size()\0"
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB9:
	.text
.LHOTB9:
	.align 2
	.p2align 4
	.def	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0:
.LFB3716:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rdx, %rax
	movq	%rcx, %rbx
	shrq	$60, %rax
	jne	.L112
	testq	%rdx, %rdx
	je	.L113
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
	je	.L108
	subq	$8, %r8
	xorl	%edx, %edx
	movq	%r10, 40(%rsp)
	movq	%rax, 32(%rsp)
	call	memset
	movq	40(%rsp), %r10
	leaq	-8(%r10,%rax), %rcx
	subq	32(%rsp), %rcx
.L108:
	movq	%rcx, 8(%rbx)
	addq	$48, %rsp
	popq	%rbx
	ret
.L113:
	xorl	%eax, %eax
	movq	%rax, (%rcx)
	movq	%rax, 16(%rcx)
	xorl	%ecx, %ecx
	jmp	.L108
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold
	.seh_stackalloc	56
	.seh_savereg	%rbx, 48
	.seh_endprologue
_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold:
.L112:
	leaq	.LC8(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE9:
	.text
.LHOTE9:
	.section	.text.unlikely,"x"
.LCOLDB10:
	.text
.LHOTB10:
	.p2align 4
	.def	_ZL10forces_symR6Systemd7SymMode.constprop.1;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10forces_symR6Systemd7SymMode.constprop.1
_ZL10forces_symR6Systemd7SymMode.constprop.1:
.LFB3718:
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
	subq	$208, %rsp
	.seh_stackalloc	208
	vmovaps	%xmm6, 176(%rsp)
	.seh_savexmm	%xmm6, 176
	vmovaps	%xmm7, 192(%rsp)
	.seh_savexmm	%xmm7, 192
	.seh_endprologue
	vmovq	56(%rcx), %xmm3
	vmovq	8(%rcx), %xmm4
	vpinsrq	$1, 80(%rcx), %xmm3, %xmm0
	vmovdqu	168(%rcx), %xmm2
	movl	(%rcx), %ebp
	vmovapd	%xmm1, %xmm6
	vpinsrq	$1, 32(%rcx), %xmm4, %xmm1
	movq	%rcx, %rbx
	movq	184(%rbx), %r8
	movq	224(%rbx), %rdi
	vinserti128	$0x1, %xmm0, %ymm1, %ymm5
	vmovdqu	200(%rcx), %xmm0
	vpextrq	$1, %xmm2, %rcx
	vmovdqu	%ymm5, 32(%rsp)
	vmovq	%xmm0, %rsi
	vshufpd	$1, %xmm0, %xmm2, %xmm7
	cmpq	%rcx, %r8
	je	.L126
	subq	%rcx, %r8
	xorl	%edx, %edx
	vzeroupper
	call	memset
.L115:
	movq	208(%rbx), %r8
	cmpq	%rsi, %r8
	je	.L116
	subq	%rsi, %r8
	xorl	%edx, %edx
	movq	%rsi, %rcx
	call	memset
.L116:
	movq	232(%rbx), %r8
	cmpq	%r8, %rdi
	je	.L117
	subq	%rdi, %r8
	xorl	%edx, %edx
	movq	%rdi, %rcx
	call	memset
.L117:
	call	omp_get_max_threads
	movslq	%ebp, %rdx
	movl	%eax, %r12d
	cltq
	imulq	%rdx, %rax
	leaq	(%rax,%rax,2), %rbx
	movq	%rbx, %rsi
	shrq	$60, %rsi
	jne	.L125
	testq	%rax, %rax
	je	.L128
	leaq	0(,%rbx,8), %rcx
	call	_Znwy
	leaq	0(,%rbx,8), %r8
	xorl	%edx, %edx
	leaq	(%rax,%rbx,8), %rsi
	movq	%rax, %rcx
	movq	%rax, 64(%rsp)
	movq	%rsi, 80(%rsp)
	call	memset
.L120:
	leaq	64(%rsp), %rax
	movq	%rsi, 72(%rsp)
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	vmovdqu	32(%rsp), %ymm3
	movq	%rax, 160(%rsp)
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.2(%rip), %rcx
	leaq	96(%rsp), %rdx
	movl	%r12d, 172(%rsp)
	movq	%rdi, 152(%rsp)
	movl	%ebp, 168(%rsp)
	vmovdqu	%xmm7, 136(%rsp)
	vmovdqu	%ymm3, 104(%rsp)
	vmovsd	%xmm6, 96(%rsp)
	vzeroupper
	call	GOMP_parallel
	movq	64(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L127
	movq	80(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
	nop
.L127:
	vmovaps	176(%rsp), %xmm6
	vmovaps	192(%rsp), %xmm7
	addq	$208, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4,,10
	.p2align 3
.L128:
	movq	$0, 64(%rsp)
	xorl	%esi, %esi
	movq	$0, 80(%rsp)
	jmp	.L120
	.p2align 4,,10
	.p2align 3
.L126:
	vzeroupper
	jmp	.L115
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ZL10forces_symR6Systemd7SymMode.constprop.1.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10forces_symR6Systemd7SymMode.constprop.1.cold
	.seh_stackalloc	248
	.seh_savereg	%rbx, 208
	.seh_savereg	%rsi, 216
	.seh_savereg	%rdi, 224
	.seh_savereg	%rbp, 232
	.seh_savexmm	%xmm6, 176
	.seh_savexmm	%xmm7, 192
	.seh_savereg	%r12, 240
	.seh_endprologue
_ZL10forces_symR6Systemd7SymMode.constprop.1.cold:
.L125:
	leaq	.LC8(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE10:
	.text
.LHOTE10:
	.section .rdata,"dr"
	.align 8
.LC13:
	.ascii "basic_string: construction from null is not valid\0"
.LC14:
	.ascii "--n\0"
.LC15:
	.ascii "--steps\0"
.LC16:
	.ascii "--eps\0"
.LC17:
	.ascii "--seed\0"
.LC18:
	.ascii "--out\0"
.LC21:
	.ascii "sym-seq\0"
.LC22:
	.ascii "sym-atomic\0"
.LC23:
	.ascii "sym-private\0"
	.align 8
.LC24:
	.ascii "kernel '%s' not available in this build\12\0"
.LC26:
	.ascii "wb\0"
.LC27:
	.ascii "cannot write %s\12\0"
.LC28:
	.ascii "omp_simd\0"
	.align 8
.LC29:
	.ascii "{\"variant\":\"%s\",\"kernel\":\"%s\",\"n\":%d,\"steps\":%d,\"threads\":%d,\"t_total\":%.6f,\"t_force\":%.6f,\"t_update\":%.6f,\"interactions\":%.0f,\"checksum\":%.17g\0"
	.align 8
.LC30:
	.ascii ",\"e0\":%.17g,\"e1\":%.17g,\"p0\":[%.6e,%.6e,%.6e],\"p1\":[%.6e,%.6e,%.6e]\0"
.LC31:
	.ascii "}\12\0"
.LC32:
	.ascii "--threads\0"
	.section	.text.unlikely,"x"
.LCOLDB35:
	.section	.text.startup,"x"
.LHOTB35:
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB2892:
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
	subq	$1256, %rsp
	.seh_stackalloc	1256
	vmovaps	%xmm6, 1088(%rsp)
	.seh_savexmm	%xmm6, 1088
	vmovaps	%xmm7, 1104(%rsp)
	.seh_savexmm	%xmm7, 1104
	vmovaps	%xmm8, 1120(%rsp)
	.seh_savexmm	%xmm8, 1120
	vmovaps	%xmm9, 1136(%rsp)
	.seh_savexmm	%xmm9, 1136
	vmovaps	%xmm10, 1152(%rsp)
	.seh_savexmm	%xmm10, 1152
	vmovaps	%xmm11, 1168(%rsp)
	.seh_savexmm	%xmm11, 1168
	vmovaps	%xmm12, 1184(%rsp)
	.seh_savexmm	%xmm12, 1184
	vmovaps	%xmm13, 1200(%rsp)
	.seh_savexmm	%xmm13, 1200
	vmovaps	%xmm14, 1216(%rsp)
	.seh_savexmm	%xmm14, 1216
	vmovaps	%xmm15, 1232(%rsp)
	.seh_savexmm	%xmm15, 1232
	.seh_endprologue
	movl	%ecx, %esi
	movq	%rdx, %rdi
	call	__main
	leaq	672(%rsp), %rax
	movl	$1819047270, 672(%rsp)
	movq	%rax, 656(%rsp)
	leaq	704(%rsp), %rax
	movb	$0, 676(%rsp)
	movq	$4, 664(%rsp)
	movq	%rax, 688(%rsp)
	movb	$0, 704(%rsp)
	movq	$0, 696(%rsp)
	cmpl	$1, %esi
	jle	.L306
	movb	$0, 515(%rsp)
	xorl	%r12d, %r12d
	vmovsd	.LC11(%rip), %xmm14
	movl	$1, %ebx
	vmovsd	.LC12(%rip), %xmm12
	leaq	848(%rsp), %rbp
	movq	$20261018, 96(%rsp)
	movl	$100, 276(%rsp)
	movl	$1024, 272(%rsp)
	.p2align 4
	.p2align 3
.L172:
	movslq	%ebx, %r13
	movq	%rbp, 832(%rsp)
	movq	(%rdi,%r13,8), %r15
	testq	%r15, %r15
	je	.L440
	movq	%r15, %rcx
	call	strlen
	movq	%rax, 720(%rsp)
	movq	%rax, %r14
	cmpq	$15, %rax
	ja	.L472
	cmpq	$1, %rax
	jne	.L134
	movzbl	(%r15), %eax
	movb	$0, 849(%rsp)
	movq	$1, 840(%rsp)
	movb	%al, 848(%rsp)
.L135:
	movl	$2, %ecx
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
.LEHB0:
	call	*__imp___acrt_iob_func(%rip)
	leaq	.LC7(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE0:
	leaq	832(%rsp), %rcx
	movl	$2, %r12d
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.p2align 4
	.p2align 3
.L170:
	movq	688(%rsp), %rcx
	leaq	704(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L282
	movq	704(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L282:
	movq	656(%rsp), %rcx
	leaq	672(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L129
	movq	672(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L129:
	vmovaps	1088(%rsp), %xmm6
	movl	%r12d, %eax
	vmovaps	1104(%rsp), %xmm7
	vmovaps	1120(%rsp), %xmm8
	vmovaps	1136(%rsp), %xmm9
	vmovaps	1152(%rsp), %xmm10
	vmovaps	1168(%rsp), %xmm11
	vmovaps	1184(%rsp), %xmm12
	vmovaps	1200(%rsp), %xmm13
	vmovaps	1216(%rsp), %xmm14
	vmovaps	1232(%rsp), %xmm15
	addq	$1256, %rsp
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
.L134:
	testq	%rax, %rax
	jne	.L473
	xorl	%eax, %eax
	movb	$0, 848(%rsp)
	movq	%rax, 840(%rsp)
	jmp	.L135
	.p2align 4,,10
	.p2align 3
.L472:
	xorl	%r8d, %r8d
	leaq	720(%rsp), %rdx
	leaq	832(%rsp), %rcx
.LEHB1:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE1:
	movq	%rax, 832(%rsp)
	movq	%rax, %rcx
	movq	720(%rsp), %rax
	movq	%rax, 848(%rsp)
.L133:
	movq	%r15, %rdx
	movq	%r14, %r8
	call	memcpy
	movq	720(%rsp), %rax
	movq	832(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 840(%rsp)
	cmpq	$3, %rax
	je	.L474
	cmpq	$7, %rax
	je	.L475
	cmpq	$4, %rax
	je	.L476
	cmpq	$5, %rax
	jne	.L477
	movq	832(%rsp), %rcx
	cmpl	$1885678893, (%rcx)
	je	.L478
.L154:
	movl	$5, %r8d
	leaq	.LC18(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L135
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L479
	movq	8(%rdi,%r13,8), %r15
	leaq	688(%rsp), %r14
	leaq	656(%rsp), %r13
	movq	%r15, %rcx
	call	strlen
	movq	%r15, %r9
	xorl	%edx, %edx
	movq	%r14, %rcx
	movq	%rax, 32(%rsp)
	movq	696(%rsp), %r8
.LEHB2:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE2:
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L474:
	movq	832(%rsp), %rax
	cmpw	$11565, (%rax)
	jne	.L135
	cmpb	$110, 2(%rax)
	jne	.L135
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L480
	movq	8(%rdi,%r13,8), %rcx
	call	atoi
	movl	%eax, 272(%rsp)
.L143:
	movq	832(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L171
.L303:
	movq	848(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L171:
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jl	.L172
	testl	%r12d, %r12d
	jle	.L130
	movl	%r12d, %ecx
	call	omp_set_num_threads
.L130:
	leaq	1032(%rsp), %rax
	leaq	888(%rsp), %rdi
	movabsq	$1152921504606846975, %r12
	vmovq	%rax, %xmm7
	leaq	1056(%rsp), %rax
	leaq	864(%rsp), %rdx
	vpinsrq	$1, %rax, %xmm7, %xmm6
	leaq	912(%rsp), %rax
	vmovq	%rdi, %xmm7
	vpinsrq	$1, %rax, %xmm7, %xmm1
	leaq	840(%rsp), %rax
	leaq	720(%rsp), %rbx
	vmovq	%rax, %xmm7
	leaq	984(%rsp), %rax
	leaq	800(%rsp), %rdi
	vpinsrq	$1, %rdx, %xmm7, %xmm7
	vmovdqa	%xmm7, 528(%rsp)
	vinserti128	$0x1, %xmm1, %ymm7, %ymm1
	vmovq	%rax, %xmm7
	leaq	1008(%rsp), %rax
	vmovdqu	%ymm1, 160(%rsp)
	vpinsrq	$1, %rax, %xmm7, %xmm0
	leaq	936(%rsp), %rax
	vmovq	%rax, %xmm7
	leaq	960(%rsp), %rax
	vpinsrq	$1, %rax, %xmm7, %xmm2
	vinserti128	$0x1, %xmm0, %ymm2, %ymm2
	vmovdqu	%ymm2, 128(%rsp)
	vzeroupper
	call	omp_get_max_threads
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%r14d, %r14d
	movl	%eax, 516(%rsp)
	xorl	%r13d, %r13d
	movslq	272(%rsp), %rax
	vmovdqu	128(%rsp), %ymm2
	vmovdqu	160(%rsp), %ymm1
	vmovdqu	%ymm0, 840(%rsp)
	movl	%eax, 832(%rsp)
	leaq	0(,%rax,8), %rbp
	movq	%rax, 128(%rsp)
	subq	$1, %rax
	movq	%rax, 160(%rsp)
	vmovdqu	%ymm0, 872(%rsp)
	vmovdqu	%ymm0, 904(%rsp)
	vmovdqu	%ymm0, 936(%rsp)
	vmovdqu	%ymm0, 968(%rsp)
	vmovdqu	%ymm0, 1000(%rsp)
	vmovdqu	%ymm0, 1032(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%xmm0, 1064(%rsp)
	vmovdqu	%ymm1, 720(%rsp)
	vmovdqu	%ymm2, 752(%rsp)
	vmovdqa	%xmm6, 784(%rsp)
	vzeroupper
	jmp	.L182
	.p2align 4,,10
	.p2align 3
.L481:
	cmpq	%rdx, %r12
	jb	.L441
	movq	%rbp, %rcx
.LEHB3:
	call	_Znwy
	movq	%rax, %rcx
	movq	%rbp, %r8
	xorl	%edx, %edx
	call	memset
	leaq	(%rax,%rbp), %rcx
	movq	%rax, (%r15)
	movq	%rcx, 8(%r15)
	movq	%rcx, 16(%r15)
	testq	%r14, %r14
	je	.L177
	movq	%rsi, %rdx
	movq	%r14, %rcx
	call	_ZdlPvy
.L177:
	addq	$8, %rbx
	cmpq	%rbx, %rdi
	je	.L181
.L482:
	movq	(%rbx), %rax
	movq	8(%rax), %r13
	movq	(%rax), %r14
.L182:
	movq	(%rbx), %r15
	movq	128(%rsp), %rdx
	movq	16(%r15), %rsi
	subq	%r14, %rsi
	movq	%rsi, %rax
	sarq	$3, %rax
	cmpq	%rdx, %rax
	jb	.L481
	movq	%r13, %r8
	subq	%r14, %r8
	movq	%r8, %rsi
	sarq	$3, %rsi
	cmpq	128(%rsp), %rsi
	jnb	.L178
	cmpq	%r14, %r13
	je	.L179
	xorl	%edx, %edx
	movq	%r14, %rcx
	call	memset
.L179:
	movq	160(%rsp), %r14
	xorl	%edx, %edx
	movq	%r13, %rcx
	addq	$8, %rbx
	subq	%rsi, %r14
	leaq	8(,%r14,8), %r8
	call	memset
	leaq	8(%r13,%r14,8), %rax
	movq	%rax, 8(%r15)
	cmpq	%rbx, %rdi
	jne	.L482
.L181:
	movq	936(%rsp), %rdx
	vmulsd	%xmm14, %xmm14, %xmm14
	movq	96(%rsp), %rax
	vxorps	%xmm6, %xmm6, %xmm6
	movq	840(%rsp), %rsi
	movq	864(%rsp), %rdi
	movq	%rdx, 288(%rsp)
	movq	960(%rsp), %rdx
	movq	%rax, _ZL8sm_state(%rip)
	movq	888(%rsp), %rbx
	movq	%rdx, 296(%rsp)
	movq	984(%rsp), %rdx
	movq	%rdx, 280(%rsp)
	movl	272(%rsp), %edx
	testl	%edx, %edx
	jle	.L183
	vmovsd	.LC3(%rip), %xmm8
	vcvtsi2sdl	%edx, %xmm6, %xmm4
	movabsq	$-7046029254386353131, %r11
	movq	912(%rsp), %r13
	vmovsd	.LC19(%rip), %xmm1
	vmovsd	.LC0(%rip), %xmm3
	leaq	(%rax,%r11), %rdx
	xorl	%eax, %eax
	vdivsd	%xmm4, %xmm8, %xmm4
	vmovsd	.LC20(%rip), %xmm2
	movabsq	$-4658895280553007687, %r9
	movabsq	$-7723592293110705685, %r8
	movabsq	$-2691343689449507777, %r12
	movabsq	$8709371129873690708, %r15
	movabsq	$-5382687378899015554, %r10
	.p2align 4
	.p2align 3
.L184:
	movq	%rdx, %r14
	shrq	$30, %r14
	xorq	%rdx, %r14
	imulq	%r9, %r14
	movq	%r14, %rcx
	shrq	$27, %rcx
	xorq	%r14, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r14
	shrq	$31, %r14
	xorq	%rcx, %r14
	leaq	(%rdx,%r11), %rcx
	shrq	$11, %r14
	vcvtsi2sdq	%r14, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %r14
	shrq	$30, %r14
	xorq	%rcx, %r14
	imulq	%r9, %r14
	vmovsd	%xmm0, (%rsi,%rax)
	movq	%r14, %rcx
	shrq	$27, %rcx
	xorq	%r14, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r14
	shrq	$31, %r14
	xorq	%rcx, %r14
	movabsq	$4354685564936845354, %rcx
	addq	%rdx, %rcx
	shrq	$11, %r14
	vcvtsi2sdq	%r14, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %r14
	shrq	$30, %r14
	xorq	%rcx, %r14
	imulq	%r9, %r14
	vmovsd	%xmm0, (%rdi,%rax)
	movq	%r14, %rcx
	shrq	$27, %rcx
	xorq	%r14, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r14
	shrq	$31, %r14
	xorq	%rcx, %r14
	leaq	(%rdx,%r12), %rcx
	shrq	$11, %r14
	vcvtsi2sdq	%r14, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %r14
	shrq	$30, %r14
	xorq	%rcx, %r14
	imulq	%r9, %r14
	vmovsd	%xmm0, (%rbx,%rax)
	movq	%r14, %rcx
	shrq	$27, %rcx
	xorq	%r14, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r14
	shrq	$31, %r14
	xorq	%rcx, %r14
	movq	288(%rsp), %rcx
	shrq	$11, %r14
	vcvtsi2sdq	%r14, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	leaq	(%rdx,%r15), %rcx
	movq	%rcx, %r14
	shrq	$30, %r14
	xorq	%rcx, %r14
	imulq	%r9, %r14
	movq	%r14, %rcx
	shrq	$27, %rcx
	xorq	%r14, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r14
	shrq	$31, %r14
	xorq	%rcx, %r14
	movq	296(%rsp), %rcx
	shrq	$11, %r14
	vcvtsi2sdq	%r14, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	movabsq	$1663341875487337577, %rcx
	addq	%rdx, %rcx
	addq	%r10, %rdx
	movq	%rcx, %r14
	shrq	$30, %r14
	xorq	%rcx, %r14
	imulq	%r9, %r14
	movq	%r14, %rcx
	shrq	$27, %rcx
	xorq	%r14, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r14
	shrq	$31, %r14
	xorq	%rcx, %r14
	movq	280(%rsp), %rcx
	shrq	$11, %r14
	vcvtsi2sdq	%r14, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	vmovsd	%xmm4, 0(%r13,%rax)
	addq	$8, %rax
	cmpq	%rax, %rbp
	jne	.L184
	movl	272(%rsp), %eax
	movq	96(%rsp), %rdx
	subl	$1, %eax
	addq	%r10, %rdx
	imulq	%rax, %r10
	movq	%rax, %r12
	addq	%rdx, %r10
	movq	280(%rsp), %rdx
	movq	%r10, _ZL8sm_state(%rip)
	vmovsd	%xmm0, (%rdx,%rax,8)
	vmovsd	%xmm4, 0(%r13,%rax,8)
	cmpb	$0, 515(%rsp)
	jne	.L188
.L186:
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovapd	%xmm11, %xmm10
	vmovapd	%xmm11, %xmm9
	vmovsd	%xmm11, 504(%rsp)
.L187:
	movq	128(%rsp), %r14
	leaq	560(%rsp), %rcx
	vmovdqa	1008(%rsp), %xmm15
	vmovdqa	1024(%rsp), %xmm7
	movq	1056(%rsp), %rbp
	movq	%r14, %rdx
	vmovq	%xmm15, %r15
	vpextrq	$1, %xmm7, 192(%rsp)
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE3:
	movq	%r14, %rdx
	leaq	592(%rsp), %rcx
.LEHB4:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE4:
	movq	%r14, %rdx
	leaq	624(%rsp), %rcx
.LEHB5:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE5:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	%rax, 520(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	656(%rsp), %r12
	movq	%rax, 160(%rsp)
	movq	664(%rsp), %rax
	cmpq	$4, %rax
	je	.L483
	cmpq	$7, %rax
	je	.L484
	vpblendw	$15, %xmm15, %xmm7, %xmm8
	cmpq	$8, %rax
	je	.L485
	cmpq	$10, %rax
	jne	.L210
	movl	$10, %r8d
	leaq	.LC22(%rip), %rdx
	movq	%r12, %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L194
	vmovq	%rbx, %xmm5
	movq	1016(%rsp), %r8
	vpinsrq	$1, 912(%rsp), %xmm5, %xmm0
	vmovq	%rsi, %xmm5
	vpinsrq	$1, %rdi, %xmm5, %xmm1
	vinserti128	$0x1, %xmm0, %ymm1, %ymm5
	vmovdqu	%ymm5, 96(%rsp)
	cmpq	%r8, %r15
	je	.L211
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	vzeroupper
	call	memset
.L211:
	movq	1040(%rsp), %r8
	vpextrq	$1, %xmm7, %rax
	cmpq	%rax, %r8
	je	.L212
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	vzeroupper
	call	memset
.L212:
	movq	1064(%rsp), %r8
	cmpq	%r8, %rbp
	je	.L213
	subq	%rbp, %r8
	xorl	%edx, %edx
	movq	%rbp, %rcx
	vzeroupper
	call	memset
.L213:
	movl	272(%rsp), %eax
	xorl	%r9d, %r9d
	vmovdqu	96(%rsp), %ymm5
	movq	%rbp, 776(%rsp)
	vmovdqu	%xmm8, 760(%rsp)
	xorl	%r8d, %r8d
	leaq	720(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.1(%rip), %rcx
	movl	%eax, 784(%rsp)
	vmovdqu	%ymm5, 728(%rsp)
	vmovsd	%xmm14, 720(%rsp)
	vzeroupper
	call	GOMP_parallel
	jmp	.L197
	.p2align 4,,10
	.p2align 3
.L475:
	movq	832(%rsp), %rax
	cmpl	$1953705261, (%rax)
	jne	.L135
	cmpl	$1936745844, 3(%rax)
	jne	.L135
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L486
	movq	8(%rdi,%r13,8), %rcx
	call	atoi
	movl	%eax, 276(%rsp)
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L178:
	cmpq	$0, 128(%rsp)
	je	.L180
	movq	%r14, %rcx
	movq	%rbp, %r8
	xorl	%edx, %edx
	addq	%rbp, %r14
	call	memset
.L180:
	cmpq	%r13, %r14
	je	.L177
	movq	%r14, 8(%r15)
	jmp	.L177
	.p2align 4,,10
	.p2align 3
.L476:
	movq	832(%rsp), %rax
	cmpl	$1952722221, (%rax)
	jne	.L135
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L487
	movq	8(%rdi,%r13,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm12
	jmp	.L143
	.p2align 4,,10
	.p2align 3
.L477:
	cmpq	$6, %rax
	je	.L158
	cmpq	$9, %rax
	jne	.L488
	movq	832(%rsp), %rcx
	movl	$9, %r8d
	leaq	.LC32(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L135
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L489
	movq	8(%rdi,%r13,8), %rcx
	call	atoi
	movl	%eax, %r12d
	jmp	.L143
.L158:
	movq	832(%rsp), %rax
	cmpl	$1702047021, (%rax)
	jne	.L135
	cmpw	$25701, 4(%rax)
	jne	.L135
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L490
	movq	8(%rdi,%r13,8), %rcx
	movl	$10, %r8d
	xorl	%edx, %edx
	call	strtoull
	movq	%rax, 96(%rsp)
	jmp	.L143
.L478:
	cmpb	$115, 4(%rcx)
	jne	.L154
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L491
	movq	8(%rdi,%r13,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm14
	jmp	.L143
.L484:
	movl	$7, %r8d
	leaq	.LC21(%rip), %rdx
	movq	%r12, %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L194
	movq	1016(%rsp), %r8
	movq	912(%rsp), %r12
	cmpq	%r8, %r15
	je	.L201
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L201:
	movq	1040(%rsp), %r8
	vpextrq	$1, %xmm7, %rax
	cmpq	%rax, %r8
	je	.L202
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L202:
	movq	1064(%rsp), %r8
	cmpq	%r8, %rbp
	je	.L203
	subq	%rbp, %r8
	xorl	%edx, %edx
	movq	%rbp, %rcx
	call	memset
.L203:
	movl	272(%rsp), %eax
	testl	%eax, %eax
	jle	.L197
	cmpl	$1, %eax
	je	.L197
	movl	%eax, %edx
	vpextrq	$1, %xmm7, %r13
	movq	%r15, %r8
	movq	%rbp, %r9
	movq	%rdx, 200(%rsp)
	vmovsd	.LC3(%rip), %xmm8
	subq	%r15, %r13
	xorl	%ecx, %ecx
	movl	$1, %r14d
	movl	%eax, %r15d
	.p2align 4
	.p2align 3
.L204:
	movq	192(%rsp), %rax
	movq	%r14, 96(%rsp)
	leaq	(%r8,%rcx), %r11
	leaq	(%r8,%r14,8), %rdx
	leaq	(%rax,%rcx), %r10
	movq	%r14, %rax
	.p2align 4
	.p2align 3
.L205:
	vmovsd	(%rsi,%rax,8), %xmm3
	vmovsd	(%rdi,%rax,8), %xmm2
	vsubsd	(%rsi,%rcx), %xmm3, %xmm3
	vsubsd	(%rdi,%rcx), %xmm2, %xmm2
	vmovsd	(%rbx,%rax,8), %xmm1
	vsubsd	(%rbx,%rcx), %xmm1, %xmm1
	vmulsd	%xmm2, %xmm2, %xmm4
	vmulsd	%xmm3, %xmm3, %xmm0
	vaddsd	%xmm4, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm4
	vaddsd	%xmm4, %xmm0, %xmm0
	vaddsd	%xmm14, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm8, %xmm0
	vmulsd	%xmm0, %xmm0, %xmm4
	vmulsd	%xmm0, %xmm4, %xmm0
	vmulsd	(%r12,%rax,8), %xmm0, %xmm4
	vmulsd	(%r12,%rcx), %xmm0, %xmm0
	vmulsd	%xmm4, %xmm3, %xmm5
	vaddsd	(%r11), %xmm5, %xmm5
	vmulsd	%xmm0, %xmm3, %xmm3
	vmovsd	%xmm5, (%r11)
	vmulsd	%xmm4, %xmm2, %xmm5
	vaddsd	(%r10), %xmm5, %xmm5
	vmulsd	%xmm4, %xmm1, %xmm4
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vmovsd	%xmm5, (%r10)
	vaddsd	(%r9), %xmm4, %xmm4
	vmovsd	%xmm4, (%r9)
	vmovsd	(%rdx), %xmm4
	vsubsd	%xmm3, %xmm4, %xmm3
	vmovsd	%xmm3, (%rdx)
	vmovsd	0(%r13,%rdx), %xmm3
	vsubsd	%xmm2, %xmm3, %xmm2
	vmovsd	%xmm2, 0(%r13,%rdx)
	vmovsd	0(%rbp,%rax,8), %xmm0
	addq	$8, %rdx
	vsubsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, 0(%rbp,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %r15d
	jg	.L205
	movq	96(%rsp), %r14
	addq	$8, %r9
	addq	$8, %rcx
	addq	$1, %r14
	cmpq	200(%rsp), %r14
	jne	.L204
	movq	%r8, %r15
	jmp	.L197
.L483:
	cmpl	$1819047270, (%r12)
	jne	.L194
	movq	912(%rsp), %rax
	vpblendw	$15, %xmm15, %xmm7, %xmm0
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	vmovq	%rsi, %xmm5
	leaq	720(%rsp), %rdx
	vmovdqu	%xmm0, 760(%rsp)
	leaq	_ZL11forces_fullR6Systemd._omp_fn.0(%rip), %rcx
	movq	%rax, 752(%rsp)
	movl	272(%rsp), %eax
	vpinsrq	$1, %rdi, %xmm5, %xmm0
	movq	%rbp, 776(%rsp)
	movq	%rbx, 744(%rsp)
	movl	%eax, 784(%rsp)
	vmovdqu	%xmm0, 728(%rsp)
	vmovsd	%xmm14, 720(%rsp)
	call	GOMP_parallel
.L197:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	vmovsd	.LC25(%rip), %xmm8
	subq	160(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	movl	276(%rsp), %edx
	vdivsd	%xmm8, %xmm0, %xmm13
	vxorpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm13, %xmm13
	testl	%edx, %edx
	jle	.L308
	movq	296(%rsp), %rax
	leaq	560(%rsp), %rdx
	vmovq	288(%rsp), %xmm5
	vpblendw	$15, %xmm15, %xmm7, %xmm7
	movl	$0, 96(%rsp)
	vmovsd	.LC3(%rip), %xmm15
	vmovdqa	%xmm7, 464(%rsp)
	vpinsrq	$1, %rax, %xmm5, %xmm1
	vmovq	280(%rsp), %xmm5
	vmovq	%rsi, %xmm7
	vpinsrq	$1, %rdi, %xmm7, %xmm7
	vmovdqa	%xmm7, 480(%rsp)
	vpinsrq	$1, %r15, %xmm5, %xmm0
	vinserti128	$0x1, %xmm0, %ymm1, %ymm5
	vmovdqu	%ymm5, 304(%rsp)
	vmovq	%rdx, %xmm5
	leaq	592(%rsp), %rdx
	vpinsrq	$1, %rdx, %xmm5, %xmm0
	vmovq	192(%rsp), %xmm5
	vpinsrq	$1, %rbp, %xmm5, %xmm1
	vinserti128	$0x1, %xmm0, %ymm1, %ymm5
	vmovdqu	%ymm5, 336(%rsp)
	vmovq	%rbx, %xmm5
	vpinsrq	$1, 288(%rsp), %xmm5, %xmm0
	vinserti128	$0x1, %xmm0, %ymm7, %ymm7
	vmovdqu	%ymm7, 400(%rsp)
	vmovq	%rax, %xmm7
	vpinsrq	$1, 280(%rsp), %xmm7, %xmm1
	vmovq	%r15, %xmm7
	vpinsrq	$1, 192(%rsp), %xmm7, %xmm0
	leaq	624(%rsp), %rax
	vinserti128	$0x1, %xmm0, %ymm1, %ymm7
	vmovdqu	%ymm7, 432(%rsp)
	vmovq	%rdx, %xmm7
	vpinsrq	$1, %rax, %xmm7, %xmm0
	vmovq	%rbp, %xmm7
	leaq	560(%rsp), %rax
	vpinsrq	$1, %rax, %xmm7, %xmm1
	vinserti128	$0x1, %xmm0, %ymm1, %ymm7
	vmovdqu	%ymm7, 368(%rsp)
	vxorpd	%xmm7, %xmm7, %xmm7
	vzeroupper
	.p2align 4
	.p2align 3
.L248:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	vmovdqu	400(%rsp), %ymm5
	movq	%rax, 200(%rsp)
	movl	272(%rsp), %eax
	leaq	720(%rsp), %rdx
	leaq	main._omp_fn.0(%rip), %rcx
	vmovdqu	%ymm5, 728(%rsp)
	vmovdqu	432(%rsp), %ymm5
	movl	%eax, 824(%rsp)
	vmovdqu	%ymm5, 760(%rsp)
	vmovdqu	368(%rsp), %ymm5
	vmovsd	%xmm12, 720(%rsp)
	vmovdqu	%ymm5, 792(%rsp)
	vzeroupper
	call	GOMP_parallel
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	%rax, 208(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	656(%rsp), %r12
	movq	%rax, 240(%rsp)
	movq	664(%rsp), %rax
	cmpq	$4, %rax
	je	.L492
	cmpq	$7, %rax
	je	.L493
	cmpq	$8, %rax
	je	.L494
	cmpq	$10, %rax
	jne	.L495
	movabsq	$7885649433271826803, %rax
	cmpq	%rax, (%r12)
	je	.L496
.L194:
	movl	$2, %ecx
.LEHB6:
	call	*__imp___acrt_iob_func(%rip)
	movq	%r12, %r8
	leaq	.LC24(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
.L188:
	leaq	832(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	call	_ZL12total_energyRK6Systemd
	vmovsd	%xmm0, 504(%rsp)
	cmpl	$2, %r12d
	jbe	.L307
	movl	272(%rsp), %ecx
	vxorpd	%xmm11, %xmm11, %xmm11
	movq	288(%rsp), %r8
	xorl	%eax, %eax
	movq	296(%rsp), %r9
	movq	280(%rsp), %r10
	vmovapd	%xmm11, %xmm10
	vmovapd	%xmm11, %xmm9
	shrl	$2, %ecx
	movl	%ecx, %edx
	salq	$5, %rdx
	.p2align 4
	.p2align 3
.L190:
	vmovupd	0(%r13,%rax), %ymm0
	vmulpd	(%r8,%rax), %ymm0, %ymm1
	vaddsd	%xmm1, %xmm9, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm2
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm3, %xmm2, %xmm2
	vaddsd	%xmm2, %xmm1, %xmm9
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm9, %xmm9
	vmulpd	(%r9,%rax), %ymm0, %ymm1
	vmulpd	(%r10,%rax), %ymm0, %ymm0
	addq	$32, %rax
	vaddsd	%xmm1, %xmm10, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm2
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm3, %xmm2, %xmm2
	vaddsd	%xmm2, %xmm1, %xmm10
	vaddsd	%xmm0, %xmm11, %xmm2
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm10, %xmm10
	vunpckhpd	%xmm0, %xmm0, %xmm1
	vextractf128	$0x1, %ymm0, %xmm0
	vaddsd	%xmm2, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm11
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm11, %xmm11
	cmpq	%rdx, %rax
	jne	.L190
	sall	$2, %ecx
	cmpl	272(%rsp), %ecx
	je	.L464
	movl	%ecx, %r8d
	vzeroupper
.L189:
	movl	272(%rsp), %eax
	subl	%ecx, %eax
	cmpl	$1, %eax
	je	.L191
	movq	288(%rsp), %rdx
	vmovupd	0(%r13,%rcx,8), %xmm0
	vmulpd	(%rdx,%rcx,8), %xmm0, %xmm1
	movq	296(%rsp), %rdx
	vaddsd	%xmm9, %xmm1, %xmm2
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm2, %xmm9
	vmulpd	(%rdx,%rcx,8), %xmm0, %xmm1
	movq	280(%rsp), %rdx
	vmulpd	(%rdx,%rcx,8), %xmm0, %xmm0
	movl	%eax, %edx
	andl	$-2, %edx
	vaddsd	%xmm10, %xmm1, %xmm2
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm2, %xmm10
	vaddsd	%xmm11, %xmm0, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm11
	testb	$1, %al
	je	.L187
	addl	%edx, %r8d
.L191:
	movq	288(%rsp), %rax
	vmovsd	0(%r13,%r8,8), %xmm0
	vmulsd	(%rax,%r8,8), %xmm0, %xmm1
	movq	296(%rsp), %rax
	vaddsd	%xmm1, %xmm9, %xmm9
	vmulsd	(%rax,%r8,8), %xmm0, %xmm1
	movq	280(%rsp), %rax
	vmulsd	(%rax,%r8,8), %xmm0, %xmm0
	vaddsd	%xmm1, %xmm10, %xmm10
	vaddsd	%xmm0, %xmm11, %xmm11
	jmp	.L187
.L210:
	cmpq	$11, %rax
	jne	.L194
	movl	$11, %r8d
	leaq	.LC23(%rip), %rdx
	movq	%r12, %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L194
	leaq	832(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	call	_ZL10forces_symR6Systemd7SymMode.constprop.1
	jmp	.L197
.L464:
	vzeroupper
	jmp	.L187
	.p2align 4,,10
	.p2align 3
.L492:
	cmpl	$1819047270, (%r12)
	jne	.L194
	vmovdqa	464(%rsp), %xmm5
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	_ZL11forces_fullR6Systemd._omp_fn.0(%rip), %rcx
	movq	912(%rsp), %rax
	leaq	720(%rsp), %rdx
	movq	%rbp, 776(%rsp)
	vmovdqu	%xmm5, 760(%rsp)
	vmovdqa	480(%rsp), %xmm5
	movq	%rax, 752(%rsp)
	movl	272(%rsp), %eax
	movq	%rbx, 744(%rsp)
	movl	%eax, 784(%rsp)
	vmovdqu	%xmm5, 728(%rsp)
	vmovsd	%xmm14, 720(%rsp)
	call	GOMP_parallel
.L220:
	movq	208(%rsp), %rax
	subq	200(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm7, %xmm0, %xmm7
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	240(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm13, %xmm13
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	vmovdqu	304(%rsp), %ymm5
	movq	%rax, %r12
	movl	272(%rsp), %eax
	vmovsd	%xmm12, 720(%rsp)
	leaq	720(%rsp), %rdx
	vmovdqu	%ymm5, 728(%rsp)
	leaq	main._omp_fn.1(%rip), %rcx
	vmovdqu	336(%rsp), %ymm5
	movl	%eax, 800(%rsp)
	leaq	624(%rsp), %rax
	movq	%rax, 792(%rsp)
	vmovdqu	%ymm5, 760(%rsp)
	vzeroupper
	call	GOMP_parallel
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	addl	$1, 96(%rsp)
	movl	276(%rsp), %edx
	subq	%r12, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm7, %xmm7
	cmpl	%edx, 96(%rsp)
	jne	.L248
.L214:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	696(%rsp), %r13
	movq	912(%rsp), %r14
	movq	%rax, 160(%rsp)
	cmpb	$0, 515(%rsp)
	jne	.L497
	vxorpd	%xmm12, %xmm12, %xmm12
	vmovapd	%xmm12, %xmm14
	vmovapd	%xmm12, %xmm15
	vmovsd	%xmm12, 200(%rsp)
	testq	%r13, %r13
	jne	.L256
.L259:
	movl	272(%rsp), %eax
	vxorpd	%xmm0, %xmm0, %xmm0
	leal	-1(%rax), %r12d
	testl	%eax, %eax
	jle	.L257
.L263:
	cmpl	$2, %r12d
	jbe	.L313
.L258:
	movl	272(%rsp), %ecx
	xorl	%eax, %eax
	vxorpd	%xmm2, %xmm2, %xmm2
	shrl	$2, %ecx
	movl	%ecx, %edx
	salq	$5, %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L266:
	vmovupd	(%rsi,%rax), %ymm0
	vaddpd	(%rdi,%rax), %ymm0, %ymm0
	vaddpd	(%rbx,%rax), %ymm0, %ymm1
	addq	$32, %rax
	vaddsd	%xmm2, %xmm1, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm0
	vaddsd	%xmm0, %xmm3, %xmm3
	vextractf128	$0x1, %ymm1, %xmm0
	vaddsd	%xmm3, %xmm0, %xmm2
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm2, %xmm2
	cmpq	%rdx, %rax
	jne	.L266
	sall	$2, %ecx
	vmovapd	%xmm2, %xmm0
	movl	%ecx, %eax
	cmpl	%ecx, 272(%rsp)
	je	.L466
.L265:
	movl	272(%rsp), %edx
	subl	%ecx, %edx
	cmpl	$1, %edx
	je	.L267
	vmovupd	(%rsi,%rcx,8), %xmm1
	vaddpd	(%rdi,%rcx,8), %xmm1, %xmm1
	vaddpd	(%rbx,%rcx,8), %xmm1, %xmm1
	movl	%edx, %ecx
	andl	$-2, %ecx
	andb	$1, %dl
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	je	.L466
	addl	%ecx, %eax
.L267:
	vmovsd	(%rsi,%rax,8), %xmm1
	vaddsd	(%rdi,%rax,8), %xmm1, %xmm1
	vaddsd	(%rbx,%rax,8), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vzeroupper
.L257:
	movl	276(%rsp), %edx
	movl	272(%rsp), %r9d
	vmovsd	%xmm0, 80(%rsp)
	leaq	.LC29(%rip), %rcx
	movq	160(%rsp), %rax
	subq	520(%rsp), %rax
	vmovsd	%xmm7, 64(%rsp)
	vcvtsi2sdl	%r9d, %xmm6, %xmm1
	vcvtsi2sdl	%edx, %xmm6, %xmm0
	vcvtsi2sdq	%rax, %xmm6, %xmm6
	vdivsd	%xmm8, %xmm6, %xmm6
	vaddsd	.LC3(%rip), %xmm0, %xmm0
	movl	516(%rsp), %eax
	movl	%edx, 32(%rsp)
	leaq	.LC28(%rip), %rdx
	movq	656(%rsp), %r8
	vmovsd	%xmm13, 56(%rsp)
	movl	%eax, 40(%rsp)
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, 72(%rsp)
	vmovsd	%xmm6, 48(%rsp)
	call	__mingw_printf
	cmpb	$0, 515(%rsp)
	je	.L268
	vmovsd	%xmm15, 64(%rsp)
	vmovapd	%xmm9, %xmm3
	vmovsd	200(%rsp), %xmm2
	vmovsd	504(%rsp), %xmm1
	vmovsd	%xmm14, 56(%rsp)
	vmovq	%xmm9, %r9
	leaq	.LC30(%rip), %rcx
	vmovsd	%xmm12, 48(%rsp)
	vmovq	%xmm2, %r8
	vmovq	%xmm1, %rdx
	vmovsd	%xmm11, 40(%rsp)
	vmovsd	%xmm10, 32(%rsp)
	call	__mingw_printf
.L268:
	leaq	.LC31(%rip), %rcx
	call	__mingw_printf
	xorl	%r12d, %r12d
.L264:
	movq	624(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L269
	movq	640(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L269:
	movq	592(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L270
	movq	608(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L270:
	movq	560(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L271
	movq	576(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L271:
	testq	%rbp, %rbp
	je	.L272
	movq	1072(%rsp), %rdx
	movq	%rbp, %rcx
	subq	%rbp, %rdx
	call	_ZdlPvy
.L272:
	movq	192(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L273
	movq	1048(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L273:
	testq	%r15, %r15
	je	.L274
	movq	1024(%rsp), %rdx
	movq	%r15, %rcx
	subq	%r15, %rdx
	call	_ZdlPvy
.L274:
	movq	280(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L275
	movq	1000(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L275:
	movq	296(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L276
	movq	976(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L276:
	movq	288(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L277
	movq	952(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L277:
	testq	%r14, %r14
	je	.L278
	movq	928(%rsp), %rdx
	movq	%r14, %rcx
	subq	%r14, %rdx
	call	_ZdlPvy
.L278:
	testq	%rbx, %rbx
	je	.L279
	movq	904(%rsp), %rdx
	movq	%rbx, %rcx
	subq	%rbx, %rdx
	call	_ZdlPvy
.L279:
	testq	%rdi, %rdi
	je	.L280
	movq	880(%rsp), %rdx
	movq	%rdi, %rcx
	subq	%rdi, %rdx
	call	_ZdlPvy
.L280:
	testq	%rsi, %rsi
	je	.L170
	movq	856(%rsp), %rdx
	movq	%rsi, %rcx
	subq	%rsi, %rdx
	call	_ZdlPvy
	jmp	.L170
	.p2align 4,,10
	.p2align 3
.L493:
	cmpl	$762149235, (%r12)
	jne	.L194
	cmpl	$1902474029, 3(%r12)
	jne	.L194
	movq	1016(%rsp), %r8
	movq	912(%rsp), %r12
	cmpq	%r8, %r15
	je	.L226
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L226:
	movq	1040(%rsp), %r8
	movq	192(%rsp), %rax
	cmpq	%r8, %rax
	je	.L227
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L227:
	movq	1064(%rsp), %r8
	cmpq	%r8, %rbp
	je	.L228
	subq	%rbp, %r8
	xorl	%edx, %edx
	movq	%rbp, %rcx
	call	memset
.L228:
	movl	272(%rsp), %eax
	testl	%eax, %eax
	jle	.L220
	cmpl	$1, %eax
	je	.L220
	movl	%eax, %edx
	movq	192(%rsp), %r13
	movq	%r15, %r8
	movq	%rbp, %r9
	movq	%rdx, 496(%rsp)
	xorl	%ecx, %ecx
	movl	$1, %r14d
	subq	%r15, %r13
	movl	%eax, %r15d
	.p2align 4
	.p2align 3
.L229:
	movq	192(%rsp), %rax
	movq	%r14, 160(%rsp)
	leaq	(%rcx,%r8), %r11
	leaq	(%r8,%r14,8), %rdx
	leaq	(%rcx,%rax), %r10
	movq	%r14, %rax
	.p2align 4
	.p2align 3
.L230:
	vmovsd	(%rsi,%rax,8), %xmm3
	vmovsd	(%rdi,%rax,8), %xmm2
	vsubsd	(%rsi,%rcx), %xmm3, %xmm3
	vsubsd	(%rdi,%rcx), %xmm2, %xmm2
	vmovsd	(%rbx,%rax,8), %xmm1
	vsubsd	(%rbx,%rcx), %xmm1, %xmm1
	vmulsd	%xmm2, %xmm2, %xmm4
	vmulsd	%xmm3, %xmm3, %xmm0
	vaddsd	%xmm4, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm4
	vaddsd	%xmm4, %xmm0, %xmm0
	vaddsd	%xmm14, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm15, %xmm0
	vmulsd	%xmm0, %xmm0, %xmm4
	vmulsd	%xmm0, %xmm4, %xmm0
	vmulsd	(%r12,%rax,8), %xmm0, %xmm4
	vmulsd	(%r12,%rcx), %xmm0, %xmm0
	vmulsd	%xmm4, %xmm3, %xmm5
	vaddsd	(%r11), %xmm5, %xmm5
	vmulsd	%xmm0, %xmm3, %xmm3
	vmovsd	%xmm5, (%r11)
	vmulsd	%xmm4, %xmm2, %xmm5
	vaddsd	(%r10), %xmm5, %xmm5
	vmulsd	%xmm4, %xmm1, %xmm4
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vmovsd	%xmm5, (%r10)
	vaddsd	(%r9), %xmm4, %xmm4
	vmovsd	%xmm4, (%r9)
	vmovsd	(%rdx), %xmm4
	vsubsd	%xmm3, %xmm4, %xmm4
	vmovsd	%xmm4, (%rdx)
	vmovsd	0(%r13,%rdx), %xmm3
	vsubsd	%xmm2, %xmm3, %xmm3
	vmovsd	%xmm3, 0(%r13,%rdx)
	vmovsd	0(%rbp,%rax,8), %xmm0
	addq	$8, %rdx
	vsubsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, 0(%rbp,%rax,8)
	addq	$1, %rax
	cmpl	%eax, %r15d
	jg	.L230
	movq	160(%rsp), %r14
	addq	$8, %r9
	addq	$8, %rcx
	addq	$1, %r14
	cmpq	496(%rsp), %r14
	jne	.L229
	movq	%r8, %r15
	jmp	.L220
.L495:
	cmpq	$11, %rax
	jne	.L194
	movabsq	$8532476795154168179, %rax
	cmpq	%rax, (%r12)
	jne	.L194
	cmpl	$1702125942, 7(%r12)
	jne	.L194
	leaq	832(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	call	_ZL10forces_symR6Systemd7SymMode.constprop.1
	jmp	.L220
	.p2align 4,,10
	.p2align 3
.L494:
	movabsq	$7305790163541391731, %rax
	cmpq	%rax, (%r12)
	jne	.L194
	movq	1016(%rsp), %r8
	movq	912(%rsp), %r12
	cmpq	%r8, %r15
	je	.L235
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L235:
	movq	1040(%rsp), %r8
	movq	192(%rsp), %rax
	cmpq	%r8, %rax
	je	.L236
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L236:
	movq	1064(%rsp), %r8
	cmpq	%r8, %rbp
	je	.L237
	subq	%rbp, %r8
	xorl	%edx, %edx
	movq	%rbp, %rcx
	call	memset
.L237:
	vmovdqa	464(%rsp), %xmm5
	movl	272(%rsp), %eax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	720(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.0(%rip), %rcx
	movq	%rbp, 776(%rsp)
	vmovdqu	%xmm5, 760(%rsp)
	vmovdqa	480(%rsp), %xmm5
	movq	%r12, 752(%rsp)
	movq	%rbx, 744(%rsp)
	movl	%eax, 784(%rsp)
	vmovdqu	%xmm5, 728(%rsp)
	vmovsd	%xmm14, 720(%rsp)
	call	GOMP_parallel
	jmp	.L220
.L496:
	cmpw	$25449, 8(%r12)
	jne	.L194
	movq	1016(%rsp), %r8
	movq	912(%rsp), %r12
	cmpq	%r8, %r15
	je	.L242
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L242:
	movq	1040(%rsp), %r8
	movq	192(%rsp), %rax
	cmpq	%r8, %rax
	je	.L243
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L243:
	movq	1064(%rsp), %r8
	cmpq	%r8, %rbp
	je	.L244
	subq	%rbp, %r8
	xorl	%edx, %edx
	movq	%rbp, %rcx
	call	memset
.L244:
	vmovdqa	464(%rsp), %xmm5
	movl	272(%rsp), %eax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	720(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.1(%rip), %rcx
	movq	%rbp, 776(%rsp)
	vmovdqu	%xmm5, 760(%rsp)
	vmovdqa	480(%rsp), %xmm5
	movq	%r12, 752(%rsp)
	movq	%rbx, 744(%rsp)
	movl	%eax, 784(%rsp)
	vmovdqu	%xmm5, 728(%rsp)
	vmovsd	%xmm14, 720(%rsp)
	call	GOMP_parallel
	jmp	.L220
.L466:
	vzeroupper
	jmp	.L257
.L497:
	leaq	832(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	call	_ZL12total_energyRK6Systemd
	movl	272(%rsp), %eax
	vmovsd	%xmm0, 200(%rsp)
	testl	%eax, %eax
	jle	.L250
	leal	-1(%rax), %r12d
	cmpl	$2, %r12d
	jbe	.L309
	shrl	$2, %eax
	vxorpd	%xmm15, %xmm15, %xmm15
	movq	288(%rsp), %r8
	movq	296(%rsp), %r9
	movl	%eax, %edx
	vmovapd	%xmm15, %xmm14
	vmovapd	%xmm15, %xmm12
	xorl	%eax, %eax
	movq	280(%rsp), %r10
	movq	%rdx, %rcx
	salq	$5, %rdx
	.p2align 4
	.p2align 3
.L252:
	vmovupd	(%r14,%rax), %ymm0
	vmulpd	(%r8,%rax), %ymm0, %ymm1
	vaddsd	%xmm12, %xmm1, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm2
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm3, %xmm2, %xmm2
	vaddsd	%xmm2, %xmm1, %xmm12
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm12, %xmm12
	vmulpd	(%r9,%rax), %ymm0, %ymm1
	vmulpd	(%r10,%rax), %ymm0, %ymm0
	addq	$32, %rax
	vaddsd	%xmm14, %xmm1, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm2
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm3, %xmm2, %xmm2
	vaddsd	%xmm2, %xmm1, %xmm14
	vaddsd	%xmm15, %xmm0, %xmm2
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm14, %xmm14
	vunpckhpd	%xmm0, %xmm0, %xmm1
	vextractf128	$0x1, %ymm0, %xmm0
	vaddsd	%xmm2, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm15
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm15, %xmm15
	cmpq	%rax, %rdx
	jne	.L252
	sall	$2, %ecx
	cmpl	272(%rsp), %ecx
	je	.L253
	movl	%ecx, %r8d
.L251:
	movl	272(%rsp), %edx
	subl	%ecx, %edx
	cmpl	$1, %edx
	je	.L254
	movq	288(%rsp), %rax
	vmovupd	(%r14,%rcx,8), %xmm0
	vmulpd	(%rax,%rcx,8), %xmm0, %xmm1
	movq	296(%rsp), %rax
	vaddsd	%xmm12, %xmm1, %xmm2
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm2, %xmm12
	vmulpd	(%rax,%rcx,8), %xmm0, %xmm1
	movq	280(%rsp), %rax
	vmulpd	(%rax,%rcx,8), %xmm0, %xmm0
	movl	%edx, %eax
	andl	$-2, %eax
	andb	$1, %dl
	vaddsd	%xmm14, %xmm1, %xmm2
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm2, %xmm14
	vaddsd	%xmm15, %xmm0, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm1, %xmm15
	je	.L255
	addl	%eax, %r8d
.L254:
	movq	288(%rsp), %rax
	vmovsd	(%r14,%r8,8), %xmm0
	vmulsd	(%rax,%r8,8), %xmm0, %xmm1
	movq	296(%rsp), %rax
	vaddsd	%xmm1, %xmm12, %xmm12
	vmulsd	(%rax,%r8,8), %xmm0, %xmm1
	movq	280(%rsp), %rax
	vmulsd	(%rax,%r8,8), %xmm0, %xmm0
	vaddsd	%xmm1, %xmm14, %xmm14
	vaddsd	%xmm0, %xmm15, %xmm15
.L255:
	testq	%r13, %r13
	je	.L263
.L470:
	vzeroupper
.L256:
	movq	688(%rsp), %rcx
	leaq	.LC26(%rip), %rdx
	call	fopen
	movq	%rax, 96(%rsp)
	testq	%rax, %rax
	je	.L498
	movq	96(%rsp), %r9
	leaq	888(%rsp), %rax
	movl	$4, %edx
	leaq	556(%rsp), %rcx
	vmovq	%rax, %xmm5
	leaq	936(%rsp), %rax
	movl	$1, %r8d
	vpinsrq	$1, %rax, %xmm5, %xmm1
	leaq	1008(%rsp), %rax
	vmovdqa	528(%rsp), %xmm5
	vinserti128	$0x1, %xmm1, %ymm5, %ymm1
	vmovq	%rax, %xmm5
	leaq	1032(%rsp), %rax
	vmovdqu	%ymm1, 240(%rsp)
	vpinsrq	$1, %rax, %xmm5, %xmm2
	leaq	960(%rsp), %rax
	vmovq	%rax, %xmm5
	leaq	984(%rsp), %rax
	vpinsrq	$1, %rax, %xmm5, %xmm0
	movl	272(%rsp), %eax
	vinserti128	$0x1, %xmm2, %ymm0, %ymm0
	movl	%eax, 556(%rsp)
	vmovdqu	%ymm0, 208(%rsp)
	vzeroupper
	call	fwrite
	leaq	1056(%rsp), %rax
	leaq	720(%rsp), %r12
	vmovdqu	240(%rsp), %ymm1
	vmovdqu	208(%rsp), %ymm0
	movq	%rax, 784(%rsp)
	leaq	792(%rsp), %r13
	vmovdqu	%ymm1, 720(%rsp)
	vmovdqu	%ymm0, 752(%rsp)
	vzeroupper
	.p2align 4
	.p2align 3
.L262:
	movq	(%r12), %rax
	movq	96(%rsp), %r9
	movl	$8, %edx
	movq	128(%rsp), %r8
	movq	(%rax), %rcx
	call	fwrite
	addq	$8, %r12
	cmpq	%r13, %r12
	jne	.L262
	movq	96(%rsp), %rcx
	call	fclose
.LEHE6:
	jmp	.L259
.L485:
	movabsq	$7305790163541391731, %rax
	cmpq	%rax, (%r12)
	jne	.L194
	vmovq	%rbx, %xmm5
	movq	1016(%rsp), %r8
	vpinsrq	$1, 912(%rsp), %xmm5, %xmm0
	vmovq	%rsi, %xmm5
	vpinsrq	$1, %rdi, %xmm5, %xmm1
	vinserti128	$0x1, %xmm0, %ymm1, %ymm5
	vmovdqu	%ymm5, 96(%rsp)
	cmpq	%r8, %r15
	je	.L207
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	vzeroupper
	call	memset
.L207:
	movq	1040(%rsp), %r8
	vpextrq	$1, %xmm7, %rax
	cmpq	%rax, %r8
	je	.L208
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	vzeroupper
	call	memset
.L208:
	movq	1064(%rsp), %r8
	cmpq	%r8, %rbp
	je	.L209
	subq	%rbp, %r8
	xorl	%edx, %edx
	movq	%rbp, %rcx
	vzeroupper
	call	memset
.L209:
	movl	272(%rsp), %eax
	xorl	%r9d, %r9d
	vmovdqu	96(%rsp), %ymm5
	movq	%rbp, 776(%rsp)
	vmovdqu	%xmm8, 760(%rsp)
	xorl	%r8d, %r8d
	leaq	720(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.0(%rip), %rcx
	movl	%eax, 784(%rsp)
	vmovdqu	%ymm5, 728(%rsp)
	vmovsd	%xmm14, 720(%rsp)
	vzeroupper
	call	GOMP_parallel
	jmp	.L197
.L488:
	cmpq	$8, %rax
	jne	.L135
	movq	832(%rsp), %rcx
	movabsq	$7810770566350843181, %rdx
	movq	(%rcx), %rax
	cmpq	%rdx, %rax
	je	.L499
	movabsq	$8748086581159865645, %rdx
	cmpq	%rdx, %rax
	jne	.L135
	movb	$1, 515(%rsp)
	cmpq	%rbp, %rcx
	jne	.L303
	jmp	.L171
.L499:
	addl	$1, %ebx
	cmpl	%ebx, %esi
	jle	.L500
	movq	8(%rdi,%r13,8), %r15
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	movq	%r15, %rcx
	call	strlen
	movq	%r15, %r9
	xorl	%edx, %edx
	movq	%r13, %rcx
	movq	%rax, 32(%rsp)
	movq	664(%rsp), %r8
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE7:
	jmp	.L143
.L183:
	cmpb	$0, 515(%rsp)
	je	.L186
	leaq	832(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	call	_ZL12total_energyRK6Systemd
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovsd	%xmm0, 504(%rsp)
	vmovapd	%xmm11, %xmm10
	vmovapd	%xmm11, %xmm9
	jmp	.L187
.L308:
	vxorpd	%xmm7, %xmm7, %xmm7
	jmp	.L214
.L498:
	movq	688(%rsp), %r12
	movl	$2, %ecx
.LEHB8:
	call	*__imp___acrt_iob_func(%rip)
	movq	%r12, %r8
	leaq	.LC27(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE8:
	movl	$1, %r12d
	jmp	.L264
.L313:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	vxorpd	%xmm0, %xmm0, %xmm0
	jmp	.L265
.L253:
	testq	%r13, %r13
	je	.L258
	jmp	.L470
.L306:
	movb	$0, 515(%rsp)
	vmovsd	.LC12(%rip), %xmm12
	movq	$20261018, 96(%rsp)
	vmovsd	.LC11(%rip), %xmm14
	movl	$100, 276(%rsp)
	movl	$1024, 272(%rsp)
	jmp	.L130
.L250:
	vxorpd	%xmm12, %xmm12, %xmm12
	vmovapd	%xmm12, %xmm14
	vmovapd	%xmm12, %xmm15
	testq	%r13, %r13
	jne	.L256
	vmovapd	%xmm12, %xmm0
	jmp	.L257
.L309:
	vxorpd	%xmm15, %xmm15, %xmm15
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	vmovapd	%xmm15, %xmm14
	vmovapd	%xmm15, %xmm12
	jmp	.L251
.L307:
	vxorpd	%xmm11, %xmm11, %xmm11
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	vmovapd	%xmm11, %xmm10
	vmovapd	%xmm11, %xmm9
	jmp	.L189
.L500:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
.LEHB9:
	call	_ZZ4mainENKUlvE_clEv.part.0
.L473:
	movq	%rbp, %rcx
	jmp	.L133
.L490:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	call	_ZZ4mainENKUlvE_clEv.part.0
.L486:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	call	_ZZ4mainENKUlvE_clEv.part.0
.L491:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	call	_ZZ4mainENKUlvE_clEv.part.0
.L480:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	call	_ZZ4mainENKUlvE_clEv.part.0
.L479:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	call	_ZZ4mainENKUlvE_clEv.part.0
.L487:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	call	_ZZ4mainENKUlvE_clEv.part.0
.L489:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	call	_ZZ4mainENKUlvE_clEv.part.0
.LEHE9:
.L320:
	movq	%rax, %rbx
	jmp	.L286
.L318:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L290
.L436:
	jmp	.L437
.L315:
	movq	%rax, %rbx
	jmp	.L284
.L438:
	jmp	.L439
.L319:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L288
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA2892:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE2892-.LLSDACSB2892
.LLSDACSB2892:
	.uleb128 .LEHB0-.LFB2892
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L315-.LFB2892
	.uleb128 0
	.uleb128 .LEHB1-.LFB2892
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L436-.LFB2892
	.uleb128 0
	.uleb128 .LEHB2-.LFB2892
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L315-.LFB2892
	.uleb128 0
	.uleb128 .LEHB3-.LFB2892
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L438-.LFB2892
	.uleb128 0
	.uleb128 .LEHB4-.LFB2892
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L318-.LFB2892
	.uleb128 0
	.uleb128 .LEHB5-.LFB2892
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L319-.LFB2892
	.uleb128 0
	.uleb128 .LEHB6-.LFB2892
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L320-.LFB2892
	.uleb128 0
	.uleb128 .LEHB7-.LFB2892
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L315-.LFB2892
	.uleb128 0
	.uleb128 .LEHB8-.LFB2892
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L320-.LFB2892
	.uleb128 0
	.uleb128 .LEHB9-.LFB2892
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L315-.LFB2892
	.uleb128 0
.LLSDACSE2892:
	.section	.text.startup,"x"
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	main.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	main.cold
	.seh_stackalloc	1320
	.seh_savereg	%rbx, 1256
	.seh_savereg	%rsi, 1264
	.seh_savereg	%rdi, 1272
	.seh_savereg	%rbp, 1280
	.seh_savexmm	%xmm6, 1088
	.seh_savexmm	%xmm7, 1104
	.seh_savereg	%r12, 1288
	.seh_savereg	%r13, 1296
	.seh_savereg	%r14, 1304
	.seh_savereg	%r15, 1312
	.seh_savexmm	%xmm8, 1120
	.seh_savexmm	%xmm9, 1136
	.seh_savexmm	%xmm10, 1152
	.seh_savexmm	%xmm11, 1168
	.seh_savexmm	%xmm12, 1184
	.seh_savexmm	%xmm13, 1200
	.seh_savexmm	%xmm14, 1216
	.seh_savexmm	%xmm15, 1232
	.seh_endprologue
main.cold:
.L286:
	movq	624(%rsp), %rcx
	testq	%rcx, %rcx
	jne	.L501
	vzeroupper
.L288:
	movq	592(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L290
	movq	608(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L290:
	movq	560(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L292
	movq	576(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
	jmp	.L292
.L501:
	movq	640(%rsp), %rdx
	subq	%rcx, %rdx
	vzeroupper
	call	_ZdlPvy
	jmp	.L288
.L440:
	leaq	.LC13(%rip), %rcx
.LEHB10:
	call	_ZSt19__throw_logic_errorPKc
.LEHE10:
.L316:
.L437:
	movq	%rax, %rbx
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	vzeroupper
.L285:
	movq	%r14, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r13, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB11:
	call	_Unwind_Resume
.LEHE11:
.L284:
	leaq	832(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L285
.L317:
.L439:
	movq	%rax, %rbx
	vzeroupper
.L292:
	movq	1056(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L293
	movq	1072(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L293:
	movq	1032(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L294
	movq	1048(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L294:
	movq	1008(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L295
	movq	1024(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L295:
	movq	984(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L296
	movq	1000(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L296:
	movq	960(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L297
	movq	976(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L297:
	movq	936(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L298
	movq	952(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L298:
	movq	912(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L299
	movq	928(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L299:
	movq	888(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L300
	movq	904(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L300:
	movq	864(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L301
	movq	880(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L301:
	movq	840(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L302
	movq	856(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L302:
	leaq	656(%rsp), %r13
	leaq	688(%rsp), %r14
	jmp	.L285
.L441:
	leaq	.LC8(%rip), %rcx
.LEHB12:
	call	_ZSt20__throw_length_errorPKc
	nop
.LEHE12:
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDAC2892:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2892-.LLSDACSBC2892
.LLSDACSBC2892:
	.uleb128 .LEHB10-.LCOLDB35
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L316-.LCOLDB35
	.uleb128 0
	.uleb128 .LEHB11-.LCOLDB35
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LCOLDB35
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L317-.LCOLDB35
	.uleb128 0
.LLSDACSEC2892:
	.section	.text.unlikely,"x"
	.section	.text.startup,"x"
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE35:
	.section	.text.startup,"x"
.LHOTE35:
.lcomm _ZL8sm_state,8,8
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	0
	.long	1071644672
	.align 8
.LC3:
	.long	0
	.long	1072693248
	.align 8
.LC11:
	.long	1202590843
	.long	1065646817
	.align 8
.LC12:
	.long	-755914244
	.long	1062232653
	.align 8
.LC19:
	.long	0
	.long	1017118720
	.align 8
.LC20:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC25:
	.long	0
	.long	1104006501
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (MinGW-W64 x86_64-ucrt-posix-seh, built by Brecht Sanders, r3) 16.2.0"
	.def	omp_get_num_threads;	.scl	2;	.type	32;	.endef
	.def	omp_get_thread_num;	.scl	2;	.type	32;	.endef
	.def	GOMP_barrier;	.scl	2;	.type	32;	.endef
	.def	exit;	.scl	2;	.type	32;	.endef
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	_ZSt20__throw_length_errorPKc;	.scl	2;	.type	32;	.endef
	.def	omp_get_max_threads;	.scl	2;	.type	32;	.endef
	.def	GOMP_parallel;	.scl	2;	.type	32;	.endef
	.def	_ZdlPvy;	.scl	2;	.type	32;	.endef
	.def	strlen;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	memcmp;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy;	.scl	2;	.type	32;	.endef
	.def	atoi;	.scl	2;	.type	32;	.endef
	.def	omp_set_num_threads;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6chrono3_V212steady_clock3nowEv;	.scl	2;	.type	32;	.endef
	.def	atof;	.scl	2;	.type	32;	.endef
	.def	strtoull;	.scl	2;	.type	32;	.endef
	.def	fopen;	.scl	2;	.type	32;	.endef
	.def	fwrite;	.scl	2;	.type	32;	.endef
	.def	fclose;	.scl	2;	.type	32;	.endef
	.def	_ZSt19__throw_logic_errorPKc;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
