section .data
    message db "Hello World", 10
    length equ $ - message

section .text
    global _start

_start:
    mov rbx, 123

    ; Начало: работещ Hello World.
    ; Задача: променете програмата така, че да отпечатва числото от rbx.
    mov rax, 1
    mov rdi, 1
    mov rsi, message
    mov rdx, length
    syscall

    ; return 0
    mov rax, 60
    mov rdi, 0
    syscall
