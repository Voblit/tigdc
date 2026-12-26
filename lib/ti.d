module ti;
extern(C):
void ti_clear();
void ti_print(const(char)* s);
void ti_printInt(int n);
void ti_drawStr(int x, int y, const(char)* s);
void ti_pixel(int x, int y, int on);
void ti_line(int x0, int y0, int x1, int y1);
int ti_getKey();
int ti_keyPressed();
int ti_random(int n);
