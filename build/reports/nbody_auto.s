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
	subq	$280, %rsp
	.seh_stackalloc	280
	vmovaps	%xmm6, 112(%rsp)
	.seh_savexmm	%xmm6, 112
	vmovaps	%xmm7, 128(%rsp)
	.seh_savexmm	%xmm7, 128
	vmovaps	%xmm8, 144(%rsp)
	.seh_savexmm	%xmm8, 144
	vmovaps	%xmm9, 160(%rsp)
	.seh_savexmm	%xmm9, 160
	vmovaps	%xmm10, 176(%rsp)
	.seh_savexmm	%xmm10, 176
	vmovaps	%xmm11, 192(%rsp)
	.seh_savexmm	%xmm11, 192
	vmovaps	%xmm12, 208(%rsp)
	.seh_savexmm	%xmm12, 208
	vmovaps	%xmm13, 224(%rsp)
	.seh_savexmm	%xmm13, 224
	vmovaps	%xmm14, 240(%rsp)
	.seh_savexmm	%xmm14, 240
	vmovaps	%xmm15, 256(%rsp)
	.seh_savexmm	%xmm15, 256
	.seh_endprologue
	movl	(%rcx), %ebp
	movq	%rcx, %r8
	vmovapd	%xmm1, %xmm2
	testl	%ebp, %ebp
	jle	.L40
	movq	32(%r8), %rdx
	movq	56(%r8), %rax
	movl	%ebp, %edi
	vmovddup	%xmm1, %xmm1
	movq	80(%r8), %r9
	shrl	$2, %edi
	movq	8(%rcx), %rcx
	leal	-1(%rbp), %r12d
	movq	176(%r8), %r15
	movq	200(%r8), %r14
	movl	%edi, %r10d
	vmovsd	%xmm2, 360(%rsp)
	movq	224(%r8), %r13
	movl	%ebp, %r8d
	salq	$5, %r10
	vmovapd	%xmm1, 96(%rsp)
	leaq	0(,%r8,8), %rsi
	sall	$2, %edi
	vbroadcastsd	%xmm2, %ymm10
	xorl	%r8d, %r8d
	vbroadcastsd	.LC5(%rip), %ymm14
	movq	%rsi, 88(%rsp)
	.p2align 4
	.p2align 3
.L33:
	vmovsd	(%rcx,%r8), %xmm12
	vmovsd	(%rdx,%r8), %xmm15
	vmovsd	(%rax,%r8), %xmm1
	vbroadcastsd	%xmm12, %ymm13
	vbroadcastsd	%xmm15, %ymm11
	vbroadcastsd	%xmm1, %ymm6
	cmpl	$2, %r12d
	jbe	.L34
	vxorpd	%xmm3, %xmm3, %xmm3
	vmovapd	%ymm13, %ymm8
	vmovapd	%ymm6, %ymm9
	xorl	%r11d, %r11d
	vmovupd	%ymm13, 48(%rsp)
	vmovapd	%ymm11, %ymm7
	vmovapd	%xmm3, %xmm4
	vmovapd	%xmm3, %xmm5
	vmovsd	%xmm12, (%rsp)
	vmovapd	%ymm11, %ymm13
	vmovsd	%xmm15, 8(%rsp)
	vmovsd	%xmm1, 80(%rsp)
	vmovupd	%ymm6, 16(%rsp)
	.p2align 4
	.p2align 3
