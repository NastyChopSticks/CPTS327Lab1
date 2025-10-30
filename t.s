	.file	"t.c"
	.text
	.comm	FP,4,4
	.type	getebp, @function
getebp:
.LFB6:
	.cfi_startproc
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	subl	$16, %esp
	call	__x86.get_pc_thunk.ax
	addl	$_GLOBAL_OFFSET_TABLE_, %eax
#APP
# 19 "t.c" 1
	movl %ebp, %eax
# 0 "" 2
#NO_APP
	movl	%eax, -4(%ebp)
	movl	-4(%ebp), %eax
	leave
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE6:
	.size	getebp, .-getebp
	.section	.rodata
.LC0:
	.string	"\n[Frame Chain]"
	.align 4
.LC1:
	.string	" #%02d FP=0x%08x prevFP=0x%08x\n"
.LC2:
	.string	" ... -> NULL (or limit)"
	.text
	.type	print_frame_chain, @function
print_frame_chain:
.LFB7:
	.cfi_startproc
	endbr32
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%ebx
	subl	$20, %esp
	.cfi_offset 3, -12
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	subl	$12, %esp
	leal	.LC0@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	8(%ebp), %eax
	movl	%eax, -16(%ebp)
	movl	$0, -12(%ebp)
	jmp	.L4
.L6:
	movl	-16(%ebp), %eax
	movl	(%eax), %edx
	movl	-16(%ebp), %eax
	pushl	%edx
	pushl	%eax
	pushl	-12(%ebp)
	leal	.LC1@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	-16(%ebp), %eax
	movl	(%eax), %eax
	movl	%eax, -16(%ebp)
	addl	$1, -12(%ebp)
.L4:
	cmpl	$0, -16(%ebp)
	je	.L5
	cmpl	$19, -12(%ebp)
	jle	.L6
.L5:
	subl	$12, %esp
	leal	.LC2@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	nop
	movl	-4(%ebp), %ebx
	leave
	.cfi_restore 5
	.cfi_restore 3
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE7:
	.size	print_frame_chain, .-print_frame_chain
	.section	.rodata
	.align 4
.LC3:
	.string	"\n[Stack Dump] from p=%p, %d words (4B each)\n"
.LC4:
	.string	" p[%03d] @ %p : 0x%08x\n"
	.text
	.type	dump_stack_from, @function
dump_stack_from:
.LFB8:
	.cfi_startproc
	endbr32
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%ebx
	subl	$20, %esp
	.cfi_offset 3, -12
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	subl	$4, %esp
	pushl	12(%ebp)
	pushl	8(%ebp)
	leal	.LC3@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	$0, -20(%ebp)
	jmp	.L8
.L9:
	movl	-20(%ebp), %eax
	leal	0(,%eax,4), %edx
	movl	8(%ebp), %eax
	addl	%edx, %eax
	movl	%eax, -16(%ebp)
	movl	-16(%ebp), %eax
	movl	(%eax), %eax
	movl	%eax, -12(%ebp)
	pushl	-12(%ebp)
	pushl	-16(%ebp)
	pushl	-20(%ebp)
	leal	.LC4@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	addl	$1, -20(%ebp)
.L8:
	movl	-20(%ebp), %eax
	cmpl	12(%ebp), %eax
	jl	.L9
	nop
	nop
	movl	-4(%ebp), %ebx
	leave
	.cfi_restore 5
	.cfi_restore 3
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE8:
	.size	dump_stack_from, .-dump_stack_from
	.section	.rodata
.LC5:
	.string	"enter main"
	.align 4
.LC6:
	.string	"&argc=%08x argv=%08x env=%08x\n"
.LC7:
	.string	"&a=%08x &b=%08x &c=%08x\n"
.LC8:
	.string	"\n[ARGV]"
.LC9:
	.string	"argc=%d\n"
	.align 4
.LC10:
	.string	" argv[%d]=\"%s\" &argv[%d]=%08x argv[%d]_ptr=%08x\n"
