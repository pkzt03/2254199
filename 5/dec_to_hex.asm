.model small
.stack 100h

.data
    prompt db 'Input decimal (0-255): $'
    result db '00h', 0dh, 0ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 09h
    lea dx, prompt
    int 21h
    
    call read_decimal
    
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    call print_hex
    
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

read_decimal proc
    push bx
    push cx
    
    mov bx, 0
    
read_loop:
    mov ah, 01h
    int 21h
    
    cmp al, 0dh
    je read_done
    
    cmp al, '0'
    jb read_loop
    cmp al, '9'
    ja read_loop
    
    sub al, '0'
    mov cl, al
    mov ax, bx
    mov dx, 10
    mul dx
    mov bx, ax
    mov ch, 0
    add bx, cx
    jmp read_loop
    
read_done:
    mov ax, bx
    
    pop cx
    pop bx
    ret
read_decimal endp

print_hex proc
    push ax
    push bx
    push cx
    push dx
    
    mov bx, ax
    mov cl, 4
    shr bx, cl
    
    cmp bl, 0
    je print_low
    
    mov dl, bl
    cmp dl, 10
    jb digit1
    add dl, 7
digit1:
    add dl, 30h
    mov ah, 02h
    int 21h
    
print_low:
    mov bx, ax
    and bl, 0fh
    mov dl, bl
    cmp dl, 10
    jb digit2
    add dl, 7
digit2:
    add dl, 30h
    mov ah, 02h
    int 21h
    
    mov dl, 'h'
    mov ah, 02h
    int 21h
    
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
print_hex endp

end main
