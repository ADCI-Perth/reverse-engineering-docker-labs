/* lesson.c: six tiny functions for the Week 3 worksheet. Read them, compile them,
 * then find each one in the assembly. */
#include <stdio.h>

int add(int a, int b) {
    return a + b;
}

int max(int a, int b) {
    if (a > b)
        return a;
    return b;
}

int sum_to(int n) {
    int total = 0;
    for (int i = 1; i <= n; i++)
        total += i;
    return total;
}

int is_even(int x) {
    return x % 2 == 0;
}

int square(int x) {
    return x * x;
}

int square_plus(int x) {
    return square(x) + 1;
}

int main(void) {
    printf("add(2, 3)      = %d\n", add(2, 3));
    printf("max(7, 4)      = %d\n", max(7, 4));
    printf("sum_to(10)     = %d\n", sum_to(10));
    printf("is_even(6)     = %d\n", is_even(6));
    printf("square_plus(5) = %d\n", square_plus(5));
    return 0;
}
