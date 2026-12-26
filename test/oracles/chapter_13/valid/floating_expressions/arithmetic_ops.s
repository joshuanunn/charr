    .globl      addition
    .text
addition:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       point_one(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    addsd       point_two(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -12(%rbp)
    sete        -12(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      subtraction
    .text
subtraction:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       four(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    subsd       .Lconst.double.1(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -12(%rbp)
    sete        -12(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      multiplication
    .text
multiplication:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       .Lconst.double.3(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    mulsd       point_three(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -12(%rbp)
    sete        -12(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      division
    .text
division:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       .Lconst.double.5(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    divsd       two(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.6(%rip), %xmm15
    movl        $0, -12(%rbp)
    sete        -12(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      negation
    .text
negation:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movsd       twelveE30(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    xorpd       .Lconst.double.7(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       .Lconst.double.8(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    addsd       -8(%rbp), %xmm15
    movsd       %xmm15, -16(%rbp)
    xorpd       %xmm0, %xmm0
    comisd      -16(%rbp), %xmm0
    movl        $0, -20(%rbp)
    sete        -20(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -20(%rbp)
    movl        -20(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      complex_expression
    .text
complex_expression:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movsd       two(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    addsd       three(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       .Lconst.double.9(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    mulsd       four(%rip), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -8(%rbp), %xmm14
    movsd       %xmm14, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    subsd       -16(%rbp), %xmm15
    movsd       %xmm15, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.10(%rip), %xmm15
    movl        $0, -28(%rbp)
    sete        -28(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -28(%rbp)
    movl        -28(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $48, %rsp
    call        addition@PLT
    movl        %eax, -4(%rbp)
    cmpl        $0, -4(%rbp)
    movl        $0, -8(%rbp)
    sete        -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.2
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    call        subtraction@PLT
    movl        %eax, -12(%rbp)
    cmpl        $0, -12(%rbp)
    movl        $0, -16(%rbp)
    sete        -16(%rbp)
    cmpl        $0, -16(%rbp)
    je          .Lmain.if.en.5
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.5:
    call        multiplication@PLT
    movl        %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    movl        $0, -24(%rbp)
    sete        -24(%rbp)
    cmpl        $0, -24(%rbp)
    je          .Lmain.if.en.8
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.8:
    call        division@PLT
    movl        %eax, -28(%rbp)
    cmpl        $0, -28(%rbp)
    movl        $0, -32(%rbp)
    sete        -32(%rbp)
    cmpl        $0, -32(%rbp)
    je          .Lmain.if.en.11
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.11:
    call        negation@PLT
    movl        %eax, -36(%rbp)
    cmpl        $0, -36(%rbp)
    movl        $0, -40(%rbp)
    sete        -40(%rbp)
    cmpl        $0, -40(%rbp)
    je          .Lmain.if.en.14
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.14:
    call        complex_expression@PLT
    movl        %eax, -44(%rbp)
    cmpl        $0, -44(%rbp)
    movl        $0, -48(%rbp)
    sete        -48(%rbp)
    cmpl        $0, -48(%rbp)
    je          .Lmain.if.en.17
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.17:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      four
    .data
    .align      8
four:
    .quad       4616189618054758400 # 4
    .globl      point_one
    .data
    .align      8
point_one:
    .quad       4591870180066957722 # 0.10000000000000001
    .globl      two
    .data
    .align      8
two:
    .quad       4611686018427387904 # 2
    .globl      point_two
    .data
    .align      8
point_two:
    .quad       4596373779694328218 # 0.20000000000000001
    .globl      three
    .data
    .align      8
three:
    .quad       4613937818241073152 # 3
    .globl      twelveE30
    .data
    .align      8
twelveE30:
    .quad       5071878651310008751 # 1.1999999999999999e+31
    .globl      point_three
    .data
    .align      8
point_three:
    .quad       4599075939470750515 # 0.29999999999999999
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4599075939470750516 # 0.30000000000000004
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4607182418800017408 # 1
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4613937818241073152 # 3
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4576918229304087675 # 0.01
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4569063951553953530 # 0.0030000000000000001
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       4619567317775286272 # 7
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       4615063718147915776 # 3.5
    .section .rodata
    .align      16
.Lconst.double.7:
    .quad       -9223372036854775808 # -0
    .section .rodata
    .align      8
.Lconst.double.8:
    .quad       5071878651310008751 # 1.1999999999999999e+31
    .section .rodata
    .align      8
.Lconst.double.9:
    .quad       4638672431819522048 # 127.5
    .section .rodata
    .align      8
.Lconst.double.10:
    .quad       -4575780366710734848 # -505
    .section    .note.GNU-stack,"",@progbits
