import ti;

enum Key { esc = 264, up = 337, left = 338, down = 340, right = 344 }

extern(C) void dmain()
{
    ti_clear();
    int x = 80, y = 50;
    while (true)
    {
        ti_pixel(x, y, 1);
        int k = ti_getKey();
        if (k == Key.esc) break;
        if (k == Key.up && y > 0) y--;
        if (k == Key.down && y < 99) y++;
        if (k == Key.left && x > 0) x--;
        if (k == Key.right && x < 159) x++;
    }
}
