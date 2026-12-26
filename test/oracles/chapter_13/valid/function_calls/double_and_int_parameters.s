    .globl      check_arguments
    .text
check_arguments:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $144, %rsp
    movl        %edi, -4(%rbp)
    movl        %esi, -8(%rbp)
    movl        %edx, -12(%rbp)
    movl        %ecx, -16(%rbp)
    movl        %r8d, -20(%rbp)
    movsd       %xmm0, -32(%rbp)
    movsd       %xmm1, -40(%rbp)
    movsd       %xmm2, -48(%rbp)
    movsd       %xmm3, -56(%rbp)
    movsd       %xmm4, -64(%rbp)
    movsd       %xmm5, -72(%rbp)
    movsd       %xmm6, -80(%rbp)
    movsd       %xmm7, -88(%rbp)
    movsd       -32(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -92(%rbp)
    setne       -92(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -92(%rbp)
    cmpl        $0, -92(%rbp)
    je          .Lcheck_arguments.if.en.1
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.1:
    movsd       -40(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -96(%rbp)
    setne       -96(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -96(%rbp)
    cmpl        $0, -96(%rbp)
    je          .Lcheck_arguments.if.en.3
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.3:
    movsd       -48(%rbp), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -100(%rbp)
    setne       -100(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -100(%rbp)
    cmpl        $0, -100(%rbp)
    je          .Lcheck_arguments.if.en.5
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.5:
    movsd       -56(%rbp), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -104(%rbp)
    setne       -104(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -104(%rbp)
    cmpl        $0, -104(%rbp)
    je          .Lcheck_arguments.if.en.7
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.7:
    movsd       -64(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -108(%rbp)
    setne       -108(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -108(%rbp)
    cmpl        $0, -108(%rbp)
    je          .Lcheck_arguments.if.en.9
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.9:
    movsd       -72(%rbp), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -112(%rbp)
    setne       -112(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -112(%rbp)
    cmpl        $0, -112(%rbp)
    je          .Lcheck_arguments.if.en.11
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.11:
    movsd       -80(%rbp), %xmm15
    comisd      .Lconst.double.6(%rip), %xmm15
    movl        $0, -116(%rbp)
    setne       -116(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -116(%rbp)
    cmpl        $0, -116(%rbp)
    je          .Lcheck_arguments.if.en.13
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.13:
    movsd       -88(%rbp), %xmm15
    comisd      .Lconst.double.7(%rip), %xmm15
    movl        $0, -120(%rbp)
    setne       -120(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -120(%rbp)
    cmpl        $0, -120(%rbp)
    je          .Lcheck_arguments.if.en.15
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.15:
    cmpl        $101, -4(%rbp)
    movl        $0, -124(%rbp)
    setne       -124(%rbp)
    cmpl        $0, -124(%rbp)
    je          .Lcheck_arguments.if.en.17
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.17:
    cmpl        $102, -8(%rbp)
    movl        $0, -128(%rbp)
    setne       -128(%rbp)
    cmpl        $0, -128(%rbp)
    je          .Lcheck_arguments.if.en.19
    movl        $10, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.19:
    cmpl        $103, -12(%rbp)
    movl        $0, -132(%rbp)
    setne       -132(%rbp)
    cmpl        $0, -132(%rbp)
    je          .Lcheck_arguments.if.en.21
    movl        $11, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.21:
    cmpl        $104, -16(%rbp)
    movl        $0, -136(%rbp)
    setne       -136(%rbp)
    cmpl        $0, -136(%rbp)
    je          .Lcheck_arguments.if.en.23
    movl        $12, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.23:
    cmpl        $105, -20(%rbp)
    movl        $0, -140(%rbp)
    setne       -140(%rbp)
    cmpl        $0, -140(%rbp)
    je          .Lcheck_arguments.if.en.25
    movl        $13, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcheck_arguments.if.en.25:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        $101, %edi
    movl        $102, %esi
    movl        $103, %edx
    movl        $104, %ecx
    movl        $105, %r8d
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
    .quad       4617315517961601024 # 5
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       4618441417868443648 # 6
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       4619567317775286272 # 7
    .section .rodata
    .align      8
.Lconst.double.7:
    .quad       4620693217682128896 # 8
    .section    .note.GNU-stack,"",@progbits
