/* patterns.c - CYB307 Week 5 practice program: the four compiler patterns, and one obfuscated function.
 * Read it, run it, then find each function in objdump and in Ghidra's decompiler. */
#include <stdio.h>

struct player {
    char name[16];      /* offset 0x00 */
    int  lives;         /* offset 0x10 */
    int  level;         /* offset 0x14 */
    int  score;         /* offset 0x18 */
};

/* Pattern 1: a loop. */
int sum_scores(const int *scores, int n)
{
    int total = 0;
    for (int i = 0; i < n; i++)
        total += scores[i];
    return total;
}

/* Pattern 2: a switch with many cases becomes a jump table. */
const char *rank_name(int rank)
{
    switch (rank) {
    case 0: return "cadet";
    case 1: return "pilot";
    case 2: return "courier";
    case 3: return "captain";
    case 4: return "commander";
    case 5: return "admiral";
    default: return "unknown";
    }
}

/* Pattern 3: a struct reached through a pointer: fields are fixed offsets. */
void hit(struct player *p)
{
    p->lives = p->lives - 1;
    if (p->lives <= 0)
        p->level = 0;
}

void level_up(struct player *p, int bonus)
{
    p->level = p->level + 1;
    p->score = p->score + bonus * p->level;
}

/* Pattern 4: a string is walked byte by byte until the zero byte. */
void shout(char *s)
{
    for (int i = 0; s[i] != 0; i++)
        if (s[i] >= 'a' && s[i] <= 'z')
            s[i] = s[i] - 32;
}

/* The same job as shout, obfuscated the way malware hides its text:
 * the message is built one byte at a time on the stack (so `strings` cannot see it),
 * with junk instructions and a test that can never be true (an opaque predicate). */
void shout_obf(void)
{
    char m[16];
    volatile int junk = 307;
    volatile int x = 11;

    m[0] = 'm'; m[1] = 'e'; m[2] = 'e'; m[3] = 't';
    junk = junk ^ junk;                 /* junk: always 0 */
    m[4] = ' '; m[5] = 'a'; m[6] = 't';
    junk = junk + 5;
    junk = junk - 5;                    /* junk: back to 0 */
    m[7] = ' '; m[8] = 'd'; m[9] = 'o'; m[10] = 'c'; m[11] = 'k';
    m[12] = ' '; m[13] = '7'; m[14] = 0;
    if ((x * x) % 4 == 2)               /* never true: a square is 0 or 1 mod 4 */
        m[0] = 'X';
    shout(m);
    puts(m);
}

int main(void)
{
    int scores[4] = {120, 45, 300, 15};
    struct player p = {"analyst", 3, 1, 0};
    char greeting[] = "hello courier";

    printf("sum_scores = %d\n", sum_scores(scores, 4));
    printf("rank_name(3) = %s\n", rank_name(3));
    hit(&p);
    level_up(&p, 50);
    printf("player %s: lives %d, level %d, score %d\n", p.name, p.lives, p.level, p.score);
    shout(greeting);
    puts(greeting);
    shout_obf();
    return 0;
}