.LC11:
	.string	"exit main"
	.text
	.globl	main
	.type	main, @function
main:
.LFB9:
	.cfi_startproc
	endbr32
	leal	4(%esp), %ecx
	.cfi_def_cfa 1, 0
	andl	$-16, %esp
	pushl	-4(%ecx)
	pushl	%ebp
	movl	%esp, %ebp
	.cfi_escape 0x10,0x5,0x2,0x75,0
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	pushl	%ecx
	.cfi_escape 0xf,0x3,0x75,0x70,0x6
	.cfi_escape 0x10,0x7,0x2,0x75,0x7c
	.cfi_escape 0x10,0x6,0x2,0x75,0x78
	.cfi_escape 0x10,0x3,0x2,0x75,0x74
	subl	$56, %esp
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	movl	%ecx, %esi
	movl	4(%esi), %eax
	movl	%eax, -60(%ebp)
	movl	8(%esi), %eax
	movl	%eax, -64(%ebp)
	movl	%gs:20, %eax
	movl	%eax, -28(%ebp)
	xorl	%eax, %eax
	subl	$12, %esp
	leal	.LC5@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	-64(%ebp), %edx
	movl	-60(%ebp), %eax
	movl	%esi, %ecx
	pushl	%edx
	pushl	%eax
	pushl	%ecx
	leal	.LC6@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	leal	-36(%ebp), %ecx
	leal	-40(%ebp), %edx
	leal	-44(%ebp), %eax
	pushl	%ecx
	pushl	%edx
	pushl	%eax
	leal	.LC7@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	subl	$12, %esp
	leal	.LC8@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	(%esi), %eax
	subl	$8, %esp
	pushl	%eax
	leal	.LC9@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	$0, -32(%ebp)
	jmp	.L11
.L12:
	movl	-32(%ebp), %eax
	leal	0(,%eax,4), %edx
	movl	-60(%ebp), %eax
	addl	%edx, %eax
	movl	(%eax), %eax
	movl	%eax, %edi
	movl	-32(%ebp), %eax
	leal	0(,%eax,4), %edx
	movl	-60(%ebp), %eax
	addl	%edx, %eax
	movl	%eax, %ecx
	movl	-32(%ebp), %eax
	leal	0(,%eax,4), %edx
	movl	-60(%ebp), %eax
	addl	%edx, %eax
	movl	(%eax), %eax
	subl	$4, %esp
	pushl	%edi
	pushl	-32(%ebp)
	pushl	%ecx
	pushl	-32(%ebp)
	pushl	%eax
	pushl	-32(%ebp)
	leal	.LC10@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$32, %esp
	addl	$1, -32(%ebp)
.L11:
	movl	(%esi), %eax
	cmpl	%eax, -32(%ebp)
	jl	.L12
	movl	$1, -44(%ebp)
	movl	$2, -40(%ebp)
	movl	$3, -36(%ebp)
	movl	-40(%ebp), %edx
	movl	-44(%ebp), %eax
	subl	$8, %esp
	pushl	%edx
	pushl	%eax
	call	A
	addl	$16, %esp
	subl	$12, %esp
	leal	.LC11@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	$0, %eax
	movl	-28(%ebp), %edi
	xorl	%gs:20, %edi
	je	.L14
	call	__stack_chk_fail_local
.L14:
	leal	-16(%ebp), %esp
	popl	%ecx
	.cfi_restore 1
	.cfi_def_cfa 1, 0
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	leal	-4(%ecx), %esp
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE9:
	.size	main, .-main
	.section	.rodata
.LC12:
	.string	"\nenter A"
	.align 4
.LC13:
	.string	"[A locals ] &d=%08x &e=%08x &f=%08x\n"
.LC14:
	.string	"[A params ] &x=%08x &y=%08x\n"
.LC15:
	.string	"exit A"
	.text
	.globl	A
	.type	A, @function
