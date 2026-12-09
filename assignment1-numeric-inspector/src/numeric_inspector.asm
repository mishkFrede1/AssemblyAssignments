%include "io64.inc"     

section .data
    ; Part A
    byte_value db 0x2A
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    
    MULTIPLIER equ 3
    
section .bss
    first_copy resq 1
    second_copy resq 1
    
    add_result resq 1 
    sub_result resq 1 
    mult_result resq 1 
    div_quotient resq 1 
    div_remainder resq 1 
    signed_result resq 1 

section .text           
    global main         
    
main:
    mov rbp, rsp; for correct debugging
    movzx rax, byte [byte_value]
    movzx rbx, word [word_value]
    
    mov ecx, [dword_value]
    mov rdx, [qword_value]
    
    mov rsi, [first_number]
    mov rdi, [second_number]
    
    
    ; Part C
    mov rax, [first_number]
    mov [first_copy], rax
    mov rax, [second_number]
    mov [second_copy], rax
    
    mov rax, [first_number]
    mov rbx, [first_copy] 
    cmp rax, rbx
    jne values_different
    
    
    ; Addition: 125 + 8 = 133
    mov rax, [first_number]
    add rax, [second_number]
    mov [add_result], rax
    
    
    ; Substraction: 125 - 8 = 117
    mov rax, [first_number]
    sub rax, [second_number]
    mov [sub_result], rax
    
    
    ; Multiplication: 125 * 8 = 1000
    mov rax, [first_number]
    imul rax, [second_number]
    mov [mult_result], rax
    
    
    ; Division: 125 \ 8 = quotient 15, remainder 5
    mov rax, [first_number]
    xor rdx, rdx
    mov rbx, [second_number]
    div rbx
    mov [div_quotient], rax
    mov [div_remainder], rbx
    
    
    ; Signed addition: -37 + 8 = -29
    mov rax, [signed_number]
    add rax, [second_number]
    mov [signed_result], rax
    

    xor eax, eax
    ret
    
    
values_different:
    mov eax, 1 ; Error code 1
    ret