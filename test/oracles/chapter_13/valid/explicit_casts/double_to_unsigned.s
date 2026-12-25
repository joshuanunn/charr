    .globl      double_to_uint
    .text
double_to_uint:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       %xmm0, -8(%rbp)
    cvttsd2siq  -8(%rbp), %rax
    movl        %eax, -12(%rbp)
    movl        -12(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      double_to_ulong
    .text
double_to_ulong:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movsd       %xmm0, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    jae         .Lasm.d2ul.oor.0
    cvttsd2siq  -8(%rbp), %r11
    movq        %r11, -16(%rbp)
    jmp         .Lasm.d2ul.end.1
.Lasm.d2ul.oor.0:
    movsd       -8(%rbp), %xmm1
    subsd       .Lconst.double.0(%rip), %xmm1
    cvttsd2siq  %xmm1, %r11
    movq        %r11, -16(%rbp)
    movq        $-9223372036854775808, %rax
    addq        %rax, -16(%rbp)
.Lasm.d2ul.end.1:
    movq        -16(%rbp), %rax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $64, %rsp
    movsd       .Lconst.double.1(%rip), %xmm0
    call        double_to_uint@PLT
    movl        %eax, -4(%rbp)
    cmpl        $10, -4(%rbp)
    movl        $0, -8(%rbp)
    setne       -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.2
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    movsd       .Lconst.double.2(%rip), %xmm0
    call        double_to_uint@PLT
    movl        %eax, -12(%rbp)
    movl        -12(%rbp), %r11d
    movq        %r11, -24(%rbp)
    movq        $2147483750, %r10
    cmpq        %r10, -24(%rbp)
    movl        $0, -28(%rbp)
    setne       -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.6
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.6:
    movsd       .Lconst.double.3(%rip), %xmm0
    call        double_to_ulong@PLT
    movq        %rax, -40(%rbp)
    movq        $34359738368, %r10
    cmpq        %r10, -40(%rbp)
    movl        $0, -44(%rbp)
    setne       -44(%rbp)
    cmpl        $0, -44(%rbp)
    je          .Lmain.if.en.9
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.9:
    movsd       .Lconst.double.4(%rip), %xmm0
    call        double_to_ulong@PLT
    movq        %rax, -56(%rbp)
    movq        $3458764513821589504, %r10
    cmpq        %r10, -56(%rbp)
    movl        $0, -60(%rbp)
    setne       -60(%rbp)
    cmpl        $0, -60(%rbp)
    je          .Lmain.if.en.12
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.12:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4890909195324358656 # 9.2233720368547758e+18
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4622325772547050701 # 10.9
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4746794007463460864 # 2147483750.5
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4764808405758050304 # 34359738368.5
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4884153795883304960 # 3.4587645138215895e+18
    .section    .note.GNU-stack,"",@progbits
