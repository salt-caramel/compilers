	.file	"simple.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"_Z6squarei"
	.def	"_Z6squarei";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z6squarei"
"_Z6squarei":
.LFB158:
	.seh_endprologue
	imul	ecx, ecx
	mov	eax, ecx
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z14sum_of_squaresii"
	.def	"_Z14sum_of_squaresii";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z14sum_of_squaresii"
"_Z14sum_of_squaresii":
.LFB159:
	.seh_endprologue
	imul	ecx, ecx
	imul	edx, edx
	lea	eax, [rcx+rdx]
	ret
	.seh_endproc
	.p2align 4
	.globl	"_Z12bump_counterv"
	.def	"_Z12bump_counterv";	.scl	2;	.type	32;	.endef
	.seh_proc	"_Z12bump_counterv"
"_Z12bump_counterv":
.LFB160:
	.seh_endprologue
	add	DWORD PTR "global_counter"[rip], 1
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.ascii "Result: %d, Counter: %d, Magic: %d\12\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	"main"
	.def	"main";	.scl	2;	.type	32;	.endef
	.seh_proc	"main"
"main":
.LFB161:
	sub	rsp, 40
	.seh_stackalloc	40
	.seh_endprologue
	call	"__main"
	mov	eax, DWORD PTR "global_counter"[rip]
	mov	r9d, 42
	mov	edx, 25
	lea	rcx, .LC0[rip]
	lea	r8d, 1[rax]
	mov	DWORD PTR "global_counter"[rip], r8d
	call	__mingw_printf
	xor	eax, eax
	add	rsp, 40
	ret
	.seh_endproc
	.globl	"global_counter"
	.bss
	.align 4
"global_counter":
	.space 4
	.def	"__main";	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev4, Built by MSYS2 project) 16.2.0"
