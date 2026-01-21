#include<stdio.h>

long fibonacci(int n) {
    if (n <= 0) return 0;
    if (n == 1) return 1;

    long a = 0 , b = 1;
    long curr = 0;
    for ( int i = 2; i <= n; i++ ) {
        curr = a + b;
        a = b;
        b = curr;
    }

    return curr;
}

int main() {
    int n = 44;
    printf("The %dth Fibonacci number is: %lu\n", n, fibonacci(n));
    return 0;
}