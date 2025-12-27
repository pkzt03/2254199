/*
 * 计算1+2+...+n的和并输出
 * 可选：用户输入n，或者默认计算到100
 */
#include <stdio.h>

// 方法1：使用循环计算
int sum_with_loop(int n) {
    int sum = 0;
    for (int i = 1; i <= n; i++) {
        sum += i;
    }
    return sum;
}

// 方法2：使用公式 n*(n+1)/2
int sum_with_formula(int n) {
    return n * (n + 1) / 2;
}

// 演示结果存放在不同位置
void demonstrate_storage() {
    printf("=== 演示：结果存放在不同位置 ===\n\n");
    
    // 1. 结果在局部变量（栈中）
    int sum_on_stack = sum_with_loop(100);
    printf("1. 结果在栈中（局部变量）: %d\n", sum_on_stack);
    
    // 2. 结果在静态变量（数据段）
    static int sum_in_data_segment = 0;
    sum_in_data_segment = sum_with_loop(100);
    printf("2. 结果在数据段（静态变量）: %d\n", sum_in_data_segment);
    
    // 3. 结果在动态分配的内存（堆中）
    int *sum_on_heap = (int*)malloc(sizeof(int));
    *sum_on_heap = sum_with_loop(100);
    printf("3. 结果在堆中（动态分配）: %d\n", *sum_on_heap);
    free(sum_on_heap);
    
    printf("\n");
}

// 基本版本：输出sum和5050
void basic_version() {
    printf("=== 基本版本：计算1+2+...+100 ===\n");
    printf("sum\n");
    printf("%d\n\n", sum_with_loop(100));
}

// 增强版本：用户输入
void enhanced_version() {
    int n;
    printf("=== 增强版本：用户输入 ===\n");
    printf("Enter a number (1-100): ");
    
    if (scanf("%d", &n) != 1) {
        printf("Invalid input!\n");
        return;
    }
    
    if (n < 1 || n > 100) {
        printf("Number must be between 1 and 100!\n");
        return;
    }
    
    printf("sum\n");
    printf("%d\n\n", sum_with_loop(n));
}

int main() {
    // 1. 基本版本
    basic_version();
    
    // 2. 演示不同存储位置
    demonstrate_storage();
    
    // 3. 增强版本（用户输入）
    enhanced_version();
    
    // 4. 对比循环和公式两种方法
    printf("=== 验证：循环 vs 公式 ===\n");
    printf("循环方法: %d\n", sum_with_loop(100));
    printf("公式方法: %d\n", sum_with_formula(100));
    
    return 0;
}