A:
.LFB10:
	.cfi_startproc
	endbr32
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%ebx
	subl	$20, %esp
	.cfi_offset 3, -12
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	subl	$12, %esp
	leal	.LC12@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	leal	-16(%ebp), %ecx
	leal	-20(%ebp), %edx
	leal	-24(%ebp), %eax
	pushl	%ecx
	pushl	%edx
	pushl	%eax
	leal	.LC13@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	leal	12(%ebp), %eax
	leal	8(%ebp), %edx
	subl	$4, %esp
	pushl	%eax
	pushl	%edx
	leal	.LC14@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	$4, -24(%ebp)
	movl	$5, -20(%ebp)
	movl	$6, -16(%ebp)
	movl	-20(%ebp), %edx
	movl	-24(%ebp), %eax
	subl	$8, %esp
	pushl	%edx
	pushl	%eax
	call	B
	addl	$16, %esp
	subl	$12, %esp
	leal	.LC15@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	$0, %eax
	movl	-12(%ebp), %ecx
	xorl	%gs:20, %ecx
	je	.L17
	call	__stack_chk_fail_local
.L17:
	movl	-4(%ebp), %ebx
	leave
	.cfi_restore 5
	.cfi_restore 3
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE10:
	.size	A, .-A
	.section	.rodata
.LC16:
	.string	"\nenter B"
	.align 4
.LC17:
	.string	"[B locals ] &g=%08x &h=%08x &i=%08x\n"
.LC18:
	.string	"[B params ] &x=%08x &y=%08x\n"
.LC19:
	.string	"exit B"
	.text
	.globl	B
	.type	B, @function
B:
.LFB11:
	.cfi_startproc
	endbr32
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%ebx
	subl	$20, %esp
	.cfi_offset 3, -12
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	movl	%gs:20, %eax
	movl	%eax, -12(%ebp)
	xorl	%eax, %eax
	subl	$12, %esp
	leal	.LC16@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	leal	-16(%ebp), %ecx
	leal	-20(%ebp), %edx
	leal	-24(%ebp), %eax
	pushl	%ecx
	pushl	%edx
	pushl	%eax
	leal	.LC17@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	leal	12(%ebp), %eax
	leal	8(%ebp), %edx
	subl	$4, %esp
	pushl	%eax
	pushl	%edx
	leal	.LC18@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	$7, -24(%ebp)
	movl	$8, -20(%ebp)
	movl	$9, -16(%ebp)
	movl	-20(%ebp), %edx
	movl	-24(%ebp), %eax
	subl	$8, %esp
	pushl	%edx
	pushl	%eax
	call	C
	addl	$16, %esp
	subl	$12, %esp
	leal	.LC19@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	$0, %eax
	movl	-12(%ebp), %ecx
	xorl	%gs:20, %ecx
	je	.L20
	call	__stack_chk_fail_local
.L20:
	movl	-4(%ebp), %ebx
	leave
	.cfi_restore 5
	.cfi_restore 3
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE11:
	.size	B, .-B
	.section	.rodata
.LC20:
	.string	"\nenter C"
	.align 4
.LC21:
	.string	"[C locals ] &u=%08x &v=%08x &w=%08x &i=%08x &p=%08x\n"
.LC22:
	.string	"[C params ] &x=%08x &y=%08x\n"
.LC23:
	.string	"\n[FP/Saved RET]"
.LC24:
	.string	" FP(C.EBP) = 0x%08x\n"
.LC25:
	.string	" RET(EBP+4)= 0x%08x\n"
.LC26:
	.string	"exit C"
	.text
	.globl	C
	.type	C, @function
