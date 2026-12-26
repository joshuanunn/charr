    .globl      non_zero
    .text
non_zero:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       %xmm0, -8(%rbp)
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    movl        $0, -12(%rbp)
    sete        -12(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      multiply_by_large_num
    .text
multiply_by_large_num:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       %xmm0, -8(%rbp)
    movsd       -8(%rbp), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    mulsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm0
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
    call        multiply_by_large_num@PLT
    movsd       %xmm0, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.2
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    movsd       .Lconst.double.1(%rip), %xmm0
    call        non_zero@PLT
    movl        %eax, -16(%rbp)
    movl        -16(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4910523509831470144 # 2e+20
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       5060 # 2.4999721679567075e-320
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       129137177503090306 # 4.999944335913415e-300
    .section    .note.GNU-stack,"",@progbits
