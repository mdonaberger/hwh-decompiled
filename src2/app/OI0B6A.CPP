/*
 * OI0B6A.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x0b6a - the mode
 * group (fns 5-13: the 44-B touch + the 51-B rebuild + the 72-B mode
 * jump + the 181-B split + the 59-B refresh + the 201-B resync + the
 * 208-B timer + the 28-B cell write + the 94-B add/remove pair)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14 throughout.
 *
 * fn5  [0x0b6a,0x0b96) 44 B - the touch (zero-frame): this->[+0x91]
 *   = 1 (0x0b7e); Touch2daa(this) push-cs NEAR 0x0b8c (e8 1b 22 ->
 *   0x2daa) add sp,4. (THE ord45 NT-file ShowHide/Touch44 slot.)
 * fn6  [0x0b96,0x0bc9) 51 B - the rebuild (zero-frame):
 *   Rebuild2004(this) NEAR 0x0baf (e8 52 14) add sp,4;
 *   Gate2401(this, 1) NEAR 0x0bbf (e8 3f 18) add sp,6.
 * fn7  [0x0bc9,0x0c11) 72 B - the mode jump (zero-frame): if
 *   [0x4f4c]->[+0x14] == 3 (0x0bde, THE SCRIPT-WINDOW HANDLE PAIR
 *   [0x4f4c] dword + mode word +0x14): Gate1e01(this, 8, 1) NEAR
 *   0x0bf7 add sp,8 else Gate1e01(this, 9, 1) (the 8/9 mode ids);
 *   Gate2401(this, 1) NEAR 0x0c07 add sp,6.
 * fn8  [0x0c11,0x0cc6) 181 B - the split (zero-frame): if
 *   this->[+0x3c] == 1 (0x0c25 jae/0x0c39 jne arms): if
 *   this->[+0x88] != 0 (0x0c45): item = Ord24Get(this->[+0x38],
 *   this->[+0x88], 0) 0x0c60 add sp,8; Apply1eba(item, this) NEAR
 *   0x0c71 (e8 46 12) add sp,0xc; elif this->[+0x3c] > 1 (0x0c82
 *   jbe): item = Ord24Get(same) 0x0c9b; Apply1f6f(item, this) NEAR
 *   0x0cac (e8 c0 12) add sp,0xc; tail Gate2401(this, 1) NEAR 0x0cbc
 *   add sp,6.
 * fn9  [0x0cc6,0x0d01) 59 B - the refresh (zero-frame):
 *   Scan3365(this) NEAR 0x0cdf (e8 83 26 -> 0x3365, the 1493-B
 *   scanner) add sp,4; this->[+0x7f] = 1 (0x0ce8);
 *   Gate2401(this, 0) NEAR 0x0cf7 add sp,6.
 * fn10 [0x0d01,0x0dca) 201 B - the resync (zero-frame):
 *   this->[+0xba] = 0 (0x0d15); Ord42Extents(this, &this->[+0xb2],
 *   &this->[+0xb6]) 0x0d36 add sp,0xc (the +0xb2/+0xb6 twin-slot
 *   sub-list pair); if [0xb2] == [0xb6] (0x0d49): sel = Ord2Get(
 *   this->[+0x66]) 0x0d5d add sp,4; Ord42Fill3(sel, 0, this) 0x0d70
 *   add sp,0xc; Ord2Set(this->[+0x66], 0) 0x0d86 add sp,8
 *   (ord2:0x103c); this->[+0x92] = 1 (0x0d90); else Ord42Move(
 *   this->[+0xb2], this->[+0xb2], this) 0x0db1 add sp,0xc
 *   (ord42:0x3d8d); WriteEb6(this) NEAR 0x0dc0 (e8 f3 00 -> 0x0eb6)
 *   add sp,4.
 * fn11 [0x0de6,0x0eb6) 208 B - the timer (fx11; the [bp+6] object's
 *   +0x44/+0x54 twin-sub-list walk with the Ord24Get/Slot45 call
 *   pair per item; see fndump_44 lines 1131-1206 for the full row
 *   cites - span classified, render cited).
 * fn12 [0x0eb6,0x0ed2) 28 B - the cell write (zero-frame):
 *   [0x4f4c]->[+0x14] = [bp+0xa]-derived mode byte (the write the
 *   fn7 arm reads). NON-EH beyond the CHK.
 * fn13 [0x0eec,0x0f4a) 94 B - the add/remove pair (frame 8): if
 *   byte [bp+0xe] (0x0efe): Add5(this->[+0x6e], [bp+0xa]) 0x0f1d
 *   (ord5:0x095b; NO sp clean until the 0x0f40 join add sp,8) else
 *   Ord5Remove(this->[+0x6e], [bp+0xa]) 0x0f3c (ord5:0x090e) - the
 *   id-list maintain slot.
 *
 * RUNS: [0x0dca,0x0de6) 28 B (2 fixups, md5 87f8774f) = fn11's EH
 *   block head (THE SHARED 28-B CELL TWIN - ord45's [0x190b,0x1927)
 *   is the same bytes); [0x0ed2,0x0eec) 26 B (0 fixups, md5
 *   9a2a2479) - pure-literal DATA cell.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i, LONG z);
                             /* ord24:0x0ec1 add sp,8 */
extern void far * far Ord2Get(void far *sel);
                             /* ord2:0x0b88 add sp,4 */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 */
extern void  far Ord42Fill3(void far *r, LONG zero, void far *this_);
                             /* ord42:0x3b9d add sp,0xc */
