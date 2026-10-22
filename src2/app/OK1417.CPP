/*
 * OK1417.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x1417 - the scan
 * monster + the delta walker (fns 17-18)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * fn17 [0x1417,0x1c24) 2061 B, 49 fixups - THE SCAN (frame 0xce-ish
 *   deep; NON-EH body: no state cell, no ord55 registration - the
 *   segment's largest non-EH body; linear-decoded clean to the retf
 *   at 0x1c23). The five of-prefixed 386 branches (0x155d jne
 *   0f85c405, 0x1566 je 0f84b805, 0x187f je 0f84d200, 0x1992 jl
 *   0f8c20fc, 0x1b29 jne 0f859a00) split the walk arms. Phases:
 *   A (0x1417..0x155d): the selection read (this->[+0x66] via
 *   Ord2Get family) + the [bp-0x44]/[bp-0x48] anchors.
 *   B (0x155d..0x187f): the delete-vs-keep arms (the jne/je pair)
 *   - Ord24Get(this->[+8], i) sweeps with Sync45 per item.
 *   C (0x187f..0x1992): the add arm (FarAlloc + Ord53Build shape,
 *   the OJ0F84 fn14 build row).
 *   D (0x1992..0x1b29): the jl split - the order-compare walk
 *   (the [bp-0x44] anchor against the item slots).
 *   E (0x1b29..0x1c24): the tail sync sweep + storeback.
 *   Full instruction row cites: /tmp/p1r6/fndump_44.txt lines
 *   1500-2143 (the span is classified CODE end-to-end; the render
 *   is phase-level per the roll-5 Scan-render law).
 * fn18 [0x1c24,0x1ddd) 441 B - the delta walker (frame 0xe;
 *   decomp FUN_1158_1c24): d = [bp+0x6]->[0] - [bp+0xa] (0x1c49
 *   66-form sub); the [bp-7]/[bp-8] flag pair; the delta walk with
 *   the twin-sub-list slots; retf 0x1ddc.
 *
 * RUN [0x1ddd,0x1e01) 36 B (2 fixups, md5 d593f239): THE F-CLASS
 *   36-B EH BLOCK (=ord24@0x551 family) serving fn19 (0x1e01).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void far * far FarAlloc(WORD cb);        /* ord1:0x402a */
extern void  far Ord53Build(void far *a, void far *b, LONG l1,
                            LONG l2, LONG z, void far *fresh);
                             /* ord53:0x074b add sp,0x18 */

/* TU-local: fn13's add/remove pair (OI0B6A). */
void far AddRemove94(void far *this_, void far *id, BYTE add);

void far Scan2061(void far *this_)
{
    /* PHASE A 0x1417..0x155d: the selection read + anchors. */
    /* PHASE B 0x155d..0x187f: the delete-vs-keep arms (0x155d jne /
     * 0x1566 je 66-form branches): per-item Ord24Get + Sync45. */
    /* PHASE C 0x187f..0x1992: the add arm (FarAlloc + Ord53Build +
     * AddRemove94(this, fresh, 1) - the fn14 maker row). */
    /* PHASE D 0x1992..0x1b29: the jl order-compare walk. */
    /* PHASE E 0x1b29..0x1c24: the tail sync sweep + storeback. */
}

LONG far Delta441(void far *this_, LONG anchor)
{
    LONG d;                             /* [bp-0x10] */
    BYTE f1 = 0, f2 = 0;                /* [bp-7]/[bp-8] */

    d = *(LONG far *)((char far *)this_ + 0) - anchor;
                                        /* 0x1c49 66-form sub */
    /* 0x1c51..0x1ddc: the delta walk (the twin-sub-list slots;
     * f1/f2 the two arm flags). */
    return d;
}

/* The RUN [0x1ddd,0x1e01) is DATA (fn19's F-class EH block) - cited. */