.L30:
	vmovupd	(%rcx,%r11), %ymm2
	vmovupd	(%rdx,%r11), %ymm1
	vmovupd	(%rax,%r11), %ymm11
	vsubpd	%ymm8, %ymm2, %ymm2
	vsubpd	%ymm7, %ymm1, %ymm1
	vsubpd	%ymm9, %ymm11, %ymm11
	vmulpd	%ymm1, %ymm1, %ymm0
	vmulpd	%ymm2, %ymm2, %ymm6
	vaddpd	%ymm6, %ymm0, %ymm6
	vmulpd	%ymm11, %ymm11, %ymm0
	vaddpd	%ymm0, %ymm6, %ymm6
	vaddpd	%ymm10, %ymm6, %ymm6
	vsqrtpd	%ymm6, %ymm6
	vdivpd	%ymm6, %ymm14, %ymm6
	vmulpd	(%r9,%r11), %ymm6, %ymm0
	addq	$32, %r11
	vmulpd	%ymm6, %ymm0, %ymm0
	vmulpd	%ymm6, %ymm0, %ymm0
	vmulpd	%ymm1, %ymm0, %ymm1
	vmulpd	%ymm2, %ymm0, %ymm2
	vmulpd	%ymm11, %ymm0, %ymm0
	vaddsd	%xmm1, %xmm4, %xmm15
	vunpckhpd	%xmm1, %xmm1, %xmm4
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm2, %xmm5, %xmm12
	vunpckhpd	%xmm2, %xmm2, %xmm5
	vextractf128	$0x1, %ymm2, %xmm2
	vaddsd	%xmm15, %xmm4, %xmm4
	vaddsd	%xmm0, %xmm3, %xmm15
	vunpckhpd	%xmm0, %xmm0, %xmm3
	vaddsd	%xmm12, %xmm5, %xmm5
	vextractf128	$0x1, %ymm0, %xmm0
	vaddsd	%xmm15, %xmm3, %xmm3
	vaddsd	%xmm4, %xmm1, %xmm12
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm5, %xmm2, %xmm6
	vunpckhpd	%xmm2, %xmm2, %xmm2
	vaddsd	%xmm3, %xmm0, %xmm3
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm12, %xmm4
	vaddsd	%xmm2, %xmm6, %xmm5
	vaddsd	%xmm0, %xmm3, %xmm3
	cmpq	%r11, %r10
	jne	.L30
	vmovapd	%ymm13, %ymm11
	vmovsd	(%rsp), %xmm12
	vmovsd	8(%rsp), %xmm15
	movl	%edi, %r11d
	vmovsd	80(%rsp), %xmm1
	vmovupd	16(%rsp), %ymm6
	movl	%edi, %ebx
	vmovupd	48(%rsp), %ymm13
	cmpl	%ebp, %edi
	je	.L31
.L29:
	movl	%ebp, %esi
	subl	%r11d, %esi
	cmpl	$1, %esi
	je	.L32
	vmovupd	(%rcx,%r11,8), %xmm0
	vsubpd	%xmm13, %xmm0, %xmm13
	vmovupd	(%rdx,%r11,8), %xmm0
	vsubpd	%xmm11, %xmm0, %xmm11
	vmovupd	(%rax,%r11,8), %xmm0
	vsubpd	%xmm6, %xmm0, %xmm6
	vmulpd	%xmm13, %xmm13, %xmm0
	vmulpd	%xmm11, %xmm11, %xmm7
	vaddpd	%xmm7, %xmm0, %xmm0
	vmulpd	%xmm6, %xmm6, %xmm7
	vaddpd	%xmm7, %xmm0, %xmm0
	vaddpd	96(%rsp), %xmm0, %xmm0
	vmovddup	.LC5(%rip), %xmm7
	vsqrtpd	%xmm0, %xmm0
	vdivpd	%xmm0, %xmm7, %xmm0
	vmulpd	(%r9,%r11,8), %xmm0, %xmm7
	movl	%esi, %r11d
	andl	$-2, %r11d
	andl	$1, %esi
	vmulpd	%xmm0, %xmm7, %xmm7
	vmulpd	%xmm0, %xmm7, %xmm0
	vmulpd	%xmm0, %xmm13, %xmm13
	vmulpd	%xmm0, %xmm11, %xmm11
	vmulpd	%xmm0, %xmm6, %xmm0
	vaddsd	%xmm13, %xmm5, %xmm5
	vunpckhpd	%xmm13, %xmm13, %xmm13
	vaddsd	%xmm11, %xmm4, %xmm4
	vunpckhpd	%xmm11, %xmm11, %xmm11
	vaddsd	%xmm0, %xmm3, %xmm3
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vaddsd	%xmm5, %xmm13, %xmm5
	vaddsd	%xmm4, %xmm11, %xmm4
	vaddsd	%xmm3, %xmm0, %xmm3
	je	.L31
	addl	%r11d, %ebx
