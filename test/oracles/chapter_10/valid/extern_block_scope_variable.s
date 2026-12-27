    .section    .text
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    movl        foo(%rip), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .data
    .globl      foo
    .align      4
foo:
    .long       3
    .section    .note.GNU-stack,"",@progbits
