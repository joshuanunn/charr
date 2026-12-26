    .globl      return_static_variable
    .text
return_static_variable:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       d.0(%rip), %xmm14
    movsd       %xmm14, -8(%rbp)
    movsd       d.0(%rip), %xmm14
    movsd       %xmm14, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    addsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm14
    movsd       %xmm14, d.0(%rip)
    movsd       -8(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $48, %rsp
    call        return_static_variable@PLT
    movsd       %xmm0, -8(%rbp)
    call        return_static_variable@PLT
    movsd       %xmm0, -16(%rbp)
    call        return_static_variable@PLT
    movsd       %xmm0, -24(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -28(%rbp)
    setne       -28(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.4
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.4:
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -32(%rbp)
    setne       -32(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -32(%rbp)
    cmpl        $0, -32(%rbp)
    je          .Lmain.if.en.6
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.6:
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -36(%rbp)
    setne       -36(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -36(%rbp)
    cmpl        $0, -36(%rbp)
    je          .Lmain.if.en.8
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.8:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .data
    .align      8
d.0:
    .quad       4602678819172646912 # 0.5
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4607182418800017408 # 1
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4602678819172646912 # 0.5
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4609434218613702656 # 1.5
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4612811918334230528 # 2.5
    .section    .note.GNU-stack,"",@progbits
