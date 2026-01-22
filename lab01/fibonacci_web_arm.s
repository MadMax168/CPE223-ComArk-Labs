fibonacci:
        push    rbp
        mov     rbp, rsp
        mov     DWORD PTR [rbp-36], edi
        cmp     DWORD PTR [rbp-36], 0
        jg      .L2
        mov     eax, 0
        jmp     .L3
.L2:
        cmp     DWORD PTR [rbp-36], 1
        jne     .L4
        mov     eax, 1
        jmp     .L3
.L4:
        mov     QWORD PTR [rbp-8], 0
        mov     QWORD PTR [rbp-16], 1
        mov     QWORD PTR [rbp-24], 0
        mov     DWORD PTR [rbp-28], 2
        jmp     .L5
.L6:
        mov     rdx, QWORD PTR [rbp-8]
        mov     rax, QWORD PTR [rbp-16]
        add     rax, rdx
        mov     QWORD PTR [rbp-24], rax
        mov     rax, QWORD PTR [rbp-16]
        mov     QWORD PTR [rbp-8], rax
        mov     rax, QWORD PTR [rbp-24]
        mov     QWORD PTR [rbp-16], rax
        add     DWORD PTR [rbp-28], 1
.L5:
        mov     eax, DWORD PTR [rbp-28]
        cmp     eax, DWORD PTR [rbp-36]
        jle     .L6
        mov     rax, QWORD PTR [rbp-24]
.L3:
        pop     rbp
        ret
.LC0:
        .string "The %dth Fibonacci number is: %lu\n"
main:
        push    rbp
        mov     rbp, rsp
        sub     rsp, 16
        mov     DWORD PTR [rbp-4], 44
        mov     eax, DWORD PTR [rbp-4]
        mov     edi, eax
        call    fibonacci
        mov     rdx, rax
        mov     eax, DWORD PTR [rbp-4]
        mov     esi, eax
        mov     edi, OFFSET FLAT:.LC0
        mov     eax, 0
        call    printf
        mov     eax, 0
        leave
        ret