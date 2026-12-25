    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movl        $0, -4(%rbp)
    movsd       .Lconst.double.0(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
.Lloop.st.1:
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -20(%rbp)
    seta        -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lloop.br.1
    movl        -4(%rbp), %r10d
    movl        %r10d, -24(%rbp)
    addl        $1, -24(%rbp)
    movl        -24(%rbp), %r10d
    movl        %r10d, -4(%rbp)
    movsd       -16(%rbp), %xmm14
    movsd       %xmm14, -32(%rbp)
    movsd       -32(%rbp), %xmm15
    subsd       .Lconst.double.2(%rip), %xmm15
    movsd       %xmm15, -32(%rbp)
    movsd       -32(%rbp), %xmm14
    movsd       %xmm14, -16(%rbp)
    jmp         .Lloop.st.1
.Lloop.br.1:
    movl        -4(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4636737291354636288 # 100
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       0 # 0
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4607182418800017408 # 1
    .section    .note.GNU-stack,"",@progbits
