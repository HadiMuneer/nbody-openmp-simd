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
	subq	$152, %rsp
	.seh_stackalloc	152
	vmovaps	%xmm6, 32(%rsp)
	.seh_savexmm	%xmm6, 32
	vmovaps	%xmm7, 48(%rsp)
	.seh_savexmm	%xmm7, 48
	vmovaps	%xmm8, 64(%rsp)
	.seh_savexmm	%xmm8, 64
	vmovaps	%xmm9, 80(%rsp)
	.seh_savexmm	%xmm9, 80
	vmovaps	%xmm10, 96(%rsp)
	.seh_savexmm	%xmm10, 96
	vmovaps	%xmm11, 112(%rsp)
	.seh_savexmm	%xmm11, 112
	vmovaps	%xmm12, 128(%rsp)
	.seh_savexmm	%xmm12, 128
	.seh_endprologue
	movl	64(%rcx), %ebx
	movq	%rcx, %r13
	call	omp_get_num_threads
	movl	%eax, %esi
	call	omp_get_thread_num
	movl	%eax, %ecx
	movl	%ebx, %eax
	cltd
	idivl	%esi
	cmpl	%edx, %ecx
	leal	1(%rax), %esi
	cmovge	%eax, %esi
	movl	$0, %eax
	cmovl	%eax, %edx
	imull	%esi, %ecx
	addl	%ecx, %edx
	addl	%edx, %esi
	cmpl	%esi, %edx
	jge	.L27
	movq	56(%r13), %rdi
	movq	48(%r13), %rbp
	movslq	%edx, %rdx
	movq	40(%r13), %r12
	movq	32(%r13), %r11
	movq	24(%r13), %r8
	movq	16(%r13), %r9
	movq	8(%r13), %r10
	vmovsd	0(%r13), %xmm10
.L20:
	testl	%ebx, %ebx
	jg	.L19
	movq	$0x000000000, (%r12,%rdx,8)
	movq	$0x000000000, 0(%rbp,%rdx,8)
	movq	$0x000000000, (%rdi,%rdx,8)
	addq	$1, %rdx
	cmpl	%edx, %esi
	jg	.L20
.L27:
	vmovaps	32(%rsp), %xmm6
	vmovaps	48(%rsp), %xmm7
	vmovaps	64(%rsp), %xmm8
	vmovaps	80(%rsp), %xmm9
	vmovaps	96(%rsp), %xmm10
	vmovaps	112(%rsp), %xmm11
	vmovaps	128(%rsp), %xmm12
	addq	$152, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
	.p2align 4,,10
	.p2align 3
.L19:
	movl	%ebx, %ecx
	vmovsd	.LC2(%rip), %xmm11
	salq	$3, %rcx
	.p2align 4
	.p2align 3
.L22:
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovsd	(%r10,%rdx,8), %xmm9
	vmovsd	(%r9,%rdx,8), %xmm8
	xorl	%eax, %eax
	vmovsd	(%r8,%rdx,8), %xmm7
	vmovapd	%xmm4, %xmm5
	vmovapd	%xmm4, %xmm6
	.p2align 4
	.p2align 3
.L21:
	vmovsd	(%r10,%rax), %xmm3
	vmovsd	(%r9,%rax), %xmm2
	vmovsd	(%r8,%rax), %xmm1
	vsubsd	%xmm9, %xmm3, %xmm3
	vsubsd	%xmm8, %xmm2, %xmm2
	vsubsd	%xmm7, %xmm1, %xmm1
	vmulsd	%xmm2, %xmm2, %xmm12
	vmulsd	%xmm3, %xmm3, %xmm0
	vaddsd	%xmm12, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm12
	vaddsd	%xmm12, %xmm0, %xmm0
	vaddsd	%xmm10, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm11, %xmm0
	vmulsd	(%r11,%rax), %xmm0, %xmm12
	addq	$8, %rax
	vmulsd	%xmm0, %xmm12, %xmm12
	vmulsd	%xmm0, %xmm12, %xmm0
	vmulsd	%xmm0, %xmm3, %xmm3
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vaddsd	%xmm3, %xmm6, %xmm6
	vaddsd	%xmm2, %xmm5, %xmm5
	vaddsd	%xmm1, %xmm4, %xmm4
	cmpq	%rax, %rcx
	jne	.L21
	vmovsd	%xmm6, (%r12,%rdx,8)
	vmovsd	%xmm5, 0(%rbp,%rdx,8)
	vmovsd	%xmm4, (%rdi,%rdx,8)
	addq	$1, %rdx
	cmpl	%edx, %esi
	jg	.L22
	jmp	.L27
	.seh_endproc
	.p2align 4
	.def	_ZL12total_energyRK6Systemd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL12total_energyRK6Systemd
_ZL12total_energyRK6Systemd:
.LFB2888:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	vmovaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	vmovaps	%xmm8, 32(%rsp)
	.seh_savexmm	%xmm8, 32
	vmovaps	%xmm9, 48(%rsp)
	.seh_savexmm	%xmm9, 48
	.seh_endprologue
	movl	(%rcx), %edi
	movq	%rcx, %rsi
	vmovapd	%xmm1, %xmm6
	testl	%edi, %edi
	jle	.L33
	movq	80(%rcx), %rdx
	movq	104(%rcx), %r10
	xorl	%eax, %eax
	vxorpd	%xmm7, %xmm7, %xmm7
	movq	128(%rcx), %r9
	movq	152(%rcx), %r8
	movl	%edi, %ecx
	vmovsd	.LC0(%rip), %xmm3
	salq	$3, %rcx
	.p2align 6
	.p2align 4
	.p2align 3
.L30:
	vmovsd	(%r10,%rax), %xmm0
	vmovsd	(%r9,%rax), %xmm2
	vmovsd	(%r8,%rax), %xmm1
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm2, %xmm2
	vmulsd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm2, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vmulsd	(%rdx,%rax), %xmm3, %xmm1
	addq	$8, %rax
	vmulsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm7, %xmm7
	cmpq	%rax, %rcx
	jne	.L30
	xorl	%ebx, %ebx
	vxorpd	%xmm3, %xmm3, %xmm3
	leal	-1(%rdi), %ebp
	xorl	%r11d, %r11d
	addl	$1, %ebx
	cmpl	%edi, %ebx
	je	.L29
	.p2align 4
	.p2align 3
.L36:
	movq	8(%rsi), %r9
	movq	32(%rsi), %r8
	movl	%ebp, %eax
	movq	56(%rsi), %rcx
	subl	%ebx, %eax
	vmovsd	(%rdx), %xmm9
	vmovsd	(%r9,%r11), %xmm1
	vmovsd	(%r8,%r11), %xmm5
	addq	%r11, %r9
	leaq	8(,%rax,8), %r10
	vmovsd	(%rcx,%r11), %xmm4
	xorl	%eax, %eax
	addq	%r11, %r8
	addq	%r11, %rcx
	.p2align 4
	.p2align 3
.L31:
	vmovsd	8(%r9,%rax), %xmm0
	vmovsd	8(%r8,%rax), %xmm8
	vmovsd	8(%rcx,%rax), %xmm2
	vsubsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm5, %xmm8, %xmm8
	vsubsd	%xmm4, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm0, %xmm0
	vmulsd	%xmm8, %xmm8, %xmm8
	vmulsd	%xmm2, %xmm2, %xmm2
	vaddsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm2, %xmm0, %xmm0
	vmulsd	8(%rdx,%rax), %xmm9, %xmm2
	addq	$8, %rax
	vaddsd	%xmm6, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm2, %xmm0
	vsubsd	%xmm0, %xmm3, %xmm3
	cmpq	%rax, %r10
	jne	.L31
	addl	$1, %ebx
	addq	$8, %r11
	addq	$8, %rdx
	cmpl	%edi, %ebx
	jne	.L36
.L29:
	vaddsd	%xmm3, %xmm7, %xmm0
	vmovaps	(%rsp), %xmm6
	vmovaps	16(%rsp), %xmm7
	vmovaps	32(%rsp), %xmm8
	vmovaps	48(%rsp), %xmm9
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L33:
	vxorpd	%xmm7, %xmm7, %xmm7
	vmovapd	%xmm7, %xmm3
	jmp	.L29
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
	jle	.L45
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
	vmovsd	.LC2(%rip), %xmm4
	movslq	%eax, %rcx
	.p2align 4
	.p2align 3
.L40:
	leal	1(%rdx), %r8d
	leaq	1(%rdx), %rax
	cmpl	%r8d, %r15d
	jle	.L42
	.p2align 4
	.p2align 3
.L41:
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
	jg	.L41
.L42:
	addq	%rcx, %rdx
	cmpl	%edx, %r15d
	jg	.L40
.L45:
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
	jle	.L66
	vmovsd	0(%r13), %xmm6
	call	omp_get_num_threads
	movq	56(%r13), %r8
	movl	32(%rsp), %ecx
	movslq	%eax, %rdx
	movl	%eax, 60(%rsp)
	leal	1(%rbx), %eax
	vmovsd	.LC2(%rip), %xmm5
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
.L49:
	cmpl	%eax, %ecx
	jle	.L57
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
.L56:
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
.L50:
	vmovq	%rcx, %xmm8
	movq	%rcx, %rax
	vaddsd	%xmm8, %xmm7, %xmm8
	vmovq	%xmm8, %r15
	lock cmpxchgq	%r15, (%r10)
	jne	.L58
	vmulsd	%xmm4, %xmm2, %xmm7
	movq	(%r9), %rcx
