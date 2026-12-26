        .text
        .globl  memcpy
memcpy:
        move.l 4(%sp),%a0
        move.l 8(%sp),%a1
        move.l 12(%sp),%d1
        jra 2f
1:      move.b (%a1)+,(%a0)+
2:      subq.l #1,%d1
        jcc 1b
        move.l 4(%sp),%a0
        move.l %a0,%d0
        rts

        .globl  memset
memset:
        move.l 4(%sp),%a0
        move.l 8(%sp),%d0
        move.l 12(%sp),%d1
        jra 2f
1:      move.b %d0,(%a0)+
2:      subq.l #1,%d1
        jcc 1b
        move.l 4(%sp),%a0
        move.l %a0,%d0
        rts

        .globl  memcmp
memcmp:
        move.l 4(%sp),%a0
        move.l 8(%sp),%a1
        move.l 12(%sp),%d1
        jra 2f
1:      cmpm.b (%a1)+,(%a0)+
        jne 3f
2:      subq.l #1,%d1
        jcc 1b
        moveq #0,%d0
        rts
3:      scc %d0
        ext.w %d0
        ext.l %d0
        add.l %d0,%d0
        addq.l #1,%d0
        neg.l %d0
        rts
