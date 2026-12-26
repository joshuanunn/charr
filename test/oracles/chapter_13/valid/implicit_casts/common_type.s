    .globl      lt
    .text
lt:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movq        %rdi, -8(%rbp)
    movsd       %xmm0, -16(%rbp)
    cvtsi2sdq   -8(%rbp), %xmm15
    movsd       %xmm15, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    comisd      -16(%rbp), %xmm15
    movl        $0, -28(%rbp)
    seta        -28(%rbp)
    movl        -28(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      tern_double_flag
    .text
tern_double_flag:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movsd       %xmm0, -8(%rbp)
    xorpd       %xmm0, %xmm0
    comisd      -8(%rbp), %xmm0
    jp          .Lasm.jz.nan.0
    je          .Ltern_double_flag.cond.el.2
.Lasm.jz.nan.0:
    movq        $-30, -16(%rbp)
    jmp         .Ltern_double_flag.cond.en.1
.Ltern_double_flag.cond.el.2:
    movq        $10, -16(%rbp)
.Ltern_double_flag.cond.en.1:
    cmpq        $0, -16(%rbp)
    jl          .Lasm.ul2d.oor.1
    cvtsi2sdq   -16(%rbp), %xmm15
    movsd       %xmm15, -24(%rbp)
    jmp         .Lasm.ul2d.end.2
.Lasm.ul2d.oor.1:
    movq        -16(%rbp), %rax
    movq        %rax, %rdx
    shrq        $1, %rdx
    andq        $1, %rax
    orq         %rax, %rdx
    cvtsi2sdq   %rdx, %xmm15
    movsd       %xmm15, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    addsd       -24(%rbp), %xmm15
    movsd       %xmm15, -24(%rbp)
.Lasm.ul2d.end.2:
    movsd       -24(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      tern_double_result
    .text
tern_double_result:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        %edi, -4(%rbp)
    cmpl        $0, -4(%rbp)
    je          .Ltern_double_result.cond.el.2
    movsd       .Lconst.double.0(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
    jmp         .Ltern_double_result.cond.en.1
.Ltern_double_result.cond.el.2:
    movsd       .Lconst.double.1(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
.Ltern_double_result.cond.en.1:
    movsd       -16(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      multiply
    .text
multiply:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    cvtsi2sdl   ten(%rip), %xmm15
    movsd       %xmm15, -8(%rbp)
    movsd       .Lconst.double.2(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    mulsd       -8(%rbp), %xmm15
    movsd       %xmm15, -16(%rbp)
    cvttsd2sil  -16(%rbp), %r11d
    movl        %r11d, -20(%rbp)
    cmpl        $107, -20(%rbp)
    movl        $0, -24(%rbp)
    sete        -24(%rbp)
    movl        -24(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $80, %rsp
    movq        $-9007199254751227, %rdi
    movsd       .Lconst.double.3(%rip), %xmm0
    call        lt@PLT
    movl        %eax, -4(%rbp)
    cmpl        $0, -4(%rbp)
    je          .Lmain.if.en.3
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.3:
    movsd       .Lconst.double.4(%rip), %xmm0
    call        tern_double_flag@PLT
    movsd       %xmm0, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -20(%rbp)
    setne       -20(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.6
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.6:
    movsd       .Lconst.double.6(%rip), %xmm0
    call        tern_double_flag@PLT
    movsd       %xmm0, -32(%rbp)
    movsd       -32(%rbp), %xmm15
    comisd      .Lconst.double.7(%rip), %xmm15
    movl        $0, -36(%rbp)
    setne       -36(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -36(%rbp)
    cmpl        $0, -36(%rbp)
    je          .Lmain.if.en.9
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.9:
    movl        $1, %edi
    call        tern_double_result@PLT
    movsd       %xmm0, -48(%rbp)
    movsd       -48(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -52(%rbp)
    setne       -52(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -52(%rbp)
    cmpl        $0, -52(%rbp)
    je          .Lmain.if.en.12
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.12:
    movl        $0, %edi
    call        tern_double_result@PLT
    movsd       %xmm0, -64(%rbp)
    movsd       -64(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -68(%rbp)
    setne       -68(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -68(%rbp)
    cmpl        $0, -68(%rbp)
    je          .Lmain.if.en.15
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.15:
    call        multiply@PLT
    movl        %eax, -72(%rbp)
    cmpl        $0, -72(%rbp)
    movl        $0, -76(%rbp)
    sete        -76(%rbp)
    cmpl        $0, -76(%rbp)
    je          .Lmain.if.en.18
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.18:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      ten
    .data
    .align      4
ten:
    .long       10
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4617315517961601024 # 5
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4890909195324358657 # 9.2233720368547779e+18
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4622241330054037504 # 10.75
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       -4377498837804116994 # -9007199254751228
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4626322717216342016 # 20
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       4895412794951729152 # 1.8446744073709552e+19
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       0 # 0
    .section .rodata
    .align      8
.Lconst.double.7:
    .quad       4621819117588971520 # 10
    .section    .note.GNU-stack,"",@progbits
