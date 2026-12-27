    .section    .text
    .globl      d
d:
    pushq       %rbp
    movq        %rsp, %rbp
    movsd       .Lconst.double.0(%rip), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    call        d@PLT
    movsd       %xmm0, -8(%rbp)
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
    .section    .rodata
    .align      8
.Lconst.double.0:
    .quad       5775110498327918383 # 1.234e+78
    .section    .note.GNU-stack,"",@progbits
