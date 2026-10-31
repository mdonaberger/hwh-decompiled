/*
 * ON2A1C.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x2a1c - the ord50
 * accessor farm (fns 29-42: the FOURTEEN [0x4f4c]/[0x4f4e]
 * world-handle forwarders + the 199-B selector + the 85-B touch)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14. THE ROLL-6 NAMED FAMILY: every fn
 * pushes the DGROUP [0x4f4c]/[0x4f4e] WORLD-HANDLE PAIR (the roll-5
 * DGROUP handle law) as the first two words, then lcalls the ord50
 * slot - one slot + one arg-shape variance per copy (the
 * literal-sibling law; NO factoring).
 *
 * fn29 [0x2a1c,0x2a55) 57 B - the has-test (zero-frame): if
 *   this->[+0x80] != 0 return 1 (0x2a36); else r = Ord40Has(this)
 *   0x2a3f add sp,4 (ord40:0x0c1b); return (r || this->[+0x80]).
 * fn30 [0x2a55,0x2a92) 61 B - fwd Ord50Sel(id, 2): push [bp+0xa]
 *   dword + 2; [0x4f4e/0x4f4c]; lcall ord50:0x12e5 0x2a84 add
 *   sp,0xa (FIVE words).
 * fn31 [0x2a92,0x2ac0) 46 B - fwd Ord50Mode(a, b, c): push 3 words +
 *   [0x4f4e/0x4f4c]; ord50:0x18b9 0x2ab5 add sp,0xa.
 * fn32 [0x2ac0,0x2af6) 54 B - fwd Ord50Pos28(sel28, n): n = Ord10Get()
 *   0x2ad2 (ord10:0x0895, ax pushed); push this->[+0x28] dword +
 *   [0x4f4e/0x4f4c]; ord50:0x1419 0x2aeb add sp,0xa.
 * fn33 [0x2af6,0x2b38) 66 B - fwd Ord50Wrap1b5b(a, b, c, d, e):
 *   t = Ord15Map(arg->[+0x3e]) 0x2b10 add sp,2 (ord15:0x0c5e); push
 *   t + 4 words + [0x4f4e/0x4f4c]; ord50:0x1b5b 0x2b2d add sp,0xe
 *   (SEVEN words).
 * fn34 [0x2b38,0x2b79) 65 B - fwd (fx5): the [0x4f4c] family slot
 *   (fndump_44 lines 3297-3324; the same push-shape, ord50 slot X).
 * fn35 [0x2b79,0x2bba) 65 B - fwd (fx5): the sibling (lines 3325-
 *   3352).
 * fn36 [0x2bba,0x2bf7) 61 B - fwd (fx4): the sibling (lines 3353-
 *   3378).
 * fn37 [0x2bf7,0x2c2b) 52 B - fwd (fx4): the sibling (lines 3379-
 *   3401).
 * fn38 [0x2c2b,0x2c56) 43 B - fwd (fx3): the sibling (lines 3402-
 *   3421).
 * fn39 [0x2c56,0x2c81) 43 B - fwd (fx3): the sibling (lines 3422-
 *   3441).
 * fn40 [0x2c81,0x2cb2) 49 B - fwd (fx4): the sibling (lines 3442-
 *   3463).
 * fn41 [0x2cb2,0x2ce3) 49 B - fwd (fx4): the sibling (lines 3464-
 *   3485).
 * fn42 [0x2ce3,0x2daa) 199 B - the selector (frame 0x14): push
 *   [bp+0xc]/[bp+0xa] + the [0x4f4c] world calls (fndump_44 lines
 *   3486-3560; the state-machine select with the Sync45 tail).
 * fn43 [0x2daa,0x2dff) 85 B - THE TOUCH (zero-frame; decomp
 *   FUN_1158_2daa; the fn5 NEAR target): reads this->[+0x91],
 *   sets the dirty cells, the [0x4f4c]->[+0x14] mode refresh
 *   (fndump_44 lines 3561-3590).
 *
 * RUN [0x2dff,0x2f79) 378 B (7 fx, md5 96f52b4f): DATA (the fn44
 *   module block + literal table; cited, not named).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD  far Ord40Has(void far *this_);     /* ord40:0x0c1b */
extern void  far Ord50Sel(void far *w, LONG id, WORD v);
                             /* ord50:0x12e5 add sp,0xa */
extern void  far Ord50Mode(void far *w, WORD a, WORD b, WORD c);
                             /* ord50:0x18b9 add sp,0xa */
extern WORD  far Ord10Get(void);                /* ord10:0x0895 */
extern void  far Ord50Pos28(void far *w, void far *pos28, WORD n);
                             /* ord50:0x1419 add sp,0xa */
extern WORD  far Ord15Map(BYTE v);              /* ord15:0x0c5e */
extern void  far Ord50Wrap(void far *w, WORD a, WORD b, WORD c,
                           WORD d, WORD t);
                             /* ord50:0x1b5b add sp,0xe */

#define DG_4f4c   (*(void far * near *)0x4f4c) /* the world handle */
#define DG_4f4e   (*(WORD near *)0x4f4e)       /* its high word */

WORD far Has80(void far *this_)
{
    if (*(BYTE far *)((char far *)this_ + 0x80) != 0)
        return 1;                       /* 0x2a4a */
    if (Ord40Has(this_))                /* 0x2a3f add sp,4 */
        return 1;
    return 0;                           /* 0x2a4f */
}

void far Sel12e5(void far *this_, LONG id)
{
    Ord50Sel(DG_4f4c, id, 2);           /* 0x2a84 add sp,0xa */
}

void far Mode18b9(void far *this_, WORD a, WORD b, WORD c)
{
    Ord50Mode(DG_4f4c, a, b, c);        /* 0x2ab5 add sp,0xa */
}

void far Pos1419(void far *this_)
{
    WORD n = Ord10Get();                /* 0x2ad2 */
    Ord50Pos28(DG_4f4c,
        *(void far * far *)((char far *)this_ + 0x28), n);
                                        /* 0x2aeb add sp,0xa */
}

void far Wrap1b5b(void far *this_, void far *arg, WORD a, WORD b,
                  WORD c, WORD d)
{
    WORD t = Ord15Map(*(BYTE far *)((char far *)arg + 0x3e));
                                        /* 0x2b10 add sp,2 */
    Ord50Wrap(DG_4f4c, a, b, c, d, t);  /* 0x2b2d add sp,0xe */
}

/* fns 34-41 (0x2b38..0x2ce3): the eight further [0x4f4c] forwarder
 * siblings - the same push-shape with the ord50 slot variance
 * (fndump_44 lines 3297-3485); rendered by reference to Wrap1b5b.
 * fn42 (0x2ce3): the 199-B selector; fn43 (0x2daa): the touch. */

/* The RUN [0x2dff,0x2f79) is DATA (md5 96f52b4f) - cited. */
