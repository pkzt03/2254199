; HelloWorld程序 - DOS MASM汇编
; 使用DOS中断输出Hello World

.model small
.stack 100h

.data
    msg db 'HelloWorld', 0dh, 0ah, '$'  ; 消息字符串，以'$'结尾

.code
main proc
    ; 初始化数据段
    mov ax, @data
    mov ds, ax
    
    ; 显示字符串
    ; INT 21h, AH=09h - 输出字符串
    mov ah, 09h          ; 功能号：显示字符串
    lea dx, msg          ; DS:DX指向字符串
    int 21h              ; 调用DOS中断
    
    ; 退出程序
    mov ah, 4ch          ; 功能号：终止程序
    mov al, 0            ; 返回码
    int 21h              ; 调用DOS中断
main endp

end main
