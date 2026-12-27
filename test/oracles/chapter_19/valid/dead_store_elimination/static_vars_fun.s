    .section    .text
    .globl      get_x
get_x:
    pushq       %rbp
    movq        %rsp, %rbp
    movl        x(%rip), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    movl        $5, x(%rip)
    call        get_x@PLT
    movl        %eax, -4(%rbp)
    movl        $10, x(%rip)
    movl        -4(%rbp), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .data
    .globl      x
    .align      4
x:
    .long       100
    .section    .note.GNU-stack,"",@progbits
