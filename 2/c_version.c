/*
 * 使用C语言输出ASCII小写字母表
 * 每行13个字符
 */
#include <stdio.h>

int main() {
    int count = 0;  // 行内计数器
    
    // 从'a'到'z'遍历所有小写字母
    for (char ch = 'a'; ch <= 'z'; ch++) {
        putchar(ch);    // 输出字符
        count++;
        
        // 每13个字符换行
        if (count == 13) {
            putchar('\n');
            count = 0;
        }
    }
    
    // 如果最后一行不足13个，补充换行
    if (count != 0) {
        putchar('\n');
    }
    
    return 0;
}
