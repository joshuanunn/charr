    .section    .text
    .globl      callee
callee:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        $1, %eax
    cdq
    movl        $0, %r10d
    idivl       %r10d
    movl        %eax, -4(%rbp)
    movl        -4(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      target
target:
    pushq       %rbp
    movq        %rsp, %rbp
    movl        $10, %eax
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
    movl        -4(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .note.GNU-stack,"",@progbits
