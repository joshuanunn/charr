    .globl      main
    .text
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $48, %rsp
    movsd       d1(%rip), %xmm15
    comisd      .Lconst.double.0(%rip), %xmm15
    movl        $0, -4(%rbp)
    setne       -4(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -4(%rbp)
    cmpl        $0, -4(%rbp)
    je          .Lmain.if.en.1
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.1:
    movsd       d2(%rip), %xmm15
    comisd      .Lconst.double.1(%rip), %xmm15
    movl        $0, -8(%rbp)
    setne       -8(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.3
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.3:
    movsd       d3(%rip), %xmm15
    comisd      .Lconst.double.2(%rip), %xmm15
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.5
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.5:
    movsd       d4(%rip), %xmm15
    comisd      d3(%rip), %xmm15
    movl        $0, -16(%rbp)
    setne       -16(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -16(%rbp)
    cmpl        $0, -16(%rbp)
    je          .Lmain.if.en.7
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.7:
    movsd       d5(%rip), %xmm15
    comisd      .Lconst.double.3(%rip), %xmm15
    movl        $0, -20(%rbp)
    setne       -20(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -20(%rbp)
    cmpl        $0, -20(%rbp)
    je          .Lmain.if.en.9
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.9:
    movsd       d6(%rip), %xmm15
    comisd      d3(%rip), %xmm15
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
    movsd       d7(%rip), %xmm15
    comisd      d5(%rip), %xmm15
    movl        $0, -28(%rbp)
    setne       -28(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -28(%rbp)
    cmpl        $0, -28(%rbp)
    je          .Lmain.if.en.13
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.13:
    xorpd       %xmm0, %xmm0
    comisd      uninitialized(%rip), %xmm0
    jp          .Lasm.jz.nan.0
    je          .Lmain.if.en.14
.Lasm.jz.nan.0:
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.14:
    cmpl        $4, i(%rip)
    movl        $0, -32(%rbp)
    setne       -32(%rbp)
    cmpl        $0, -32(%rbp)
    je          .Lmain.if.en.16
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.16:
    cmpl        $-4, u(%rip)
    movl        $0, -36(%rbp)
    setne       -36(%rbp)
    cmpl        $0, -36(%rbp)
    je          .Lmain.if.en.18
    movl        $10, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.18:
    movq        $4611686018427389952, %r10
    cmpq        %r10, l(%rip)
    movl        $0, -40(%rbp)
    setne       -40(%rbp)
    cmpl        $0, -40(%rbp)
    je          .Lmain.if.en.20
    movl        $11, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.20:
    cmpq        $-2048, ul(%rip)
    movl        $0, -44(%rbp)
    setne       -44(%rbp)
    cmpl        $0, -44(%rbp)
    je          .Lmain.if.en.22
    movl        $12, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.22:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .data
    .align      4
i:
    .long       4
    .globl      ul
    .data
    .align      8
ul:
    .quad       18446744073709549568
    .globl      d4
    .data
    .align      8
d4:
    .quad       4886405595696988162 # 4.61168601842739e+18
    .globl      uninitialized
    .data
    .align      8
uninitialized:
    .quad       0 # 0
    .globl      d6
    .data
    .align      8
d6:
    .quad       4886405595696988162 # 4.61168601842739e+18
    .globl      d1
    .data
    .align      8
d1:
    .quad       4746794007244308480 # 2147483647
    .globl      d3
    .data
    .align      8
d3:
    .quad       4886405595696988162 # 4.61168601842739e+18
    .globl      d7
    .data
    .align      8
d7:
    .quad       4890909195324358656 # 9.2233720368547758e+18
    .globl      d2
    .data
    .align      8
d2:
    .quad       4751297606873776128 # 4294967295
    .globl      u
    .data
    .align      4
u:
    .long       4294967292
    .globl      l
    .data
    .align      8
l:
    .quad       4611686018427389952
    .globl      d5
    .data
    .align      8
d5:
    .quad       4890909195324358656 # 9.2233720368547758e+18
    .section .rodata
    .align      8
.Lconst.double.0:
    .quad       4746794007244308480 # 2147483647
    .section .rodata
    .align      8
.Lconst.double.1:
    .quad       4751297606873776128 # 4294967295
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4886405595696988162 # 4.61168601842739e+18
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4890909195324358656 # 9.2233720368547758e+18
    .section    .note.GNU-stack,"",@progbits