.L32:
	movslq	%ebx, %rbx
	vmovsd	.LC5(%rip), %xmm2
	vmovsd	(%rcx,%rbx,8), %xmm6
	vmovsd	(%rdx,%rbx,8), %xmm7
	vmovsd	(%rax,%rbx,8), %xmm0
	vsubsd	%xmm12, %xmm6, %xmm6
	vsubsd	%xmm15, %xmm7, %xmm7
	vsubsd	%xmm1, %xmm0, %xmm1
	vmulsd	%xmm7, %xmm7, %xmm8
	vmulsd	%xmm6, %xmm6, %xmm0
	vaddsd	%xmm8, %xmm0, %xmm0
	vmulsd	%xmm1, %xmm1, %xmm8
	vaddsd	%xmm8, %xmm0, %xmm0
	vaddsd	360(%rsp), %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm2, %xmm0
	vmulsd	(%r9,%rbx,8), %xmm0, %xmm8
	vmulsd	%xmm0, %xmm8, %xmm8
	vmulsd	%xmm0, %xmm8, %xmm0
	vmulsd	%xmm0, %xmm6, %xmm6
	vmulsd	%xmm0, %xmm7, %xmm7
	vmulsd	%xmm0, %xmm1, %xmm1
	vaddsd	%xmm6, %xmm5, %xmm5
	vaddsd	%xmm7, %xmm4, %xmm4
	vaddsd	%xmm1, %xmm3, %xmm3
.L31:
	vmovsd	%xmm5, (%r15,%r8)
	vmovsd	%xmm4, (%r14,%r8)
	vmovsd	%xmm3, 0(%r13,%r8)
	addq	$8, %r8
	cmpq	%r8, 88(%rsp)
	jne	.L33
.L40:
	vzeroupper
	vmovaps	112(%rsp), %xmm6
	vmovaps	128(%rsp), %xmm7
	vmovaps	144(%rsp), %xmm8
	vmovaps	160(%rsp), %xmm9
	vmovaps	176(%rsp), %xmm10
	vmovaps	192(%rsp), %xmm11
	vmovaps	208(%rsp), %xmm12
	vmovaps	224(%rsp), %xmm13
	vmovaps	240(%rsp), %xmm14
	vmovaps	256(%rsp), %xmm15
	addq	$280, %rsp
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
.L34:
	vxorpd	%xmm3, %xmm3, %xmm3
	xorl	%r11d, %r11d
	xorl	%ebx, %ebx
	vmovapd	%xmm3, %xmm4
	vmovapd	%xmm3, %xmm5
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
	jne	.L48
	testq	%rdx, %rdx
	je	.L49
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
	je	.L44
	subq	$8, %r8
	xorl	%edx, %edx
	movq	%r10, 40(%rsp)
	movq	%rax, 32(%rsp)
	call	memset
	movq	40(%rsp), %r10
	leaq	-8(%r10,%rax), %rcx
	subq	32(%rsp), %rcx
.L44:
	movq	%rcx, 8(%rbx)
	addq	$48, %rsp
	popq	%rbx
	ret
.L49:
	xorl	%eax, %eax
	movq	%rax, (%rcx)
	movq	%rax, 16(%rcx)
	xorl	%ecx, %ecx
	jmp	.L44
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold
	.seh_stackalloc	56
	.seh_savereg	%rbx, 48
	.seh_endprologue
_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold:
.L48:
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
	.ascii "auto\0"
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
	jle	.L179
	leaq	560(%rsp), %rax
	movl	$1, %ebx
	leaq	576(%rsp), %rbp
	movq	%rax, 96(%rsp)
	.p2align 4
	.p2align 3
.L94:
	movslq	%ebx, %r12
	movq	%rbp, 560(%rsp)
	movq	(%rdi,%r12,8), %r14
	testq	%r14, %r14
	je	.L309
	movq	%r14, %rcx
	call	strlen
	movq	%rax, 480(%rsp)
	movq	%rax, %r13
	cmpq	$15, %rax
	ja	.L331
	cmpq	$1, %rax
	jne	.L56
	movzbl	(%r14), %eax
	movb	$0, 577(%rsp)
	movq	$1, 568(%rsp)
	movb	%al, 576(%rsp)
