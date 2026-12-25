    .globl      double_to_int
    .text
double_to_int:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       %xmm0, -8(%rbp)
    cvttsd2sil  -8(%rbp), %r11d
    movl        %r11d, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      double_to_long
    .text
double_to_long:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       %xmm0, -8(%rbp)
    cvttsd2siq  -8(%rbp), %r11
    movq        %r11, -16(%rbp)
    movq        -16(%rbp), %rax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movsd       .Lconst.double.0(%rip), %xmm0
    call        double_to_long@PLT
    movq        %rax, -8(%rbp)
    movq        $2148429099, %r10
    cmpq        %r10, -8(%rbp)
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.2
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    movsd       .Lconst.double.1(%rip), %xmm0
    call        double_to_int@PLT
    movl        %eax, -16(%rbp)
    cmpl        $-200000, -16(%rbp)
    movl        $0, -20(%rbp)
    setne       -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.7
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.7:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4746795990003587482 # 2148429099.3000002
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       -4537260041986928070 # -200000.9999
    .section    .note.GNU-stack,"",@progbits
