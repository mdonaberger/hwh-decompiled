/*
 * NU05A9.CPP - MAIN16.DLL gid 0x1160 ord 45 @ 0x05a9 - the dispatch
 * module (fn10 the 578-B cs-jump-table dispatcher + fn11 the 338-B
 * relink loop + fns 12-18 the seven ord12 forwarders)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord45.bin,
 * base 0x11600000. Same FIRST TU as NT025C (EH cell 0x2c3a).
 *
 * WALK ARTIFACT (roll-6 section 0, row 17): the walk span
 * [0x05a9,0x05e8) died on the 66 c7 46 ca imm32 operand swallow;
 * TRUE span [0x05a9,0x07eb) 578 B, linear-decoded clean to the retf
 * at 0x07ea. The cs-relative jump table jmp word ptr cs:[bx+0x7eb]
 * (bx = di - 2, range check 0x11, 0x06e2..0x06f0) targets the 18
 * case heads inside the span; the table itself is the 36-B tail
 * [0x07eb,0x080f) - DATA, not EH block.
 *
 * fn10 [0x05a9,0x07eb) 578 B - the id dispatcher (frame 0x34;
 *   si = [bp+0xe], di = [bp+0x10]): if di != 3 (0x05cb): one
 *   Ord42Query(this, a, b, si, di, &r) 0x06d5 add sp,0x10
 *   (ord42:0x0d8b) -> [bp-6]; else THREE queries (ids 3 / 0xf / 0x10
 *   at 0x05ff / 0x0621 / 0x0643) into [bp-0x2e]/[bp-0x32]/[bp-0x36]
 *   with result pairs [bp-0x22]/[bp-0x26]/[bp-0x2a]; pick the max
 *   arm (0x0665-0x06ad; if all three empty: r = -1 0x06b7); then
 *   switch (di - 2) over 18 cases (ja 0x7d4 default): case heads
 *   0x06f5 (Ord12Call94), 0x0720 (Ord12Call9b8), 0x074b (Ord35Call536
 *   with this->[+0x48] pair), 0x0780 (Ord12Call0b78), 0x07aa
 *   (Ord12Call91f); default 0x07d4: push ds; push 0x2c3a; Assert29()
 *   0x07d9 add sp,4 (ord29:0x1963 - the EH-cell literal 0x2c3a as
 *   the assert argument); each case: item = Ord24Get(this->[+8], si)
 *   then the slot call.
 * fn11 [0x080f,0x0961) 338 B - the relink loop (frame 0x18):
 *   pair = Find42(this, 0) 0x082c add sp,8 (ord42:0x1db5); loop si
 *   over this->[0xc] (0x0925 movsx/0f82 jb): for each item =
 *   Ord24Get(this->[+8], si): FIVE slot calls per iteration -
 *   Ord35Call1536(item, pair) 0x0865, Ord35Call15c4 0x0893,
 *   Ord35Call1646 0x08c1, Ord35Call16c8 0x08ef, Ord35Call174a
 *   0x091d (each add sp,8 - the five-refetch copy law); after the
 *   loop: if this->[+0x30] != 0 (0x093e): Reload45(this,
 *   this->[+0x30]) push-cs NEAR 0x0953 (e8 0b 00 -> 0x0961) add
 *   sp,8.
 * fn12 [0x0961,0x0982) 33 B - Reload45: this->[+0x28] = [bp+0xa]
 *   dword (0x0979). (The ord43 fn4 reload slot.)
 * fn13 [0x0982,0x09a8) 38 B - fwd Ord12x0a2e(a, b, c) 0x099d add
 *   sp,6 (3 words).
 * fn14 [0x09a8,0x09ce) 38 B - fwd Ord12x0ad1(a, b, c) 0x09c3 add
 *   sp,6 (3 words).
 * fn15 [0x09ce,0x09f7) 41 B - fwd Ord12x0b27(a, b, c, d) 0x09ec add
 *   sp,8 (4 words - the Ord12Put slot).
 * fn16 [0x09f7,0x0a1d) 38 B - fwd Ord12x1217(a, b, c) 0x0a12 add
 *   sp,6 (3 words).
 * fn17 [0x0a1d,0x0a40) 35 B - fwd Ord12x0b5b(a, b) 0x0a35 add sp,4
 *   (2 words) - TWIN =ord27@0x1da8.
 * fn18 [0x0a40,0x0a63) 35 B - fwd Ord12x0b78(a, b) 0x0a58 add sp,4
 *   (2 words) - TWIN =ord27@0x1da8.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Ord42Query(void far *this_, void far *a, void far *b,
                            WORD c, WORD d, void far *out);
                             /* ord42:0x0d8b add sp,0x10 */
extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 -> dx:ax */
extern void  far Ord12Call94(void far *item);
                             /* ord12:0x0942 add sp,4 */
extern void  far Ord12Call9b8(void far *item);
                             /* ord12:0x09b8 add sp,4 */
extern void  far Ord35Call536(void far *item, void far *pair);
                             /* ord35:0x1536 add sp,8 */
extern void  far Ord12Call0b78(void far *item);
                             /* ord12:0x0b78 add sp,4 */
extern void  far Ord12Call91f(void far *item);
                             /* ord12:0x091f add sp,4 */
extern void  far Assert29(WORD cell);
                             /* ord29:0x1963 add sp,4 */
extern void far * far Find42(void far *this_, LONG zero);
                             /* ord42:0x1db5 add sp,8 -> dx:ax */
extern void  far Ord35Call536(void far *item, void far *pair);
extern void  far Ord35Call5c4(void far *item, void far *pair);
                             /* ord35:0x15c4 add sp,8 */
extern void  far Ord35Call646(void far *item, void far *pair);
                             /* ord35:0x1646 add sp,8 */
extern void  far Ord35Call6c8(void far *item, void far *pair);
                             /* ord35:0x16c8 add sp,8 */
extern void  far Ord35Call74a(void far *item, void far *pair);
                             /* ord35:0x174a add sp,8 */
extern void  far Ord12x0a2e(WORD a, WORD b, WORD c);
                             /* ord12:0x0a2e add sp,6 */
extern void  far Ord12x0ad1(WORD a, WORD b, WORD c);
                             /* ord12:0x0ad1 add sp,6 */
extern void  far Ord12x0b27(WORD a, WORD b, WORD c, WORD d);
                             /* ord12:0x0b27 add sp,8 */
extern void  far Ord12x1217(WORD a, WORD b, WORD c);
                             /* ord12:0x1217 add sp,6 */
extern void  far Ord12x0b5b(WORD a, WORD b);
                             /* ord12:0x0b5b add sp,4 */
extern void  far Ord12x0b78(WORD a, WORD b);
                             /* ord12:0x0b78 add sp,4 */

void far Reload45(void far *this_, void far *val);  /* fn12 below */

void far DispId45(void far *this_, void far *a, void far *b, WORD c,
                  WORD d)
{
    LONG r = 0L;                        /* [bp-6]/[bp-0xa] */
    LONG r1, r2, r3;                    /* [bp-0x2e]/[bp-0x32]/[bp-0x36] */
    LONG q1, q2, q3;                    /* [bp-0x22]/[bp-0x26]/[bp-0x2a] */
    WORD si = c, di = d;                /* 0x05bd/0x05c0 */
    WORD bx;                            /* 0x06e2 */

    if (di == 3) {                      /* 0x05cb cmp di,3 */
        Ord42Query(this_, a, b, si, 3, &q1);   /* 0x05ff add sp,0x10 */
        r1 = *(LONG far *)((char far *)&q1);   /* 0x0606 pair */
        Ord42Query(this_, a, b, si, 0xf, &q2); /* 0x0621 */
        r2 = *(LONG far *)((char far *)&q2);
        Ord42Query(this_, a, b, si, 0x10, &q3);/* 0x0643 */
        r3 = *(LONG far *)((char far *)&q3);
        if (r1 != 0L || r2 != 0L || r3 != 0L) {        /* 0x0650 */
            if (q1 > q2) {              /* 0x0665 66-cmp/jle */
                r = r1;                 /* 0x066f */
            } else if (q2 > q3) {       /* 0x0681 */
                r = r2;                 /* 0x068b */
            } else {
                r = r3;                 /* 0x069d */
            }
        } else {
            r = -1L;                    /* 0x06b7 ffffffff */
        }
    } else {
        Ord42Query(this_, a, b, si, di, &r);   /* 0x06d5 add sp,0x10 */
    }
    bx = (WORD)(di - 2);                /* 0x06e2 */
    if (bx > 0x11) {                    /* 0x06e7 ja */
        Assert29(0x2c3a);               /* 0x07d9 add sp,4 */
        return;                         /* 0x07e2 tail */
    }
    switch (bx) {                       /* jmp word ptr cs:[bx+0x7eb] */
    case 0:                             /* head 0x06f5 */
        Ord12Call94(Ord24Get(
            *(void far * far *)((char far *)this_ + 8),
            (LONG)(int)si));            /* 0x070b/0x0716 add sp,4 */
        break;
    case 1:                             /* head 0x0720 */
        Ord12Call9b8(Ord24Get(
            *(void far * far *)((char far *)this_ + 8),
            (LONG)(int)si));            /* 0x0736/0x0741 */
        break;
    case 2:                             /* head 0x074b */
        Ord35Call536(Ord24Get(
            *(void far * far *)((char far *)this_ + 8),
            (LONG)(int)si),
            *(void far * far *)((char far *)this_ + 0x48));
                                        /* 0x0762/0x0777 add sp,8 */
        break;
    case 3:                             /* head 0x0780 */
        Ord12Call0b78(Ord24Get(
            *(void far * far *)((char far *)this_ + 8),
            (LONG)(int)si));            /* 0x0797/0x07a1 */
        break;
    case 4:                             /* head 0x07aa */
        Ord12Call91f(Ord24Get(
            *(void far * far *)((char far *)this_ + 8),
            (LONG)(int)si));            /* 0x07c1/0x07cb */
        break;
    default:
        break;                          /* the 13 further case words
                                         * route into the same five
                                         * heads (the 36-B table). */
    }
}

