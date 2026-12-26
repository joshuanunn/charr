    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $80, %rsp
    movsd       inf(%rip), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -4(%rbp)
    setne       -4(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -4(%rbp)
    cmpl        $0, -4(%rbp)
    je          .Lmain.if.en.1
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.1:
    movsd       very_large(%rip), %xmm15
    comisd      inf(%rip), %xmm15
    movl        $0, -8(%rbp)
    setae       -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.3
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.3:
    movsd       very_large(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    mulsd       .Lconst.double.1(%rip), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    comisd      inf(%rip), %xmm15
    movl        $0, -20(%rbp)
    setne       -20(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.6
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.6:
    movsd       .Lconst.double.2(%rip), %xmm14
    movsd       %xmm14, -32(%rbp)
    movsd       -32(%rbp), %xmm15
    divsd       zero(%rip), %xmm15
    movsd       %xmm15, -32(%rbp)
    movsd       -32(%rbp), %xmm15
    comisd      inf(%rip), %xmm15
    movl        $0, -36(%rbp)
    setne       -36(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -36(%rbp)
    cmpl        $0, -36(%rbp)
    je          .Lmain.if.en.9
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.9:
    movsd       inf(%rip), %xmm14
    movsd       %xmm14, -48(%rbp)
    movsd       -48(%rbp), %xmm15
    xorpd       .Lconst.double.3(%rip), %xmm15
    movsd       %xmm15, -48(%rbp)
    movsd       .Lconst.double.4(%rip), %xmm14
    movsd       %xmm14, -56(%rbp)
    movsd       -56(%rbp), %xmm15
    divsd       zero(%rip), %xmm15
    movsd       %xmm15, -56(%rbp)
    movsd       very_large(%rip), %xmm14
    movsd       %xmm14, -64(%rbp)
    movsd       -64(%rbp), %xmm15
    xorpd       .Lconst.double.3(%rip), %xmm15
    movsd       %xmm15, -64(%rbp)
    movsd       -48(%rbp), %xmm15
    comisd      -64(%rbp), %xmm15
    movl        $0, -68(%rbp)
    setae       -68(%rbp)
    cmpl        $0, -68(%rbp)
    je          .Lmain.if.en.15
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.15:
    movsd       -48(%rbp), %xmm15
    comisd      -56(%rbp), %xmm15
    movl        $0, -72(%rbp)
    setne       -72(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -72(%rbp)
    cmpl        $0, -72(%rbp)
    je          .Lmain.if.en.17
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.17:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      inf
    .data
    .align      8
inf:
    .quad       9218868437227405312 # inf
    .globl      very_large
    .data
    .align      8
very_large:
    .quad       9218829891383704473 # 1.79e+308
    .globl      zero
    .data
    .align      8
zero:
    .quad       0 # 0
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       9218868437227405312 # inf
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4621819117588971520 # 10
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4607182418800017408 # 1
    .section .rodata
    .align      16
.Lconst.double.3:
    .quad       -9223372036854775808 # -0
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       -4616189618054758400 # -1
    .section    .note.GNU-stack,"",@progbits
