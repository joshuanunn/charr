    .section    .text
    .globl      increment_counter
increment_counter:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        counter(%rip), %r10d
    movl        %r10d, -4(%rbp)
    addl        $1, -4(%rbp)
    movl        -4(%rbp), %r10d
    movl        %r10d, counter(%rip)
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      target
target:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
.Lloop.st.1:
    call        increment_counter@PLT
    movl        %eax, -4(%rbp)
    cmpl        $5, counter(%rip)
    movl        $0, -8(%rbp)
    setl        -8(%rbp)
    cmpl        $0, -8(%rbp)
    jne         .Lloop.st.1
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    call        target@PLT
    movl        %eax, -4(%rbp)
    cmpl        $3, -4(%rbp)
    movl        $0, -8(%rbp)
    setne       -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.2
    movl        $1, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.2:
    cmpl        $5, counter(%rip)
    movl        $0, -12(%rbp)
    setne       -12(%rbp)
    cmpl        $0, -12(%rbp)
    je          .Lmain.if.en.4
    movl        $2, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.4:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .bss
    .globl      counter
    .align      4
counter:
    .zero       4
    .section    .note.GNU-stack,"",@progbits
