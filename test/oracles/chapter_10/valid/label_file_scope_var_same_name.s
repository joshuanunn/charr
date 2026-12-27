    .section    .text
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    movl        x(%rip), %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .bss
    .globl      x
    .align      4
x:
    .zero       4
    .section    .note.GNU-stack,"",@progbits
