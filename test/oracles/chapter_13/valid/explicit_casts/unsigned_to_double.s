    .globl      uint_to_double
    .text
uint_to_double:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        %edi, -4(%rbp)
    movl        -4(%rbp), %eax
    cvtsi2sdq   %rax, %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      ulong_to_double
    .text
ulong_to_double:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movq        %rdi, -8(%rbp)
    cmpq        $0, -8(%rbp)
    jl          .Lasm.ul2d.oor.0
    cvtsi2sdq   -8(%rbp), %xmm15
    movsd       %xmm15, -16(%rbp)
    jmp         .Lasm.ul2d.end.1
.Lasm.ul2d.oor.0:
    movq        -8(%rbp), %rax
    movq        %rax, %rdx
    shrq        $1, %rdx
    andq        $1, %rax
    orq         %rax, %rdx
    cvtsi2sdq   %rdx, %xmm15
    movsd       %xmm15, -16(%rbp)
    movsd       -16(%rbp), %xmm15
    addsd       -16(%rbp), %xmm15
    movsd       %xmm15, -16(%rbp)
.Lasm.ul2d.end.1:
    movsd       -16(%rbp), %xmm0
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $128, %rsp
    movl        $1000, %edi
    call        uint_to_double@PLT
    movsd       %xmm0, -8(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.2
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    movl        $-96, %edi
    call        uint_to_double@PLT
    movsd       %xmm0, -24(%rbp)
    movsd       -24(%rbp), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -28(%rbp)
    setne       -28(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.5
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.5:
    movq        $138512825844, %rdi
    call        ulong_to_double@PLT
    movsd       %xmm0, -40(%rbp)
    movsd       -40(%rbp), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -44(%rbp)
    setne       -44(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -44(%rbp)
    cmpl        $0, -44(%rbp)
    je          .Lmain.if.en.8
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.8:
    movq        $-8223372036854775800, %rdi
    call        ulong_to_double@PLT
    movsd       %xmm0, -56(%rbp)
    movsd       -56(%rbp), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -60(%rbp)
    setne       -60(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -60(%rbp)
    cmpl        $0, -60(%rbp)
    je          .Lmain.if.en.11
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.11:
    movq        $-9223372036854774784, %rdi
    call        ulong_to_double@PLT
    movsd       %xmm0, -72(%rbp)
    movsd       -72(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -76(%rbp)
    setne       -76(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -76(%rbp)
    cmpl        $0, -76(%rbp)
    je          .Lmain.if.en.14
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.14:
    movq        $-9223372036854774783, %rdi
    call        ulong_to_double@PLT
    movsd       %xmm0, -88(%rbp)
    movsd       -88(%rbp), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -92(%rbp)
    setne       -92(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -92(%rbp)
    cmpl        $0, -92(%rbp)
    je          .Lmain.if.en.17
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.17:
    movq        $-9223372036854774785, %rdi
    call        ulong_to_double@PLT
    movsd       %xmm0, -104(%rbp)
    movsd       -104(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -108(%rbp)
    setne       -108(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -108(%rbp)
    cmpl        $0, -108(%rbp)
    je          .Lmain.if.en.20
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.20:
    movq        $-9223372036854774786, %rdi
    call        ulong_to_double@PLT
    movsd       %xmm0, -120(%rbp)
    movsd       -120(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -124(%rbp)
    setne       -124(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -124(%rbp)
    cmpl        $0, -124(%rbp)
    je          .Lmain.if.en.23
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.23:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4652007308841189376 # 1000
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4751297606674546688 # 4294967200
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4773850793662611456 # 138512825844
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4891397476574358656 # 1.0223372036854776e+19
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4890909195324358656 # 9.2233720368547758e+18
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       4890909195324358657 # 9.2233720368547779e+18
    .section    .note.GNU-stack,"",@progbits