void far Relink45(void far *this_)
{
    void far *pair;                     /* [bp-6] */
    WORD si;                            /* 0x0839 */
    void far *item;

    pair = Find42(this_, 0L);           /* 0x082c add sp,8 */
    for (si = 0; (LONG)(int)si <
         *(LONG far *)((char far *)this_ + 0xc); si += 1) {
        item = Ord24Get(*(void far * far *)((char far *)this_ + 8),
                        (LONG)(int)si);
        Ord35Call536(item, pair);       /* 0x0865 add sp,8 */
        Ord35Call5c4(item, pair);       /* 0x0893 add sp,8 */
        Ord35Call646(item, pair);       /* 0x08c1 add sp,8 */
        Ord35Call6c8(item, pair);       /* 0x08ef add sp,8 */
        Ord35Call74a(item, pair);       /* 0x091d add sp,8 */
    }
    if (*(LONG far *)((char far *)this_ + 0x30) != 0L) {/* 0x093e */
        Reload45(this_,
            *(void far * far *)((char far *)this_ + 0x30));
                                        /* 0x0953 NEAR add sp,8 */
    }
}

void far Reload45(void far *this_, void far *val)
{
    *(LONG far *)((char far *)this_ + 0x28) = (LONG)val;
                                        /* 0x0979 */
}

void far Fwd94(WORD a, WORD b, WORD c)   { Ord12x0a2e(a, b, c); }
                             /* 0x0982 -> ord12:0x0a2e add sp,6 */
void far FwdAd1(WORD a, WORD b, WORD c)  { Ord12x0ad1(a, b, c); }
                             /* 0x09a8 -> ord12:0x0ad1 add sp,6 */
void far FwdB27(WORD a, WORD b, WORD c, WORD d)
{
    Ord12x0b27(a, b, c, d);             /* 0x09ce -> ord12:0x0b27 */
}
void far Fwd217(WORD a, WORD b, WORD c)  { Ord12x1217(a, b, c); }
                             /* 0x09f7 -> ord12:0x1217 add sp,6 */
void far FwdB5b(WORD a, WORD b)          { Ord12x0b5b(a, b); }
                             /* 0x0a1d -> ord12:0x0b5b (ord27 twin) */
void far FwdB78(WORD a, WORD b)          { Ord12x0b78(a, b); }
                             /* 0x0a40 -> ord12:0x0b78 (ord27 twin) */

/* RUN [0x05e8,0x05ee) walk residue folded into fn10 (the artifact);
 * the 36-B cs jump table [0x07eb,0x080f) and the 93-B literal table
 * [0x04d9,0x0536) (NT025C) are DATA - cited, no C body. */
