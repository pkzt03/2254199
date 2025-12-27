section .data
    ; 数据存储：年份、收入和雇员人数
    years db 1975, 1976, 1977, 1978, 1979, 1980
    revenues dd 16, 22, 382, 1356, 2390, 8000
    employees dd 3, 7, 9, 13, 28, 38
    
    ; 格式化输出字符串
    format db "年份: %d, 收入: %d, 雇员: %d, 人均收入: %.2f", 10, 0
    
section .bss
    ; 用于存储计算的人均收入
    human_income resd 1

section .text
    extern printf         ; 引用 C 标准库的 printf
    global _start

_start:
    ; 初始化循环计数器
    mov ecx, 6           ; 要处理的年份数量（6年）

print_loop:
    ; 读取年份
    movzx eax, byte [years + ecx - 1]         ; 获取年份
    push eax                                 ; 压入年份

    ; 读取收入
    mov eax, [revenues + (ecx - 1) * 4]      ; 获取收入
    push eax                                 ; 压入收入

    ; 读取雇员
    mov eax, [employees + (ecx - 1) * 4]     ; 获取雇员数
    push eax                                 ; 压入雇员

    ; 计算人均收入
    ; 使用浮点寄存器进行计算
    fild dword [revenues + (ecx - 1) * 4]    ; 将收入推入浮点栈
    fld dword [employees + (ecx - 1) * 4]    ; 将雇员数推入浮点栈
    fdiv                                        ; 人均收入 = 收入 / 雇员
    fstp dword [human_income]                   ; 存储计算结果

    ; 调用 printf 打印结果
    push dword [human_income]                   ; 压入人均收入
    call printf                                 ; 调用 printf
    add esp, 4                                  ; 清理栈
    
    ; 清理栈
    add esp, 12                                 ; 清理年份、收入和雇员（各一个 dword）

    loop print_loop                             ; 处理下一年

    ; 结束程序
    mov eax, 1                                  ; 系统调用号 (sys_exit)
    xor ebx, ebx                                ; 返回值 0
    int 0x80
