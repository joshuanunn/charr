    .section    .text
    .globl      main
main:
    pushq       %rbp
    movq        %rsp, %rbp
    subq        $16, %rsp
    cvttsd2sil  glob(%rip), %r11d
    movl        %r11d, -4(%rbp)
    cmpl        $3, -4(%rbp)
    movl        $0, -8(%rbp)
    setne       -8(%rbp)
    cmpl        $0, -8(%rbp)
    je          .Lmain.if.en.10
    movl        $3, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
.Lmain.if.en.10:
    movl        $0, %eax
    movq        %rbp, %rsp
    popq        %rbp
    ret
    .section    .data
    .globl      glob
    .align      8
glob:
    .quad       4613937818241073152 # 3
    .section    .note.GNU-stack,"",@progbits
