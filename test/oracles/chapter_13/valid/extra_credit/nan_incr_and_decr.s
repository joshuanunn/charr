    .section    .text
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $64, %rsp
    movsd       .Lconst.double.0(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    divsd       zero.1(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       -8(%rbp), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    addsd       .Lconst.double.1(%rip), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    movl        $0, -24(%rbp)
    sete        -24(%rbp)
    cmpl        $0, -24(%rbp)
    je          .Lmain.if.en.3
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.3:
    movsd       -16(%rbp), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    subsd       .Lconst.double.1(%rip), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -28(%rbp)
    cmpl        $0, -28(%rbp)
    movl        $0, -32(%rbp)
    sete        -32(%rbp)
    cmpl        $0, -32(%rbp)
    je          .Lmain.if.en.6
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.6:
    movsd       -16(%rbp), %xmm14
    movsd       %xmm14, -40(%rbp)
    movsd       -16(%rbp), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    addsd       .Lconst.double.1(%rip), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -40(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -44(%rbp)
    cmpl        $0, -44(%rbp)
    movl        $0, -48(%rbp)
    sete        -48(%rbp)
    cmpl        $0, -48(%rbp)
    je          .Lmain.if.en.10
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.10:
    movsd       -16(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -52(%rbp)
    cmpl        $0, -52(%rbp)
    movl        $0, -56(%rbp)
    sete        -56(%rbp)
    cmpl        $0, -56(%rbp)
    je          .Lmain.if.en.14
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.14:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .data
    .align      8
zero.1:
    .quad       0 # 0
    .section    .rodata
    .align      8
.Lconst.double.0:
    .quad       0 # 0
    .align      8
.Lconst.double.1:
    .quad       4607182418800017408 # 1
    .section    .note.GNU-stack,"",@progbits
