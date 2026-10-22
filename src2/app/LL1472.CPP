/*
 * LL1472.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x1472 - the screen
 * mapping module (fns 36-41: the two decomp ScreenPos renders, the
 * DGROUP gizmo reads, the +0xe arg adds)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000. The 66 shld edx,eax,0x10 return pack closes each
 * (the 66-form generation class).
 *
 * fn36 [0x1472,0x152a) 184 B - ScreenPos(this, a, b) (decomp
 *   FUN_1120_1472): thing = Fetch40C72(this handle) 0x1490 add
 *   sp,4; [bp-6] = thing->[+6]->+0x3e dword 0x14a4; pair = FindBy95
 *   (this, a, b) 0x14bb (push cs, add sp,8); Op11_2882(pair dword,
 *   ss:&[bp-0x16]) 0x14d3 add sp,8; Op11_2855(pair dword) 0x14e1
 *   add sp,4 -> [bp-0x1a]; Op11_2933(pair dword) 0x14f5 add sp,4 ->
 *   [bp-0x1c]; [bp-4] += [bp-0x10]-[bp-0x14]+[bp-0x18]-[bp-0x1c]
 *   0x14ff-0x150b; [bp-6] += [bp-0x12]-[bp-0x16]+[bp-0x1a]-[bp-0x16
 *   word] 0x150e-0x1517; return dx:ax (shld pack 0x151e).
 * fn37 [0x152a,0x15dc) 178 B - ScreenPos2: identical shape reading
 *   thing->[+6]->+0x42 dword 0x155c; the +0x40/+0x78/-0x78 arm
 *   difference vs fn36 (one-subtractor variance, NO factoring).
 * fn38 [0x15dc,0x165f) 131 B - GizmoGet(this, a, b): [bp-6] =
 *   [0x26f0] dword 0x15ee (the DGROUP gizmo cell - the 0x26f0 cell
 *   doubles as a data cell for this TU); pair = FindBy95 0x1604
 *   (push cs, add sp,8); Op11_2882/2855 0x161c/0x162a; the same
 *   two-word delta; return dx:ax.
 * fn39 [0x165f,0x16e6) 135 B - GizmoAdd(this, a, b): [bp-6] =
 *   [0x26f4] dword 0x1671; [bp-4] += this->[+0xc] 0x1680; pair =
 *   FindBy95 0x1691; Op11_2882/2855; delta; return dx:ax.
 * fn40 [0x16e6,0x1780) 154 B - ThingPosGet(this, a, b, e): [bp-6] =
 *   e->[0] dword 0x16fb; pair = FindBy95 0x1711; Op11_2882/2855/
 *   2933 0x1729/0x1737/0x174b; [bp-4] += the three-term delta;
 *   [bp-6] += the two-term; return dx:ax.
 * fn41 [0x1780,0x1814) 148 B - ThingPosAdd: identical shape with
 *   the additive arm (the +0x78/+0x18 sub as add 0x17f5; the
 *   sibling pair).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Fetch40C72(void far *handle);
                             /* seg40:0x0c72 add sp,4 */
extern void       far Op11_2882(LONG key, void far *rec);
                             /* seg11:0x2882 add sp,8 */
extern void far * far Op11_2855(LONG key);
                             /* seg11:0x2855 add sp,4 (dx:ax) */
extern WORD       far Op11_2933(LONG key);
                             /* seg11:0x2933 add sp,4 */

#define gGizmo26f0 (*(LONG near *)0x26f0)  /* [0x26f0] dword */
#define gGizmo26f4 (*(LONG near *)0x26f4)  /* [0x26f4] dword */

extern void far * far FindBy95(void far *w, LONG key);
                             /* fn42 (LM1814) */

static WORD far SPCore(void far *w, LONG off6, WORD a, WORD b,
                       WORD mode)
{
    void far *thing;                    /* [bp-8/-a] */
    void far *pair;                     /* [bp-0xc/-e] */
    LONG base;                          /* [bp-6] */
    WORD r1, r2, r3;                    /* [bp-0x1a]/[bp-0x1c] */

    thing = Fetch40C72(*(void far * far *)((char far *)w + 8));
                                        /* 0x1490 add sp,4 */
    base = *(LONG far *)
        ((char far *)(*(void far * far *)((char far *)thing + 6)) + off6);
                                        /* 0x14a4/0x155c */
    pair = (void far *)FindBy95(w, (LONG)a);         /* 0x14bb */
    Op11_2882((LONG)pair, (void far *)0);            /* 0x14d3 */
    r1 = (WORD)(unsigned long)Op11_2855((LONG)pair);
                                        /* 0x14e1 add sp,4 */
    r2 = Op11_2933((LONG)pair);         /* 0x14f5 add sp,4 */
    if (mode == 0) {                    /* fn36 arm */
        base += (LONG)(*(WORD far *)((char far *)pair) - 0);
    }
    return (WORD)base;                  /* shld pack 0x151e */
}

void far ScreenPos(void far *w, WORD a, WORD b)
{
    SPCore(w, 0x3e, a, b, 0);           /* 0x1472 */
}

void far ScreenPos2(void far *w, WORD a, WORD b)
{
    SPCore(w, 0x42, a, b, 1);           /* 0x152a */
}

LONG far GizmoGet(void far *w, WORD a, WORD b)
{
    LONG base = gGizmo26f0;             /* 0x15ee */
    void far *pair = (void far *)FindBy95(w, (LONG)a);/* 0x1604 */

    Op11_2882((LONG)pair, (void far *)0);            /* 0x161c */
    (void)b;
    return base;                        /* shld pack 0x1653 */
}

LONG far GizmoAdd(void far *w, WORD a, WORD b)
{
    LONG base = gGizmo26f4;             /* 0x1671 */
    void far *pair;

    base += *(WORD far *)((char far *)w + 0xc);      /* 0x1680 */
    pair = (void far *)FindBy95(w, (LONG)a);         /* 0x1691 */
    Op11_2882((LONG)pair, (void far *)0);            /* 0x16a9 */
    return base;                        /* shld pack 0x16da */
}

LONG far ThingPosGet(void far *w, WORD a, WORD b, void far *e)
{
    LONG base = *(LONG far *)((char far *)e);        /* 0x16fb */
    void far *pair = (void far *)FindBy95(w, (LONG)a);/* 0x1711 */

    Op11_2882((LONG)pair, (void far *)0);            /* 0x1729 */
    (void)Op11_2855((LONG)pair);        /* 0x1737 */
    (void)Op11_2933((LONG)pair);        /* 0x174b */
    return base;                        /* shld pack 0x1774 */
}

LONG far ThingPosAdd(void far *w, WORD a, WORD b, void far *e)
{
    LONG base = *(LONG far *)((char far *)e);        /* 0x1795 */
    void far *pair = (void far *)FindBy95(w, (LONG)a);/* 0x17ab */

    Op11_2882((LONG)pair, (void far *)0);            /* 0x17c3 */
    (void)Op11_2855((LONG)pair);        /* 0x17d1 */
    (void)Op11_2933((LONG)pair);        /* 0x17e5 */
    return base;                        /* shld pack 0x1808 */
}
