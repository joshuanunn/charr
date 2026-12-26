    .globl      fun
    .text
fun:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $448, %rsp
    movl        %edi, -4(%rbp)
    movl        %esi, -8(%rbp)
    movl        %edx, -12(%rbp)
    movl        %ecx, -16(%rbp)
    movl        %r8d, -20(%rbp)
    movl        %r9d, -24(%rbp)
    movsd       %xmm0, -32(%rbp)
    movsd       %xmm1, -40(%rbp)
    movsd       %xmm2, -48(%rbp)
    movsd       %xmm3, -56(%rbp)
    movsd       %xmm4, -64(%rbp)
    movsd       %xmm5, -72(%rbp)
    movsd       %xmm6, -80(%rbp)
    movsd       %xmm7, -88(%rbp)
    movl        16(%rbp), %r10d
    movl        %r10d, -92(%rbp)
    movl        24(%rbp), %r10d
    movl        %r10d, -96(%rbp)
    movl        32(%rbp), %r10d
    movl        %r10d, -100(%rbp)
    movsd       40(%rbp), %xmm14
    movsd       %xmm14, -112(%rbp)
    cvtsi2sdl   -4(%rbp), %xmm15
    movsd       %xmm15, -120(%rbp)
    movsd       -120(%rbp), %xmm15
    comisd      -112(%rbp), %xmm15
    movl        $0, -124(%rbp)
    setne       -124(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -124(%rbp)
    cmpl        $0, -124(%rbp)
    je          .Lfun.if.en.2
    movl        -4(%rbp), %r10d
    movl        %r10d, -128(%rbp)
    addl        $1, -128(%rbp)
    movl        -8(%rbp), %r10d
    movl        %r10d, -132(%rbp)
    addl        $1, -132(%rbp)
    movl        -12(%rbp), %r10d
    movl        %r10d, -136(%rbp)
    addl        $1, -136(%rbp)
    movl        -16(%rbp), %r10d
    movl        %r10d, -140(%rbp)
    addl        $1, -140(%rbp)
    movl        -20(%rbp), %r10d
    movl        %r10d, -144(%rbp)
    addl        $1, -144(%rbp)
    movl        -24(%rbp), %r10d
    movl        %r10d, -148(%rbp)
    addl        $1, -148(%rbp)
    movl        -92(%rbp), %r10d
    movl        %r10d, -152(%rbp)
    addl        $1, -152(%rbp)
    movl        -96(%rbp), %r10d
    movl        %r10d, -156(%rbp)
    addl        $1, -156(%rbp)
    movl        -100(%rbp), %r10d
    movl        %r10d, -160(%rbp)
    addl        $1, -160(%rbp)
    movl        -128(%rbp), %edi
    movl        -132(%rbp), %esi
    movl        -136(%rbp), %edx
    movl        -140(%rbp), %ecx
    movl        -144(%rbp), %r8d
    movl        -148(%rbp), %r9d
    movsd       -32(%rbp), %xmm0
    movsd       -40(%rbp), %xmm1
    movsd       -48(%rbp), %xmm2
    movsd       -56(%rbp), %xmm3
    movsd       -64(%rbp), %xmm4
    movsd       -72(%rbp), %xmm5
    movsd       -80(%rbp), %xmm6
    movsd       -88(%rbp), %xmm7
    pushq       -112(%rbp)
    movl        -160(%rbp), %eax
    pushq       %rax
    movl        -156(%rbp), %eax
    pushq       %rax
    movl        -152(%rbp), %eax
    pushq       %rax
    call        fun@PLT
    addq        $32, %rsp
    movl        %eax, -164(%rbp)
    movsd       -32(%rbp), %xmm14
    movsd       %xmm14, -176(%rbp)
    movsd       -176(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -176(%rbp)
    movsd       -40(%rbp), %xmm14
    movsd       %xmm14, -184(%rbp)
    movsd       -184(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -184(%rbp)
    movsd       -48(%rbp), %xmm14
    movsd       %xmm14, -192(%rbp)
    movsd       -192(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -192(%rbp)
    movsd       -56(%rbp), %xmm14
    movsd       %xmm14, -200(%rbp)
    movsd       -200(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -200(%rbp)
    movsd       -64(%rbp), %xmm14
    movsd       %xmm14, -208(%rbp)
    movsd       -208(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -208(%rbp)
    movsd       -72(%rbp), %xmm14
    movsd       %xmm14, -216(%rbp)
    movsd       -216(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -216(%rbp)
    movsd       -80(%rbp), %xmm14
    movsd       %xmm14, -224(%rbp)
    movsd       -224(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -224(%rbp)
    movsd       -88(%rbp), %xmm14
    movsd       %xmm14, -232(%rbp)
    movsd       -232(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -232(%rbp)
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -240(%rbp)
    movsd       -240(%rbp), %xmm15
    subsd       .Lconst.double.0(%rip), %xmm15
    movsd       %xmm15, -240(%rbp)
    movl        -4(%rbp), %edi
    movl        -8(%rbp), %esi
    movl        -12(%rbp), %edx
    movl        -16(%rbp), %ecx
    movl        -20(%rbp), %r8d
    movl        -24(%rbp), %r9d
    movsd       -176(%rbp), %xmm0
    movsd       -184(%rbp), %xmm1
    movsd       -192(%rbp), %xmm2
    movsd       -200(%rbp), %xmm3
    movsd       -208(%rbp), %xmm4
    movsd       -216(%rbp), %xmm5
    movsd       -224(%rbp), %xmm6
    movsd       -232(%rbp), %xmm7
    pushq       -240(%rbp)
    movl        -100(%rbp), %eax
    pushq       %rax
    movl        -96(%rbp), %eax
    pushq       %rax
    movl        -92(%rbp), %eax
    pushq       %rax
    call        fun@PLT
    addq        $32, %rsp
    movl        %eax, -244(%rbp)
    cmpl        $0, -164(%rbp)
    je          .Lfun.if.en.32
    movl        -164(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.32:
    cmpl        $0, -244(%rbp)
    je          .Lfun.if.en.33
    movl        -244(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.33:
.Lfun.if.en.2:
    movl        -4(%rbp), %r10d
    movl        %r10d, -248(%rbp)
    addl        $2, -248(%rbp)
    movl        -248(%rbp), %r10d
    cmpl        %r10d, -8(%rbp)
    movl        $0, -252(%rbp)
    setne       -252(%rbp)
    cmpl        $0, -252(%rbp)
    je          .Lfun.if.en.36
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.36:
    movl        -4(%rbp), %r10d
    movl        %r10d, -256(%rbp)
    addl        $4, -256(%rbp)
    movl        -256(%rbp), %r10d
    cmpl        %r10d, -12(%rbp)
    movl        $0, -260(%rbp)
    setne       -260(%rbp)
    cmpl        $0, -260(%rbp)
    je          .Lfun.if.en.39
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.39:
    movl        -4(%rbp), %r10d
    movl        %r10d, -264(%rbp)
    addl        $6, -264(%rbp)
    movl        -264(%rbp), %r10d
    cmpl        %r10d, -16(%rbp)
    movl        $0, -268(%rbp)
    setne       -268(%rbp)
    cmpl        $0, -268(%rbp)
    je          .Lfun.if.en.42
    movl        $4, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.42:
    movl        -4(%rbp), %r10d
    movl        %r10d, -272(%rbp)
    addl        $8, -272(%rbp)
    movl        -272(%rbp), %r10d
    cmpl        %r10d, -20(%rbp)
    movl        $0, -276(%rbp)
    setne       -276(%rbp)
    cmpl        $0, -276(%rbp)
    je          .Lfun.if.en.45
    movl        $5, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.45:
    movl        -4(%rbp), %r10d
    movl        %r10d, -280(%rbp)
    addl        $10, -280(%rbp)
    movl        -280(%rbp), %r10d
    cmpl        %r10d, -24(%rbp)
    movl        $0, -284(%rbp)
    setne       -284(%rbp)
    cmpl        $0, -284(%rbp)
    je          .Lfun.if.en.48
    movl        $6, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.48:
    movl        -4(%rbp), %r10d
    movl        %r10d, -288(%rbp)
    addl        $12, -288(%rbp)
    movl        -288(%rbp), %r10d
    cmpl        %r10d, -92(%rbp)
    movl        $0, -292(%rbp)
    setne       -292(%rbp)
    cmpl        $0, -292(%rbp)
    je          .Lfun.if.en.51
    movl        $7, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.51:
    movl        -4(%rbp), %r10d
    movl        %r10d, -296(%rbp)
    addl        $14, -296(%rbp)
    movl        -296(%rbp), %r10d
    cmpl        %r10d, -96(%rbp)
    movl        $0, -300(%rbp)
    setne       -300(%rbp)
    cmpl        $0, -300(%rbp)
    je          .Lfun.if.en.54
    movl        $8, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.54:
    movl        -4(%rbp), %r10d
    movl        %r10d, -304(%rbp)
    addl        $16, -304(%rbp)
    movl        -304(%rbp), %r10d
    cmpl        %r10d, -100(%rbp)
    movl        $0, -308(%rbp)
    setne       -308(%rbp)
    cmpl        $0, -308(%rbp)
    je          .Lfun.if.en.57
    movl        $9, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.57:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -320(%rbp)
    movsd       -320(%rbp), %xmm15
    subsd       .Lconst.double.1(%rip), %xmm15
    movsd       %xmm15, -320(%rbp)
    movsd       -32(%rbp), %xmm15
    comisd      -320(%rbp), %xmm15
    movl        $0, -324(%rbp)
    setne       -324(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -324(%rbp)
    cmpl        $0, -324(%rbp)
    je          .Lfun.if.en.61
    movl        $11, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.61:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -336(%rbp)
    movsd       -336(%rbp), %xmm15
    subsd       .Lconst.double.2(%rip), %xmm15
    movsd       %xmm15, -336(%rbp)
    movsd       -40(%rbp), %xmm15
    comisd      -336(%rbp), %xmm15
    movl        $0, -340(%rbp)
    setne       -340(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -340(%rbp)
    cmpl        $0, -340(%rbp)
    je          .Lfun.if.en.65
    movl        $12, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.65:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -352(%rbp)
    movsd       -352(%rbp), %xmm15
    subsd       .Lconst.double.3(%rip), %xmm15
    movsd       %xmm15, -352(%rbp)
    movsd       -48(%rbp), %xmm15
    comisd      -352(%rbp), %xmm15
    movl        $0, -356(%rbp)
    setne       -356(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -356(%rbp)
    cmpl        $0, -356(%rbp)
    je          .Lfun.if.en.69
    movl        $13, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.69:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -368(%rbp)
    movsd       -368(%rbp), %xmm15
    subsd       .Lconst.double.4(%rip), %xmm15
    movsd       %xmm15, -368(%rbp)
    movsd       -56(%rbp), %xmm15
    comisd      -368(%rbp), %xmm15
    movl        $0, -372(%rbp)
    setne       -372(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -372(%rbp)
    cmpl        $0, -372(%rbp)
    je          .Lfun.if.en.73
    movl        $14, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.73:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -384(%rbp)
    movsd       -384(%rbp), %xmm15
    subsd       .Lconst.double.5(%rip), %xmm15
    movsd       %xmm15, -384(%rbp)
    movsd       -64(%rbp), %xmm15
    comisd      -384(%rbp), %xmm15
    movl        $0, -388(%rbp)
    setne       -388(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -388(%rbp)
    cmpl        $0, -388(%rbp)
    je          .Lfun.if.en.77
    movl        $15, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.77:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -400(%rbp)
    movsd       -400(%rbp), %xmm15
    subsd       .Lconst.double.6(%rip), %xmm15
    movsd       %xmm15, -400(%rbp)
    movsd       -72(%rbp), %xmm15
    comisd      -400(%rbp), %xmm15
    movl        $0, -404(%rbp)
    setne       -404(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -404(%rbp)
    cmpl        $0, -404(%rbp)
    je          .Lfun.if.en.81
    movl        $16, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.81:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -416(%rbp)
    movsd       -416(%rbp), %xmm15
    subsd       .Lconst.double.7(%rip), %xmm15
    movsd       %xmm15, -416(%rbp)
    movsd       -80(%rbp), %xmm15
    comisd      -416(%rbp), %xmm15
    movl        $0, -420(%rbp)
    setne       -420(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -420(%rbp)
    cmpl        $0, -420(%rbp)
    je          .Lfun.if.en.85
    movl        $17, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.85:
    movsd       -112(%rbp), %xmm14
    movsd       %xmm14, -432(%rbp)
    movsd       -432(%rbp), %xmm15
    subsd       .Lconst.double.8(%rip), %xmm15
    movsd       %xmm15, -432(%rbp)
    movsd       -88(%rbp), %xmm15
    comisd      -432(%rbp), %xmm15
    movl        $0, -436(%rbp)
    setne       -436(%rbp)
    movl        $0, %eax
    setp        %al
    orl         %eax, -436(%rbp)
    cmpl        $0, -436(%rbp)
    je          .Lfun.if.en.89
    movl        $18, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lfun.if.en.89:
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
    movl        $1, %edi
    movl        $3, %esi
    movl        $5, %edx
    movl        $7, %ecx
    movl        $9, %r8d
    movl        $11, %r9d
    movsd       .Lconst.double.8(%rip), %xmm0
    movsd       .Lconst.double.7(%rip), %xmm1
    movsd       .Lconst.double.6(%rip), %xmm2
    movsd       .Lconst.double.5(%rip), %xmm3
    movsd       .Lconst.double.4(%rip), %xmm4
    movsd       .Lconst.double.3(%rip), %xmm5
    movsd       .Lconst.double.2(%rip), %xmm6
    movsd       .Lconst.double.1(%rip), %xmm7
    pushq       .Lconst.double.9(%rip)
    pushq       $17
    pushq       $15
    pushq       $13
    call        fun@PLT
    addq        $32, %rsp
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
    .quad       4625196817309499392 # 16
    .section .rodata
    .align      8
.Lconst.double.2:
    .quad       4624070917402656768 # 14
    .section .rodata
    .align      8
.Lconst.double.3:
    .quad       4622945017495814144 # 12
    .section .rodata
    .align      8
.Lconst.double.4:
    .quad       4621819117588971520 # 10
    .section .rodata
    .align      8
.Lconst.double.5:
    .quad       4620693217682128896 # 8
    .section .rodata
    .align      8
.Lconst.double.6:
    .quad       4618441417868443648 # 6
    .section .rodata
    .align      8
.Lconst.double.7:
    .quad       4616189618054758400 # 4
    .section .rodata
    .align      8
.Lconst.double.8:
    .quad       4611686018427387904 # 2
    .section .rodata
    .align      8
.Lconst.double.9:
    .quad       4625759767262920704 # 18
    .section    .note.GNU-stack,"",@progbits
