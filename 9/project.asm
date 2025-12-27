#include <stdio.h>
#include <stdlib.h>

int global_var = 0;              // 全局变量，放在数据段

void func() {
    int local_var = 5;          // 局部变量，放在栈区
    printf("Local variable: %d\n", local_var);
}

int main() {
    static int static_var = 10;  // 静态变量，放在数据段
    int *dynamic_var = (int *)malloc(sizeof(int)); // 动态分配，放在堆区
    *dynamic_var = 20;           // 通过动态分配的内存存储值
    
    printf("Global variable: %d\n", global_var);
    printf("Static variable: %d\n", static_var);
    func();
    printf("Dynamic variable: %d\n", *dynamic_var);

    free(dynamic_var); // 释放动态分配的内存
    return 0;
}
