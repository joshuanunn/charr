    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $32, %rsp
    movsd       .Lconst.double.0(%rip), %xmm0
    movsd       .Lconst.double.1(%rip), %xmm1
    movsd       .Lconst.double.2(%rip), %xmm2
    call        fma@PLT
    movsd       %xmm0, -8(%rbp)
    movl        $5, %edi
    movsd       .Lconst.double.3(%rip), %xmm0
    call        ldexp@PLT
    movsd       %xmm0, -16(%rbp)
    movsd       -8(%rbp), %xmm15
    comisd      .Lconst.double.4(%rip), %xmm15
    movl        $0, -20(%rbp)
    setne       -20(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.3
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.3:
    movsd       -16(%rbp), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -24(%rbp)
    setne       -24(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -24(%rbp)
    cmpl        $0, -24(%rbp)
    je          .Lmain.if.en.5
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.5:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4617315517961601024 # 5
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4936209963552724370 # 1e+22
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4705844345939427328 # 4000000
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       5728655265632406216 # 9.1999999999999994e+74
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4946409255702973175 # 5.0000000000000004e+22
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       5751173263769258696 # 2.9439999999999998e+76
    .section    .note.GNU-stack,"",@progbits
