.model small
.stack 100h

.data
    result_str db '00000', 0dh, 0ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    ; 读取用户输入的数字
    call read_number
    
    ; 将数字转换为字符串
    call number_to_string
    
    ; 换行
    mov dl, 0dh
    mov ah, 02h
    int 21h
    mov dl, 0ah
    mov ah, 02h
    int 21h
    
    ; 输出结果
    mov ah, 09h
    lea dx, result_str
    int 21h
    
    ; 退出程序
    mov ah, 4ch
    mov al, 0
    int 21h
main endp

; 读取用户输入的数字（返回值在AX中）
read_number proc
    push bx
    push cx
    push dx
    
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
    
    pop dx
    pop cx
    pop bx
    ret
read_number endp

; 将AX中的数字转换为字符串（存储在result_str中）
number_to_string proc
    push ax
    push bx
    push cx
    push dx
    
    mov bx, 10
    mov cx, 0
    lea si, result_str
    add si, 4
    
convert_loop:
    mov dx, 0
    div bx
    add dl, '0'
    mov [si], dl
    dec si
    inc cx
    cmp ax, 0
    jne convert_loop
    
    ; 填充前导空格为'0'或空格
    mov bx, 5
    sub bx, cx
    lea si, result_str
    
fill_loop:
    cmp bx, 0
    je fill_done
    mov byte ptr [si], ' '
    inc si
    dec bx
    jmp fill_loop
    
fill_done:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
number_to_string endp

end main
