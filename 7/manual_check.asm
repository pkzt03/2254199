.model small
.stack 100h

.data
    prompt1 db 'Enter first number (-128 to 127): $'
    prompt2 db 'Enter second number: $'
    msg_result db 'Result: $'
    msg_overflow db 0dh, 0ah, 'ERROR: Overflow (checked manually)!', 0dh, 0ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 09h
    lea dx, prompt1
    int 21h
    
    call read_signed
    mov bl, al
    
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    mov ah, 09h
    lea dx, prompt2
    int 21h
    
    call read_signed
    mov cl, al
    
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    mov al, bl
    add al, cl
    
    pushf
    pop dx
    test dx, 0800h
    jnz overflow_occurred
    
    mov ah, 09h
    lea dx, msg_result
    int 21h
    
    call print_signed
    jmp exit_program
    
overflow_occurred:
    mov ah, 09h
    lea dx, msg_overflow
    int 21h
    
exit_program:
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

read_signed proc
    push bx
    push cx
    push dx
    
    mov bx, 0
    mov cl, 0
    
    mov ah, 01h
    int 21h
    
    cmp al, '-'
    jne check_plus
    mov cl, 1
    jmp read_digits
    
check_plus:
    cmp al, '+'
    je read_digits
    cmp al, '0'
    jb read_done
    cmp al, '9'
    ja read_done
    sub al, '0'
    mov bl, al
    
read_digits:
    mov ah, 01h
    int 21h
    
    cmp al, 0dh
    je read_done
    
    cmp al, '0'
    jb read_digits
    cmp al, '9'
    ja read_digits
    
    sub al, '0'
    push ax
    mov al, bl
    mov dl, 10
    mul dl
    mov bl, al
    pop ax
    add bl, al
    jmp read_digits
    
read_done:
    mov al, bl
    cmp cl, 1
    jne positive
    neg al
    
positive:
    pop dx
    pop cx
    pop bx
    ret
read_signed endp

print_signed proc
    push ax
    push bx
    push cx
    push dx
    
    test al, 80h
    jz print_positive
    
    mov dl, '-'
    mov ah, 02h
    int 21h
    
    neg al
    
print_positive:
    mov bl, al
    mov ah, 0
    mov cl, 10
    div cl
    
    cmp al, 0
    je print_ones
    
    push ax
    mov dl, al
    add dl, 30h
    mov ah, 02h
    int 21h
    pop ax
    
print_ones:
    mov dl, ah
    add dl, 30h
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
print_signed endp

end main