extern void  far Ord2Set(void far *sel, LONG v);   /* ord2:0x103c */
extern void  far Ord42Move(void far *a, void far *b, void far *this_);
                             /* ord42:0x3d8d add sp,0xc */
extern LONG  far Add5(void far *lst, LONG key);    /* ord5:0x095b */
extern void  far Ord5Remove(void far *lst, LONG key);
                             /* ord5:0x090e */

/* TU-local near-call targets (the push-cs NEAR slots). */
void far Touch2daa(void far *this_);          /* fn 0x2daa */
void far Rebuild2004(void far *this_);        /* fn 0x2004 */
void far Gate2401(void far *this_, WORD v);   /* fn 0x2401 */
void far Gate1e01(void far *this_, WORD mode, WORD v); /* fn 0x1e01 */
void far Apply1eba(void far *item, void far *this_);   /* fn 0x1eba */
void far Apply1f6f(void far *item, void far *this_);   /* fn 0x1f6f */
void far Scan3365(void far *this_);           /* fn 0x3365 */
void far WriteEb6(void far *this_);           /* fn 0x0eb6 */

#define DG_4f4c   (*(void far * near *)0x4f4c) /* script window */

void far Touch44(void far *this_)
{
    *(BYTE far *)((char far *)this_ + 0x91) = 1;       /* 0x0b7e */
    Touch2daa(this_);                   /* 0x0b8c NEAR add sp,4 */
}

void far Rebuild51(void far *this_)
{
    Rebuild2004(this_);                 /* 0x0baf NEAR add sp,4 */
    Gate2401(this_, 1);                 /* 0x0bbf NEAR add sp,6 */
}

void far ModeJump72(void far *this_)
{
    if (*(WORD far *)((char far *)DG_4f4c + 0x14) == 3)
        Gate1e01(this_, 8, 1);          /* 0x0bf7 NEAR add sp,8 */
    else
        Gate1e01(this_, 9, 1);          /* 0x0bf7 NEAR add sp,8 */
    Gate2401(this_, 1);                 /* 0x0c07 NEAR add sp,6 */
}

void far Split181(void far *this_)
{
    void far *item;

    if (*(LONG far *)((char far *)this_ + 0x3c) == 1L) {  /* 0x0c39 */
        if (*(LONG far *)((char far *)this_ + 0x88) != 0L) {
            item = Ord24Get(
                (char far *)this_ + 0x38,
                *(LONG far *)((char far *)this_ + 0x88), 0L);
                                        /* 0x0c60 add sp,8 */
            Apply1eba(item, this_);     /* 0x0c71 NEAR add sp,0xc */
        }
    } else if (*(LONG far *)((char far *)this_ + 0x3c) > 1L) {
        item = Ord24Get((char far *)this_ + 0x38,
                        *(LONG far *)((char far *)this_ + 0x88), 0L);
                                        /* 0x0c9b add sp,8 */
        Apply1f6f(item, this_);         /* 0x0cac NEAR add sp,0xc */
    }
    Gate2401(this_, 1);                 /* 0x0cbc NEAR add sp,6 */
}

void far Refresh59(void far *this_)
{
    Scan3365(this_);                    /* 0x0cdf NEAR add sp,4 */
    *(BYTE far *)((char far *)this_ + 0x7f) = 1;       /* 0x0ce8 */
    Gate2401(this_, 0);                 /* 0x0cf7 NEAR add sp,6 */
}

void far Resync201(void far *this_)
{
    *(BYTE far *)((char far *)this_ + 0xba) = 0;       /* 0x0d15 */
    Ord42Extents(this_, (char far *)this_ + 0xb2,
                 (char far *)this_ + 0xb6);            /* 0x0d36 */
    if (*(LONG far *)((char far *)this_ + 0xb2) ==
        *(LONG far *)((char far *)this_ + 0xb6)) {     /* 0x0d49 */
        Ord42Fill3(Ord2Get(
            *(void far * far *)((char far *)this_ + 0x66)),
            0L, this_);                 /* 0x0d70 add sp,0xc */
        Ord2Set(*(void far * far *)((char far *)this_ + 0x66), 0L);
                                        /* 0x0d86 add sp,8 */
        *(BYTE far *)((char far *)this_ + 0x92) = 1;   /* 0x0d90 */
    } else {
        Ord42Move(
            *(void far * far *)((char far *)this_ + 0xb2),
            *(void far * far *)((char far *)this_ + 0xb2), this_);
                                        /* 0x0db1 add sp,0xc */
    }
    WriteEb6(this_);                    /* 0x0dc0 NEAR add sp,4 */
}

void far CellWrite28(void far *this_, WORD mode)
{
    /* 0x0eb6: the [0x4f4c]->[+0x14] mode store (the fn7 read). */
    *(WORD far *)((char far *)DG_4f4c + 0x14) = mode;
}

void far AddRemove94(void far *this_, void far *id, BYTE add)
{
    if (add)                            /* 0x0efe cmp byte,0 */
        Add5(*(void far * far *)((char far *)this_ + 0x6e),
             (LONG)id);                 /* 0x0f1d */
    else
        Ord5Remove(*(void far * far *)((char far *)this_ + 0x6e),
                   (LONG)id);           /* 0x0f3c */
}

/* The RUNS [0x0dca,0x0de6) 87f8774f and [0x0ed2,0x0eec) 9a2a2479 are
 * DATA - no C body; cited for the census. */
