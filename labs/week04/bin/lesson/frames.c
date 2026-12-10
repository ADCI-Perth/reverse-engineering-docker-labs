/* frames.c - Week 4 practice program: calls, arguments, the stack and recursion.
 * Built -O0, not stripped, so every function keeps its name and its frame. */
#include <stdio.h>

int area(int w, int h)
{
    int a = w * h;
    return a;
}

/* Seven arguments: the first six arrive in registers, the seventh on the stack. */
long weigh(long a, long b, long c, long d, long e, long f, long g)
{
    return a + b + c + d + e + f + g * 100;
}

int fact(int n)
{
    if (n <= 1)
        return 1;
    return n * fact(n - 1);
}

void greet(const char *name)
{
    char buf[32];
    snprintf(buf, sizeof buf, "Hello, %s", name);
    puts(buf);
}

int main(void)
{
    printf("area(6, 7) = %d\n", area(6, 7));
    printf("weigh(1, 2, 3, 4, 5, 6, 7) = %ld\n", weigh(1, 2, 3, 4, 5, 6, 7));
    printf("fact(5) = %d\n", fact(5));
    greet("analyst");
    return 0;
}
