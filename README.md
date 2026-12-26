# tigdc

D (BetterC subset) toolchain for the TI-89 Titanium. Experimental.
GDC compiles, GCC4TI assembles and links.

Requires `gdc-11-m68k-linux-gnu` and GCC4TI (`tigcc` in PATH).

    tigdc hello.d -o hello          # build hello.89z
    tigdc -c game.d                 # compile only
    tigdc main.o game.o -o game     # link
    tests/run.sh                    # self-test

Programs start at `extern(C) void dmain()`. `import ti;` for screen and keys.
No GC, classes, exceptions or Phobos.
