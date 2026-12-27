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
    .align      4
foo:
    .long       4
    .section    .note.GNU-stack,"",@progbits
