section .data
    message db "Hello World", 10

section .text
    global _start

print:
    mov rbx, 0
cycle:
    mov rax, 1
    mov rdi, 1 
    mov rsi, message
    mov rdx, 12
    syscall

    inc rbx
    cmp rbx, 5
    jnz cycle
    
    ret


_start:
    call print

    ; return 0
    mov rax, 60
    mov rdi, 0
    syscall