C:
.LFB12:
	.cfi_startproc
	endbr32
	pushl	%ebp
	.cfi_def_cfa_offset 8
	.cfi_offset 5, -8
	movl	%esp, %ebp
	.cfi_def_cfa_register 5
	pushl	%edi
	pushl	%esi
	pushl	%ebx
	subl	$44, %esp
	.cfi_offset 7, -12
	.cfi_offset 6, -16
	.cfi_offset 3, -20
	call	__x86.get_pc_thunk.bx
	addl	$_GLOBAL_OFFSET_TABLE_, %ebx
	movl	%gs:20, %eax
	movl	%eax, -28(%ebp)
	xorl	%eax, %eax
	subl	$12, %esp
	leal	.LC20@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	leal	-36(%ebp), %edi
	leal	-40(%ebp), %esi
	leal	-44(%ebp), %ecx
	leal	-48(%ebp), %edx
	leal	-52(%ebp), %eax
	subl	$8, %esp
	pushl	%edi
	pushl	%esi
	pushl	%ecx
	pushl	%edx
	pushl	%eax
	leal	.LC21@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$32, %esp
	leal	12(%ebp), %eax
	leal	8(%ebp), %edx
	subl	$4, %esp
	pushl	%eax
	pushl	%edx
	leal	.LC22@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	$10, -52(%ebp)
	movl	$11, -48(%ebp)
	movl	$12, -44(%ebp)
	movl	$13, -40(%ebp)
	call	getebp
	movl	FP@GOT(%ebx), %edx
	movl	%eax, (%edx)
	movl	FP@GOT(%ebx), %eax
	movl	(%eax), %eax
	movl	4(%eax), %eax
	movl	%eax, -32(%ebp)
	subl	$12, %esp
	leal	.LC23@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	FP@GOT(%ebx), %eax
	movl	(%eax), %eax
	subl	$8, %esp
	pushl	%eax
	leal	.LC24@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	subl	$8, %esp
	pushl	-32(%ebp)
	leal	.LC25@GOTOFF(%ebx), %eax
	pushl	%eax
	call	printf@PLT
	addl	$16, %esp
	movl	FP@GOT(%ebx), %eax
	movl	(%eax), %eax
	subl	$12, %esp
	pushl	%eax
	call	print_frame_chain
	addl	$16, %esp
	leal	-52(%ebp), %eax
	movl	%eax, -36(%ebp)
	movl	-36(%ebp), %eax
	subl	$8, %esp
	pushl	$128
	pushl	%eax
	call	dump_stack_from
	addl	$16, %esp
	subl	$12, %esp
	leal	.LC26@GOTOFF(%ebx), %eax
	pushl	%eax
	call	puts@PLT
	addl	$16, %esp
	movl	$0, %eax
	movl	-28(%ebp), %ecx
	xorl	%gs:20, %ecx
	je	.L23
	call	__stack_chk_fail_local
.L23:
	leal	-12(%ebp), %esp
	popl	%ebx
	.cfi_restore 3
	popl	%esi
	.cfi_restore 6
	popl	%edi
	.cfi_restore 7
	popl	%ebp
	.cfi_restore 5
	.cfi_def_cfa 4, 4
	ret
	.cfi_endproc
.LFE12:
	.size	C, .-C
	.section	.text.__x86.get_pc_thunk.ax,"axG",@progbits,__x86.get_pc_thunk.ax,comdat
	.globl	__x86.get_pc_thunk.ax
	.hidden	__x86.get_pc_thunk.ax
	.type	__x86.get_pc_thunk.ax, @function
__x86.get_pc_thunk.ax:
.LFB13:
	.cfi_startproc
	movl	(%esp), %eax
	ret
	.cfi_endproc
.LFE13:
	.section	.text.__x86.get_pc_thunk.bx,"axG",@progbits,__x86.get_pc_thunk.bx,comdat
	.globl	__x86.get_pc_thunk.bx
	.hidden	__x86.get_pc_thunk.bx
	.type	__x86.get_pc_thunk.bx, @function
__x86.get_pc_thunk.bx:
.LFB14:
	.cfi_startproc
	movl	(%esp), %ebx
	ret
	.cfi_endproc
.LFE14:
	.hidden	__stack_chk_fail_local
	.ident	"GCC: (Ubuntu 9.4.0-1ubuntu1~20.04.2) 9.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 4
	.long	 1f - 0f
	.long	 4f - 1f
	.long	 5
0:
	.string	 "GNU"
1:
	.align 4
	.long	 0xc0000002
	.long	 3f - 2f
2:
	.long	 0x3
3:
	.align 4
4:
