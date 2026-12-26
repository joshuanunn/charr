    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $80, %rsp
    movsd       fifty_fourE4(%rip), %xmm15
    comisd      fifty_fiveE5(%rip), %xmm15
    movl        $0, -4(%rbp)
    seta        -4(%rbp)
    cmpl        $0, -4(%rbp)
    je          .Lmain.if.en.1
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.1:
    movsd       four(%rip), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -8(%rbp)
    seta        -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.3
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.3:
    movsd       .Lconst.double.1(%rip), %xmm15
    comisd      tiny(%rip), %xmm15
    movl        $0, -12(%rbp)
    setae       -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.5
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.5:
    movsd       fifty_fourE4(%rip), %xmm15
    comisd      fifty_fiveE5(%rip), %xmm15
    movl        $0, -16(%rbp)
    setae       -16(%rbp)
    cmpl        $0, -16(%rbp)
    je          .Lmain.if.en.7
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.7:
    movsd       tiny(%rip), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -20(%rbp)
    sete        -20(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.9
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.9:
    movsd       point_one(%rip), %xmm15
    comisd      point_one(%rip), %xmm15
    movl        $0, -24(%rbp)
    setne       -24(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -24(%rbp)
    cmpl        $0, -24(%rbp)
    je          .Lmain.if.en.11
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.11:
    movsd       tiny(%rip), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -28(%rbp)
    seta        -28(%rbp)
    cmpl        $0, -28(%rbp)
    movl        $0, -32(%rbp)
    sete        -32(%rbp)
    cmpl        $0, -32(%rbp)
    je          .Lmain.if.en.14
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.14:
    movsd       four(%rip), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -36(%rbp)
    seta        -36(%rbp)
    cmpl        $0, -36(%rbp)
    movl        $0, -40(%rbp)
    sete        -40(%rbp)
    cmpl        $0, -40(%rbp)
    je          .Lmain.if.en.18
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.18:
    movsd       tiny(%rip), %xmm15
    comisd      tiny(%rip), %xmm15
    movl        $0, -44(%rbp)
    setae       -44(%rbp)
    cmpl        $0, -44(%rbp)
    movl        $0, -48(%rbp)
    sete        -48(%rbp)
    cmpl        $0, -48(%rbp)
    je          .Lmain.if.en.21
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.21:
    movsd       fifty_fiveE5(%rip), %xmm15
    comisd      fifty_fiveE5(%rip), %xmm15
    movl        $0, -52(%rbp)
    setae       -52(%rbp)
    cmpl        $0, -52(%rbp)
    movl        $0, -56(%rbp)
    sete        -56(%rbp)
    cmpl        $0, -56(%rbp)
    je          .Lmain.if.en.24
    movl        $10, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.24:
    movsd       .Lconst.double.4(%rip), %xmm15
    comisd      point_one(%rip), %xmm15
    movl        $0, -60(%rbp)
    sete        -60(%rbp)
    movl        $0, %eax
    setnp       %al
    andl        %eax, -60(%rbp)
    cmpl        $0, -60(%rbp)
    movl        $0, -64(%rbp)
    sete        -64(%rbp)
    cmpl        $0, -64(%rbp)
    je          .Lmain.if.en.27
    movl        $11, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.27:
    movsd       tiny(%rip), %xmm15
    comisd      .Lconst.double.5(%rip), %xmm15
    movl        $0, -68(%rbp)
    setne       -68(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -68(%rbp)
    cmpl        $0, -68(%rbp)
    movl        $0, -72(%rbp)
    sete        -72(%rbp)
    cmpl        $0, -72(%rbp)
    je          .Lmain.if.en.30
    movl        $12, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.30:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      four
    .data
    .align      8
four:
    .quad       4616189618054758400 # 4
    .globl      fifty_fiveE5
    .data
    .align      8
fifty_fiveE5:
    .quad       4707663591006797824 # 5500000
    .globl      point_one
    .data
    .align      8
point_one:
    .quad       4591870180066957722 # 0.10000000000000001
    .globl      fifty_fourE4
    .data
    .align      8
fifty_fourE4:
    .quad       4692885776772366336 # 540000
    .globl      tiny
    .data
    .align      8
tiny:
    .quad       4541027782865676529 # 4.0000000000000003e-05
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4616189618054758400 # 4
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       0 # 0
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4527516983983565041 # 5.0000000000000004e-06
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       -4682344253989099279 # -4.0000000000000003e-05
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4591870180066957722 # 0.10000000000000001
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       4539475662290099561 # 3.0000000000000001e-05
    .section    .note.GNU-stack,"",@progbits
