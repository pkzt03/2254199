.model small
.stack 100h

.data
    msg db '1*1=1', 0dh, 0ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    mov ah, 09h
    lea dx, msg
    int 21h
    
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

end main
