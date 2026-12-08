%include "io64.inc"     

section .data
    number dd 25
    
section .bss
    result resd 1

section .text           
    global main         
    
main:
    mov eax, [number]
    mov [result], eax
    
    xor eax, eax
    ret