.model small
.stack 100h

.data
    prompt1 db 'Enter first number (-128 to 127): $'
    prompt2 db 'Enter second number: $'
    msg_result db 'Result: $'
    msg_overflow db 0dh, 0ah, 'ERROR: Overflow detected by INT 4!', 0dh, 0ah, '$'
    old_int4_seg dw 0
    old_int4_off dw 0
    overflow_flag db 0

.code
main proc
    mov ax, @data
    mov ds, ax
    
    call save_int4
    call set_int4
    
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
    
    mov overflow_flag, 0
    
    mov al, bl
    add al, cl
    into
    
    cmp overflow_flag, 1
    je overflow_occurred
    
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
    call restore_int4
    
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

save_int4 proc
    push ax
    push bx
    push es
    
    mov ah, 35h
    mov al, 04h
    int 21h
    
    mov old_int4_seg, es
    mov old_int4_off, bx
    
    pop es
    pop bx
    pop ax
    ret
save_int4 endp

set_int4 proc
    push ax
    push dx
    push ds
    
    mov ax, cs
    mov ds, ax
    lea dx, overflow_isr
    mov ah, 25h
    mov al, 04h
    int 21h
    
    pop ds
    pop dx
    pop ax
    ret
set_int4 endp

restore_int4 proc
    push ax
    push dx
    push ds
    
    mov dx, old_int4_off
    mov ax, old_int4_seg
    mov ds, ax
    mov ah, 25h
    mov al, 04h
    int 21h
    
    pop ds
    pop dx
    pop ax
    ret
restore_int4 endp

overflow_isr proc
    push ax
    push ds
    
    mov ax, @data
    mov ds, ax
    
    mov overflow_flag, 1
    
    pop ds
    pop ax
    iret
overflow_isr endp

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
