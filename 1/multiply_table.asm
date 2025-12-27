.model small
.stack 100h

.data
    result db '00', '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ch, 1
    
L1:
    mov cl, 1
    
L2:
    mov al, cl
    mov bl, ch
    call multiply
    
    mov dl, ' '
    mov ah, 02h
    int 21h
    mov dl, ' '
    int 21h
    
    inc cl
    cmp cl, ch
    jbe L2
    
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    inc ch
    cmp ch, 9
    jbe L1
    
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

multiply proc
    push ax
    push bx
    
    mov dl, al
    add dl, 30h
    mov ah, 02h
    int 21h
    
    mov dl, 2ah
    mov ah, 02h
    int 21h
    
    mov dl, bl
    add dl, 30h
    mov ah, 02h
    int 21h
    
    mov dl, 3dh
    mov ah, 02h
    int 21h
    
    pop bx
    pop ax
    
    mul bl
    
    mov bx, ax
    mov al, bl
    mov ah, 0
    mov cl, 10
    div cl
    
    cmp al, 0
    je L3
    push ax
    mov dl, al
    add dl, 30h
    mov ah, 02h
    int 21h
    pop ax
    
L3:
    mov dl, ah
    add dl, 30h
    mov ah, 02h
    int 21h
    
    ret
multiply endp

end main
