.model small
.stack 100h

.data
    welcome db 'Press any key (Shift to exit)...', 0Dh, 0Ah, '$'
    exit_msg db 0Dh, 0Ah, 'Shift key pressed. Program terminated.', 0Dh, 0Ah, '$'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    ; 显示欢迎信息
    mov dx, offset welcome
    mov ah, 09h
    int 21h
    
main_loop:
    ; INT 16h AH=0: 等待并读取按键
    ; 返回: AH=扫描码, AL=ASCII码
    mov ah, 0
    int 16h
    
    ; 保存按键信息
    push ax
    
    ; 检查是否按下Shift键
    ; INT 16h AH=2: 获取键盘状态标志
    ; 返回: AL=状态字节
    ; Bit 0 = 右Shift, Bit 1 = 左Shift
    mov ah, 2
    int 16h
    
    ; 测试Shift键 (bit 0 或 bit 1)
    ; AL & 00000011b = 测试右Shift和左Shift
    test al, 03h
    jnz shift_pressed
    
    ; 恢复按键信息
    pop ax
    
    ; 检查是否是可显示字符 (ASCII >= 32)
    cmp al, 32
    jb main_loop          ; 如果是控制字符，跳过显示
    
    ; INT 10h AH=0Eh: Teletype输出
    ; AL=字符, BH=页号, BL=前景色
    mov ah, 0Eh
    mov bh, 0             ; 页号0
    mov bl, 07h           ; 白色
    int 10h
    
    jmp main_loop

shift_pressed:
    ; 清理堆栈
    pop ax
    
    ; 显示退出信息
    mov dx, offset exit_msg
    mov ah, 09h
    int 21h
    
    ; 退出程序
    mov ax, 4C00h
    int 21h

main endp
end main
