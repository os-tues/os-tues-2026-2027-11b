bits 16
org 0x7c00

    jmp 0:start
start:
    cli
    xor ax, ax
    mov ds, ax
    mov ss, ax
    mov sp, 0x7c00
    cld
    sti
    mov si, message
print:
    lodsb
    test al, al
    jz halt
    mov ah, 0x0e
    mov bx, 0x0007
    int 0x10
    jmp print
halt:
    cli
    hlt
    jmp halt

message: db 'Hello from booo0asm!', 0

times 510 - ($ - $$) db 0
dw 0xaa55