.L51:
	vmovq	%rcx, %xmm8
	movq	%rcx, %rax
	vaddsd	%xmm8, %xmm7, %xmm8
	vmovq	%xmm8, %r15
	lock cmpxchgq	%r15, (%r9)
	jne	.L59
	vmulsd	%xmm4, %xmm1, %xmm4
	movq	(%r8), %rcx
.L52:
	vmovq	%rcx, %xmm7
	movq	%rcx, %rax
	vaddsd	%xmm7, %xmm4, %xmm7
	vmovq	%xmm7, %r15
	lock cmpxchgq	%r15, (%r8)
	jne	.L60
	vmulsd	%xmm0, %xmm3, %xmm3
	leaq	0(%rbp,%rdx), %r15
	movq	(%r15), %rcx
	movq	%rdx, 32(%rsp)
.L53:
	vmovq	%rcx, %xmm7
	movq	%rcx, %rax
	vsubsd	%xmm3, %xmm7, %xmm4
	vmovq	%xmm4, %rdx
	lock cmpxchgq	%rdx, (%r15)
	cmpq	%rax, %rcx
	jne	.L61
	movq	32(%rsp), %rdx
	vmulsd	%xmm0, %xmm2, %xmm2
	leaq	(%r12,%rdx), %r15
	movq	(%r15), %rcx
.L54:
	vmovq	%rcx, %xmm3
	movq	%rcx, %rax
	vsubsd	%xmm2, %xmm3, %xmm3
	vmovq	%xmm3, %rdx
	lock cmpxchgq	%rdx, (%r15)
	cmpq	%rax, %rcx
	jne	.L62
	movq	32(%rsp), %rdx
	vmulsd	%xmm0, %xmm1, %xmm1
	leaq	(%r14,%rdx), %r15
	movq	(%r15), %rcx
.L55:
	vmovq	%rcx, %xmm2
	movq	%rcx, %rax
	vsubsd	%xmm1, %xmm2, %xmm0
	vmovq	%xmm0, %rdx
	lock cmpxchgq	%rdx, (%r15)
	cmpq	%rax, %rcx
	jne	.L63
	movq	32(%rsp), %rdx
	addq	$8, %rdx
	cmpq	%rdx, %r13
	jne	.L56
	movl	44(%rsp), %ecx
	movl	56(%rsp), %eax
	movq	48(%rsp), %r15
.L57:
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
	jg	.L49
.L66:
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
.L58:
	movq	%rax, %rcx
	jmp	.L50
.L63:
	movq	%rax, %rcx
	jmp	.L55
.L62:
	movq	%rax, %rcx
	jmp	.L54
.L61:
	movq	%rax, %rcx
	jmp	.L53
.L60:
	movq	%rax, %rcx
	jmp	.L52
.L59:
	movq	%rax, %rcx
	jmp	.L51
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
	jle	.L68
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
	vmovsd	.LC2(%rip), %xmm4
	leaq	(%rax,%rcx,8), %r9
	leaq	0(,%r15,8), %rcx
	movslq	36(%rsp), %r15
	leaq	(%r9,%rcx), %r8
	addq	%r8, %rcx
	.p2align 4
	.p2align 3
.L70:
	leal	1(%rdx), %ebp
	leaq	1(%rdx), %rax
	cmpl	%ebp, %edi
	jle	.L72
	.p2align 4
	.p2align 3
.L71:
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
	jg	.L71
.L72:
	addq	%r15, %rdx
	cmpl	%edx, %edi
	jg	.L70
	movl	44(%rsp), %ebp
.L68:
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
	jge	.L74
	movslq	%r9d, %r9
	leaq	0(,%r9,8), %r11
	testl	%ebp, %ebp
	jle	.L86
	movq	64(%r12), %rax
	movq	56(%rsp), %rcx
	leal	(%rdi,%rdi), %esi
	movq	48(%rsp), %r15
	leaq	(%rcx,%rcx,2), %r10
	movq	(%rax), %r12
	salq	$3, %r10
	.p2align 4
	.p2align 3
.L78:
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
.L77:
	addl	$1, %edx
	vaddsd	(%rax), %xmm2, %xmm2
	vaddsd	(%rax,%r8,8), %xmm1, %xmm1
	vaddsd	(%rax,%rcx,8), %xmm0, %xmm0
	addq	%r10, %rax
	cmpl	%edx, %ebp
	jne	.L77
	addq	$1, %r9
	vmovsd	%xmm2, 0(%r13,%r11)
	vmovsd	%xmm1, (%r14,%r11)
	vmovsd	%xmm0, (%r15,%r11)
	addq	$8, %r11
	cmpl	%r9d, %ebx
	jg	.L78
.L74:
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
.L86:
	movq	48(%rsp), %rax
