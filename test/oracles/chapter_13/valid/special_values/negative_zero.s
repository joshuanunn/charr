    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $80, %rsp
    movsd       zero(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    xorpd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.3
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.3:
    movsd       .Lconst.double.2(%rip), %xmm14
    movsd       %xmm14, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    divsd       -8(%rbp), %xmm15
    movsd       %xmm15, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -28(%rbp)
    setne       -28(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.8
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.8:
    movsd       .Lconst.double.4(%rip), %xmm14
    movsd       %xmm14, -40(%rbp)
    movsd       -40(%rbp), %xmm15
    divsd       -8(%rbp), %xmm15
    movsd       %xmm15, -40(%rbp)
    movsd       -40(%rbp), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -44(%rbp)
    setne       -44(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -44(%rbp)
    cmpl        $0, -44(%rbp)
    je          .Lmain.if.en.13
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.13:
    movl        $0, -48(%rbp)
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jp          .Lasm.jz.nan.0
    je          .Lmain.and.fl.15
.Lasm.jz.nan.0:
    movl        $1, -48(%rbp)
    jmp         .Lmain.and.en.16
.Lmain.and.fl.15:
.Lmain.and.en.16:
    cmpl        $0, -48(%rbp)
    je          .Lmain.if.en.17
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.17:
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jp          .Lasm.jz.nan.1
    je          .Lmain.if.en.18
.Lasm.jz.nan.1:
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.18:
    movsd       zero(%rip), %xmm15
    comisd      .Lconst.double.6(%rip), %xmm15
    movl        $0, -52(%rbp)
    setne       -52(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -52(%rbp)
    cmpl        $0, -52(%rbp)
    je          .Lmain.if.en.21
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.21:
    movsd       .Lconst.double.7(%rip), %xmm0
    movsd       .Lconst.double.6(%rip), %xmm1
    call        copysign@PLT
    movsd       %xmm0, -64(%rbp)
    movsd       .Lconst.double.8(%rip), %xmm0
    movsd       .Lconst.double.1(%rip), %xmm1
    call        copysign@PLT
    movsd       %xmm0, -72(%rbp)
    movsd       -64(%rbp), %xmm15
    comisd      .Lconst.double.9(%rip), %xmm15
    movl        $0, -76(%rbp)
    setne       -76(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -76(%rbp)
    cmpl        $0, -76(%rbp)
    je          .Lmain.if.en.28
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.28:
    movsd       -72(%rbp), %xmm15
    comisd      .Lconst.double.10(%rip), %xmm15
    movl        $0, -80(%rbp)
    setne       -80(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -80(%rbp)
    cmpl        $0, -80(%rbp)
    je          .Lmain.if.en.30
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.30:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      zero
    .data
    .align      8
zero:
    .quad       0 # 0
    .section .rodata
    .align      16
.Lconst.double.0:
    .quad       -9223372036854775808 # -0
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       0 # 0
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4607182418800017408 # 1
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       -4503599627370496 # -inf
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       -4601552919265804288 # -10
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       9218868437227405312 # inf
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       -9223372036854775808 # -0
    .section .rodata
    .align      8
.Lconst.double.7:
    .quad       4616189618054758400 # 4
    .section .rodata
    .align      8
.Lconst.double.8:
    .quad       -4606056518893174784 # -5
    .section .rodata
    .align      8
.Lconst.double.9:
    .quad       -4607182418800017408 # -4
    .section .rodata
    .align      8
.Lconst.double.10:
    .quad       4617315517961601024 # 5
    .section    .note.GNU-stack,"",@progbits
