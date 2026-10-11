	.file	"simple.cpp"
	.intel_syntax noprefix
	.text
	.globl	"global_counter"
	.bss
	.align 4
"global_counter":
	.space 4
	.section .rdata,"dr"
	.align 4
"_ZL5MAGIC":
	.long	42
	.text
	.globl	"_Z6squarei"
	.def	"_Z6squarei";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z6squarei"
"_Z6squarei":
.LFB158:
	push	rbp
	.seh_pushreg	rbp
	mov	rbp, rsp
	.seh_setframe	rbp, 0
	.seh_endprologue
	mov	DWORD PTR 16[rbp], ecx
	mov	eax, DWORD PTR 16[rbp]
	imul	eax, eax
	pop	rbp
	ret
	.seh_endproc
	.globl	"_Z14sum_of_squaresii"
	.def	"_Z14sum_of_squaresii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z14sum_of_squaresii"
"_Z14sum_of_squaresii":
.LFB159:
	push	rbp
	.seh_pushreg	rbp
	push	rbx
	.seh_pushreg	rbx
	sub	rsp, 40
	.seh_stackalloc	40
	lea	rbp, 32[rsp]
	.seh_setframe	rbp, 32
	.seh_endprologue
	mov	DWORD PTR 32[rbp], ecx
	mov	DWORD PTR 40[rbp], edx
	mov	eax, DWORD PTR 32[rbp]
	mov	ecx, eax
	call	"_Z6squarei"
	mov	ebx, eax
	mov	eax, DWORD PTR 40[rbp]
	mov	ecx, eax
	call	"_Z6squarei"
	add	eax, ebx
	add	rsp, 40
	pop	rbx
	pop	rbp
	ret
	.seh_endproc
	.globl	"_Z12bump_counterv"
	.def	"_Z12bump_counterv";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12bump_counterv"
"_Z12bump_counterv":
.LFB160:
	push	rbp
	.seh_pushreg	rbp
	mov	rbp, rsp
	.seh_setframe	rbp, 0
	.seh_endprologue
	mov	eax, DWORD PTR "global_counter"[rip]
	add	eax, 1
	mov	DWORD PTR "global_counter"[rip], eax
	nop
	pop	rbp
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "Result: %d, Counter: %d, Magic: %d\12\0"
	.text
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB161:
	push	rbp
	.seh_pushreg	rbp
	mov	rbp, rsp
	.seh_setframe	rbp, 0
	sub	rsp, 48
	.seh_stackalloc	48
	.seh_endprologue
	call	"__main"
	mov	edx, 4
	mov	ecx, 3
	call	"_Z14sum_of_squaresii"
	mov	DWORD PTR -4[rbp], eax
	call	"_Z12bump_counterv"
	mov	edx, DWORD PTR "global_counter"[rip]
	mov	eax, DWORD PTR -4[rbp]
	lea	rcx, .LC0[rip]
	mov	r9d, 42
	mov	r8d, edx
	mov	edx, eax
	call	__mingw_printf
	mov	eax, 0
	add	rsp, 48
	pop	rbp
	ret
	.seh_endproc
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev4, Built by MSYS2 project) 16.2.0"
