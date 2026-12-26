    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       .Lconst.double.0(%rip), %xmm0
    movsd       .Lconst.double.1(%rip), %xmm1
    movsd       .Lconst.double.2(%rip), %xmm2
    movsd       .Lconst.double.3(%rip), %xmm3
    movsd       .Lconst.double.4(%rip), %xmm4
    movsd       .Lconst.double.5(%rip), %xmm5
    movsd       .Lconst.double.6(%rip), %xmm6
    movsd       .Lconst.double.7(%rip), %xmm7
    call        check_arguments@PLT
    movl        %eax, -4(%rbp)
    movl        -4(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      check_arguments
    .text
check_arguments:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $96, %rsp
    movsd       %xmm0, -8(%rbp)
    movsd       %xmm1, -16(%rbp)
    movsd       %xmm2, -24(%rbp)
    movsd       %xmm3, -32(%rbp)
    movsd       %xmm4, -40(%rbp)
    movsd       %xmm5, -48(%rbp)
    movsd       %xmm6, -56(%rbp)
    movsd       %xmm7, -64(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -68(%rbp)
    setne       -68(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -68(%rbp)
    cmpl        $0, -68(%rbp)
    je          .Lcheck_arguments.if.en.1
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.1:
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -72(%rbp)
    setne       -72(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -72(%rbp)
    cmpl        $0, -72(%rbp)
    je          .Lcheck_arguments.if.en.3
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.3:
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -76(%rbp)
    setne       -76(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -76(%rbp)
    cmpl        $0, -76(%rbp)
    je          .Lcheck_arguments.if.en.5
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.5:
    movsd       -32(%rbp), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -80(%rbp)
    setne       -80(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -80(%rbp)
    cmpl        $0, -80(%rbp)
    je          .Lcheck_arguments.if.en.7
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.7:
    movsd       -40(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -84(%rbp)
    setne       -84(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -84(%rbp)
    cmpl        $0, -84(%rbp)
    je          .Lcheck_arguments.if.en.10
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.10:
    movsd       -48(%rbp), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -88(%rbp)
    setne       -88(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -88(%rbp)
    cmpl        $0, -88(%rbp)
    je          .Lcheck_arguments.if.en.13
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.13:
    movsd       -56(%rbp), %xmm15
    comisd      .Lconst.double.6(%rip), %xmm15
    movl        $0, -92(%rbp)
    setne       -92(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -92(%rbp)
    cmpl        $0, -92(%rbp)
    je          .Lcheck_arguments.if.en.16
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.16:
    movsd       -64(%rbp), %xmm15
    comisd      .Lconst.double.7(%rip), %xmm15
    movl        $0, -96(%rbp)
    setne       -96(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -96(%rbp)
    cmpl        $0, -96(%rbp)
    je          .Lcheck_arguments.if.en.19
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.19:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4607182418800017408 # 1
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4611686018427387904 # 2
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4613937818241073152 # 3
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4616189618054758400 # 4
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       -4616189618054758400 # -1
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       -4611686018427387904 # -2
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       -4609434218613702656 # -3
    .section .rodata
    .align      8
.Lconst.double.7:
    .quad       -4607182418800017408 # -4
    .section    .note.GNU-stack,"",@progbits