.L76:
	movq	$0x000000000, 0(%r13,%r11)
	addq	$1, %r9
	movq	$0x000000000, (%r14,%r11)
	movq	$0x000000000, (%rax,%r11)
	addq	$8, %r11
	cmpl	%r9d, %ebx
	jg	.L76
	jmp	.L74
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC3:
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
	leaq	.LC3(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC4:
	.ascii "cannot create std::vector larger than max_size()\0"
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB5:
	.text
.LHOTB5:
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
	jne	.L95
	testq	%rdx, %rdx
	je	.L96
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
	je	.L91
	subq	$8, %r8
	xorl	%edx, %edx
	movq	%r10, 40(%rsp)
	movq	%rax, 32(%rsp)
	call	memset
	movq	40(%rsp), %r10
	leaq	-8(%r10,%rax), %rcx
	subq	32(%rsp), %rcx
.L91:
	movq	%rcx, 8(%rbx)
	addq	$48, %rsp
	popq	%rbx
	ret
.L96:
	xorl	%eax, %eax
	movq	%rax, (%rcx)
	movq	%rax, 16(%rcx)
	xorl	%ecx, %ecx
	jmp	.L91
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold
	.seh_stackalloc	56
	.seh_savereg	%rbx, 48
	.seh_endprologue
_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold:
.L95:
	leaq	.LC4(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE5:
	.text
.LHOTE5:
	.section	.text.unlikely,"x"
.LCOLDB6:
	.text
.LHOTB6:
	.p2align 4
	.def	_ZL10forces_symR6Systemd7SymMode.constprop.1;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10forces_symR6Systemd7SymMode.constprop.1
_ZL10forces_symR6Systemd7SymMode.constprop.1:
.LFB3718:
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
	subq	$200, %rsp
	.seh_stackalloc	200
	vmovaps	%xmm6, 176(%rsp)
	.seh_savexmm	%xmm6, 176
	.seh_endprologue
	movq	8(%rcx), %rax
	movq	176(%rcx), %rbx
	movq	184(%rcx), %r8
	movl	(%rcx), %ebp
	movq	32(%rcx), %r13
	movq	56(%rcx), %r14
	movq	80(%rcx), %r15
	movq	200(%rcx), %rsi
	movq	%rax, 40(%rsp)
	movq	224(%rcx), %rdi
	movq	%rcx, %r12
	vmovapd	%xmm1, %xmm6
	cmpq	%r8, %rbx
	je	.L98
	subq	%rbx, %r8
	xorl	%edx, %edx
	movq	%rbx, %rcx
	call	memset
.L98:
	movq	208(%r12), %r8
	cmpq	%r8, %rsi
	je	.L99
	subq	%rsi, %r8
	xorl	%edx, %edx
	movq	%rsi, %rcx
	call	memset
.L99:
	movq	232(%r12), %r8
	cmpq	%r8, %rdi
	je	.L100
	subq	%rdi, %r8
	xorl	%edx, %edx
	movq	%rdi, %rcx
	call	memset
.L100:
	call	omp_get_max_threads
	movslq	%ebp, %rdx
	movl	%eax, %r9d
	cltq
	imulq	%rdx, %rax
	leaq	(%rax,%rax,2), %r8
	movq	%r8, %rdx
	shrq	$60, %rdx
	jne	.L108
	testq	%rax, %rax
	je	.L110
	salq	$3, %r8
	movl	%r9d, 60(%rsp)
	movq	%r8, %rcx
	movq	%r8, 48(%rsp)
	call	_Znwy
	movq	48(%rsp), %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	movq	%rax, 64(%rsp)
	leaq	(%rax,%r8), %r10
	movq	%r10, 80(%rsp)
	movq	%r10, 48(%rsp)
	call	memset
	movq	48(%rsp), %r10
	movl	60(%rsp), %r9d
.L103:
	movq	40(%rsp), %rax
	movl	%r9d, 172(%rsp)
	leaq	96(%rsp), %rdx
	xorl	%r9d, %r9d
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.2(%rip), %rcx
	xorl	%r8d, %r8d
	movq	%r10, 72(%rsp)
	movq	%rax, 104(%rsp)
	leaq	64(%rsp), %rax
	movq	%rdi, 152(%rsp)
	movq	%rsi, 144(%rsp)
	movq	%rbx, 136(%rsp)
	movq	%r15, 128(%rsp)
	movq	%r14, 120(%rsp)
	movq	%r13, 112(%rsp)
	movl	%ebp, 168(%rsp)
	movq	%rax, 160(%rsp)
	vmovsd	%xmm6, 96(%rsp)
	call	GOMP_parallel
	movq	64(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L109
	movq	80(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
	nop
.L109:
	vmovaps	176(%rsp), %xmm6
	addq	$200, %rsp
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
.L110:
	movq	$0, 64(%rsp)
	xorl	%r10d, %r10d
	movq	$0, 80(%rsp)
	jmp	.L103
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ZL10forces_symR6Systemd7SymMode.constprop.1.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10forces_symR6Systemd7SymMode.constprop.1.cold
	.seh_stackalloc	264
	.seh_savereg	%rbx, 200
	.seh_savereg	%rsi, 208
	.seh_savereg	%rdi, 216
	.seh_savereg	%rbp, 224
	.seh_savexmm	%xmm6, 176
	.seh_savereg	%r12, 232
	.seh_savereg	%r13, 240
	.seh_savereg	%r14, 248
	.seh_savereg	%r15, 256
	.seh_endprologue
_ZL10forces_symR6Systemd7SymMode.constprop.1.cold:
.L108:
	leaq	.LC4(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE6:
	.text
.LHOTE6:
	.section .rdata,"dr"
	.align 8
.LC9:
	.ascii "basic_string: construction from null is not valid\0"
.LC10:
	.ascii "--n\0"
.LC11:
	.ascii "--steps\0"
.LC12:
	.ascii "--eps\0"
.LC13:
	.ascii "--seed\0"
.LC14:
	.ascii "--out\0"
.LC17:
	.ascii "sym-seq\0"
.LC18:
	.ascii "sym-atomic\0"
.LC19:
	.ascii "sym-private\0"
	.align 8
.LC20:
	.ascii "kernel '%s' not available in this build\12\0"
.LC22:
	.ascii "wb\0"
.LC23:
	.ascii "cannot write %s\12\0"
.LC24:
	.ascii "omp\0"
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
.LCOLDB29:
	.section	.text.startup,"x"
.LHOTB29:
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
	subq	$936, %rsp
	.seh_stackalloc	936
	vmovaps	%xmm6, 768(%rsp)
	.seh_savexmm	%xmm6, 768
	vmovaps	%xmm7, 784(%rsp)
	.seh_savexmm	%xmm7, 784
	vmovaps	%xmm8, 800(%rsp)
	.seh_savexmm	%xmm8, 800
	vmovaps	%xmm9, 816(%rsp)
	.seh_savexmm	%xmm9, 816
	vmovaps	%xmm10, 832(%rsp)
	.seh_savexmm	%xmm10, 832
	vmovaps	%xmm11, 848(%rsp)
	.seh_savexmm	%xmm11, 848
	vmovaps	%xmm12, 864(%rsp)
	.seh_savexmm	%xmm12, 864
	vmovaps	%xmm13, 880(%rsp)
	.seh_savexmm	%xmm13, 880
	vmovaps	%xmm14, 896(%rsp)
	.seh_savexmm	%xmm14, 896
	vmovaps	%xmm15, 912(%rsp)
	.seh_savexmm	%xmm15, 912
	.seh_endprologue
	movl	%ecx, %edi
	movq	%rdx, %rbp
	call	__main
	leaq	352(%rsp), %rax
	movl	$1819047270, 352(%rsp)
	movq	%rax, 336(%rsp)
	leaq	384(%rsp), %rax
	movb	$0, 356(%rsp)
	movq	$4, 344(%rsp)
	movq	%rax, 368(%rsp)
	movb	$0, 384(%rsp)
	movq	$0, 376(%rsp)
	cmpl	$1, %edi
	jle	.L278
	movb	$0, 211(%rsp)
	movl	$1024, %ebx
	vmovsd	.LC7(%rip), %xmm12
	movl	$1, %esi
	movl	$0, 96(%rsp)
	vmovsd	.LC8(%rip), %xmm11
	leaq	528(%rsp), %r12
	movq	$20261018, 112(%rsp)
	movl	$100, 188(%rsp)
	.p2align 4
	.p2align 3
.L154:
	movslq	%esi, %r14
	movq	%r12, 512(%rsp)
	movq	0(%rbp,%r14,8), %r13
	testq	%r13, %r13
	je	.L399
	movq	%r13, %rcx
	call	strlen
	movq	%rax, 400(%rsp)
	movq	%rax, %r15
	cmpq	$15, %rax
	ja	.L422
	cmpq	$1, %rax
	jne	.L116
	movzbl	0(%r13), %eax
	movb	$0, 529(%rsp)
	movq	$1, 520(%rsp)
	movb	%al, 528(%rsp)
.L117:
	movl	$2, %ecx
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
.LEHB0:
	call	*__imp___acrt_iob_func(%rip)
	leaq	.LC3(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE0:
	leaq	512(%rsp), %rcx
	movl	$2, %ebx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	.p2align 4
	.p2align 3
.L152:
	movq	368(%rsp), %rcx
	leaq	384(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L254
	movq	384(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L254:
	movq	336(%rsp), %rcx
	leaq	352(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L111
	movq	352(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L111:
	vmovaps	768(%rsp), %xmm6
	movl	%ebx, %eax
	vmovaps	784(%rsp), %xmm7
	vmovaps	800(%rsp), %xmm8
	vmovaps	816(%rsp), %xmm9
	vmovaps	832(%rsp), %xmm10
	vmovaps	848(%rsp), %xmm11
	vmovaps	864(%rsp), %xmm12
	vmovaps	880(%rsp), %xmm13
	vmovaps	896(%rsp), %xmm14
	vmovaps	912(%rsp), %xmm15
	addq	$936, %rsp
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
.L116:
	testq	%rax, %rax
	jne	.L423
	xorl	%eax, %eax
	movb	$0, 528(%rsp)
	movq	%rax, 520(%rsp)
	jmp	.L117
	.p2align 4,,10
	.p2align 3
.L422:
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	leaq	512(%rsp), %rcx
.LEHB1:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE1:
	movq	%rax, 512(%rsp)
	movq	%rax, %rcx
	movq	400(%rsp), %rax
	movq	%rax, 528(%rsp)
.L115:
	movq	%r13, %rdx
	movq	%r15, %r8
	call	memcpy
	movq	400(%rsp), %rax
	movq	512(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 520(%rsp)
	cmpq	$3, %rax
	je	.L424
	cmpq	$7, %rax
	je	.L425
	cmpq	$4, %rax
	je	.L426
	cmpq	$5, %rax
	jne	.L427
	movq	512(%rsp), %rcx
	cmpl	$1885678893, (%rcx)
	je	.L428
.L136:
	movl	$5, %r8d
	leaq	.LC14(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L117
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L429
	movq	8(%rbp,%r14,8), %r13
	leaq	368(%rsp), %r15
	leaq	336(%rsp), %r14
	movq	%r13, %rcx
	call	strlen
	movq	%r13, %r9
	xorl	%edx, %edx
	movq	%r15, %rcx
	movq	%rax, 32(%rsp)
	movq	376(%rsp), %r8
.LEHB2:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE2:
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L424:
	movq	512(%rsp), %rax
	cmpw	$11565, (%rax)
	jne	.L117
	cmpb	$110, 2(%rax)
	jne	.L117
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L430
	movq	8(%rbp,%r14,8), %rcx
	call	atoi
	movl	%eax, %ebx
.L125:
	movq	512(%rsp), %rcx
	cmpq	%r12, %rcx
	je	.L153
.L275:
	movq	528(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L153:
	addl	$1, %esi
	cmpl	%edi, %esi
	jl	.L154
	movl	96(%rsp), %ecx
	testl	%ecx, %ecx
	jle	.L112
	call	omp_set_num_threads
.L112:
	call	omp_get_max_threads
	movl	%ebx, 512(%rsp)
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	movl	%eax, 212(%rsp)
	leaq	520(%rsp), %rax
	leaq	480(%rsp), %rbp
	movabsq	$1152921504606846975, %r12
	movq	$0, 520(%rsp)
	leaq	520(%rsp), %r14
	movq	$0, 528(%rsp)
	movq	$0, 536(%rsp)
	movq	$0, 544(%rsp)
	movq	$0, 552(%rsp)
	movq	$0, 560(%rsp)
	movq	$0, 568(%rsp)
	movq	$0, 576(%rsp)
	movq	$0, 584(%rsp)
	movq	$0, 592(%rsp)
	movq	$0, 600(%rsp)
	movq	$0, 608(%rsp)
	movq	$0, 616(%rsp)
	movq	$0, 624(%rsp)
	movq	$0, 632(%rsp)
	movq	$0, 640(%rsp)
	movq	$0, 648(%rsp)
	movq	$0, 656(%rsp)
	movq	$0, 664(%rsp)
	movq	$0, 672(%rsp)
	movq	$0, 680(%rsp)
	movq	$0, 688(%rsp)
	movq	$0, 696(%rsp)
	movq	$0, 704(%rsp)
	movq	$0, 712(%rsp)
	movq	$0, 720(%rsp)
	movq	$0, 728(%rsp)
	movq	$0, 736(%rsp)
	movq	$0, 744(%rsp)
	movq	$0, 752(%rsp)
	movq	%rax, 400(%rsp)
	leaq	544(%rsp), %rax
	movq	%rax, 408(%rsp)
	leaq	568(%rsp), %rax
	movq	%rax, 416(%rsp)
	leaq	592(%rsp), %rax
	movq	%rax, 424(%rsp)
	leaq	616(%rsp), %rax
	movq	%rax, 432(%rsp)
	leaq	640(%rsp), %rax
	movq	%rax, 440(%rsp)
	leaq	664(%rsp), %rax
	movq	%rax, 448(%rsp)
	leaq	688(%rsp), %rax
	movq	%rax, 456(%rsp)
	leaq	712(%rsp), %rax
	movq	%rax, 464(%rsp)
	leaq	736(%rsp), %rax
	movq	%rax, 472(%rsp)
	movslq	%ebx, %rax
	leaq	0(,%rax,8), %rdi
	movq	%rax, 136(%rsp)
	subq	$1, %rax
	movq	%rdi, 152(%rsp)
	leaq	400(%rsp), %rdi
	movq	%rax, 96(%rsp)
	jmp	.L164
	.p2align 4,,10
	.p2align 3
.L431:
	cmpq	%rdx, %r12
	jb	.L400
	movq	152(%rsp), %r13
	movq	%r13, %rcx
.LEHB3:
	call	_Znwy
	movq	%rax, %rcx
	movq	%r13, %r8
	xorl	%edx, %edx
	call	memset
	movq	%rax, %rcx
	movq	%rax, (%r14)
	addq	%r13, %rcx
	movq	%rcx, 8(%r14)
	movq	%rcx, 16(%r14)
	testq	%r15, %r15
	je	.L159
	movq	%rsi, %rdx
	movq	%r15, %rcx
	call	_ZdlPvy
.L159:
	addq	$8, %rdi
	cmpq	%rdi, %rbp
	je	.L163
.L432:
	movq	(%rdi), %r14
	movq	8(%r14), %r13
	movq	(%r14), %r15
.L164:
	movq	16(%r14), %rsi
	movq	136(%rsp), %rdx
	subq	%r15, %rsi
	movq	%rsi, %rax
	sarq	$3, %rax
	cmpq	%rdx, %rax
	jb	.L431
	movq	%r13, %r8
	subq	%r15, %r8
	movq	%r8, %rsi
	sarq	$3, %rsi
	cmpq	136(%rsp), %rsi
	jnb	.L160
	cmpq	%r15, %r13
	je	.L161
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L161:
	movq	96(%rsp), %r15
	xorl	%edx, %edx
	movq	%r13, %rcx
	addq	$8, %rdi
	subq	%rsi, %r15
	leaq	8(,%r15,8), %r8
	call	memset
	leaq	8(%r13,%r15,8), %rax
	movq	%rax, 8(%r14)
	cmpq	%rdi, %rbp
	jne	.L432
.L163:
	movq	544(%rsp), %rdi
	movq	112(%rsp), %rax
	vmulsd	%xmm12, %xmm12, %xmm12
	vxorps	%xmm6, %xmm6, %xmm6
	movq	664(%rsp), %rcx
	movq	520(%rsp), %rsi
	movq	%rdi, 120(%rsp)
	movq	568(%rsp), %rdi
	movq	%rax, _ZL8sm_state(%rip)
	movq	%rdi, 128(%rsp)
	movq	616(%rsp), %rdi
	movq	%rcx, 144(%rsp)
	movq	%rdi, 96(%rsp)
	movq	640(%rsp), %rdi
	movq	%rdi, 104(%rsp)
	testl	%ebx, %ebx
	je	.L165
	vmovsd	.LC2(%rip), %xmm4
	vcvtsi2sdl	%ebx, %xmm6, %xmm0
	movabsq	$-7046029254386353131, %rdi
	movq	592(%rsp), %r10
	vmovsd	.LC15(%rip), %xmm1
	vmovsd	.LC0(%rip), %xmm3
	leaq	(%rax,%rdi), %rdx
	movl	%ebx, 160(%rsp)
	vdivsd	%xmm0, %xmm4, %xmm4
	xorl	%eax, %eax
	movq	%rcx, %rbx
	vmovsd	.LC16(%rip), %xmm2
	movabsq	$-4658895280553007687, %r9
	movabsq	$-7723592293110705685, %r8
	movabsq	$4354685564936845354, %r14
	movabsq	$-2691343689449507777, %r13
	movabsq	$8709371129873690708, %r12
	movabsq	$1663341875487337577, %rbp
	movabsq	$-5382687378899015554, %r11
	.p2align 4
	.p2align 3
.L166:
	movq	%rdx, %r15
	shrq	$30, %r15
	xorq	%rdx, %r15
	imulq	%r9, %r15
	movq	%r15, %rcx
	shrq	$27, %rcx
	xorq	%r15, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r15
	shrq	$31, %r15
	xorq	%rcx, %r15
	leaq	(%rdx,%rdi), %rcx
	shrq	$11, %r15
	vcvtsi2sdq	%r15, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %r15
	shrq	$30, %r15
	xorq	%rcx, %r15
	imulq	%r9, %r15
	vmovsd	%xmm0, (%rsi,%rax)
	movq	%r15, %rcx
	shrq	$27, %rcx
	xorq	%r15, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r15
	shrq	$31, %r15
	xorq	%rcx, %r15
	movq	120(%rsp), %rcx
	shrq	$11, %r15
	vcvtsi2sdq	%r15, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	leaq	(%rdx,%r14), %rcx
	movq	%rcx, %r15
	shrq	$30, %r15
	xorq	%rcx, %r15
	imulq	%r9, %r15
	movq	%r15, %rcx
	shrq	$27, %rcx
	xorq	%r15, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r15
	shrq	$31, %r15
	xorq	%rcx, %r15
	movq	128(%rsp), %rcx
	shrq	$11, %r15
	vcvtsi2sdq	%r15, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	leaq	(%rdx,%r13), %rcx
	movq	%rcx, %r15
	shrq	$30, %r15
	xorq	%rcx, %r15
	imulq	%r9, %r15
	movq	%r15, %rcx
	shrq	$27, %rcx
	xorq	%r15, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r15
	shrq	$31, %r15
	xorq	%rcx, %r15
	movq	96(%rsp), %rcx
	shrq	$11, %r15
	vcvtsi2sdq	%r15, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	leaq	(%rdx,%r12), %rcx
	movq	%rcx, %r15
	shrq	$30, %r15
	xorq	%rcx, %r15
	imulq	%r9, %r15
	movq	%r15, %rcx
	shrq	$27, %rcx
	xorq	%r15, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r15
	shrq	$31, %r15
	xorq	%rcx, %r15
	movq	104(%rsp), %rcx
	shrq	$11, %r15
	vcvtsi2sdq	%r15, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	leaq	(%rdx,%rbp), %rcx
	addq	%r11, %rdx
	movq	%rcx, %r15
	shrq	$30, %r15
	xorq	%rcx, %r15
	imulq	%r9, %r15
	movq	%r15, %rcx
	shrq	$27, %rcx
	xorq	%r15, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %r15
	shrq	$31, %r15
	xorq	%rcx, %r15
	shrq	$11, %r15
	vcvtsi2sdq	%r15, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, (%rbx,%rax)
	vmovsd	%xmm4, (%r10,%rax)
	addq	$8, %rax
	cmpq	%rax, 152(%rsp)
	jne	.L166
	movl	160(%rsp), %ebx
	movq	112(%rsp), %rdx
	movq	144(%rsp), %rdi
	leal	-1(%rbx), %eax
	addq	%r11, %rdx
	imulq	%rax, %r11
	vmovsd	%xmm0, (%rdi,%rax,8)
	vmovsd	%xmm4, (%r10,%rax,8)
	addq	%r11, %rdx
	movq	%rdx, _ZL8sm_state(%rip)
	cmpb	$0, 211(%rsp)
	jne	.L170
.L168:
	vxorpd	%xmm15, %xmm15, %xmm15
	vmovapd	%xmm15, %xmm14
	vmovapd	%xmm15, %xmm10
	vmovsd	%xmm15, 200(%rsp)
.L169:
	movq	136(%rsp), %rdi
	movq	736(%rsp), %rax
	leaq	240(%rsp), %rcx
	movq	688(%rsp), %r14
	movq	712(%rsp), %r15
	movq	%rdi, %rdx
	movq	%rax, 112(%rsp)
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE3:
	movq	%rdi, %rdx
	leaq	272(%rsp), %rcx
.LEHB4:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE4:
	movq	%rdi, %rdx
	leaq	304(%rsp), %rcx
.LEHB5:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE5:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	%rax, 216(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	336(%rsp), %rdi
	movq	%rax, %rbp
	movq	344(%rsp), %rax
	cmpq	$4, %rax
	je	.L433
	cmpq	$7, %rax
	je	.L434
	cmpq	$8, %rax
	je	.L435
	cmpq	$10, %rax
	jne	.L189
	movl	$10, %r8d
	leaq	.LC18(%rip), %rdx
	movq	%rdi, %rcx
	call	memcmp
	testl	%eax, %eax
	je	.L436
.L174:
	movl	$2, %ecx
.LEHB6:
	call	*__imp___acrt_iob_func(%rip)
	movq	%rdi, %r8
	leaq	.LC20(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	jmp	.L225
	.p2align 4,,10
	.p2align 3
.L425:
	movq	512(%rsp), %rax
	cmpl	$1953705261, (%rax)
	jne	.L117
	cmpl	$1936745844, 3(%rax)
	jne	.L117
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L437
	movq	8(%rbp,%r14,8), %rcx
	call	atoi
	movl	%eax, 188(%rsp)
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L160:
	cmpq	$0, 136(%rsp)
	je	.L162
	movq	152(%rsp), %r8
	movq	%r15, %rcx
	xorl	%edx, %edx
	addq	%r8, %r15
	call	memset
.L162:
	cmpq	%r13, %r15
	je	.L159
	movq	%r15, 8(%r14)
	jmp	.L159
	.p2align 4,,10
	.p2align 3
.L426:
	movq	512(%rsp), %rax
	cmpl	$1952722221, (%rax)
	jne	.L117
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L438
	movq	8(%rbp,%r14,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm11
	jmp	.L125
	.p2align 4,,10
	.p2align 3
.L427:
	cmpq	$6, %rax
	je	.L140
	cmpq	$9, %rax
	jne	.L439
	movq	512(%rsp), %rcx
	movl	$9, %r8d
	leaq	.LC28(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L117
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L440
	movq	8(%rbp,%r14,8), %rcx
	call	atoi
	movl	%eax, 96(%rsp)
	jmp	.L125
.L140:
	movq	512(%rsp), %rax
	cmpl	$1702047021, (%rax)
	jne	.L117
	cmpw	$25701, 4(%rax)
	jne	.L117
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L441
	movq	8(%rbp,%r14,8), %rcx
	movl	$10, %r8d
	xorl	%edx, %edx
	call	strtoull
	movq	%rax, 112(%rsp)
	jmp	.L125
.L428:
	cmpb	$115, 4(%rcx)
	jne	.L136
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L442
	movq	8(%rbp,%r14,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm12
	jmp	.L125
.L434:
	movl	$7, %r8d
	leaq	.LC17(%rip), %rdx
	movq	%rdi, %rcx
	call	memcmp
	movl	%eax, %r12d
	testl	%eax, %eax
	jne	.L174
	movq	696(%rsp), %r8
	movq	592(%rsp), %r13
	cmpq	%r8, %r14
	je	.L181
	subq	%r14, %r8
	xorl	%edx, %edx
	movq	%r14, %rcx
	call	memset
.L181:
	movq	720(%rsp), %r8
	cmpq	%r8, %r15
	je	.L182
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L182:
	movq	744(%rsp), %r8
	movq	112(%rsp), %rax
	cmpq	%r8, %rax
	je	.L183
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L183:
	testl	%ebx, %ebx
	je	.L177
	addl	$1, %r12d
	movq	%r13, %r9
	movq	120(%rsp), %r11
	movq	%rsi, %rdi
	movq	112(%rsp), %rdx
	movq	%r14, %r8
	movq	%r15, %rcx
	leal	-1(%rbx), %r13d
	movq	%r14, 160(%rsp)
	movq	128(%rsp), %r10
	vmovsd	.LC2(%rip), %xmm4
	cmpl	%r12d, %ebx
	je	.L418
	.p2align 4
	.p2align 3
.L443:
	movl	%r13d, %eax
	subl	%r12d, %eax
	leaq	8(,%rax,8), %r14
	xorl	%eax, %eax
	.p2align 4
	.p2align 3
.L184:
	vmovsd	8(%rdi,%rax), %xmm3
	vmovsd	8(%r11,%rax), %xmm2
	vsubsd	(%rdi), %xmm3, %xmm3
	vsubsd	(%r11), %xmm2, %xmm2
	vmovsd	8(%r10,%rax), %xmm1
	vsubsd	(%r10), %xmm1, %xmm1
	vmulsd	%xmm2, %xmm2, %xmm5
	vmulsd	%xmm3, %xmm3, %xmm0
	vaddsd	%xmm5, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm5
	vaddsd	%xmm5, %xmm0, %xmm0
	vaddsd	%xmm12, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm4, %xmm0
	vmulsd	%xmm0, %xmm0, %xmm5
	vmulsd	%xmm0, %xmm5, %xmm0
	vmulsd	8(%r9,%rax), %xmm0, %xmm5
	vmulsd	(%r9), %xmm0, %xmm0
	vmulsd	%xmm5, %xmm3, %xmm7
	vaddsd	(%r8), %xmm7, %xmm7
	vmulsd	%xmm0, %xmm3, %xmm3
	vmovsd	%xmm7, (%r8)
	vmulsd	%xmm5, %xmm2, %xmm7
	vaddsd	(%rcx), %xmm7, %xmm7
	vmulsd	%xmm5, %xmm1, %xmm5
	vmulsd	%xmm0, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm1, %xmm1
	vmovsd	%xmm7, (%rcx)
	vaddsd	(%rdx), %xmm5, %xmm5
	vmovsd	%xmm5, (%rdx)
	vmovsd	8(%r8,%rax), %xmm5
	vsubsd	%xmm3, %xmm5, %xmm3
	vmovsd	%xmm3, 8(%r8,%rax)
	vmovsd	8(%rcx,%rax), %xmm3
	vsubsd	%xmm2, %xmm3, %xmm2
	vmovsd	%xmm2, 8(%rcx,%rax)
	vmovsd	8(%rdx,%rax), %xmm0
	vsubsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, 8(%rdx,%rax)
	addq	$8, %rax
	cmpq	%rax, %r14
	jne	.L184
	addl	$1, %r12d
	addq	$8, %rdi
	addq	$8, %r11
	addq	$8, %r10
	addq	$8, %r9
	addq	$8, %r8
	addq	$8, %rcx
	addq	$8, %rdx
	cmpl	%r12d, %ebx
	jne	.L443
.L418:
	movq	160(%rsp), %r14
	jmp	.L177
.L433:
	cmpl	$1819047270, (%rdi)
	jne	.L174
	movq	112(%rsp), %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	leaq	_ZL11forces_fullR6Systemd._omp_fn.0(%rip), %rcx
	movq	%r15, 448(%rsp)
	movq	%rax, 456(%rsp)
	movq	592(%rsp), %rax
	movq	%r14, 440(%rsp)
	movq	%rax, 432(%rsp)
	movq	128(%rsp), %rax
	movq	%rsi, 408(%rsp)
	movq	%rax, 424(%rsp)
	movq	120(%rsp), %rax
	movl	%ebx, 464(%rsp)
	movq	%rax, 416(%rsp)
	vmovsd	%xmm12, 400(%rsp)
	call	GOMP_parallel
.L177:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	vmovsd	.LC21(%rip), %xmm8
	movl	188(%rsp), %edx
	subq	%rbp, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm9
	vxorpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm9, %xmm9
	testl	%edx, %edx
	jle	.L279
	vmovsd	.LC2(%rip), %xmm13
	xorl	%edi, %edi
	vmovapd	%xmm0, %xmm7
	.p2align 4
	.p2align 3
.L226:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	movq	%rax, 160(%rsp)
	movq	112(%rsp), %rax
	leaq	main._omp_fn.0(%rip), %rcx
	vmovsd	%xmm11, 400(%rsp)
	movq	%rax, 472(%rsp)
	movq	144(%rsp), %rax
	movq	%r15, 464(%rsp)
	movq	%rax, 448(%rsp)
	movq	104(%rsp), %rax
	movq	%r14, 456(%rsp)
	movq	%rax, 440(%rsp)
	movq	96(%rsp), %rax
	movq	%rsi, 408(%rsp)
	movq	%rax, 432(%rsp)
	movq	128(%rsp), %rax
	movl	%ebx, 504(%rsp)
	movq	%rax, 424(%rsp)
	movq	120(%rsp), %rax
	movq	%rax, 416(%rsp)
	leaq	240(%rsp), %rax
	movq	%rax, 480(%rsp)
	leaq	272(%rsp), %rax
	movq	%rax, 488(%rsp)
	leaq	304(%rsp), %rax
	movq	%rax, 496(%rsp)
	call	GOMP_parallel
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	%rax, 168(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	336(%rsp), %rbp
	movq	%rax, 176(%rsp)
	movq	344(%rsp), %rax
	cmpq	$4, %rax
	je	.L444
	cmpq	$7, %rax
	je	.L445
	cmpq	$8, %rax
	je	.L446
	cmpq	$10, %rax
	jne	.L447
	movabsq	$7885649433271826803, %rax
	cmpq	%rax, 0(%rbp)
	je	.L448
.L196:
	movl	$2, %ecx
	call	*__imp___acrt_iob_func(%rip)
	movq	%rbp, %r8
	leaq	.LC20(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.L225:
	movl	$2, %ecx
	call	exit
.L170:
	leaq	512(%rsp), %rcx
	vmovapd	%xmm12, %xmm1
	movq	%r10, 112(%rsp)
	vxorpd	%xmm15, %xmm15, %xmm15
	call	_ZL12total_energyRK6Systemd
	movq	112(%rsp), %r10
	xorl	%eax, %eax
	vmovapd	%xmm15, %xmm14
	movq	96(%rsp), %rcx
	movq	152(%rsp), %rdx
	vmovapd	%xmm15, %xmm10
	vmovsd	%xmm0, 200(%rsp)
	movq	104(%rsp), %r8
	movq	144(%rsp), %r9
	.p2align 6
	.p2align 4
	.p2align 3
.L171:
	vmovsd	(%r10,%rax), %xmm0
	vmulsd	(%rcx,%rax), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm10, %xmm10
	vmulsd	(%r8,%rax), %xmm0, %xmm1
	vmulsd	(%r9,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vaddsd	%xmm1, %xmm14, %xmm14
	vaddsd	%xmm0, %xmm15, %xmm15
	cmpq	%rax, %rdx
	jne	.L171
	jmp	.L169
.L189:
	cmpq	$11, %rax
	jne	.L174
	movl	$11, %r8d
	leaq	.LC19(%rip), %rdx
	movq	%rdi, %rcx
	call	memcmp
	testl	%eax, %eax
	jne	.L174
	leaq	512(%rsp), %rcx
	vmovapd	%xmm12, %xmm1
	call	_ZL10forces_symR6Systemd7SymMode.constprop.1
	jmp	.L177
	.p2align 4,,10
	.p2align 3
.L444:
	cmpl	$1819047270, 0(%rbp)
	jne	.L196
	movq	112(%rsp), %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	leaq	_ZL11forces_fullR6Systemd._omp_fn.0(%rip), %rcx
	movq	%r15, 448(%rsp)
	movq	%rax, 456(%rsp)
	movq	592(%rsp), %rax
	movq	%r14, 440(%rsp)
	movq	%rax, 432(%rsp)
	movq	128(%rsp), %rax
	movq	%rsi, 408(%rsp)
	movq	%rax, 424(%rsp)
	movq	120(%rsp), %rax
	movl	%ebx, 464(%rsp)
	movq	%rax, 416(%rsp)
	vmovsd	%xmm12, 400(%rsp)
	call	GOMP_parallel
.L199:
	movq	168(%rsp), %rax
	subq	160(%rsp), %rax
	addl	$1, %edi
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm7, %xmm0, %xmm7
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	176(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm9, %xmm9
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	movq	%rax, %rbp
	movq	112(%rsp), %rax
	leaq	main._omp_fn.1(%rip), %rcx
	vmovsd	%xmm11, 400(%rsp)
	movq	%r15, 440(%rsp)
	movq	%rax, 448(%rsp)
	movq	144(%rsp), %rax
	movq	%r14, 432(%rsp)
	movq	%rax, 424(%rsp)
	movq	104(%rsp), %rax
	movl	%ebx, 480(%rsp)
	movq	%rax, 416(%rsp)
	movq	96(%rsp), %rax
	movq	%rax, 408(%rsp)
	leaq	240(%rsp), %rax
	movq	%rax, 456(%rsp)
	leaq	272(%rsp), %rax
	movq	%rax, 464(%rsp)
	leaq	304(%rsp), %rax
	movq	%rax, 472(%rsp)
	call	GOMP_parallel
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	%rbp, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm7, %xmm7
	cmpl	188(%rsp), %edi
	jne	.L226
.L193:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	376(%rsp), %rbp
	movq	592(%rsp), %rdi
	movq	%rax, 160(%rsp)
	cmpb	$0, 211(%rsp)
	jne	.L449
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovapd	%xmm11, %xmm12
	vmovapd	%xmm11, %xmm13
	vmovsd	%xmm11, 168(%rsp)
	testq	%rbp, %rbp
	jne	.L231
.L233:
	vxorpd	%xmm1, %xmm1, %xmm1
	testl	%ebx, %ebx
	je	.L232
.L237:
	movq	152(%rsp), %rdx
	movq	120(%rsp), %rcx
	xorl	%eax, %eax
	vxorpd	%xmm1, %xmm1, %xmm1
	movq	128(%rsp), %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L239:
	vmovsd	(%rsi,%rax), %xmm0
	vaddsd	(%rcx,%rax), %xmm0, %xmm0
	vaddsd	(%r8,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vaddsd	%xmm0, %xmm1, %xmm1
	cmpq	%rax, %rdx
	jne	.L239
.L232:
	movl	188(%rsp), %edx
	vcvtsi2sdl	%ebx, %xmm6, %xmm2
	movq	160(%rsp), %rax
	vmovsd	%xmm1, 80(%rsp)
	vmovsd	%xmm7, 64(%rsp)
	movl	%ebx, %r9d
	subq	216(%rsp), %rax
	movq	336(%rsp), %r8
	vcvtsi2sdl	%edx, %xmm6, %xmm0
	vcvtsi2sdq	%rax, %xmm6, %xmm6
	vdivsd	%xmm8, %xmm6, %xmm6
	vaddsd	.LC2(%rip), %xmm0, %xmm0
	movl	212(%rsp), %eax
	movl	%edx, 32(%rsp)
	leaq	.LC25(%rip), %rcx
	leaq	.LC24(%rip), %rdx
	vmovsd	%xmm9, 56(%rsp)
	vmulsd	%xmm2, %xmm0, %xmm0
	movl	%eax, 40(%rsp)
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, 72(%rsp)
	vmovsd	%xmm6, 48(%rsp)
	call	__mingw_printf
	cmpb	$0, 211(%rsp)
	je	.L240
	vmovsd	%xmm13, 64(%rsp)
	vmovapd	%xmm10, %xmm3
	vmovsd	168(%rsp), %xmm2
	vmovsd	200(%rsp), %xmm1
	vmovsd	%xmm12, 56(%rsp)
	vmovq	%xmm10, %r9
	leaq	.LC26(%rip), %rcx
	vmovsd	%xmm11, 48(%rsp)
	vmovq	%xmm2, %r8
	vmovq	%xmm1, %rdx
	vmovsd	%xmm15, 40(%rsp)
	vmovsd	%xmm14, 32(%rsp)
	call	__mingw_printf
.L240:
	leaq	.LC27(%rip), %rcx
	call	__mingw_printf
	xorl	%ebx, %ebx
.L238:
	movq	304(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L241
	movq	320(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L241:
	movq	272(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L242
	movq	288(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L242:
	movq	240(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L243
	movq	256(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L243:
	movq	112(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L244
	movq	752(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L244:
	testq	%r15, %r15
	je	.L245
	movq	728(%rsp), %rdx
	movq	%r15, %rcx
	subq	%r15, %rdx
	call	_ZdlPvy
.L245:
	testq	%r14, %r14
	je	.L246
	movq	704(%rsp), %rdx
	movq	%r14, %rcx
	subq	%r14, %rdx
	call	_ZdlPvy
.L246:
	movq	144(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L247
	movq	680(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L247:
	movq	104(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L248
	movq	656(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L248:
	movq	96(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L249
	movq	632(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L249:
	testq	%rdi, %rdi
	je	.L250
	movq	608(%rsp), %rdx
	movq	%rdi, %rcx
	subq	%rdi, %rdx
	call	_ZdlPvy
.L250:
	movq	128(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L251
	movq	584(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L251:
	movq	120(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L252
	movq	560(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L252:
	testq	%rsi, %rsi
	je	.L152
	movq	536(%rsp), %rdx
	movq	%rsi, %rcx
	subq	%rsi, %rdx
	call	_ZdlPvy
	jmp	.L152
	.p2align 4,,10
	.p2align 3
.L445:
	cmpl	$762149235, 0(%rbp)
	jne	.L196
	cmpl	$1902474029, 3(%rbp)
	jne	.L196
	movq	696(%rsp), %r8
	movq	592(%rsp), %rbp
	xorl	%r12d, %r12d
	cmpq	%r8, %r14
	je	.L205
	subq	%r14, %r8
	xorl	%edx, %edx
	movq	%r14, %rcx
	call	memset
.L205:
	movq	720(%rsp), %r8
	cmpq	%r8, %r15
	je	.L206
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L206:
	movq	744(%rsp), %r8
	movq	112(%rsp), %rax
	cmpq	%r8, %rax
	je	.L207
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L207:
	testl	%ebx, %ebx
	je	.L199
	addl	$1, %r12d
	movq	%r14, %r8
	movq	120(%rsp), %r11
	movq	%rsi, %r13
	movq	%r14, 192(%rsp)
	movq	112(%rsp), %rdx
	movq	%rbp, %r9
	movq	%r15, %rcx
	movq	128(%rsp), %r10
	leal	-1(%rbx), %r14d
	cmpl	%r12d, %ebx
	je	.L419
	.p2align 4
	.p2align 3
.L450:
	movl	%r14d, %eax
	subl	%r12d, %eax
	leaq	8(,%rax,8), %rbp
	xorl	%eax, %eax
	.p2align 4
	.p2align 3
.L208:
	vmovsd	8(%r13,%rax), %xmm4
	vmovsd	8(%r11,%rax), %xmm3
	vsubsd	0(%r13), %xmm4, %xmm4
	vsubsd	(%r11), %xmm3, %xmm3
	vmovsd	8(%r10,%rax), %xmm0
	vsubsd	(%r10), %xmm0, %xmm0
	vmulsd	%xmm3, %xmm3, %xmm2
	vmulsd	%xmm4, %xmm4, %xmm1
	vaddsd	%xmm2, %xmm1, %xmm1
	vmulsd	%xmm0, %xmm0, %xmm2
	vaddsd	%xmm2, %xmm1, %xmm1
	vaddsd	%xmm12, %xmm1, %xmm1
	vsqrtsd	%xmm1, %xmm1, %xmm1
	vdivsd	%xmm1, %xmm13, %xmm1
	vmulsd	%xmm1, %xmm1, %xmm2
	vmulsd	%xmm1, %xmm2, %xmm2
	vmulsd	8(%r9,%rax), %xmm2, %xmm5
	vmulsd	(%r9), %xmm2, %xmm2
	vmulsd	%xmm5, %xmm4, %xmm1
	vaddsd	(%r8), %xmm1, %xmm1
	vmulsd	%xmm2, %xmm4, %xmm4
	vmovsd	%xmm1, (%r8)
	vmulsd	%xmm5, %xmm3, %xmm1
	vaddsd	(%rcx), %xmm1, %xmm1
	vmulsd	%xmm5, %xmm0, %xmm5
	vmulsd	%xmm2, %xmm3, %xmm3
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm1, (%rcx)
	vaddsd	(%rdx), %xmm5, %xmm5
	vmovsd	%xmm5, (%rdx)
	vmovsd	8(%r8,%rax), %xmm1
	vsubsd	%xmm4, %xmm1, %xmm1
	vmovsd	%xmm1, 8(%r8,%rax)
	vmovsd	8(%rcx,%rax), %xmm1
	vsubsd	%xmm3, %xmm1, %xmm1
	vmovsd	%xmm1, 8(%rcx,%rax)
	vmovsd	8(%rdx,%rax), %xmm1
	vsubsd	%xmm0, %xmm1, %xmm0
	vmovsd	%xmm0, 8(%rdx,%rax)
	addq	$8, %rax
	cmpq	%rbp, %rax
	jne	.L208
	addl	$1, %r12d
	addq	$8, %r13
	addq	$8, %r11
	addq	$8, %r10
	addq	$8, %r9
	addq	$8, %r8
	addq	$8, %rcx
	addq	$8, %rdx
	cmpl	%r12d, %ebx
	jne	.L450
.L419:
	movq	192(%rsp), %r14
	jmp	.L199
.L447:
	cmpq	$11, %rax
	jne	.L196
	movabsq	$8532476795154168179, %rax
	cmpq	%rax, 0(%rbp)
	jne	.L196
	cmpl	$1702125942, 7(%rbp)
	jne	.L196
	leaq	512(%rsp), %rcx
	vmovapd	%xmm12, %xmm1
	call	_ZL10forces_symR6Systemd7SymMode.constprop.1
	jmp	.L199
	.p2align 4,,10
	.p2align 3
.L446:
	movabsq	$7305790163541391731, %rax
	cmpq	%rax, 0(%rbp)
	jne	.L196
	movq	696(%rsp), %r8
	movq	592(%rsp), %rbp
	cmpq	%r8, %r14
	je	.L213
	subq	%r14, %r8
	xorl	%edx, %edx
	movq	%r14, %rcx
	call	memset
.L213:
	movq	720(%rsp), %r8
	cmpq	%r8, %r15
	je	.L214
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L214:
	movq	744(%rsp), %r8
	movq	112(%rsp), %rax
	cmpq	%r8, %rax
	je	.L215
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L215:
	movq	112(%rsp), %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.0(%rip), %rcx
	movq	%r15, 448(%rsp)
	movq	%rax, 456(%rsp)
	movq	128(%rsp), %rax
	movq	%r14, 440(%rsp)
	movq	%rax, 424(%rsp)
	movq	120(%rsp), %rax
	movq	%rbp, 432(%rsp)
	movq	%rax, 416(%rsp)
	movq	%rsi, 408(%rsp)
	movl	%ebx, 464(%rsp)
	vmovsd	%xmm12, 400(%rsp)
	call	GOMP_parallel
	jmp	.L199
.L448:
	cmpw	$25449, 8(%rbp)
	jne	.L196
	movq	696(%rsp), %r8
	movq	592(%rsp), %rbp
	cmpq	%r8, %r14
	je	.L220
	subq	%r14, %r8
	xorl	%edx, %edx
	movq	%r14, %rcx
	call	memset
.L220:
	movq	720(%rsp), %r8
	cmpq	%r8, %r15
	je	.L221
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L221:
	movq	744(%rsp), %r8
	movq	112(%rsp), %rax
	cmpq	%r8, %rax
	je	.L222
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L222:
	movq	112(%rsp), %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.1(%rip), %rcx
	movq	%r15, 448(%rsp)
	movq	%rax, 456(%rsp)
	movq	128(%rsp), %rax
	movq	%r14, 440(%rsp)
	movq	%rax, 424(%rsp)
	movq	120(%rsp), %rax
	movq	%rbp, 432(%rsp)
	movq	%rax, 416(%rsp)
	movq	%rsi, 408(%rsp)
	movl	%ebx, 464(%rsp)
	vmovsd	%xmm12, 400(%rsp)
	call	GOMP_parallel
	jmp	.L199
.L449:
	leaq	512(%rsp), %rcx
	vmovapd	%xmm12, %xmm1
	call	_ZL12total_energyRK6Systemd
	vmovsd	%xmm0, 168(%rsp)
	testl	%ebx, %ebx
	je	.L228
	vxorpd	%xmm13, %xmm13, %xmm13
	movq	96(%rsp), %rcx
	movq	104(%rsp), %r8
	xorl	%eax, %eax
	movq	152(%rsp), %rdx
	movq	144(%rsp), %r9
	vmovapd	%xmm13, %xmm12
	vmovapd	%xmm13, %xmm11
	.p2align 6
	.p2align 4
	.p2align 3
.L229:
	vmovsd	(%rdi,%rax), %xmm0
	vmulsd	(%rcx,%rax), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm11, %xmm11
	vmulsd	(%r8,%rax), %xmm0, %xmm1
	vmulsd	(%r9,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vaddsd	%xmm1, %xmm12, %xmm12
	vaddsd	%xmm0, %xmm13, %xmm13
	cmpq	%rdx, %rax
	jne	.L229
	testq	%rbp, %rbp
	je	.L237
.L231:
	movq	368(%rsp), %rcx
	leaq	.LC22(%rip), %rdx
	call	fopen
	movq	%rax, %rbp
	testq	%rax, %rax
	je	.L451
	leaq	236(%rsp), %rcx
	movq	%rax, %r9
	movl	$1, %r8d
	movl	$4, %edx
	movl	%ebx, 236(%rsp)
	call	fwrite
	leaq	520(%rsp), %rax
	leaq	400(%rsp), %r13
	movq	%rax, 400(%rsp)
	leaq	544(%rsp), %rax
	leaq	472(%rsp), %r12
	movq	%rax, 408(%rsp)
	leaq	568(%rsp), %rax
	movq	%rax, 416(%rsp)
	leaq	616(%rsp), %rax
	movq	%rax, 424(%rsp)
	leaq	640(%rsp), %rax
	movq	%rax, 432(%rsp)
	leaq	664(%rsp), %rax
	movq	%rax, 440(%rsp)
	leaq	688(%rsp), %rax
	movq	%rax, 448(%rsp)
	leaq	712(%rsp), %rax
	movq	%rax, 456(%rsp)
	leaq	736(%rsp), %rax
	movq	%rax, 464(%rsp)
	.p2align 4
	.p2align 3
.L236:
	movq	0(%r13), %rax
	movq	136(%rsp), %r8
	movq	%rbp, %r9
	movl	$8, %edx
	movq	(%rax), %rcx
	call	fwrite
	addq	$8, %r13
	cmpq	%r12, %r13
	jne	.L236
	movq	%rbp, %rcx
	call	fclose
.LEHE6:
	jmp	.L233
.L435:
	movabsq	$7305790163541391731, %rax
	cmpq	%rax, (%rdi)
	jne	.L174
	movq	696(%rsp), %r8
	movq	592(%rsp), %rdi
	cmpq	%r8, %r14
	je	.L186
	subq	%r14, %r8
	xorl	%edx, %edx
	movq	%r14, %rcx
	call	memset
.L186:
	movq	720(%rsp), %r8
	cmpq	%r8, %r15
	je	.L187
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L187:
	movq	744(%rsp), %r8
	movq	112(%rsp), %rax
	cmpq	%r8, %rax
	je	.L188
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L188:
	movq	112(%rsp), %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.0(%rip), %rcx
	movq	%r15, 448(%rsp)
	movq	%rax, 456(%rsp)
	movq	128(%rsp), %rax
	movq	%r14, 440(%rsp)
	movq	%rax, 424(%rsp)
	movq	120(%rsp), %rax
	movq	%rdi, 432(%rsp)
	movq	%rax, 416(%rsp)
	movq	%rsi, 408(%rsp)
	movl	%ebx, 464(%rsp)
	vmovsd	%xmm12, 400(%rsp)
	call	GOMP_parallel
	jmp	.L177
.L439:
	cmpq	$8, %rax
	jne	.L117
	movq	512(%rsp), %rcx
	movabsq	$7810770566350843181, %rdx
	movq	(%rcx), %rax
	cmpq	%rdx, %rax
	je	.L452
	movabsq	$8748086581159865645, %rdx
	cmpq	%rdx, %rax
	jne	.L117
	movb	$1, 211(%rsp)
	cmpq	%r12, %rcx
	jne	.L275
	jmp	.L153
.L452:
	addl	$1, %esi
	cmpl	%esi, %edi
	jle	.L453
	movq	8(%rbp,%r14,8), %r13
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	movq	%r13, %rcx
	call	strlen
	movq	%r13, %r9
	xorl	%edx, %edx
	movq	%r14, %rcx
	movq	%rax, 32(%rsp)
	movq	344(%rsp), %r8
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE7:
	jmp	.L125
.L436:
	movq	696(%rsp), %r8
	movq	592(%rsp), %rdi
	cmpq	%r8, %r14
	je	.L190
	subq	%r14, %r8
	xorl	%edx, %edx
	movq	%r14, %rcx
	call	memset
.L190:
	movq	720(%rsp), %r8
	cmpq	%r8, %r15
	je	.L191
	subq	%r15, %r8
	xorl	%edx, %edx
	movq	%r15, %rcx
	call	memset
.L191:
	movq	744(%rsp), %r8
	movq	112(%rsp), %rax
	cmpq	%r8, %rax
	je	.L192
	subq	%rax, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	call	memset
.L192:
	movq	112(%rsp), %rax
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	400(%rsp), %rdx
	leaq	_ZL10forces_symR6Systemd7SymMode._omp_fn.1(%rip), %rcx
	movq	%r15, 448(%rsp)
	movq	%rax, 456(%rsp)
	movq	128(%rsp), %rax
	movq	%r14, 440(%rsp)
	movq	%rax, 424(%rsp)
	movq	120(%rsp), %rax
	movq	%rdi, 432(%rsp)
	movq	%rax, 416(%rsp)
	movq	%rsi, 408(%rsp)
	movl	%ebx, 464(%rsp)
	vmovsd	%xmm12, 400(%rsp)
	call	GOMP_parallel
	jmp	.L177
.L165:
	cmpb	$0, 211(%rsp)
	je	.L168
	leaq	512(%rsp), %rcx
	vmovapd	%xmm12, %xmm1
	vxorpd	%xmm15, %xmm15, %xmm15
	call	_ZL12total_energyRK6Systemd
	vmovapd	%xmm15, %xmm14
	vmovapd	%xmm15, %xmm10
	vmovsd	%xmm0, 200(%rsp)
	jmp	.L169
.L279:
	vxorpd	%xmm7, %xmm7, %xmm7
	jmp	.L193
.L451:
	movq	368(%rsp), %rbx
	movl	$2, %ecx
.LEHB8:
	call	*__imp___acrt_iob_func(%rip)
	movq	%rbx, %r8
	leaq	.LC23(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE8:
	movl	$1, %ebx
	jmp	.L238
.L278:
	movq	$20261018, 112(%rsp)
	vmovsd	.LC8(%rip), %xmm11
	movl	$1024, %ebx
	movb	$0, 211(%rsp)
	vmovsd	.LC7(%rip), %xmm12
	movl	$100, 188(%rsp)
	jmp	.L112
.L228:
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovapd	%xmm11, %xmm12
	vmovapd	%xmm11, %xmm13
	testq	%rbp, %rbp
	jne	.L231
	vmovapd	%xmm11, %xmm1
	jmp	.L232
.L453:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
.LEHB9:
	call	_ZZ4mainENKUlvE_clEv.part.0
.L440:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	call	_ZZ4mainENKUlvE_clEv.part.0
.L437:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	call	_ZZ4mainENKUlvE_clEv.part.0
.L442:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	call	_ZZ4mainENKUlvE_clEv.part.0
.L430:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	call	_ZZ4mainENKUlvE_clEv.part.0
.L429:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	call	_ZZ4mainENKUlvE_clEv.part.0
.L423:
	movq	%r12, %rcx
	jmp	.L115
.L438:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	call	_ZZ4mainENKUlvE_clEv.part.0
.L441:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	call	_ZZ4mainENKUlvE_clEv.part.0
.LEHE9:
.L289:
	movq	%rax, %rbx
	jmp	.L258
.L284:
	movq	%rax, %rbx
	jmp	.L256
.L395:
	jmp	.L396
.L397:
	jmp	.L398
.L288:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L260
.L287:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L262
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
	.uleb128 .L284-.LFB2892
	.uleb128 0
	.uleb128 .LEHB1-.LFB2892
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L395-.LFB2892
	.uleb128 0
	.uleb128 .LEHB2-.LFB2892
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L284-.LFB2892
	.uleb128 0
	.uleb128 .LEHB3-.LFB2892
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L397-.LFB2892
	.uleb128 0
	.uleb128 .LEHB4-.LFB2892
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L287-.LFB2892
	.uleb128 0
	.uleb128 .LEHB5-.LFB2892
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L288-.LFB2892
	.uleb128 0
	.uleb128 .LEHB6-.LFB2892
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L289-.LFB2892
	.uleb128 0
	.uleb128 .LEHB7-.LFB2892
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L284-.LFB2892
	.uleb128 0
	.uleb128 .LEHB8-.LFB2892
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L289-.LFB2892
	.uleb128 0
	.uleb128 .LEHB9-.LFB2892
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L284-.LFB2892
	.uleb128 0
.LLSDACSE2892:
	.section	.text.startup,"x"
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	main.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	main.cold
	.seh_stackalloc	1000
	.seh_savereg	%rbx, 936
	.seh_savereg	%rsi, 944
	.seh_savereg	%rdi, 952
	.seh_savereg	%rbp, 960
	.seh_savexmm	%xmm6, 768
	.seh_savexmm	%xmm7, 784
	.seh_savereg	%r12, 968
	.seh_savereg	%r13, 976
	.seh_savereg	%r14, 984
	.seh_savereg	%r15, 992
	.seh_savexmm	%xmm8, 800
	.seh_savexmm	%xmm9, 816
	.seh_savexmm	%xmm10, 832
	.seh_savexmm	%xmm11, 848
	.seh_savexmm	%xmm12, 864
	.seh_savexmm	%xmm13, 880
	.seh_savexmm	%xmm14, 896
	.seh_savexmm	%xmm15, 912
	.seh_endprologue
main.cold:
.L258:
	movq	304(%rsp), %rcx
	testq	%rcx, %rcx
	jne	.L454
	vzeroupper
.L260:
	movq	272(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L262
	movq	288(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L262:
	movq	240(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L264
	movq	256(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L264:
	movq	736(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L265
	movq	752(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L265:
	movq	712(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L266
	movq	728(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L266:
	movq	688(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L267
	movq	704(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L267:
	movq	664(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L268
	movq	680(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L268:
	movq	640(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L269
	movq	656(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L269:
	movq	616(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L270
	movq	632(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L270:
	movq	592(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L271
	movq	608(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L271:
	movq	568(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L272
	movq	584(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L272:
	movq	544(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L273
	movq	560(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L273:
	movq	520(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L274
	movq	536(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L274:
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	jmp	.L257
.L256:
	leaq	512(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L257:
	movq	%r15, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r14, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB10:
	call	_Unwind_Resume
.LEHE10:
.L454:
	movq	320(%rsp), %rdx
	subq	%rcx, %rdx
	vzeroupper
	call	_ZdlPvy
	jmp	.L260
.L399:
	leaq	.LC9(%rip), %rcx
.LEHB11:
	call	_ZSt19__throw_logic_errorPKc
.LEHE11:
.L285:
.L396:
	movq	%rax, %rbx
	leaq	336(%rsp), %r14
	leaq	368(%rsp), %r15
	vzeroupper
	jmp	.L257
.L400:
	leaq	.LC4(%rip), %rcx
.LEHB12:
	call	_ZSt20__throw_length_errorPKc
.LEHE12:
.L286:
.L398:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L264
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDAC2892:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2892-.LLSDACSBC2892
.LLSDACSBC2892:
	.uleb128 .LEHB10-.LCOLDB29
	.uleb128 .LEHE10-.LEHB10
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB11-.LCOLDB29
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L285-.LCOLDB29
	.uleb128 0
	.uleb128 .LEHB12-.LCOLDB29
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L286-.LCOLDB29
	.uleb128 0
.LLSDACSEC2892:
	.section	.text.unlikely,"x"
	.section	.text.startup,"x"
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE29:
	.section	.text.startup,"x"
.LHOTE29:
.lcomm _ZL8sm_state,8,8
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	0
	.long	1071644672
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.align 8
.LC7:
	.long	1202590843
	.long	1065646817
	.align 8
.LC8:
	.long	-755914244
	.long	1062232653
	.align 8
.LC15:
	.long	0
	.long	1017118720
	.align 8
.LC16:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC21:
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
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	_ZSt19__throw_logic_errorPKc;	.scl	2;	.type	32;	.endef
