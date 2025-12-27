.model small
.stack 100h

.data
    msg1 db 'sum', 0dh, 0ah, '$'
    result db '5050', 0dh, 0ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    ; 输出"sum"
    mov ah, 09h
    lea dx, msg1
    int 21h
    
    ; 计算1+2+...+100
    ; 方法1：结果放在寄存器中
    mov cx, 100
    mov ax, 0
    mov bx, 1
    
sum_loop:
    add ax, bx
    inc bx
    loop sum_loop
    ; 此时AX=5050 (结果在寄存器中)
    
    ; 方法2：结果放在数据段中
    mov sum_data, ax
    
    ; 方法3：结果放在栈中
    push ax
    
    ; 从栈中取出结果
    pop ax
    
    ; 输出"5050"
    mov ah, 09h
    lea dx, result
    int 21h
    
    ; 退出程序
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

.data
    sum_data dw 0

end main
