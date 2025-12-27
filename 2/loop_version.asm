.model small
.stack 100h

.data
    msg db 'test', '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov cx, 26
    mov al, 61h
    mov bl, 0
    
L1:
    mov dl, al
    mov ah, 02h
    int 21h
    
    inc al
    inc bl
    
    cmp bl, 13
    jne L2
    
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    mov bl, 0
    
L2:
    loop L1
    
    cmp bl, 0
    je L3
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
L3:
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

end main
