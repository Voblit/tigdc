import ti;

__gshared int a = 100000, b = 7;
struct P { int[6] v; }
P make(int x) { P p; p.v[] = x; return p; }
T larger(T)(T x, T y) { return x > y ? x : y; }

int failed;
void check(bool ok, const(char)* name)
{
    if (ok) return;
    failed++;
    ti_print(name);
    ti_print(" FAIL\n");
}

extern(C) void dmain()
{
    check(a * b == 700000, "mul");
    check(a / b == 14285 && a % b == 5, "div");
    int[8] x, y;
    x[] = 3;
    y[] = x[];
    check(y[7] == 3 && x[] == y[], "array");
    P p = make(b);
    check(p.v[5] == 7, "struct");
    check(larger(a, b) == a, "template");
    string s = "abc";
    check(s[1 .. $].length == 2 && s[2] == 'c', "string");
    ti_print(failed ? "done: failures" : "all passed");
    ti_getKey();
}
