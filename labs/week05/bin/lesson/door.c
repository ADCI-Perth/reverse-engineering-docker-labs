/* door.c - CYB307 Week 5: your first patch. Nobody remembers the PIN, and the check only
 * keeps a hash of it, so the PIN cannot be read back out. Make a copy that opens anyway. */
#include <stdio.h>
#include <string.h>

static unsigned int mix(const char *s)
{
    unsigned int h = 5381;
    while (*s)
        h = h * 33 + (unsigned char)*s++;
    return h;
}

int check_pin(const char *pin)
{
    return mix(pin) == 0x5eed0307u;
}

int main(void)
{
    char buf[32];

    printf("Door 5. Enter the PIN: ");
    fflush(stdout);
    if (!fgets(buf, sizeof buf, stdin))
        return 1;
    buf[strcspn(buf, "\n")] = 0;
    if (check_pin(buf)) {
        puts("ACCESS GRANTED. The door opens.");
        return 0;
    }
    puts("ACCESS DENIED.");
    return 1;
}
