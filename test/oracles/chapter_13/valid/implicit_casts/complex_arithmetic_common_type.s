    .section    .text
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movq        ul(%rip), %r10
    movq        %r10, -8(%rbp)
    addq        $-50, -8(%rbp)
    cmpq        $0, -8(%rbp)
    jl          .Lasm.ul2d.oor.0
    cvtsi2sdq   -8(%rbp), %xmm15
    movsd       %xmm15, -16(%rbp)
    jmp         .Lasm.ul2d.end.1
.Lasm.ul2d.oor.0:
    movq        -8(%rbp), %rax
    movq        %rax, %rdx
    shrq        $1, %rdx
    andq        $1, %rax
    orq         %rax, %rdx
    cvtsi2sdq   %rdx, %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    addsd       -16(%rbp), %xmm15
    movsd       %xmm15, -16(%rbp)
.Lasm.ul2d.end.1:
    movsd       -16(%rbp), %xmm14
    movsd       %xmm14, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    mulsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -28(%rbp)
    sete        -28(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -28(%rbp)
    movl        -28(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .data
    .globl      ul
    .align      8
ul:
    .quad       10000
    .section    .rodata
    .align      8
.Lconst.double.0:
    .quad       4614219293217783808 # 3.125
    .align      8
.Lconst.double.1:
    .quad       4674276198874873856 # 31093.75
    .section    .note.GNU-stack,"",@progbits
