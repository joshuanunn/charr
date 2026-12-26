    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $48, %rsp
    movsd       d.0(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       d.0(%rip), %xmm14
    movsd       %xmm14, d.0(%rip)
    movsd       d.0(%rip), %xmm15
    addsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, d.0(%rip)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.2
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    movsd       d.0(%rip), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -16(%rbp)
    setne       -16(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -16(%rbp)
    cmpl        $0, -16(%rbp)
    je          .Lmain.if.en.4
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.4:
    movsd       .Lconst.double.3(%rip), %xmm14
    movsd       %xmm14, d.0(%rip)
    movl        $0, -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.8
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.8:
    movl        $0, -24(%rbp)
    cmpl        $0, -24(%rbp)
    je          .Lmain.if.en.11
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.11:
    movsd       .Lconst.double.4(%rip), %xmm14
    movsd       %xmm14, d.0(%rip)
    movl        $0, -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.15
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.15:
    movl        $0, -32(%rbp)
    cmpl        $0, -32(%rbp)
    je          .Lmain.if.en.18
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.18:
    movsd       .Lconst.double.5(%rip), %xmm14
    movsd       %xmm14, d.0(%rip)
    movl        $0, -36(%rbp)
    cmpl        $0, -36(%rbp)
    je          .Lmain.if.en.21
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.21:
    movl        $0, -40(%rbp)
    cmpl        $0, -40(%rbp)
    je          .Lmain.if.en.24
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.24:
    movsd       .Lconst.double.0(%rip), %xmm14
    movsd       %xmm14, d.0(%rip)
    movl        $0, -44(%rbp)
    cmpl        $0, -44(%rbp)
    je          .Lmain.if.en.27
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.27:
    movsd       .Lconst.double.6(%rip), %xmm14
    movsd       %xmm14, d.0(%rip)
    movl        $0, -48(%rbp)
    cmpl        $0, -48(%rbp)
    je          .Lmain.if.en.30
    movl        $10, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.30:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .data
    .align      8
d.0:
    .quad       4604930618986332160 # 0.75
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4607182418800017408 # 1
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4604930618986332160 # 0.75
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4610560118520545280 # 1.75
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       -4586691040495481651 # -99.200000000000003
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       -4586620671751303987 # -100.2
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       -4586550303007126323 # -101.2
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       4921056587992461136 # 1e+21
    .section    .note.GNU-stack,"",@progbits
