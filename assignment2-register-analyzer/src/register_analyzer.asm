section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234
    
    
    numbers dq 10, 20, 30, 40, 50
    first_direct dq 0
    first_indirect dq 0
    second_value dq 0
    third_value dq 0
    fifth_value dq 0
    indexed_value dq 0

section .text

global main

main:
    mov rbp, rsp; for correct debugging
    
    ; part A1
    mov rax, [rel value_a]
    mov rbx, [rel value_b]
    mov rcx, [rel value_c]
    mov al, [rel byte_data]
    mov dx, [rel word_data]
    
    ; part A2
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD
    
    
    ; part B1
    mov rax, rbx
    
    mov rcx, 100
    mov rdx, 0x1234
    
    ; part B2
    
    
    
    
    
    
    
    
    
    xor rax, rax
    ret