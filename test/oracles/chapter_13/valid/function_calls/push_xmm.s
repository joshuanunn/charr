    .globl      callee
    .text
callee:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $144, %rsp
    movsd       %xmm0, -8(%rbp)
    movsd       %xmm1, -16(%rbp)
    movsd       %xmm2, -24(%rbp)
    movsd       %xmm3, -32(%rbp)
    movsd       %xmm4, -40(%rbp)
    movsd       %xmm5, -48(%rbp)
    movsd       %xmm6, -56(%rbp)
    movsd       %xmm7, -64(%rbp)
    movsd       16(%rbp), %xmm14
    movsd       %xmm14, -72(%rbp)
    movsd       24(%rbp), %xmm14
    movsd       %xmm14, -80(%rbp)
    movsd       32(%rbp), %xmm14
    movsd       %xmm14, -88(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -92(%rbp)
    setne       -92(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -92(%rbp)
    cmpl        $0, -92(%rbp)
    je          .Lcallee.if.en.1
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.1:
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -96(%rbp)
    setne       -96(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -96(%rbp)
    cmpl        $0, -96(%rbp)
    je          .Lcallee.if.en.3
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.3:
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -100(%rbp)
    setne       -100(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -100(%rbp)
    cmpl        $0, -100(%rbp)
    je          .Lcallee.if.en.5
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.5:
    movsd       -32(%rbp), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -104(%rbp)
    setne       -104(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -104(%rbp)
    cmpl        $0, -104(%rbp)
    je          .Lcallee.if.en.7
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.7:
    movsd       -40(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -108(%rbp)
    setne       -108(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -108(%rbp)
    cmpl        $0, -108(%rbp)
    je          .Lcallee.if.en.9
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.9:
    movsd       -48(%rbp), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -112(%rbp)
    setne       -112(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -112(%rbp)
    cmpl        $0, -112(%rbp)
    je          .Lcallee.if.en.11
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.11:
    movsd       -56(%rbp), %xmm15
    comisd      .Lconst.double.6(%rip), %xmm15
    movl        $0, -116(%rbp)
    setne       -116(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -116(%rbp)
    cmpl        $0, -116(%rbp)
    je          .Lcallee.if.en.13
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.13:
    movsd       -64(%rbp), %xmm15
    comisd      .Lconst.double.7(%rip), %xmm15
    movl        $0, -120(%rbp)
    setne       -120(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -120(%rbp)
    cmpl        $0, -120(%rbp)
    je          .Lcallee.if.en.15
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.15:
    movsd       -72(%rbp), %xmm15
    comisd      .Lconst.double.8(%rip), %xmm15
    movl        $0, -124(%rbp)
    setne       -124(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -124(%rbp)
    cmpl        $0, -124(%rbp)
    je          .Lcallee.if.en.17
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.17:
    movsd       -80(%rbp), %xmm15
    comisd      .Lconst.double.9(%rip), %xmm15
    movl        $0, -128(%rbp)
    setne       -128(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -128(%rbp)
    cmpl        $0, -128(%rbp)
    je          .Lcallee.if.en.19
    movl        $10, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.19:
    movsd       -88(%rbp), %xmm15
    comisd      .Lconst.double.10(%rip), %xmm15
    movl        $0, -132(%rbp)
    setne       -132(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -132(%rbp)
    cmpl        $0, -132(%rbp)
    je          .Lcallee.if.en.21
    movl        $11, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lcallee.if.en.21:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      target
    .text
target:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $112, %rsp
    movl        %edi, -4(%rbp)
    movl        %esi, -8(%rbp)
    movl        %edx, -12(%rbp)
    movl        %ecx, -16(%rbp)
    movl        %r8d, -20(%rbp)
    cvtsi2sdl   -20(%rbp), %xmm15
    movsd       %xmm15, -32(%rbp)
    movsd       -32(%rbp), %xmm14
    movsd       %xmm14, -40(%rbp)
    movsd       -40(%rbp), %xmm15
    addsd       .Lconst.double.1(%rip), %xmm15
    movsd       %xmm15, -40(%rbp)
    cvtsi2sdl   -16(%rbp), %xmm15
    movsd       %xmm15, -48(%rbp)
    movsd       -48(%rbp), %xmm14
    movsd       %xmm14, -56(%rbp)
    movsd       -56(%rbp), %xmm15
    addsd       .Lconst.double.3(%rip), %xmm15
    movsd       %xmm15, -56(%rbp)
    cvtsi2sdl   -12(%rbp), %xmm15
    movsd       %xmm15, -64(%rbp)
    movsd       -64(%rbp), %xmm14
    movsd       %xmm14, -72(%rbp)
    movsd       -72(%rbp), %xmm15
    addsd       .Lconst.double.5(%rip), %xmm15
    movsd       %xmm15, -72(%rbp)
    cvtsi2sdl   -8(%rbp), %xmm15
    movsd       %xmm15, -80(%rbp)
    movsd       -80(%rbp), %xmm14
    movsd       %xmm14, -88(%rbp)
    movsd       -88(%rbp), %xmm15
    addsd       .Lconst.double.7(%rip), %xmm15
    movsd       %xmm15, -88(%rbp)
    cvtsi2sdl   -4(%rbp), %xmm15
    movsd       %xmm15, -96(%rbp)
    movsd       -96(%rbp), %xmm14
    movsd       %xmm14, -104(%rbp)
    movsd       -104(%rbp), %xmm15
    addsd       .Lconst.double.9(%rip), %xmm15
    movsd       %xmm15, -104(%rbp)
    subq        $8, %rsp
    movsd       .Lconst.double.0(%rip), %xmm0
    movsd       .Lconst.double.1(%rip), %xmm1
    movsd       .Lconst.double.2(%rip), %xmm2
    movsd       .Lconst.double.3(%rip), %xmm3
    movsd       .Lconst.double.4(%rip), %xmm4
    movsd       .Lconst.double.5(%rip), %xmm5
    movsd       -40(%rbp), %xmm6
    movsd       -56(%rbp), %xmm7
    pushq       -104(%rbp)
    pushq       -88(%rbp)
    pushq       -72(%rbp)
    call        callee@PLT
    addq        $32, %rsp
    movl        %eax, -108(%rbp)
    movl        -108(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        $1, %edi
    movl        $2, %esi
    movl        $3, %edx
    movl        $4, %ecx
    movl        $5, %r8d
    call        target@PLT
    movl        %eax, -4(%rbp)
    movl        -4(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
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
    .quad       4611686018427387904 # 2
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4613937818241073152 # 3
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4616189618054758400 # 4
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       4617315517961601024 # 5
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       4618441417868443648 # 6
    .section .rodata
    .align      8
.Lconst.double.7:
    .quad       4619567317775286272 # 7
    .section .rodata
    .align      8
.Lconst.double.8:
    .quad       4620693217682128896 # 8
    .section .rodata
    .align      8
.Lconst.double.9:
    .quad       4621256167635550208 # 9
    .section .rodata
    .align      8
.Lconst.double.10:
    .quad       4621819117588971520 # 10
    .section    .note.GNU-stack,"",@progbits
