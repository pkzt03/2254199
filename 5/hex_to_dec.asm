.model small
.stack 100h

.data
    prompt db 'Input hex (1-2 digits): $'
    result db '00000', 0dh, 0ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 09h
    lea dx, prompt
    int 21h
    
    call read_hex
    
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    call print_decimal
    
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

read_hex proc
    push bx
    push cx
    
    mov bx, 0
    mov cx, 0
    
read_loop:
    mov ah, 01h
    int 21h
    
    cmp al, 0dh
    je read_done
    
    cmp al, '0'
    jb read_loop
    cmp al, '9'
    jbe is_digit
    
    cmp al, 'A'
    jb check_lower
    cmp al, 'F'
    jbe is_upper
    jmp check_lower
    
is_digit:
    sub al, '0'
    jmp add_digit
    
is_upper:
    sub al, 'A'
    add al, 10
    jmp add_digit
    
check_lower:
    cmp al, 'a'
    jb read_loop
    cmp al, 'f'
    ja read_loop
    sub al, 'a'
    add al, 10
    
add_digit:
    mov cl, al
    shl bx, 4
    add bx, cx
    jmp read_loop
    
read_done:
    mov ax, bx
    
    pop cx
    pop bx
    ret
read_hex endp

print_decimal proc
    push ax
    push bx
    push cx
    push dx
    
    mov bx, 10
    mov cx, 0
    
divide_loop:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne divide_loop
    
print_loop:
    pop dx
    add dl, 30h
    mov ah, 02h
    int 21h
    loop print_loop
    
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    pop dx
    pop cx
    pop bx
    pop ax
    ret
print_decimal endp

end main
