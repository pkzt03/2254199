.model small
.stack 100h

.data
    welcome db 'Advanced Keyboard Test', 0Dh, 0Ah
            db 'Press keys to see them displayed', 0Dh, 0Ah
            db 'Hold Shift key to exit', 0Dh, 0Ah
            db '------------------------', 0Dh, 0Ah, '$'
    
    char_info db 'Char: '
    char_display db ' ', ' ASCII: '
    ascii_hex db '00h', ' Scan: '
    scan_hex db '00h', 0Dh, 0Ah, '$'
    
    exit_msg db 0Dh, 0Ah, 'Shift detected - Exiting...', 0Dh, 0Ah, '$'
    
    hex_table db '0123456789ABCDEF'

.code
main proc
    mov ax, @data
    mov ds, ax
    
    ; 显示欢迎信息
    mov dx, offset welcome
    mov ah, 09h
    int 21h
    
main_loop:
    ; 先检查键盘状态标志
    mov ah, 2
    int 16h
    
    ; 测试Shift键是否按下
    test al, 03h          ; 测试bit 0和bit 1
    jnz shift_detected
    
    ; 检查是否有按键
    mov ah, 1             ; INT 16h AH=1: 检查键盘缓冲区
    int 16h
    jz main_loop          ; ZF=1表示没有按键，继续循环
    
    ; 读取按键
    mov ah, 0
    int 16h
    
    ; 保存按键信息
    push ax               ; AH=扫描码, AL=ASCII码
    
    ; 显示字符本身 (如果可显示)
    cmp al, 32
    jb skip_char_display
    cmp al, 126
    ja skip_char_display
    
    ; 使用INT 10h显示字符
    mov bl, 0Fh           ; 亮白色
    mov bh, 0
    mov ah, 0Eh
    int 10h
    
skip_char_display:
    ; 显示详细信息
    pop ax
    push ax
    
    ; 转换ASCII码为十六进制字符串
    mov bx, offset ascii_hex
    call byte_to_hex
    
    pop ax
    mov al, ah            ; 获取扫描码
    mov bx, offset scan_hex
    call byte_to_hex
    
    ; 显示信息字符串
    mov dx, offset char_info
    mov ah, 09h
    int 21h
    
    jmp main_loop

shift_detected:
    ; 显示退出信息
    mov dx, offset exit_msg
    mov ah, 09h
    int 21h
    
    ; 等待一下再退出
    mov cx, 0FFFFh
delay_loop:
    loop delay_loop
    
    ; 退出程序
    mov ax, 4C00h
    int 21h

main endp

; 子程序: 将AL中的字节转换为十六进制字符串
; 输入: AL=字节值, BX=目标字符串地址
; 输出: [BX]和[BX+1]存储十六进制字符
byte_to_hex proc
    push ax
    push bx
    push cx
    push si
    
    mov si, offset hex_table
    mov cl, al            ; 保存原值
    
    ; 高4位
    shr al, 4
    and al, 0Fh
    xlat                  ; AL = [DS:SI+AL]
    mov [bx], al
    
    ; 低4位
    mov al, cl
    and al, 0Fh
    xlat
    mov [bx+1], al
    
    pop si
    pop cx
    pop bx
    pop ax
    ret
byte_to_hex endp

end main
