    .globl      int_to_double
    .text
int_to_double:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        %edi, -4(%rbp)
    cvtsi2sdl   -4(%rbp), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      long_to_double
    .text
long_to_double:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movq        %rdi, -8(%rbp)
    cvtsi2sdq   -8(%rbp), %xmm15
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
    subq        $32, %rsp
    movl        $-100000, %edi
    call        int_to_double@PLT
    movsd       %xmm0, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.4
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.4:
    movq        $-9007199254751227, %rdi
    call        long_to_double@PLT
    movsd       %xmm0, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -28(%rbp)
    setne       -28(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.9
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.9:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       -4541763675970600960 # -100000
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       -4377498837804116994 # -9007199254751228
    .section    .note.GNU-stack,"",@progbits