.L57:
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
.L92:
	movq	448(%rsp), %rcx
	leaq	464(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L154
	movq	464(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L154:
	movq	416(%rsp), %rcx
	leaq	432(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L51
	movq	432(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L51:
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
.L56:
	testq	%rax, %rax
	jne	.L332
	xorl	%eax, %eax
	movb	$0, 576(%rsp)
	movq	%rax, 568(%rsp)
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L331:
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
.L55:
	movq	%r14, %rdx
	movq	%r13, %r8
	call	memcpy
	movq	480(%rsp), %rax
	movq	560(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 568(%rsp)
	cmpq	$3, %rax
	je	.L333
	cmpq	$7, %rax
	je	.L334
	cmpq	$4, %rax
	je	.L335
	cmpq	$5, %rax
	jne	.L336
	movq	560(%rsp), %rcx
	cmpl	$1885678893, (%rcx)
	je	.L337
.L76:
	movl	$5, %r8d
	leaq	.LC17(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L57
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L338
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
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L333:
	movq	560(%rsp), %rax
	cmpw	$11565, (%rax)
	jne	.L57
	cmpb	$110, 2(%rax)
	jne	.L57
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L339
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	movl	%eax, 160(%rsp)
.L65:
	movq	560(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L93
.L176:
	movq	576(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L93:
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jl	.L94
.L52:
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
	jmp	.L102
	.p2align 4,,10
	.p2align 3
.L340:
	cmpq	%rdx, %rdi
	jb	.L310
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
	je	.L97
	movq	%rsi, %rdx
	movq	%r12, %rcx
	call	_ZdlPvy
	movq	128(%rsp), %r9
.L97:
	addq	$8, %rbx
	cmpq	%rbx, 96(%rsp)
	je	.L101
.L341:
	movq	(%rbx), %rax
	movq	8(%rax), %r14
	movq	(%rax), %r12
.L102:
	movq	(%rbx), %r13
	movq	168(%rsp), %rdx
	movq	16(%r13), %rsi
	subq	%r12, %rsi
	movq	%rsi, %rax
	sarq	$3, %rax
	cmpq	%rdx, %rax
	jb	.L340
	movq	%r14, %r8
	subq	%r12, %r8
	movq	%r8, %rsi
	sarq	$3, %rsi
	cmpq	168(%rsp), %rsi
	jnb	.L98
	cmpq	%r12, %r14
	je	.L99
	xorl	%edx, %edx
	movq	%r12, %rcx
	movq	%r9, 128(%rsp)
	call	memset
	movq	128(%rsp), %r9
.L99:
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
	jne	.L341
.L101:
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
	jle	.L103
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
.L104:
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
	jne	.L104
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
	jne	.L108
.L106:
	vxorpd	%xmm10, %xmm10, %xmm10
	vmovapd	%xmm10, %xmm9
	vmovapd	%xmm10, %xmm8
	vmovsd	%xmm10, 240(%rsp)
.L107:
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
	je	.L342
.L112:
	movq	%r8, 160(%rsp)
	movl	$2, %ecx
.LEHB6:
	call	*__imp___acrt_iob_func(%rip)
.L328:
	movq	160(%rsp), %r8
	leaq	.LC21(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
	.p2align 4,,10
	.p2align 3
.L334:
	movq	560(%rsp), %rax
	cmpl	$1953705261, (%rax)
	jne	.L57
	cmpl	$1936745844, 3(%rax)
	jne	.L57
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L343
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	movl	%eax, 232(%rsp)
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L98:
	cmpq	$0, 168(%rsp)
	je	.L100
	movq	%r9, %r8
	movq	%r12, %rcx
	xorl	%edx, %edx
	movq	%r9, 128(%rsp)
	call	memset
	movq	128(%rsp), %r9
	addq	%r9, %r12
.L100:
	cmpq	%r14, %r12
	je	.L97
	movq	%r12, 8(%r13)
	jmp	.L97
	.p2align 4,,10
	.p2align 3
.L335:
	movq	560(%rsp), %rax
	cmpl	$1952722221, (%rax)
	jne	.L57
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L344
	movq	8(%rdi,%r12,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm12
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L336:
	cmpq	$6, %rax
	je	.L80
	cmpq	$9, %rax
	jne	.L345
	movq	560(%rsp), %rcx
	movl	$9, %r8d
	leaq	.LC28(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L57
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L346
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	jmp	.L65
	.p2align 4,,10
	.p2align 3
.L80:
	movq	560(%rsp), %rax
	cmpl	$1702047021, (%rax)
	jne	.L57
	cmpw	$25701, 4(%rax)
	jne	.L57
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L347
	movq	8(%rdi,%r12,8), %rcx
	movl	$10, %r8d
	xorl	%edx, %edx
	call	strtoull
	movq	%rax, 184(%rsp)
	jmp	.L65
.L337:
	cmpb	$115, 4(%rcx)
	jne	.L76
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L348
	movq	8(%rdi,%r12,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm11
	jmp	.L65
.L342:
	cmpl	$1819047270, (%r8)
	jne	.L112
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
	jle	.L114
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
.L113:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movl	160(%rsp), %r9d
	movq	%rax, 208(%rsp)
	testl	%r9d, %r9d
	jle	.L329
	movq	184(%rsp), %r10
	movq	192(%rsp), %r11
	xorl	%eax, %eax
	movq	216(%rsp), %r9
	movq	200(%rsp), %r8
	movq	176(%rsp), %rdx
	.p2align 4
	.p2align 3
.L116:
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
	jne	.L116
.L329:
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
	je	.L349
.L117:
	movq	%rcx, 160(%rsp)
	movq	184(%rsp), %r12
	movl	$2, %ecx
	movq	192(%rsp), %r13
	movq	200(%rsp), %r14
	call	*__imp___acrt_iob_func(%rip)
	jmp	.L328
	.p2align 4,,10
	.p2align 3
.L349:
	cmpl	$1819047270, (%rcx)
	jne	.L117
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
	jle	.L119
	movq	184(%rsp), %r10
	movq	192(%rsp), %r11
	movq	216(%rsp), %r9
	movq	200(%rsp), %r8
	.p2align 4
	.p2align 3
.L118:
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
	jne	.L118
.L119:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	208(%rsp), %rax
	addl	$1, 128(%rsp)
	vcvtsi2sdq	%rax, %xmm15, %xmm0
	vdivsd	%xmm7, %xmm0, %xmm0
	movl	232(%rsp), %edx
	vaddsd	%xmm0, %xmm6, %xmm6
	cmpl	%edx, 128(%rsp)
	jne	.L113
	movq	%r13, %r10
	movq	%rbx, %r11
	movq	%r12, %rbx
	movq	200(%rsp), %r14
	movq	192(%rsp), %r13
	movq	184(%rsp), %r12
.L114:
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
	jne	.L350
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovapd	%xmm11, %xmm12
	vmovapd	%xmm11, %xmm13
	vmovsd	%xmm11, 216(%rsp)
	testq	%rdx, %rdx
	jne	.L128
.L131:
	movl	160(%rsp), %eax
	vxorpd	%xmm0, %xmm0, %xmm0
	leal	-1(%rax), %r8d
	testl	%eax, %eax
	jle	.L129
.L135:
	cmpl	$2, %r8d
	jbe	.L187
.L130:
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
.L138:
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
	jne	.L138
	sall	$2, %ecx
	movl	%ecx, %eax
	cmpl	%ecx, 160(%rsp)
	je	.L325
.L137:
	movl	160(%rsp), %edx
	subl	%ecx, %edx
	cmpl	$1, %edx
	je	.L139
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
	je	.L325
	addl	%ecx, %eax
.L139:
	movq	224(%rsp), %rdx
	vmovsd	(%rdx,%rax,8), %xmm1
	movq	176(%rsp), %rdx
	vaddsd	(%r10,%rax,8), %xmm1, %xmm1
	vaddsd	(%rdx,%rax,8), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vzeroupper
.L129:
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
	je	.L140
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
.L140:
	leaq	.LC27(%rip), %rcx
	movq	%r11, 128(%rsp)
	movq	%r10, 96(%rsp)
	call	__mingw_printf
	movl	$0, 160(%rsp)
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
.L136:
	testq	%r14, %r14
	je	.L141
	movq	256(%rsp), %rdx
	movq	%r14, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r14, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L141:
	testq	%r13, %r13
	je	.L142
	movq	264(%rsp), %rdx
	movq	%r13, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r13, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L142:
	testq	%r12, %r12
	je	.L143
	movq	288(%rsp), %rdx
	movq	%r12, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r12, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L143:
	testq	%rbp, %rbp
	je	.L144
	movq	800(%rsp), %rdx
	movq	%rbp, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rbp, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L144:
	testq	%r15, %r15
	je	.L145
	movq	776(%rsp), %rdx
	movq	%r15, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%r15, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L145:
	testq	%rdi, %rdi
	je	.L146
	movq	752(%rsp), %rdx
	movq	%rdi, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rdi, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L146:
	testq	%rbx, %rbx
	je	.L147
	movq	728(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rbx, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L147:
	testq	%rsi, %rsi
	je	.L148
	movq	704(%rsp), %rdx
	movq	%rsi, %rcx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	subq	%rsi, %rdx
	call	_ZdlPvy
	movq	128(%rsp), %r11
	movq	96(%rsp), %r10
.L148:
	testq	%r11, %r11
	je	.L149
	movq	680(%rsp), %rdx
	movq	%r11, %rcx
	movq	%r10, 96(%rsp)
	subq	%r11, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L149:
	movq	200(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L150
	movq	656(%rsp), %rdx
	movq	%r10, 96(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L150:
	movq	176(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L151
	movq	632(%rsp), %rdx
	movq	%r10, 96(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L151:
	movq	224(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L152
	movq	608(%rsp), %rdx
	movq	%r10, 96(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	96(%rsp), %r10
.L152:
	testq	%r10, %r10
	je	.L92
	movq	584(%rsp), %rdx
	movq	%r10, %rcx
	subq	%r10, %rdx
	call	_ZdlPvy
	jmp	.L92
.L325:
	vzeroupper
	jmp	.L129
.L350:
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
	jle	.L122
	leal	-1(%rax), %r8d
	cmpl	$2, %r8d
	jbe	.L183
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
.L124:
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
	jne	.L124
	movq	96(%rsp), %r12
	leal	0(,%r9,4), %eax
	cmpl	160(%rsp), %eax
	je	.L125
	movl	%eax, 96(%rsp)
.L123:
	movl	160(%rsp), %ecx
	subl	%eax, %ecx
	cmpl	$1, %ecx
	je	.L126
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
	je	.L127
	addl	%eax, 96(%rsp)
.L126:
	movl	96(%rsp), %eax
	movq	200(%rsp), %rcx
	vmovsd	(%rcx,%rax,8), %xmm0
	vmulsd	(%r11,%rax,8), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm11, %xmm11
	vmulsd	(%rsi,%rax,8), %xmm0, %xmm1
	vmulsd	(%rbx,%rax,8), %xmm0, %xmm0
	vaddsd	%xmm1, %xmm12, %xmm12
	vaddsd	%xmm0, %xmm13, %xmm13
.L127:
	testq	%rdx, %rdx
	je	.L135
.L330:
	vzeroupper
.L128:
	movq	448(%rsp), %rcx
	leaq	.LC22(%rip), %rdx
	movq	%r10, 96(%rsp)
	movq	%r11, 128(%rsp)
	call	fopen
	testq	%rax, %rax
	movq	%rax, 192(%rsp)
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
	je	.L351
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
.L134:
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
	jne	.L134
	movq	192(%rsp), %rcx
	movq	%r11, 128(%rsp)
	movq	%r10, 96(%rsp)
	call	fclose
.LEHE6:
	movq	96(%rsp), %r10
	movq	128(%rsp), %r11
	jmp	.L131
.L108:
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
	jbe	.L180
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
.L110:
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
	jne	.L110
	sall	$2, %ecx
	cmpl	160(%rsp), %ecx
	je	.L323
	movl	%ecx, %r8d
	vzeroupper
.L109:
	movl	160(%rsp), %eax
	subl	%ecx, %eax
	cmpl	$1, %eax
	je	.L111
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
	je	.L107
	addl	%edx, %r8d
.L111:
	movl	%r8d, %eax
	vmovsd	0(%r13,%rax,8), %xmm0
	vmulsd	(%r11,%rax,8), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm8, %xmm8
	vmulsd	(%rsi,%rax,8), %xmm0, %xmm1
	vmulsd	(%rbx,%rax,8), %xmm0, %xmm0
	vaddsd	%xmm1, %xmm9, %xmm9
	vaddsd	%xmm0, %xmm10, %xmm10
	jmp	.L107
.L125:
	testq	%rdx, %rdx
	je	.L130
	jmp	.L330
.L323:
	vzeroupper
	jmp	.L107
.L345:
	cmpq	$8, %rax
	jne	.L57
	movq	560(%rsp), %rcx
	movabsq	$7810770566350843181, %rdx
	movq	(%rcx), %rax
	cmpq	%rdx, %rax
	je	.L352
	movabsq	$8748086581159865645, %rdx
	cmpq	%rdx, %rax
	jne	.L57
	movb	$1, 239(%rsp)
	cmpq	%rbp, %rcx
	jne	.L176
	jmp	.L93
.L352:
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L353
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
	jmp	.L65
.L103:
	cmpb	$0, 239(%rsp)
	je	.L106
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
	jmp	.L107
.L351:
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
	jmp	.L136
.L187:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	vxorpd	%xmm0, %xmm0, %xmm0
	jmp	.L137
.L179:
	leaq	560(%rsp), %rax
	movq	%rax, 96(%rsp)
	jmp	.L52
.L122:
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovapd	%xmm11, %xmm12
	vmovapd	%xmm11, %xmm13
	testq	%rdx, %rdx
	jne	.L128
	vmovapd	%xmm11, %xmm0
	jmp	.L129
.L180:
	vxorpd	%xmm10, %xmm10, %xmm10
	xorl	%ecx, %ecx
	xorl	%r8d, %r8d
	vmovapd	%xmm10, %xmm9
	vmovapd	%xmm10, %xmm8
	jmp	.L109
.L183:
	vxorpd	%xmm13, %xmm13, %xmm13
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	movl	%ecx, 96(%rsp)
	vmovapd	%xmm13, %xmm12
	vmovapd	%xmm13, %xmm11
	jmp	.L123
.L353:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
.LEHB9:
	call	_ZZ4mainENKUlvE_clEv.part.0
.L347:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L346:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L348:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L338:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L332:
	movq	%rbp, %rcx
	jmp	.L55
.L344:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L343:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L339:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
	nop
.LEHE9:
.L307:
	jmp	.L308
.L189:
	movq	%rax, %rbx
	jmp	.L156
.L305:
	jmp	.L306
.L194:
	movq	%rax, %rbx
	jmp	.L158
.L193:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L160
.L192:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L162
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
	.uleb128 .L189-.LFB2885
	.uleb128 0
	.uleb128 .LEHB1-.LFB2885
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L305-.LFB2885
	.uleb128 0
	.uleb128 .LEHB2-.LFB2885
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L189-.LFB2885
	.uleb128 0
	.uleb128 .LEHB3-.LFB2885
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L307-.LFB2885
	.uleb128 0
	.uleb128 .LEHB4-.LFB2885
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L192-.LFB2885
	.uleb128 0
	.uleb128 .LEHB5-.LFB2885
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L193-.LFB2885
	.uleb128 0
	.uleb128 .LEHB6-.LFB2885
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L194-.LFB2885
	.uleb128 0
	.uleb128 .LEHB7-.LFB2885
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L189-.LFB2885
	.uleb128 0
	.uleb128 .LEHB8-.LFB2885
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L194-.LFB2885
	.uleb128 0
	.uleb128 .LEHB9-.LFB2885
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L189-.LFB2885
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
.L310:
	leaq	.LC7(%rip), %rcx
.LEHB10:
	call	_ZSt20__throw_length_errorPKc
.LEHE10:
.L191:
.L308:
	movq	%rax, %rbx
	vzeroupper
.L164:
	movq	784(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L165
	movq	800(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L165:
	movq	760(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L166
	movq	776(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L166:
	movq	736(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L167
	movq	752(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L167:
	movq	712(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L168
	movq	728(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L168:
	movq	688(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L169
	movq	704(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L169:
	movq	664(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L170
	movq	680(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L170:
	movq	640(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L171
	movq	656(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L171:
	movq	616(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L172
	movq	632(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L172:
	movq	592(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L173
	movq	608(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L173:
	movq	568(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L174
	movq	584(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L174:
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
.L157:
	movq	%r13, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB11:
	call	_Unwind_Resume
.LEHE11:
.L309:
	leaq	.LC12(%rip), %rcx
.LEHB12:
	call	_ZSt19__throw_logic_errorPKc
.LEHE12:
.L156:
	movq	96(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L157
.L190:
.L306:
	movq	%rax, %rbx
	leaq	416(%rsp), %r12
	leaq	448(%rsp), %r13
	vzeroupper
	jmp	.L157
.L158:
	testq	%r14, %r14
	je	.L326
	movq	256(%rsp), %rdx
	movq	%r14, %rcx
	subq	%r14, %rdx
	vzeroupper
	call	_ZdlPvy
.L160:
	testq	%r13, %r13
	je	.L162
	movq	264(%rsp), %rdx
	movq	%r13, %rcx
	subq	%r13, %rdx
	call	_ZdlPvy
.L162:
	testq	%r12, %r12
	je	.L164
	movq	288(%rsp), %rdx
	movq	%r12, %rcx
	subq	%r12, %rdx
	call	_ZdlPvy
	jmp	.L164
.L326:
	vzeroupper
	jmp	.L160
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
	.uleb128 .L191-.LCOLDB31
	.uleb128 0
	.uleb128 .LEHB11-.LCOLDB31
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LCOLDB31
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L190-.LCOLDB31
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
