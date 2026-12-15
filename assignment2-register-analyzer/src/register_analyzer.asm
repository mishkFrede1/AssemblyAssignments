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
    
    
    bit_a db 0x3C
    bit_b db 0x0F
    and_result db 0
    or_result db 0
    xor_result db 0
    not_result db 0
    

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
    
    ; part B1
    mov rax, 0x123456789ABCDEF0
    check_rax:
    mov al, 0x55
    check_rax2:
    mov ax, 0x1122
    check_rax3:
    mov eax, 0xAABBCCDD
    check_rax4:
    
    
    ; part A2
    mov rax, rbx
    
    mov rcx, 100
    mov rdx, 0x1234
    
    ; part B2
    mov rax, [rel numbers]
    mov [rel first_direct], rax
    
    lea rbx, [rel numbers]
    mov rax, [rbx]
    mov [first_indirect], rax
    
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [rel indexed_value], rax
    
    mov rax, [rbx + 8]
    mov [rel second_value], rax
    mov rax, [rbx + 16]
    mov [rel third_value], rax
    mov rax, [rbx + 32]
    mov [rel fifth_value], rax
    
    
    ; part A3
    mov rax, 25
    sub rax, 25
    check_zf:
    
    ; part B3 C3
    mov ax, 3
    sub ax, 5
    check_cf_sf:    
    
    ; part D3
    mov al, 127
    add al, 1
    check_of:
    
    
    ; part A4
    mov al, [bit_a]
    and al, [bit_b]
    mov [rel and_result], al
    
    ; part B4
    mov al, [bit_a]
    or al, [rel bit_b]
    mov [rel or_result], al
   
   
    ; part C4
    mov al, [bit_a]
    xor al, [rel bit_b]
    mov [rel xor_result], al
    
    ; part D4
    mov al, [bit_a]
    not al
    mov [rel not_result], al
    
    
    
    
    
    
    
    
    
    
    
    
    xor rax, rax
    ret