#define USE_TI89
#define SAVE_SCREEN
#include <tigcclib.h>

void dmain(void);
void _main(void) { ClrScr(); dmain(); }

/* failed assert / bounds check */
void __assert(const char *msg, const char *file, unsigned long line)
{
    ClrScr();
    printf("%s\n%s:%lu", msg, file, line);
    ngetchx();
    exit(1);
}
