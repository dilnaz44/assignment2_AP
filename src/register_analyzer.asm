section .data
value_a dq 100
value_b dq 250
value_c dq 500
byte_data db 0x3A
word_data dw 0x1234

numbers dq 10, 20, 30, 40, 50

direct_res dq 0
indirect_res dq 0
indexed_res dq 0
second_elmt dq 0
third_elmt dq 0
fifth_elmt dq 0

bit_a db 0x3C
bit_b db 0x0F

res_and db 0
res_or db 0
res_xor db 0
res_not db 0


section .text
global main
main:
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD
    
    mov rbx, 0x10
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    mov rax, [numbers]
    mov [direct_res], rax

    lea rbx, [numbers]

    mov rax, [rbx]
    mov [indirect_res], rax

    mov rcx, 2

    mov rax, [rbx + rcx*8]
    mov [indexed_res], rax

    mov rax, [numbers + 8]
    mov [second_elmt], rax

    mov rax, [numbers + 16]
    mov [third_elmt], rax

    mov rax, [numbers + 32]
    mov [fifth_elmt], rax
    
    mov rax, 25
    sub rax, 25
    mov ax, 3
    sub ax, 5
    mov al, 127
    add al, 1
    
    mov al, [bit_a]
    and al, [bit_b]
    mov [res_and], al

    mov al, [bit_a]
    or al, [bit_b]
    mov [res_or], al

    mov al, [bit_a]
    xor al, [bit_b]
    mov [res_xor], al

    mov al, [bit_a]
    not al
    mov [res_not], al

    xor eax, eax
    ret

