#define USE_TI89
#include <tigcclib.h>

/* D int is C long */
void ti_clear(void) { ClrScr(); }
void ti_print(const char *s) { printf("%s", s); }
void ti_printInt(long n) { printf("%ld", n); }
void ti_drawStr(long x, long y, const char *s) { DrawStr(x, y, s, A_REPLACE); }
void ti_pixel(long x, long y, long on) { DrawPix(x, y, on ? A_NORMAL : A_REVERSE); }
void ti_line(long x0, long y0, long x1, long y1) { DrawLine(x0, y0, x1, y1, A_NORMAL); }
long ti_getKey(void) { return ngetchx(); }
long ti_keyPressed(void) { return kbhit() != 0; }
long ti_random(long n) { return random(n); }
