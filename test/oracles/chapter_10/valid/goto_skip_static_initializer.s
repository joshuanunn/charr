    .section    .text
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    movl        x.1(%rip), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .data
    .align      4
x.1:
    .long       10
    .section    .note.GNU-stack,"",@progbits
