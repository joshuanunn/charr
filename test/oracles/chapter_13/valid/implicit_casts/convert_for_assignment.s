    .globl      check_args
    .text
check_args:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movq        %rdi, -8(%rbp)
    movsd       %xmm0, -16(%rbp)
    cmpq        $2, -8(%rbp)
    movl        $0, -20(%rbp)
    sete        -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lcheck_args.and.fl.5
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -24(%rbp)
    sete        -24(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -24(%rbp)
    cmpl        $0, -24(%rbp)
    je          .Lcheck_args.and.fl.5
    movl        $1, -28(%rbp)
    jmp         .Lcheck_args.and.en.6
.Lcheck_args.and.fl.5:
    movl        $0, -28(%rbp)
.Lcheck_args.and.en.6:
    movl        -28(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      return_double
    .text
return_double:
    pushq       %rbp
    movq        %rsp, %rbp
    movsd       .Lconst.double.1(%rip), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      check_assignment
    .text
check_assignment:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       %xmm0, -8(%rbp)
    cvttsd2sil  -8(%rbp), %r11d
    movl        %r11d, -12(%rbp)
    cmpl        $4, -12(%rbp)
    movl        $0, -16(%rbp)
    sete        -16(%rbp)
    movl        -16(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movq        $2, %rdi
    movsd       .Lconst.double.0(%rip), %xmm0
    call        check_args@PLT
    movl        %eax, -4(%rbp)
    cmpl        $0, -4(%rbp)
    movl        $0, -8(%rbp)
    sete        -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.5
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.5:
    call        return_double@PLT
    movsd       %xmm0, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -20(%rbp)
    setne       -20(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.8
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.8:
    movsd       .Lconst.double.2(%rip), %xmm0
    call        check_assignment@PLT
    movl        %eax, -24(%rbp)
    cmpl        $0, -24(%rbp)
    movl        $0, -28(%rbp)
    sete        -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.11
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.11:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       -4604930618986332160 # -6
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4895412794951729152 # 1.8446744073709552e+19
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4617202927970916762 # 4.9000000000000004
    .section    .note.GNU-stack,"",@progbits
