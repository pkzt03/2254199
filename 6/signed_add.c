/*
 * 有符号数加法运算 - 溢出检测
 * 实现8位有符号整数加法，检测并报告溢出
 */
#include <stdio.h>
#include <limits.h>
#include <stdbool.h>

// 检测有符号加法溢出的函数
bool check_overflow_add(int a, int b, int result) {
    // 溢出条件：
    // 1. 两个正数相加得到负数（正溢出）
    // 2. 两个负数相加得到正数（负溢出）
    if (a > 0 && b > 0 && result < 0) {
        return true;  // 正溢出
    }
    if (a < 0 && b < 0 && result >= 0) {
        return true;  // 负溢出
    }
    return false;
}

// 8位有符号加法（模拟汇编）
void signed_add_8bit(signed char a, signed char b) {
    printf("\n=== 8-bit Signed Addition ===\n");
    printf("First number: %d\n", a);
    printf("Second number: %d\n", b);
    
    // 执行加法
    signed char result = a + b;
    
    // 检查溢出（使用标志位逻辑）
    bool overflow = check_overflow_add(a, b, result);
    
    if (overflow) {
        printf("ERROR: Overflow!\n");
        printf("Expected result would be: %d (out of range)\n", (int)a + (int)b);
    } else {
        printf("Result: %d\n", result);
    }
    
    // 显示二进制表示
    printf("\nBinary representation:\n");
    printf("  %d = ", a);
    for (int i = 7; i >= 0; i--) {
        printf("%d", (a >> i) & 1);
    }
    printf("\n+ %d = ", b);
    for (int i = 7; i >= 0; i--) {
        printf("%d", (b >> i) & 1);
    }
    printf("\n= %d = ", result);
    for (int i = 7; i >= 0; i--) {
        printf("%d", (result >> i) & 1);
    }
    printf(" %s\n", overflow ? "(OVERFLOW)" : "");
}

// 使用编译器内建函数检测溢出（更可靠）
void signed_add_builtin(int a, int b) {
    printf("\n=== Using Compiler Builtin ===\n");
    printf("First number: %d\n", a);
    printf("Second number: %d\n", b);
    
    int result;
    // GCC提供的溢出检测内建函数
    #ifdef __GNUC__
    if (__builtin_add_overflow(a, b, &result)) {
        printf("ERROR: Overflow detected by compiler!\n");
    } else {
        printf("Result: %d\n", result);
    }
    #else
    // 手动检查
    if (check_overflow_add(a, b, a + b)) {
        printf("ERROR: Overflow!\n");
    } else {
        result = a + b;
        printf("Result: %d\n", result);
    }
    #endif
}

// 交互式输入版本
void interactive_mode() {
    int num1, num2;
    
    printf("\n=== Interactive Mode ===\n");
    printf("Enter first number (-128 to 127): ");
    scanf("%d", &num1);
    
    printf("Enter second number (-128 to 127): ");
    scanf("%d", &num2);
    
    // 限制在8位有符号范围内
    if (num1 < -128 || num1 > 127 || num2 < -128 || num2 > 127) {
        printf("Error: Numbers must be in range -128 to 127\n");
        return;
    }
    
    signed_add_8bit((signed char)num1, (signed char)num2);
}

// 测试用例
void run_test_cases() {
    printf("=== Test Cases for Signed Addition ===\n");
    
    // 测试1：正常加法
    printf("\n[Test 1] Normal addition:\n");
    signed_add_8bit(10, 20);
    
    // 测试2：正溢出（127 + 1）
    printf("\n[Test 2] Positive overflow:\n");
    signed_add_8bit(127, 1);
    
    // 测试3：正溢出（100 + 50）
    printf("\n[Test 3] Positive overflow:\n");
    signed_add_8bit(100, 50);
    
    // 测试4：负溢出（-128 + -1）
    printf("\n[Test 4] Negative overflow:\n");
    signed_add_8bit(-128, -1);
    
    // 测试5：负溢出（-100 + -50）
    printf("\n[Test 5] Negative overflow:\n");
    signed_add_8bit(-100, -50);
    
    // 测试6：正负相加
    printf("\n[Test 6] Positive + Negative:\n");
    signed_add_8bit(50, -30);
    
    // 测试7：负数相加（不溢出）
    printf("\n[Test 7] Negative + Negative (no overflow):\n");
    signed_add_8bit(-50, -30);
    
    // 测试8：边界情况
    printf("\n[Test 8] Boundary case:\n");
    signed_add_8bit(127, -128);
}

// 解释溢出原理
void explain_overflow() {
    printf("\n=== Overflow Explanation ===\n\n");
    
    printf("8-bit signed integer range: -128 to 127\n");
    printf("Binary representation:\n");
    printf("  127 = 01111111 (最大正数)\n");
    printf(" -128 = 10000000 (最小负数)\n\n");
    
    printf("Overflow occurs when:\n");
    printf("1. Positive + Positive = Negative (正溢出)\n");
    printf("   Example: 127 + 1 = -128 (wrong!)\n");
    printf("   Binary: 01111111 + 00000001 = 10000000\n\n");
    
    printf("2. Negative + Negative = Positive (负溢出)\n");
    printf("   Example: -128 + (-1) = 127 (wrong!)\n");
    printf("   Binary: 10000000 + 11111111 = 01111111\n\n");
    
    printf("Overflow Flag (OF):\n");
    printf("  OF = 1: Overflow detected\n");
    printf("  OF = 0: No overflow\n\n");
    
    printf("Detection method:\n");
    printf("  if (a > 0 && b > 0 && result < 0) → Overflow\n");
    printf("  if (a < 0 && b < 0 && result >= 0) → Overflow\n");
}

int main() {
    int choice;
    
    printf("========================================\n");
    printf("  Signed Integer Addition with Overflow\n");
    printf("========================================\n\n");
    
    printf("Choose mode:\n");
    printf("1. Run test cases\n");
    printf("2. Interactive mode\n");
    printf("3. Explain overflow\n");
    printf("4. All of the above\n");
    printf("\nEnter choice (1-4): ");
    
    scanf("%d", &choice);
    
    switch (choice) {
        case 1:
            run_test_cases();
            break;
        case 2:
            interactive_mode();
            break;
        case 3:
            explain_overflow();
            break;
        case 4:
            explain_overflow();
            run_test_cases();
            interactive_mode();
            break;
        default:
            printf("Invalid choice. Running test cases...\n");
            run_test_cases();
    }
    
    return 0;
}
