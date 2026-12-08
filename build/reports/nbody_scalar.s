	.file	"nbody.cpp"
	.text
	.p2align 4
	.def	_ZL12total_energyRK6Systemd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL12total_energyRK6Systemd
_ZL12total_energyRK6Systemd:
.LFB2881:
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
	jle	.L6
	movq	80(%rcx), %rdx
	movq	104(%rcx), %r10
	xorl	%eax, %eax
	vxorpd	%xmm7, %xmm7, %xmm7
	movq	128(%rcx), %r9
	movq	152(%rcx), %r8
	movl	%edi, %ecx
	vmovsd	.LC1(%rip), %xmm3
	salq	$3, %rcx
	.p2align 6
	.p2align 4
	.p2align 3
.L3:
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
	jne	.L3
	xorl	%ebx, %ebx
	vxorpd	%xmm3, %xmm3, %xmm3
	leal	-1(%rdi), %ebp
	xorl	%r11d, %r11d
	addl	$1, %ebx
	cmpl	%edi, %ebx
	je	.L2
	.p2align 4
	.p2align 3
.L10:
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
.L4:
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
	jne	.L4
	addl	$1, %ebx
	addq	$8, %r11
	addq	$8, %rdx
	cmpl	%edi, %ebx
	jne	.L10
.L2:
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
.L6:
	vxorpd	%xmm7, %xmm7, %xmm7
	vmovapd	%xmm7, %xmm3
	jmp	.L2
	.seh_endproc
	.p2align 4
	.def	_ZL11forces_fullR6Systemd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL11forces_fullR6Systemd
_ZL11forces_fullR6Systemd:
.LFB2880:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$112, %rsp
	.seh_stackalloc	112
	vmovaps	%xmm6, (%rsp)
	.seh_savexmm	%xmm6, 0
	vmovaps	%xmm7, 16(%rsp)
	.seh_savexmm	%xmm7, 16
	vmovaps	%xmm8, 32(%rsp)
	.seh_savexmm	%xmm8, 32
	vmovaps	%xmm9, 48(%rsp)
	.seh_savexmm	%xmm9, 48
	vmovaps	%xmm10, 64(%rsp)
	.seh_savexmm	%xmm10, 64
	vmovaps	%xmm11, 80(%rsp)
	.seh_savexmm	%xmm11, 80
	vmovaps	%xmm12, 96(%rsp)
	.seh_savexmm	%xmm12, 96
	.seh_endprologue
	movl	(%rcx), %eax
	movq	%rcx, %rdx
	vmovapd	%xmm1, %xmm10
	testl	%eax, %eax
	jle	.L17
	movq	8(%rcx), %r9
	movq	32(%rcx), %r8
	xorl	%r10d, %r10d
	movq	56(%rcx), %rcx
	vmovsd	.LC2(%rip), %xmm11
	movq	80(%rdx), %r11
	movq	176(%rdx), %rdi
	movq	200(%rdx), %rsi
	movq	224(%rdx), %rbx
	leaq	0(,%rax,8), %rdx
	.p2align 4
	.p2align 3
.L14:
	vxorpd	%xmm5, %xmm5, %xmm5
	vmovsd	(%r9,%r10), %xmm9
	vmovsd	(%r8,%r10), %xmm8
	xorl	%eax, %eax
	vmovsd	(%rcx,%r10), %xmm7
	vmovapd	%xmm5, %xmm1
	vmovapd	%xmm5, %xmm6
	.p2align 4
	.p2align 3
.L13:
	vmovsd	(%r9,%rax), %xmm4
	vmovsd	(%r8,%rax), %xmm3
	vmovsd	(%rcx,%rax), %xmm2
	vsubsd	%xmm9, %xmm4, %xmm4
	vsubsd	%xmm8, %xmm3, %xmm3
	vsubsd	%xmm7, %xmm2, %xmm2
	vmulsd	%xmm3, %xmm3, %xmm12
	vmulsd	%xmm4, %xmm4, %xmm0
	vaddsd	%xmm12, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm2, %xmm12
	vaddsd	%xmm12, %xmm0, %xmm0
	vaddsd	%xmm10, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm11, %xmm0
	vmulsd	(%r11,%rax), %xmm0, %xmm12
	addq	$8, %rax
	vmulsd	%xmm0, %xmm12, %xmm12
	vmulsd	%xmm0, %xmm12, %xmm0
	vmulsd	%xmm0, %xmm4, %xmm4
	vmulsd	%xmm0, %xmm3, %xmm3
	vmulsd	%xmm0, %xmm2, %xmm2
	vaddsd	%xmm4, %xmm6, %xmm6
	vaddsd	%xmm3, %xmm1, %xmm1
	vaddsd	%xmm2, %xmm5, %xmm5
	cmpq	%rax, %rdx
	jne	.L13
	vmovsd	%xmm6, (%rdi,%r10)
	vmovsd	%xmm1, (%rsi,%r10)
	vmovsd	%xmm5, (%rbx,%r10)
	addq	$8, %r10
	cmpq	%r10, %rdx
	jne	.L14
.L17:
	vmovaps	(%rsp), %xmm6
	vmovaps	16(%rsp), %xmm7
	vmovaps	32(%rsp), %xmm8
	vmovaps	48(%rsp), %xmm9
	vmovaps	64(%rsp), %xmm10
	vmovaps	80(%rsp), %xmm11
	vmovaps	96(%rsp), %xmm12
	addq	$112, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC3:
	.ascii "cannot create std::vector larger than max_size()\0"
	.section	.text.unlikely,"x"
	.align 2
.LCOLDB4:
	.text
.LHOTB4:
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
	jne	.L25
	testq	%rdx, %rdx
	je	.L26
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
	je	.L21
	subq	$8, %r8
	xorl	%edx, %edx
	movq	%r10, 40(%rsp)
	movq	%rax, 32(%rsp)
	call	memset
	movq	40(%rsp), %r10
	leaq	-8(%r10,%rax), %rcx
	subq	32(%rsp), %rcx
.L21:
	movq	%rcx, 8(%rbx)
	addq	$48, %rsp
	popq	%rbx
	ret
.L26:
	xorl	%eax, %eax
	movq	%rax, (%rcx)
	movq	%rax, 16(%rcx)
	xorl	%ecx, %ecx
	jmp	.L21
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold
	.seh_stackalloc	56
	.seh_savereg	%rbx, 48
	.seh_endprologue
