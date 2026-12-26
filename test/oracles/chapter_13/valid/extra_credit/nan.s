    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $192, %rsp
    movsd       .Lconst.double.0(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    divsd       zero.1(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       .Lconst.double.0(%rip), %xmm15
    comisd      -8(%rbp), %xmm15
    movl        $0, -12(%rbp)
    seta        -12(%rbp)
    cmpl        $0, -12(%rbp)
    jne         .Lmain.or.tr.4
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -16(%rbp)
    sete        -16(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -16(%rbp)
    cmpl        $0, -16(%rbp)
    jne         .Lmain.or.tr.4
    movl        $0, -20(%rbp)
    jmp         .Lmain.or.en.5
.Lmain.or.tr.4:
    movl        $1, -20(%rbp)
.Lmain.or.en.5:
    cmpl        $0, -20(%rbp)
    jne         .Lmain.or.tr.8
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -24(%rbp)
    seta        -24(%rbp)
    cmpl        $0, -24(%rbp)
    jne         .Lmain.or.tr.8
    movl        $0, -28(%rbp)
    jmp         .Lmain.or.en.9
.Lmain.or.tr.8:
    movl        $1, -28(%rbp)
.Lmain.or.en.9:
    cmpl        $0, -28(%rbp)
    jne         .Lmain.or.tr.12
    movsd       .Lconst.double.0(%rip), %xmm15
    comisd      -8(%rbp), %xmm15
    movl        $0, -32(%rbp)
    setae       -32(%rbp)
    cmpl        $0, -32(%rbp)
    jne         .Lmain.or.tr.12
    movl        $0, -36(%rbp)
    jmp         .Lmain.or.en.13
.Lmain.or.tr.12:
    movl        $1, -36(%rbp)
.Lmain.or.en.13:
    cmpl        $0, -36(%rbp)
    jne         .Lmain.or.tr.16
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -40(%rbp)
    setae       -40(%rbp)
    cmpl        $0, -40(%rbp)
    jne         .Lmain.or.tr.16
    movl        $0, -44(%rbp)
    jmp         .Lmain.or.en.17
.Lmain.or.tr.16:
    movl        $1, -44(%rbp)
.Lmain.or.en.17:
    cmpl        $0, -44(%rbp)
    je          .Lmain.if.en.18
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.18:
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -48(%rbp)
    seta        -48(%rbp)
    cmpl        $0, -48(%rbp)
    jne         .Lmain.or.tr.24
    movsd       .Lconst.double.1(%rip), %xmm15
    comisd      -8(%rbp), %xmm15
    movl        $0, -52(%rbp)
    sete        -52(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -52(%rbp)
    cmpl        $0, -52(%rbp)
    jne         .Lmain.or.tr.24
    movl        $0, -56(%rbp)
    jmp         .Lmain.or.en.25
.Lmain.or.tr.24:
    movl        $1, -56(%rbp)
.Lmain.or.en.25:
    cmpl        $0, -56(%rbp)
    jne         .Lmain.or.tr.29
    movsd       .Lconst.double.1(%rip), %xmm15
    comisd      -8(%rbp), %xmm15
    movl        $0, -60(%rbp)
    seta        -60(%rbp)
    cmpl        $0, -60(%rbp)
    jne         .Lmain.or.tr.29
    movl        $0, -64(%rbp)
    jmp         .Lmain.or.en.30
.Lmain.or.tr.29:
    movl        $1, -64(%rbp)
.Lmain.or.en.30:
    cmpl        $0, -64(%rbp)
    jne         .Lmain.or.tr.34
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -68(%rbp)
    setae       -68(%rbp)
    cmpl        $0, -68(%rbp)
    jne         .Lmain.or.tr.34
    movl        $0, -72(%rbp)
    jmp         .Lmain.or.en.35
.Lmain.or.tr.34:
    movl        $1, -72(%rbp)
.Lmain.or.en.35:
    cmpl        $0, -72(%rbp)
    jne         .Lmain.or.tr.39
    movsd       .Lconst.double.1(%rip), %xmm15
    comisd      -8(%rbp), %xmm15
    movl        $0, -76(%rbp)
    setae       -76(%rbp)
    cmpl        $0, -76(%rbp)
    jne         .Lmain.or.tr.39
    movl        $0, -80(%rbp)
    jmp         .Lmain.or.en.40
.Lmain.or.tr.39:
    movl        $1, -80(%rbp)
.Lmain.or.en.40:
    cmpl        $0, -80(%rbp)
    je          .Lmain.if.en.41
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.41:
    movsd       -8(%rbp), %xmm15
    comisd      -8(%rbp), %xmm15
    movl        $0, -84(%rbp)
    sete        -84(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -84(%rbp)
    cmpl        $0, -84(%rbp)
    je          .Lmain.if.en.43
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.43:
    movsd       -8(%rbp), %xmm15
    comisd      -8(%rbp), %xmm15
    movl        $0, -88(%rbp)
    setne       -88(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -88(%rbp)
    cmpl        $0, -88(%rbp)
    movl        $0, -92(%rbp)
    sete        -92(%rbp)
    cmpl        $0, -92(%rbp)
    je          .Lmain.if.en.46
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.46:
    movsd       -8(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -96(%rbp)
    cmpl        $0, -96(%rbp)
    movl        $0, -100(%rbp)
    sete        -100(%rbp)
    cmpl        $0, -100(%rbp)
    je          .Lmain.if.en.49
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.49:
    movsd       .Lconst.double.2(%rip), %xmm14
    movsd       %xmm14, -112(%rbp)
    movsd       -112(%rbp), %xmm15
    mulsd       -8(%rbp), %xmm15
    movsd       %xmm15, -112(%rbp)
    movsd       -112(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -116(%rbp)
    cmpl        $0, -116(%rbp)
    movl        $0, -120(%rbp)
    sete        -120(%rbp)
    cmpl        $0, -120(%rbp)
    je          .Lmain.if.en.54
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.54:
    movsd       .Lconst.double.3(%rip), %xmm14
    movsd       %xmm14, -128(%rbp)
    movsd       -128(%rbp), %xmm15
    divsd       -8(%rbp), %xmm15
    movsd       %xmm15, -128(%rbp)
    movsd       -128(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -132(%rbp)
    cmpl        $0, -132(%rbp)
    movl        $0, -136(%rbp)
    sete        -136(%rbp)
    cmpl        $0, -136(%rbp)
    je          .Lmain.if.en.58
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.58:
    movsd       -8(%rbp), %xmm14
    movsd       %xmm14, -144(%rbp)
    movsd       -144(%rbp), %xmm15
    xorpd       .Lconst.double.4(%rip), %xmm15
    movsd       %xmm15, -144(%rbp)
    movsd       -144(%rbp), %xmm0
    call        double_isnan@PLT
    movl        %eax, -148(%rbp)
    cmpl        $0, -148(%rbp)
    movl        $0, -152(%rbp)
    sete        -152(%rbp)
    cmpl        $0, -152(%rbp)
    je          .Lmain.if.en.62
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.62:
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    movl        $0, -156(%rbp)
    sete        -156(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -156(%rbp)
    cmpl        $0, -156(%rbp)
    je          .Lmain.if.en.64
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.64:
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jp          .Lasm.jz.nan.0
    je          .Lmain.if.el.66
.Lasm.jz.nan.0:
    jmp         .Lmain.if.en.65
.Lmain.if.el.66:
    movl        $10, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.65:
    movl        $0, -160(%rbp)
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jp          .Lasm.jz.nan.1
    je          .Lloop.br.1
.Lasm.jz.nan.1:
    movl        $1, -160(%rbp)
.Lloop.br.1:
    cmpl        $0, -160(%rbp)
    movl        $0, -164(%rbp)
    sete        -164(%rbp)
    cmpl        $0, -164(%rbp)
    je          .Lmain.if.en.68
    movl        $11, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.68:
    movl        $0, -160(%rbp)
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jp          .Lasm.jz.nan.2
    je          .Lloop.br.2
.Lasm.jz.nan.2:
    movl        $1, -160(%rbp)
.Lloop.br.2:
    cmpl        $0, -160(%rbp)
    movl        $0, -168(%rbp)
    sete        -168(%rbp)
    cmpl        $0, -168(%rbp)
    je          .Lmain.if.en.70
    movl        $12, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.70:
    movl        $-1, -160(%rbp)
.Lloop.st.3:
    movl        -160(%rbp), %r10d
    movl        %r10d, -172(%rbp)
    addl        $1, -172(%rbp)
    movl        -172(%rbp), %r10d
    movl        %r10d, -160(%rbp)
    cmpl        $0, -172(%rbp)
    je          .Lmain.if.en.73
    jmp         .Lloop.br.3
.Lmain.if.en.73:
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jne         .Lloop.st.3
    jp          .Lloop.st.3
.Lloop.br.3:
    cmpl        $0, -172(%rbp)
    movl        $0, -176(%rbp)
    sete        -176(%rbp)
    cmpl        $0, -176(%rbp)
    je          .Lmain.if.en.75
    movl        $13, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.75:
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jp          .Lasm.jz.nan.3
    je          .Lmain.cond.el.78
.Lasm.jz.nan.3:
    movl        $1, -180(%rbp)
    jmp         .Lmain.cond.en.77
.Lmain.cond.el.78:
    movl        $0, -180(%rbp)
.Lmain.cond.en.77:
    cmpl        $0, -180(%rbp)
    movl        $0, -184(%rbp)
    sete        -184(%rbp)
    cmpl        $0, -184(%rbp)
    je          .Lmain.if.en.80
    movl        $14, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.80:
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
    .quad       4607182418800017408 # 1
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4616189618054758400 # 4
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4657056266235936768 # 2200
    .section .rodata
    .align      16
.Lconst.double.4:
    .quad       -9223372036854775808 # -0
    .section    .note.GNU-stack,"",@progbits
