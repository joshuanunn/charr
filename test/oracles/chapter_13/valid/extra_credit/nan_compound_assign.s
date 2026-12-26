    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $80, %rsp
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
    je          .Lmain.if.en.4
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.4:
    movsd       -16(%rbp), %xmm14
    movsd       %xmm14, -32(%rbp)
    movsd       -32(%rbp), %xmm15
    subsd       -16(%rbp), %xmm15
    movsd       %xmm15, -32(%rbp)
    movsd       -32(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -36(%rbp)
    cmpl        $0, -36(%rbp)
    movl        $0, -40(%rbp)
    sete        -40(%rbp)
    cmpl        $0, -40(%rbp)
    je          .Lmain.if.en.8
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.8:
    movsd       -32(%rbp), %xmm14
    movsd       %xmm14, -48(%rbp)
    movsd       -48(%rbp), %xmm15
    mulsd       .Lconst.double.2(%rip), %xmm15
    movsd       %xmm15, -48(%rbp)
    movsd       -48(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -52(%rbp)
    cmpl        $0, -52(%rbp)
    movl        $0, -56(%rbp)
    sete        -56(%rbp)
    cmpl        $0, -56(%rbp)
    je          .Lmain.if.en.12
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.12:
    movsd       -48(%rbp), %xmm14
    movsd       %xmm14, -64(%rbp)
    movsd       -64(%rbp), %xmm15
    divsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -64(%rbp)
    movsd       -64(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -68(%rbp)
    cmpl        $0, -68(%rbp)
    movl        $0, -72(%rbp)
    sete        -72(%rbp)
    cmpl        $0, -72(%rbp)
    je          .Lmain.if.en.16
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.16:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .data
    .align      8
zero.1:
    .quad       0 # 0
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       0 # 0
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4636680996359294157 # 99.200000000000003
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4616189618054758400 # 4
    .section    .note.GNU-stack,"",@progbits
