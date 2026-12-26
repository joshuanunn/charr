    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $64, %rsp
    xorpd       %xmm0, %xmm0
    comisd      zero(%rip), %xmm0
    jp          .Lasm.jz.nan.0
    je          .Lmain.if.en.0
.Lasm.jz.nan.0:
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.0:
    xorpd       %xmm0, %xmm0
    comisd      rounded_to_zero(%rip), %xmm0
    jp          .Lasm.jz.nan.1
    je          .Lmain.if.en.1
.Lasm.jz.nan.1:
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.1:
    xorpd       %xmm0, %xmm0
    comisd      non_zero(%rip), %xmm0
    jp          .Lasm.jz.nan.2
    je          .Lmain.if.el.3
.Lasm.jz.nan.2:
    jmp         .Lmain.if.en.2
.Lmain.if.el.3:
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    xorpd       %xmm0, %xmm0
    comisd      non_zero(%rip), %xmm0
    movl        $0, -4(%rbp)
    sete        -4(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -4(%rbp)
    cmpl        $0, -4(%rbp)
    je          .Lmain.if.en.6
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.6:
    xorpd       %xmm0, %xmm0
    comisd      zero(%rip), %xmm0
    movl        $0, -8(%rbp)
    sete        -8(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -8(%rbp)
    cmpl        $0, -8(%rbp)
    movl        $0, -12(%rbp)
    sete        -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.9
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.9:
    xorpd       %xmm0, %xmm0
    comisd      rounded_to_zero(%rip), %xmm0
    movl        $0, -16(%rbp)
    sete        -16(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -16(%rbp)
    cmpl        $0, -16(%rbp)
    movl        $0, -20(%rbp)
    sete        -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.12
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.12:
    xorpd       %xmm0, %xmm0
    comisd      non_zero(%rip), %xmm0
    jp          .Lasm.jz.nan.3
    je          .Lmain.and.fl.14
.Lasm.jz.nan.3:
    movl        $1, -24(%rbp)
    jmp         .Lmain.and.en.15
.Lmain.and.fl.14:
    movl        $0, -24(%rbp)
.Lmain.and.en.15:
    cmpl        $0, -24(%rbp)
    movl        $0, -28(%rbp)
    sete        -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.17
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.17:
    xorpd       %xmm0, %xmm0
    comisd      zero(%rip), %xmm0
    jp          .Lasm.jz.nan.4
    je          .Lmain.and.fl.19
.Lasm.jz.nan.4:
    movl        $1, -32(%rbp)
    jmp         .Lmain.and.en.20
.Lmain.and.fl.19:
    movl        $0, -32(%rbp)
.Lmain.and.en.20:
    cmpl        $0, -32(%rbp)
    je          .Lmain.if.en.21
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.21:
    xorpd       %xmm0, %xmm0
    comisd      rounded_to_zero(%rip), %xmm0
    jp          .Lasm.jz.nan.5
    je          .Lmain.and.fl.23
.Lasm.jz.nan.5:
    movl        $1, -36(%rbp)
    jmp         .Lmain.and.en.24
.Lmain.and.fl.23:
    movl        $0, -36(%rbp)
.Lmain.and.en.24:
    cmpl        $0, -36(%rbp)
    je          .Lmain.if.en.25
    movl        $10, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.25:
    xorpd       %xmm0, %xmm0
    comisd      zero(%rip), %xmm0
    jp          .Lasm.jz.nan.6
    je          .Lmain.and.fl.27
.Lasm.jz.nan.6:
    movl        $1, -40(%rbp)
    jmp         .Lmain.and.en.28
.Lmain.and.fl.27:
    movl        $0, -40(%rbp)
.Lmain.and.en.28:
    cmpl        $0, -40(%rbp)
    je          .Lmain.if.en.29
    movl        $11, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.29:
    xorpd       %xmm0, %xmm0
    comisd      non_zero(%rip), %xmm0
    jp          .Lasm.jz.nan.7
    je          .Lmain.and.fl.31
.Lasm.jz.nan.7:
    movl        $1, -44(%rbp)
    jmp         .Lmain.and.en.32
.Lmain.and.fl.31:
    movl        $0, -44(%rbp)
.Lmain.and.en.32:
    cmpl        $0, -44(%rbp)
    movl        $0, -48(%rbp)
    sete        -48(%rbp)
    cmpl        $0, -48(%rbp)
    je          .Lmain.if.en.34
    movl        $12, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.34:
    xorpd       %xmm0, %xmm0
    comisd      zero(%rip), %xmm0
    jne         .Lmain.or.tr.41
    jp          .Lmain.or.tr.41
    xorpd       %xmm0, %xmm0
    comisd      rounded_to_zero(%rip), %xmm0
    jne         .Lmain.or.tr.41
    jp          .Lmain.or.tr.41
    movl        $0, -52(%rbp)
    jmp         .Lmain.or.en.42
.Lmain.or.tr.41:
    movl        $1, -52(%rbp)
.Lmain.or.en.42:
    cmpl        $0, -52(%rbp)
    je          .Lmain.if.en.43
    movl        $14, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.43:
    xorpd       %xmm0, %xmm0
    comisd      non_zero(%rip), %xmm0
    jne         .Lmain.or.tr.50
    jp          .Lmain.or.tr.50
    movl        $0, -56(%rbp)
    jmp         .Lmain.or.en.51
.Lmain.or.tr.50:
    movl        $1, -56(%rbp)
.Lmain.or.en.51:
    cmpl        $0, -56(%rbp)
    movl        $0, -60(%rbp)
    sete        -60(%rbp)
    cmpl        $0, -60(%rbp)
    je          .Lmain.if.en.53
    movl        $16, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.53:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      non_zero
    .data
    .align      8
non_zero:
    .quad       4307583784117748259 # 9.9999999999999995e-21
    .globl      rounded_to_zero
    .data
    .align      8
rounded_to_zero:
    .quad       0 # 0
    .globl      one
    .data
    .align      8
one:
    .quad       4607182418800017408 # 1
    .globl      zero
    .data
    .align      8
zero:
    .quad       0 # 0
    .section    .note.GNU-stack,"",@progbits
