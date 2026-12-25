    .globl      fun
    .text
fun:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $48, %rsp
    movsd       %xmm0, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -12(%rbp)
    seta        -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lfun.if.el.3
    movsd       -8(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.el.3:
    movsd       -8(%rbp), %xmm14
    movsd       %xmm14, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    addsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -24(%rbp)
    movsd       -24(%rbp), %xmm0
    call        fun@PLT
    movsd       %xmm0, -32(%rbp)
    movsd       -32(%rbp), %xmm14
    movsd       %xmm14, -40(%rbp)
    movsd       -40(%rbp), %xmm15
    addsd       -8(%rbp), %xmm15
    movsd       %xmm15, -40(%rbp)
    movsd       -40(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       .Lconst.double.1(%rip), %xmm0
    call        fun@PLT
    movsd       %xmm0, -8(%rbp)
    cvttsd2sil  -8(%rbp), %r11d
    movl        %r11d, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4611686018427387904 # 2
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4607182418800017408 # 1
    .section    .note.GNU-stack,"",@progbits