_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0.cold:
.L25:
	leaq	.LC3(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.text
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE4:
	.text
.LHOTE4:
	.section .rdata,"dr"
	.align 8
.LC5:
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
	leaq	.LC5(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC8:
	.ascii "basic_string: construction from null is not valid\0"
.LC9:
	.ascii "--n\0"
.LC10:
	.ascii "--steps\0"
.LC11:
	.ascii "--eps\0"
.LC12:
	.ascii "--seed\0"
.LC13:
	.ascii "--out\0"
	.align 8
.LC17:
	.ascii "kernel '%s' not available in this build\12\0"
.LC18:
	.ascii "wb\0"
.LC19:
	.ascii "cannot write %s\12\0"
.LC20:
	.ascii "scalar\0"
	.align 8
.LC21:
	.ascii "{\"variant\":\"%s\",\"kernel\":\"%s\",\"n\":%d,\"steps\":%d,\"threads\":%d,\"t_total\":%.6f,\"t_force\":%.6f,\"t_update\":%.6f,\"interactions\":%.0f,\"checksum\":%.17g\0"
	.align 8
.LC22:
	.ascii ",\"e0\":%.17g,\"e1\":%.17g,\"p0\":[%.6e,%.6e,%.6e],\"p1\":[%.6e,%.6e,%.6e]\0"
.LC23:
	.ascii "}\12\0"
.LC24:
	.ascii "--threads\0"
	.section	.text.unlikely,"x"
.LCOLDB25:
	.section	.text.startup,"x"
.LHOTB25:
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
	subq	$920, %rsp
	.seh_stackalloc	920
	vmovaps	%xmm6, 752(%rsp)
	.seh_savexmm	%xmm6, 752
	vmovaps	%xmm7, 768(%rsp)
	.seh_savexmm	%xmm7, 768
	vmovaps	%xmm8, 784(%rsp)
	.seh_savexmm	%xmm8, 784
	vmovaps	%xmm9, 800(%rsp)
	.seh_savexmm	%xmm9, 800
	vmovaps	%xmm10, 816(%rsp)
	.seh_savexmm	%xmm10, 816
	vmovaps	%xmm11, 832(%rsp)
	.seh_savexmm	%xmm11, 832
	vmovaps	%xmm12, 848(%rsp)
	.seh_savexmm	%xmm12, 848
	vmovaps	%xmm13, 864(%rsp)
	.seh_savexmm	%xmm13, 864
	vmovaps	%xmm14, 880(%rsp)
	.seh_savexmm	%xmm14, 880
	vmovaps	%xmm15, 896(%rsp)
	.seh_savexmm	%xmm15, 896
	.seh_endprologue
	movl	%ecx, %esi
	movq	%rdx, %rdi
	call	__main
	leaq	368(%rsp), %rax
	movl	$1819047270, 368(%rsp)
	vmovsd	.LC6(%rip), %xmm14
	movq	%rax, 352(%rsp)
	leaq	400(%rsp), %rax
	vmovsd	.LC7(%rip), %xmm13
	movb	$0, 372(%rsp)
	movq	$4, 360(%rsp)
	movq	%rax, 384(%rsp)
	movb	$0, 400(%rsp)
	movq	$0, 392(%rsp)
	movb	$0, 191(%rsp)
	movq	$20261018, 120(%rsp)
	movl	$100, 184(%rsp)
	movl	$1024, 104(%rsp)
	cmpl	$1, %esi
	jle	.L148
	leaq	496(%rsp), %rax
	movl	$1, %ebx
	leaq	512(%rsp), %rbp
	movq	%rax, 112(%rsp)
	.p2align 4
	.p2align 3
.L71:
	movslq	%ebx, %r12
	movq	%rbp, 496(%rsp)
	movq	(%rdi,%r12,8), %r14
	testq	%r14, %r14
	je	.L265
	movq	%r14, %rcx
	call	strlen
	movq	%rax, 416(%rsp)
	movq	%rax, %r13
	cmpq	$15, %rax
	ja	.L284
	cmpq	$1, %rax
	jne	.L33
	movzbl	(%r14), %eax
	movb	$0, 513(%rsp)
	movq	$1, 504(%rsp)
	movb	%al, 512(%rsp)
.L34:
	movl	$2, %ecx
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
.LEHB0:
	call	*__imp___acrt_iob_func(%rip)
	leaq	.LC5(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE0:
	movq	112(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movl	$2, 96(%rsp)
	.p2align 4
	.p2align 3
.L69:
	movq	384(%rsp), %rcx
	leaq	400(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L123
	movq	400(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L123:
	movq	352(%rsp), %rcx
	leaq	368(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L28
	movq	368(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	nop
.L28:
	vmovaps	752(%rsp), %xmm6
	movl	96(%rsp), %eax
	vmovaps	768(%rsp), %xmm7
	vmovaps	784(%rsp), %xmm8
	vmovaps	800(%rsp), %xmm9
	vmovaps	816(%rsp), %xmm10
	vmovaps	832(%rsp), %xmm11
	vmovaps	848(%rsp), %xmm12
	vmovaps	864(%rsp), %xmm13
	vmovaps	880(%rsp), %xmm14
	vmovaps	896(%rsp), %xmm15
	addq	$920, %rsp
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
	testq	%rax, %rax
	jne	.L285
	xorl	%eax, %eax
	movb	$0, 512(%rsp)
	movq	%rax, 504(%rsp)
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L284:
	movq	112(%rsp), %rcx
	xorl	%r8d, %r8d
	leaq	416(%rsp), %rdx
.LEHB1:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE1:
	movq	%rax, 496(%rsp)
	movq	%rax, %rcx
	movq	416(%rsp), %rax
	movq	%rax, 512(%rsp)
.L32:
	movq	%r14, %rdx
	movq	%r13, %r8
	call	memcpy
	movq	416(%rsp), %rax
	movq	496(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 504(%rsp)
	cmpq	$3, %rax
	je	.L286
	cmpq	$7, %rax
	je	.L287
	cmpq	$4, %rax
	je	.L288
	cmpq	$5, %rax
	jne	.L289
	movq	496(%rsp), %rcx
	cmpl	$1885678893, (%rcx)
	je	.L290
.L53:
	movl	$5, %r8d
	leaq	.LC13(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L34
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L291
	movq	8(%rdi,%r12,8), %r14
	leaq	384(%rsp), %r13
	leaq	352(%rsp), %r12
	movq	%r14, %rcx
	call	strlen
	movq	%r14, %r9
	xorl	%edx, %edx
	movq	%r13, %rcx
	movq	%rax, 32(%rsp)
	movq	392(%rsp), %r8
.LEHB2:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE2:
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L286:
	movq	496(%rsp), %rax
	cmpw	$11565, (%rax)
	jne	.L34
	cmpb	$110, 2(%rax)
	jne	.L34
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L292
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	movl	%eax, 104(%rsp)
.L42:
	movq	496(%rsp), %rcx
	cmpq	%rbp, %rcx
	je	.L70
.L145:
	movq	512(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L70:
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jl	.L71
.L29:
	movl	104(%rsp), %edi
	xorl	%r12d, %r12d
	leaq	504(%rsp), %rax
	movq	$0, 504(%rsp)
	movq	$0, 512(%rsp)
	xorl	%r13d, %r13d
	leaq	504(%rsp), %rbx
	movabsq	$1152921504606846975, %rbp
	movl	%edi, 496(%rsp)
	movq	$0, 520(%rsp)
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
	movq	%rax, 416(%rsp)
	leaq	528(%rsp), %rax
	movq	%rax, 424(%rsp)
	leaq	552(%rsp), %rax
	movq	%rax, 432(%rsp)
	leaq	576(%rsp), %rax
	movq	%rax, 440(%rsp)
	leaq	600(%rsp), %rax
	movq	%rax, 448(%rsp)
	leaq	624(%rsp), %rax
	movq	%rax, 456(%rsp)
	leaq	648(%rsp), %rax
	movq	%rax, 464(%rsp)
	leaq	672(%rsp), %rax
	movq	%rax, 472(%rsp)
	leaq	696(%rsp), %rax
	movq	%rax, 480(%rsp)
	leaq	720(%rsp), %rax
	movq	%rax, 488(%rsp)
	movslq	%edi, %rax
	leaq	0(,%rax,8), %rdi
	movq	%rax, 128(%rsp)
	leaq	-1(%rax), %r14
	movq	%rdi, 96(%rsp)
	leaq	416(%rsp), %rdi
	jmp	.L79
	.p2align 4,,10
	.p2align 3
.L293:
	cmpq	%rdx, %rbp
	jb	.L266
	movq	96(%rsp), %r15
	movq	%r15, %rcx
.LEHB3:
	call	_Znwy
	movq	%rax, %rcx
	movq	%r15, %r8
	xorl	%edx, %edx
	call	memset
	movq	%rax, %rcx
	movq	%rax, (%rbx)
	addq	%r15, %rcx
	movq	%rcx, 8(%rbx)
	movq	%rcx, 16(%rbx)
	testq	%r12, %r12
	je	.L74
	movq	%rsi, %rdx
	movq	%r12, %rcx
	call	_ZdlPvy
.L74:
	addq	$8, %rdi
	cmpq	%rdi, 112(%rsp)
	je	.L78
.L294:
	movq	(%rdi), %rbx
	movq	8(%rbx), %r13
	movq	(%rbx), %r12
.L79:
	movq	16(%rbx), %rsi
	movq	128(%rsp), %rdx
	subq	%r12, %rsi
	movq	%rsi, %rax
	sarq	$3, %rax
	cmpq	%rdx, %rax
	jb	.L293
	movq	%r13, %r8
	subq	%r12, %r8
	movq	%r8, %rsi
	sarq	$3, %rsi
	cmpq	128(%rsp), %rsi
	jnb	.L75
	cmpq	%r12, %r13
	je	.L76
	xorl	%edx, %edx
	movq	%r12, %rcx
	call	memset
.L76:
	movq	%r14, %r12
	xorl	%edx, %edx
	movq	%r13, %rcx
	addq	$8, %rdi
	subq	%rsi, %r12
	leaq	8(,%r12,8), %r8
	call	memset
	leaq	8(%r13,%r12,8), %rax
	movq	%rax, 8(%rbx)
	cmpq	%rdi, 112(%rsp)
	jne	.L294
.L78:
	movq	528(%rsp), %rdi
	vmulsd	%xmm14, %xmm14, %xmm14
	movq	120(%rsp), %rax
	vxorps	%xmm6, %xmm6, %xmm6
	movq	504(%rsp), %r10
	movq	600(%rsp), %r11
	movq	%rdi, 176(%rsp)
	movq	552(%rsp), %rdi
	movq	%rax, _ZL8sm_state(%rip)
	movq	624(%rsp), %rsi
	movq	%rdi, 136(%rsp)
	movl	104(%rsp), %edi
	movq	648(%rsp), %rbx
	testl	%edi, %edi
	je	.L80
	vmovsd	.LC2(%rip), %xmm4
	vcvtsi2sdl	%edi, %xmm6, %xmm0
	movabsq	$-7046029254386353131, %r12
	movq	576(%rsp), %rdi
	vmovsd	.LC14(%rip), %xmm1
	vmovsd	.LC1(%rip), %xmm3
	leaq	(%rax,%r12), %rdx
	xorl	%eax, %eax
	vdivsd	%xmm0, %xmm4, %xmm4
	vmovsd	.LC15(%rip), %xmm2
	movabsq	$-4658895280553007687, %r9
	movabsq	$-7723592293110705685, %r8
	movabsq	$-2691343689449507777, %r14
	movabsq	$8709371129873690708, %r15
	movabsq	$-5382687378899015554, %r13
	.p2align 4
	.p2align 3
.L81:
	movq	%rdx, %rbp
	shrq	$30, %rbp
	xorq	%rdx, %rbp
	imulq	%r9, %rbp
	movq	%rbp, %rcx
	shrq	$27, %rcx
	xorq	%rbp, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %rbp
	shrq	$31, %rbp
	xorq	%rcx, %rbp
	leaq	(%rdx,%r12), %rcx
	shrq	$11, %rbp
	vcvtsi2sdq	%rbp, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %rbp
	shrq	$30, %rbp
	xorq	%rcx, %rbp
	imulq	%r9, %rbp
	vmovsd	%xmm0, (%r10,%rax)
	movq	%rbp, %rcx
	shrq	$27, %rcx
	xorq	%rbp, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %rbp
	shrq	$31, %rbp
	xorq	%rcx, %rbp
	movq	176(%rsp), %rcx
	shrq	$11, %rbp
	vcvtsi2sdq	%rbp, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	movabsq	$4354685564936845354, %rcx
	addq	%rdx, %rcx
	movq	%rcx, %rbp
	shrq	$30, %rbp
	xorq	%rcx, %rbp
	imulq	%r9, %rbp
	movq	%rbp, %rcx
	shrq	$27, %rcx
	xorq	%rbp, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %rbp
	shrq	$31, %rbp
	xorq	%rcx, %rbp
	movq	136(%rsp), %rcx
	shrq	$11, %rbp
	vcvtsi2sdq	%rbp, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax)
	leaq	(%rdx,%r14), %rcx
	movq	%rcx, %rbp
	shrq	$30, %rbp
	xorq	%rcx, %rbp
	imulq	%r9, %rbp
	movq	%rbp, %rcx
	shrq	$27, %rcx
	xorq	%rbp, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %rbp
	shrq	$31, %rbp
	xorq	%rcx, %rbp
	leaq	(%rdx,%r15), %rcx
	shrq	$11, %rbp
	vcvtsi2sdq	%rbp, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %rbp
	shrq	$30, %rbp
	xorq	%rcx, %rbp
	imulq	%r9, %rbp
	vsubsd	%xmm3, %xmm0, %xmm0
	movq	%rbp, %rcx
	shrq	$27, %rcx
	vmulsd	%xmm2, %xmm0, %xmm0
	xorq	%rbp, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %rbp
	shrq	$31, %rbp
	vmovsd	%xmm0, (%r11,%rax)
	xorq	%rcx, %rbp
	movabsq	$1663341875487337577, %rcx
	addq	%rdx, %rcx
	shrq	$11, %rbp
	addq	%r13, %rdx
	vcvtsi2sdq	%rbp, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	movq	%rcx, %rbp
	shrq	$30, %rbp
	xorq	%rcx, %rbp
	imulq	%r9, %rbp
	vsubsd	%xmm3, %xmm0, %xmm0
	movq	%rbp, %rcx
	shrq	$27, %rcx
	vmulsd	%xmm2, %xmm0, %xmm0
	xorq	%rbp, %rcx
	imulq	%r8, %rcx
	movq	%rcx, %rbp
	shrq	$31, %rbp
	vmovsd	%xmm0, (%rsi,%rax)
	xorq	%rcx, %rbp
	shrq	$11, %rbp
	vcvtsi2sdq	%rbp, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vsubsd	%xmm3, %xmm0, %xmm0
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, (%rbx,%rax)
	vmovsd	%xmm4, (%rdi,%rax)
	addq	$8, %rax
	cmpq	%rax, 96(%rsp)
	jne	.L81
	movl	104(%rsp), %eax
	movq	%r13, %rcx
	movq	120(%rsp), %rdx
	subl	$1, %eax
	addq	%r13, %rdx
	imulq	%rax, %rcx
	vmovsd	%xmm0, (%rbx,%rax,8)
	vmovsd	%xmm4, (%rdi,%rax,8)
	addq	%rcx, %rdx
	movq	%rdx, _ZL8sm_state(%rip)
	cmpb	$0, 191(%rsp)
	jne	.L85
.L83:
	vxorpd	%xmm12, %xmm12, %xmm12
	vmovapd	%xmm12, %xmm11
	vmovapd	%xmm12, %xmm10
	vmovsd	%xmm12, 192(%rsp)
.L84:
	movq	128(%rsp), %r14
	leaq	256(%rsp), %rcx
	movq	%r11, 152(%rsp)
	movq	%r10, 144(%rsp)
	movq	672(%rsp), %rdi
	movq	%r14, %rdx
	movq	696(%rsp), %r15
	movq	$0, 256(%rsp)
	movq	$0, 272(%rsp)
	movq	720(%rsp), %rbp
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE3:
	movq	272(%rsp), %rax
	movq	%r14, %rdx
	leaq	288(%rsp), %rcx
	movq	$0, 288(%rsp)
	movq	$0, 304(%rsp)
	movq	256(%rsp), %r12
	movq	%rax, 232(%rsp)
.LEHB4:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE4:
	movq	304(%rsp), %rax
	movq	%r14, %rdx
	leaq	320(%rsp), %rcx
	movq	$0, 320(%rsp)
	movq	$0, 336(%rsp)
	movq	288(%rsp), %r13
	movq	%rax, 224(%rsp)
.LEHB5:
	call	_ZNSt6vectorIdSaIdEEC1EyRKS0_.isra.0
.LEHE5:
	movq	336(%rsp), %rax
	movq	320(%rsp), %r14
	movq	%rax, 216(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	%rax, 200(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	352(%rsp), %r8
	movq	%rax, 120(%rsp)
	cmpq	$4, 360(%rsp)
	je	.L295
.L87:
	movq	%r8, 96(%rsp)
	movl	$2, %ecx
.LEHB6:
	call	*__imp___acrt_iob_func(%rip)
.L282:
	movq	96(%rsp), %r8
	leaq	.LC17(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
	movl	$2, %ecx
	call	exit
	.p2align 4,,10
	.p2align 3
.L287:
	movq	496(%rsp), %rax
	cmpl	$1953705261, (%rax)
	jne	.L34
	cmpl	$1936745844, 3(%rax)
	jne	.L34
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L296
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	movl	%eax, 184(%rsp)
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L75:
	cmpq	$0, 128(%rsp)
	je	.L77
	movq	96(%rsp), %r8
	movq	%r12, %rcx
	xorl	%edx, %edx
	addq	%r8, %r12
	call	memset
.L77:
	cmpq	%r13, %r12
	je	.L74
	movq	%r12, 8(%rbx)
	jmp	.L74
	.p2align 4,,10
	.p2align 3
.L288:
	movq	496(%rsp), %rax
	cmpl	$1952722221, (%rax)
	jne	.L34
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L297
	movq	8(%rdi,%r12,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm13
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L289:
	cmpq	$6, %rax
	je	.L57
	cmpq	$9, %rax
	jne	.L298
	movq	496(%rsp), %rcx
	movl	$9, %r8d
	leaq	.LC24(%rip), %rdx
	call	memcmp
	testl	%eax, %eax
	jne	.L34
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L299
	movq	8(%rdi,%r12,8), %rcx
	call	atoi
	jmp	.L42
	.p2align 4,,10
	.p2align 3
.L57:
	movq	496(%rsp), %rax
	cmpl	$1702047021, (%rax)
	jne	.L34
	cmpw	$25701, 4(%rax)
	jne	.L34
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L300
	movq	8(%rdi,%r12,8), %rcx
	movl	$10, %r8d
	xorl	%edx, %edx
	call	strtoull
	movq	%rax, 120(%rsp)
	jmp	.L42
.L290:
	cmpb	$115, 4(%rcx)
	jne	.L53
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L301
	movq	8(%rdi,%r12,8), %rcx
	call	atof
	vmovapd	%xmm0, %xmm14
	jmp	.L42
.L295:
	cmpl	$1819047270, (%r8)
	jne	.L87
	movq	112(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	call	_ZL11forces_fullR6Systemd
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	vmovsd	.LC16(%rip), %xmm8
	subq	120(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	movl	184(%rsp), %r9d
	vmovsd	.LC1(%rip), %xmm15
	vdivsd	%xmm8, %xmm0, %xmm9
	vxorpd	%xmm0, %xmm0, %xmm0
	movq	144(%rsp), %r10
	movq	152(%rsp), %r11
	testl	%r9d, %r9d
	vmovapd	%xmm0, %xmm7
	vaddsd	%xmm0, %xmm9, %xmm9
	jle	.L89
	movl	$0, 120(%rsp)
	movq	%r14, 160(%rsp)
	movq	176(%rsp), %r14
	movq	%r12, 144(%rsp)
	movq	%rbx, %r12
	movq	%r11, %rbx
	movq	%r13, 152(%rsp)
	movq	%r10, %r13
	.p2align 4
	.p2align 3
.L88:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movl	104(%rsp), %r8d
	movq	%rax, 168(%rsp)
	testl	%r8d, %r8d
	je	.L283
	movq	144(%rsp), %r9
	movq	96(%rsp), %r11
	xorl	%eax, %eax
	movq	152(%rsp), %r10
	movq	160(%rsp), %r8
	movq	136(%rsp), %rdx
	.p2align 4
	.p2align 3
.L91:
	vmulsd	(%rdi,%rax), %xmm15, %xmm0
	vmulsd	(%rbx,%rax), %xmm13, %xmm1
	vmulsd	%xmm13, %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	0(%r13,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, 0(%r13,%rax)
	vmulsd	(%r15,%rax), %xmm15, %xmm0
	vmulsd	(%rsi,%rax), %xmm13, %xmm1
	vmulsd	%xmm13, %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	(%r14,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%r14,%rax)
	vmulsd	0(%rbp,%rax), %xmm15, %xmm0
	vmulsd	(%r12,%rax), %xmm13, %xmm1
	vmulsd	%xmm13, %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	(%rdx,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%rdx,%rax)
	vmovsd	(%rdi,%rax), %xmm0
	vmovsd	%xmm0, (%r9,%rax)
	vmovsd	(%r15,%rax), %xmm0
	vmovsd	%xmm0, (%r10,%rax)
	vmovsd	0(%rbp,%rax), %xmm0
	vmovsd	%xmm0, (%r8,%rax)
	addq	$8, %rax
	cmpq	%r11, %rax
	jne	.L91
.L283:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	168(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm7, %xmm7
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movq	352(%rsp), %rcx
	movq	%rax, 168(%rsp)
	movq	360(%rsp), %rax
	cmpq	$4, %rax
	je	.L302
.L92:
	movq	%rcx, 96(%rsp)
	movq	144(%rsp), %r12
	movl	$2, %ecx
	movq	152(%rsp), %r13
	movq	160(%rsp), %r14
	call	*__imp___acrt_iob_func(%rip)
	jmp	.L282
	.p2align 4,,10
	.p2align 3
.L302:
	cmpl	$1819047270, (%rcx)
	jne	.L92
	movq	112(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	call	_ZL11forces_fullR6Systemd
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	168(%rsp), %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm9, %xmm9
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	movl	104(%rsp), %ecx
	movq	%rax, 168(%rsp)
	xorl	%eax, %eax
	testl	%ecx, %ecx
	je	.L94
	movq	144(%rsp), %r9
	movq	152(%rsp), %r10
	movq	96(%rsp), %r11
	movq	160(%rsp), %r8
	.p2align 4
	.p2align 3
.L93:
	vmovsd	(%r9,%rax), %xmm0
	vaddsd	(%rdi,%rax), %xmm0, %xmm0
	vmulsd	%xmm15, %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vaddsd	(%rbx,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%rbx,%rax)
	vmovsd	(%r10,%rax), %xmm0
	vaddsd	(%r15,%rax), %xmm0, %xmm0
	vmulsd	%xmm15, %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vaddsd	(%rsi,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%rsi,%rax)
	vmovsd	(%r8,%rax), %xmm0
	vaddsd	0(%rbp,%rax), %xmm0, %xmm0
	vmulsd	%xmm15, %xmm0, %xmm0
	vmulsd	%xmm13, %xmm0, %xmm0
	vaddsd	(%r12,%rax), %xmm0, %xmm0
	vmovsd	%xmm0, (%r12,%rax)
	addq	$8, %rax
	cmpq	%rax, %r11
	jne	.L93
.L94:
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	subq	168(%rsp), %rax
	addl	$1, 120(%rsp)
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm8, %xmm0, %xmm0
	movl	184(%rsp), %edx
	vaddsd	%xmm0, %xmm7, %xmm7
	cmpl	%edx, 120(%rsp)
	jne	.L88
	movq	%r13, %r10
	movq	%rbx, %r11
	movq	%r12, %rbx
	movq	160(%rsp), %r14
	movq	152(%rsp), %r13
	movq	144(%rsp), %r12
.L89:
	movq	%r11, 144(%rsp)
	movq	%r10, 120(%rsp)
	call	_ZNSt6chrono3_V212steady_clock3nowEv
	cmpb	$0, 191(%rsp)
	movq	392(%rsp), %rdx
	movq	%rax, 168(%rsp)
	movq	576(%rsp), %rax
	movq	120(%rsp), %r10
	movq	144(%rsp), %r11
	movq	%rax, 160(%rsp)
	jne	.L303
	vxorpd	%xmm13, %xmm13, %xmm13
	vmovapd	%xmm13, %xmm14
	vmovapd	%xmm13, %xmm15
	vmovsd	%xmm13, 208(%rsp)
	testq	%rdx, %rdx
	jne	.L100
.L102:
	movl	104(%rsp), %edx
	vxorpd	%xmm1, %xmm1, %xmm1
	testl	%edx, %edx
	je	.L101
.L106:
	movq	96(%rsp), %rdx
	movq	176(%rsp), %rcx
	xorl	%eax, %eax
	vxorpd	%xmm1, %xmm1, %xmm1
	movq	136(%rsp), %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L108:
	vmovsd	(%r10,%rax), %xmm0
	vaddsd	(%rcx,%rax), %xmm0, %xmm0
	vaddsd	(%r8,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vaddsd	%xmm0, %xmm1, %xmm1
	cmpq	%rax, %rdx
	jne	.L108
.L101:
	movl	184(%rsp), %edx
	movl	104(%rsp), %r9d
	movl	$1, 40(%rsp)
	leaq	.LC21(%rip), %rcx
	movq	168(%rsp), %rax
	subq	200(%rsp), %rax
	vmovsd	%xmm1, 80(%rsp)
	vcvtsi2sdl	%r9d, %xmm6, %xmm2
	vcvtsi2sdl	%edx, %xmm6, %xmm0
	vcvtsi2sdq	%rax, %xmm6, %xmm6
	vdivsd	%xmm8, %xmm6, %xmm6
	vaddsd	.LC2(%rip), %xmm0, %xmm0
	movl	%edx, 32(%rsp)
	leaq	.LC20(%rip), %rdx
	movq	352(%rsp), %r8
	vmovsd	%xmm7, 64(%rsp)
	vmovsd	%xmm9, 56(%rsp)
	vmulsd	%xmm2, %xmm0, %xmm0
	movq	%r11, 112(%rsp)
	movq	%r10, 96(%rsp)
	vmulsd	%xmm2, %xmm0, %xmm0
	vmovsd	%xmm0, 72(%rsp)
	vmovsd	%xmm6, 48(%rsp)
	call	__mingw_printf
	cmpb	$0, 191(%rsp)
	movq	96(%rsp), %r10
	movq	112(%rsp), %r11
	je	.L109
	vmovsd	%xmm15, 64(%rsp)
	vmovapd	%xmm10, %xmm3
	vmovsd	208(%rsp), %xmm2
	vmovsd	192(%rsp), %xmm1
	vmovsd	%xmm14, 56(%rsp)
	vmovq	%xmm10, %r9
	leaq	.LC22(%rip), %rcx
	vmovsd	%xmm13, 48(%rsp)
	vmovq	%xmm2, %r8
	vmovq	%xmm1, %rdx
	vmovsd	%xmm12, 40(%rsp)
	vmovsd	%xmm11, 32(%rsp)
	movq	%r11, 104(%rsp)
	call	__mingw_printf
	movq	104(%rsp), %r11
	movq	96(%rsp), %r10
.L109:
	leaq	.LC23(%rip), %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	call	__mingw_printf
	movl	$0, 96(%rsp)
	movq	104(%rsp), %r10
	movq	112(%rsp), %r11
.L107:
	testq	%r14, %r14
	je	.L110
	movq	216(%rsp), %rdx
	movq	%r14, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%r14, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L110:
	testq	%r13, %r13
	je	.L111
	movq	224(%rsp), %rdx
	movq	%r13, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%r13, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L111:
	testq	%r12, %r12
	je	.L112
	movq	232(%rsp), %rdx
	movq	%r12, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%r12, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L112:
	testq	%rbp, %rbp
	je	.L113
	movq	736(%rsp), %rdx
	movq	%rbp, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%rbp, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L113:
	testq	%r15, %r15
	je	.L114
	movq	712(%rsp), %rdx
	movq	%r15, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%r15, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L114:
	testq	%rdi, %rdi
	je	.L115
	movq	688(%rsp), %rdx
	movq	%rdi, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%rdi, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L115:
	testq	%rbx, %rbx
	je	.L116
	movq	664(%rsp), %rdx
	movq	%rbx, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%rbx, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L116:
	testq	%rsi, %rsi
	je	.L117
	movq	640(%rsp), %rdx
	movq	%rsi, %rcx
	movq	%r11, 112(%rsp)
	movq	%r10, 104(%rsp)
	subq	%rsi, %rdx
	call	_ZdlPvy
	movq	112(%rsp), %r11
	movq	104(%rsp), %r10
.L117:
	testq	%r11, %r11
	je	.L118
	movq	616(%rsp), %rdx
	movq	%r11, %rcx
	movq	%r10, 104(%rsp)
	subq	%r11, %rdx
	call	_ZdlPvy
	movq	104(%rsp), %r10
.L118:
	movq	160(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L119
	movq	592(%rsp), %rdx
	movq	%r10, 104(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	104(%rsp), %r10
.L119:
	movq	136(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L120
	movq	568(%rsp), %rdx
	movq	%r10, 104(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	104(%rsp), %r10
.L120:
	movq	176(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L121
	movq	544(%rsp), %rdx
	movq	%r10, 104(%rsp)
	subq	%rcx, %rdx
	call	_ZdlPvy
	movq	104(%rsp), %r10
.L121:
	testq	%r10, %r10
	je	.L69
	movq	520(%rsp), %rdx
	movq	%r10, %rcx
	subq	%r10, %rdx
	call	_ZdlPvy
	jmp	.L69
.L303:
	movq	112(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	movq	%r11, 152(%rsp)
	movq	%r10, 144(%rsp)
	movq	%rdx, 120(%rsp)
	call	_ZL12total_energyRK6Systemd
	cmpl	$0, 104(%rsp)
	movq	120(%rsp), %rdx
	movq	144(%rsp), %r10
	movq	152(%rsp), %r11
	vmovsd	%xmm0, 208(%rsp)
	je	.L97
	vxorpd	%xmm15, %xmm15, %xmm15
	movq	96(%rsp), %rcx
	movq	160(%rsp), %r8
	xorl	%eax, %eax
	vmovapd	%xmm15, %xmm14
	vmovapd	%xmm15, %xmm13
	.p2align 6
	.p2align 4
	.p2align 3
.L98:
	vmovsd	(%r8,%rax), %xmm0
	vmulsd	(%r11,%rax), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm13, %xmm13
	vmulsd	(%rsi,%rax), %xmm0, %xmm1
	vmulsd	(%rbx,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vaddsd	%xmm1, %xmm14, %xmm14
	vaddsd	%xmm0, %xmm15, %xmm15
	cmpq	%rax, %rcx
	jne	.L98
	testq	%rdx, %rdx
	je	.L106
.L100:
	movq	384(%rsp), %rcx
	leaq	.LC18(%rip), %rdx
	movq	%r11, 120(%rsp)
	movq	%r10, 112(%rsp)
	call	fopen
	testq	%rax, %rax
	movq	112(%rsp), %r10
	movq	120(%rsp), %r11
	movq	%rax, 152(%rsp)
	je	.L304
	movl	104(%rsp), %eax
	movl	$4, %edx
	movq	%r10, 120(%rsp)
	leaq	252(%rsp), %rcx
	movq	152(%rsp), %r9
	movl	$1, %r8d
	movq	%r11, 144(%rsp)
	movl	%eax, 252(%rsp)
	call	fwrite
	leaq	504(%rsp), %rax
	movq	144(%rsp), %r11
	movq	120(%rsp), %r10
	movq	%rax, 416(%rsp)
	leaq	528(%rsp), %rax
	movq	%rax, 424(%rsp)
	leaq	552(%rsp), %rax
	movq	%rax, 432(%rsp)
	leaq	600(%rsp), %rax
	movq	%rax, 440(%rsp)
	leaq	624(%rsp), %rax
	movq	%rax, 448(%rsp)
	leaq	648(%rsp), %rax
	movq	%rax, 456(%rsp)
	leaq	672(%rsp), %rax
	movq	%rax, 464(%rsp)
	leaq	696(%rsp), %rax
	movq	%rax, 472(%rsp)
	leaq	720(%rsp), %rax
	movq	%rax, 480(%rsp)
	leaq	416(%rsp), %rax
	movq	%rax, 112(%rsp)
	.p2align 4
	.p2align 3
.L105:
	movq	112(%rsp), %rax
	movl	$8, %edx
	movq	152(%rsp), %r9
	movq	%r11, 144(%rsp)
	movq	128(%rsp), %r8
	movq	%r10, 120(%rsp)
	movq	(%rax), %rax
	movq	(%rax), %rcx
	call	fwrite
	addq	$8, 112(%rsp)
	leaq	488(%rsp), %rdx
	cmpq	%rdx, 112(%rsp)
	movq	120(%rsp), %r10
	movq	144(%rsp), %r11
	jne	.L105
	movq	152(%rsp), %rcx
	movq	%r11, 120(%rsp)
	movq	%r10, 112(%rsp)
	call	fclose
.LEHE6:
	movq	112(%rsp), %r10
	movq	120(%rsp), %r11
	jmp	.L102
.L85:
	movq	112(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	movq	%r10, 120(%rsp)
	vxorpd	%xmm12, %xmm12, %xmm12
	movq	%r11, 144(%rsp)
	vmovapd	%xmm12, %xmm11
	vmovapd	%xmm12, %xmm10
	call	_ZL12total_energyRK6Systemd
	movq	96(%rsp), %rdx
	movq	120(%rsp), %r10
	xorl	%eax, %eax
	movq	144(%rsp), %r11
	vmovsd	%xmm0, 192(%rsp)
	.p2align 6
	.p2align 4
	.p2align 3
.L86:
	vmovsd	(%rdi,%rax), %xmm0
	vmulsd	(%r11,%rax), %xmm0, %xmm1
	vaddsd	%xmm1, %xmm10, %xmm10
	vmulsd	(%rsi,%rax), %xmm0, %xmm1
	vmulsd	(%rbx,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vaddsd	%xmm1, %xmm11, %xmm11
	vaddsd	%xmm0, %xmm12, %xmm12
	cmpq	%rax, %rdx
	jne	.L86
	jmp	.L84
.L298:
	cmpq	$8, %rax
	jne	.L34
	movq	496(%rsp), %rcx
	movabsq	$7810770566350843181, %rdx
	movq	(%rcx), %rax
	cmpq	%rdx, %rax
	je	.L305
	movabsq	$8748086581159865645, %rdx
	cmpq	%rdx, %rax
	jne	.L34
	movb	$1, 191(%rsp)
	cmpq	%rbp, %rcx
	jne	.L145
	jmp	.L70
.L305:
	addl	$1, %ebx
	cmpl	%esi, %ebx
	jge	.L306
	movq	8(%rdi,%r12,8), %r14
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	movq	%r14, %rcx
	call	strlen
	movq	%r14, %r9
	xorl	%edx, %edx
	movq	%r12, %rcx
	movq	%rax, 32(%rsp)
	movq	360(%rsp), %r8
.LEHB7:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE7:
	jmp	.L42
.L80:
	cmpb	$0, 191(%rsp)
	je	.L83
	movq	112(%rsp), %rcx
	vmovapd	%xmm14, %xmm1
	movq	%r10, 120(%rsp)
	vxorpd	%xmm12, %xmm12, %xmm12
	movq	%r11, 144(%rsp)
	vmovapd	%xmm12, %xmm11
	vmovapd	%xmm12, %xmm10
	call	_ZL12total_energyRK6Systemd
	movq	120(%rsp), %r10
	movq	144(%rsp), %r11
	vmovsd	%xmm0, 192(%rsp)
	jmp	.L84
.L304:
	movq	384(%rsp), %r8
	movq	%r11, 112(%rsp)
	movl	$2, %ecx
	movq	%r10, 104(%rsp)
	movq	%r8, 96(%rsp)
.LEHB8:
	call	*__imp___acrt_iob_func(%rip)
	movq	96(%rsp), %r8
	leaq	.LC19(%rip), %rdx
	movq	%rax, %rcx
	call	__mingw_fprintf
.LEHE8:
	movl	$1, 96(%rsp)
	movq	104(%rsp), %r10
	movq	112(%rsp), %r11
	jmp	.L107
.L148:
	leaq	496(%rsp), %rax
	movq	%rax, 112(%rsp)
	jmp	.L29
.L97:
	vxorpd	%xmm13, %xmm13, %xmm13
	vmovapd	%xmm13, %xmm14
	vmovapd	%xmm13, %xmm15
	testq	%rdx, %rdx
	jne	.L100
	vmovapd	%xmm13, %xmm1
	jmp	.L101
.L306:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
.LEHB9:
	call	_ZZ4mainENKUlvE_clEv.part.0
.L300:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L299:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L301:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L291:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L285:
	movq	%rbp, %rcx
	jmp	.L32
.L297:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L296:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.L292:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	call	_ZZ4mainENKUlvE_clEv.part.0
.LEHE9:
.L155:
	movq	%rax, %rbx
	jmp	.L125
.L160:
	movq	%rax, %rbx
	jmp	.L127
.L159:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L129
.L261:
	jmp	.L262
.L158:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L131
.L263:
	jmp	.L264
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
	.uleb128 .L155-.LFB2885
	.uleb128 0
	.uleb128 .LEHB1-.LFB2885
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L261-.LFB2885
	.uleb128 0
	.uleb128 .LEHB2-.LFB2885
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L155-.LFB2885
	.uleb128 0
	.uleb128 .LEHB3-.LFB2885
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L263-.LFB2885
	.uleb128 0
	.uleb128 .LEHB4-.LFB2885
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L158-.LFB2885
	.uleb128 0
	.uleb128 .LEHB5-.LFB2885
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L159-.LFB2885
	.uleb128 0
	.uleb128 .LEHB6-.LFB2885
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L160-.LFB2885
	.uleb128 0
	.uleb128 .LEHB7-.LFB2885
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L155-.LFB2885
	.uleb128 0
	.uleb128 .LEHB8-.LFB2885
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L160-.LFB2885
	.uleb128 0
	.uleb128 .LEHB9-.LFB2885
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L155-.LFB2885
	.uleb128 0
.LLSDACSE2885:
	.section	.text.startup,"x"
	.seh_endproc
	.section	.text.unlikely,"x"
	.def	main.cold;	.scl	3;	.type	32;	.endef
	.seh_proc	main.cold
	.seh_stackalloc	984
	.seh_savereg	%rbx, 920
	.seh_savereg	%rsi, 928
	.seh_savereg	%rdi, 936
	.seh_savereg	%rbp, 944
	.seh_savexmm	%xmm6, 752
	.seh_savexmm	%xmm7, 768
	.seh_savereg	%r12, 952
	.seh_savereg	%r13, 960
	.seh_savereg	%r14, 968
	.seh_savereg	%r15, 976
	.seh_savexmm	%xmm8, 784
	.seh_savexmm	%xmm9, 800
	.seh_savexmm	%xmm10, 816
	.seh_savexmm	%xmm11, 832
	.seh_savexmm	%xmm12, 848
	.seh_savexmm	%xmm13, 864
	.seh_savexmm	%xmm14, 880
	.seh_savexmm	%xmm15, 896
	.seh_endprologue
main.cold:
.L265:
	leaq	.LC8(%rip), %rcx
.LEHB10:
	call	_ZSt19__throw_logic_errorPKc
.LEHE10:
.L125:
	movq	112(%rsp), %rcx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L126:
	movq	%r13, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%r12, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rbx, %rcx
.LEHB11:
	call	_Unwind_Resume
.LEHE11:
.L156:
.L262:
	movq	%rax, %rbx
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	vzeroupper
	jmp	.L126
.L127:
	testq	%r14, %r14
	je	.L280
	movq	216(%rsp), %rdx
	movq	%r14, %rcx
	subq	%r14, %rdx
	vzeroupper
	call	_ZdlPvy
.L129:
	testq	%r13, %r13
	je	.L131
	movq	224(%rsp), %rdx
	movq	%r13, %rcx
	subq	%r13, %rdx
	call	_ZdlPvy
.L131:
	testq	%r12, %r12
	je	.L133
	movq	232(%rsp), %rdx
	movq	%r12, %rcx
	subq	%r12, %rdx
	call	_ZdlPvy
.L133:
	movq	720(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L134
	movq	736(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L134:
	movq	696(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L135
	movq	712(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L135:
	movq	672(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L136
	movq	688(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L136:
	movq	648(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L137
	movq	664(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L137:
	movq	624(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L138
	movq	640(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L138:
	movq	600(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L139
	movq	616(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L139:
	movq	576(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L140
	movq	592(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L140:
	movq	552(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L141
	movq	568(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L141:
	movq	528(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L142
	movq	544(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L142:
	movq	504(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L143
	movq	520(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L143:
	leaq	352(%rsp), %r12
	leaq	384(%rsp), %r13
	jmp	.L126
.L280:
	vzeroupper
	jmp	.L129
.L266:
	leaq	.LC3(%rip), %rcx
.LEHB12:
	call	_ZSt20__throw_length_errorPKc
.LEHE12:
.L157:
.L264:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L133
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDAC2885:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC2885-.LLSDACSBC2885
.LLSDACSBC2885:
	.uleb128 .LEHB10-.LCOLDB25
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L156-.LCOLDB25
	.uleb128 0
	.uleb128 .LEHB11-.LCOLDB25
	.uleb128 .LEHE11-.LEHB11
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB12-.LCOLDB25
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L157-.LCOLDB25
	.uleb128 0
.LLSDACSEC2885:
	.section	.text.unlikely,"x"
	.section	.text.startup,"x"
	.section	.text.unlikely,"x"
	.seh_endproc
.LCOLDE25:
	.section	.text.startup,"x"
.LHOTE25:
.lcomm _ZL8sm_state,8,8
	.section .rdata,"dr"
	.align 8
.LC1:
	.long	0
	.long	1071644672
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.align 8
.LC6:
	.long	1202590843
	.long	1065646817
	.align 8
.LC7:
	.long	-755914244
	.long	1062232653
	.align 8
.LC14:
	.long	0
	.long	1017118720
	.align 8
.LC15:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC16:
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
	.def	_ZSt19__throw_logic_errorPKc;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
