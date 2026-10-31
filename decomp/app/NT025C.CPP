/*
 * NT025C.CPP - MAIN16.DLL gid 0x1160 ord 45 @ 0x025c - the text-list
 * gate core (fns 3-9: release-all + show/hide + the pair-set gate +
 * the clear gate + the apply gate + the 0x88 gate + the sync/find
 * slot) - EH cell 0x2c3a (the segment's FIRST TU; fns 0-18 share it)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord45.bin
 * (6788 B, NE file off 0x6f000, 289 fixups), base 0x11600000.
 *
 * BYTE-IDENTITY: fns 0-2 are the Z-trio twin ([0x0048,0x00de) head +
 * [0x011a,0x019d) + [0x01d9,0x025c), TWIN = the 26-placement trio
 * family; head run [0x0000,0x0048) 72 B 13caeb31, blk60 runs
 * [0x00de,0x011a)/[0x019d,0x01d9) md5 341d1577) - rendered by
 * reference to
 * the PROVEN GA0048/ZX0048 trio render with THIS segment's EH cell
 * 0x2c3a and register args
 * ax = ord45:0x0000, bx = ord45:0x002a. THE IMPORT SEGMENT: 25 direct
 * KERNEL/USER import fixups live in fns 22/23/24 (see NW0D24/NX133D/
 * NY1927); the modref table is KERNEL/USER/WIN87EM (the WIN87EM
 * modref is present but unsited - census6 first).
 *
 * fn3 [0x025c,0x02ca) 110 B - release-all (frame 4, si = 0):
 *   loop si over this->[0xc] (0x029c movsx/jb): item = Ord24Get(
 *   this->[+0x18], si) 0x028a add sp,8; TextRelease33(item) 0x0294
 *   add sp,4 (ord33:0x055d); this->[+0x48] = 0 (0x02ad);
 *   this->[+0x4c] = 0 (0x02b9).
 * fn4 [0x02ca,0x0324) 90 B - the show/hide setter (zero-frame):
 *   if byte [bp+0xa]: ReleaseAll45(this) push-cs NEAR call 0x02e8
 *   (e8 71 ff -> 0x025c) add sp,4; this->[+0x91] = 1 (0x02f1);
 *   this->[+0xbb] = 0 (0x02fa); this->[+0x92] = 1 (0x0303);
 *   this->[+0x91] = 1 (0x030c); Ord44Relink(this) 0x0319 add sp,4
 *   (ord44:0x2daa).
 * fn5 [0x0324,0x0389) 101 B - the pair-set gate (zero-frame; args
 *   slot [bp+0xa], d1 [bp+0xe], d2 [bp+0x12], flag [bp+0x16]):
 *   if slot->[0] != d1 (0x033c 66-cmp) && !slot->[+9] (0x034a):
 *   slot->[0] = d1 (0x0353); slot->[+4] = d2 (0x035e);
 *   slot->[+8] = 1 (0x0366); Gate45(this, (LONG)flag) push-cs NEAR
 *   0x0377 (e8 02 01 -> 0x047c, the nop 0x0375 pad) add sp,8;
 *   slot->[+9] = 1 (0x0380).
 * fn6 [0x0389,0x03d1) 72 B - the clear gate (zero-frame): if
 *   !slot->[+9] (0x03a2) && slot->[0] != 0 (0x03a7): slot->[0] = 0
 *   (0x03b1); slot->[+4] = 0 (0x03bc); slot->[+8] = 1 (0x03c8).
 * fn7 [0x03d1,0x047c) 171 B - the apply gate (frame 4; si = [bp+0xe],
 *   di = [bp+0x10]): if slot->[+8] (0x03ee): Ord44Bind(this,
 *   slot->[0..2], slot->[+2], slot->[+4..6], si, di) 0x0410 add
 *   sp,0x10 (ord44:0x10a0 - EIGHT words); if slot->[0] == 0 (0x041a):
 *   Gate45(this, (LONG)si) push-cs NEAR 0x042f (nop 0x042d) add
 *   sp,8; item = Ord24Get(this->[+8], di) 0x0450 add sp,8;
 *   Sync45(this, item) push-cs NEAR 0x045d (nop 0x045b) add sp,8;
 *   slot->[+8] = 0 (0x0466); slot->[+9] = 0 (0x046e).
 * fn8 [0x047c,0x04d9) 93 B - THE GATE (the ord43 quad's OrdGate45
 *   slot): if this->[+0x88] < 0 (0x0497 jge): if this->[+0x88] == 0x12
 *   (0x049c) || [bp+0xa] == 0x12 (0x04a5): this->[+0x88] = -2
 *   (0x04af, 66-form feffffff); if this->[+0x88] > [bp+0xa] (0x04c2
 *   jle): this->[+0x88] = [bp+0xa] (0x04cf). The 0x12 == 18 == the
 *   terminal gate id (the ord43 0x13/2/3/4/7/0x12 gate rows).
 * fn9 [0x0536,0x05a9) 115 B - the sync slot (frame 8; the ord43
 *   quad's OrdSync45): [bp-6] = [bp+0xa]; if Find5(this->[+0x38],
 *   [bp-6]) != -1 (0x0560 ord5:0x0b5b; the 66-form shl/shrd pack
 *   0x0565) return 1 (0x0577); else Add5(this->[+0x38], [bp-6])
 *   0x059a add sp,8 (ord5:0x095b); return 0.
 *
 * RUN [0x04d9,0x0536) 93 B (0 fixups, md5 964ad313): pure-literal
 *   DATA table between fn8 and fn9 (no relocation entries; adjacent
 *   to fn10's dispatch family - cited, not named).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 -> dx:ax */
extern void  far TextRelease33(void far *item);
                             /* ord33:0x055d add sp,4 */
extern void  far Ord44Relink(void far *this_);
                             /* ord44:0x2daa add sp,4 */
extern void  far Ord44Bind(void far *this_, void far *a, WORD aw,
                           void far *b, WORD c, WORD d);
                             /* ord44:0x10a0 add sp,0x10 */
extern LONG  far Find5(void far *lst, LONG key);
                             /* ord5:0x0b5b - the family Find */
extern LONG  far Add5(void far *lst, LONG key);
                             /* ord5:0x095b add sp,8 */

/* TU-local forwarders (the near-call slots within this segment). */
void far Gate45(void far *this_, LONG gate);
WORD far Sync45(void far *this_, void far *item);

void far ReleaseAll45(void far *this_)
{
    WORD si;                            /* 0x026f */
    LONG i;                             /* [bp-6] */

    for (si = 0; (LONG)(int)si <
         *(LONG far *)((char far *)this_ + 0xc); si += 1) {
        i = (LONG)(int)si;              /* 0x0273 movsx */
        TextRelease33(Ord24Get(
            *(void far * far *)((char far *)this_ + 0x18), i));
                                        /* 0x028a/0x0294 */
    }
    *(LONG far *)((char far *)this_ + 0x48) = 0L;      /* 0x02ad */
    *(LONG far *)((char far *)this_ + 0x4c) = 0L;      /* 0x02b9 */
}

void far ShowHide45(void far *this_, BYTE flag)
{
    if (flag)                           /* 0x02db cmp byte,0 */
        ReleaseAll45(this_);            /* 0x02e8 NEAR add sp,4 */
    *(BYTE far *)((char far *)this_ + 0x91) = 1;       /* 0x02f1 */
    *(BYTE far *)((char far *)this_ + 0xbb) = 0;       /* 0x02fa */
    *(BYTE far *)((char far *)this_ + 0x92) = 1;       /* 0x0303 */
    *(BYTE far *)((char far *)this_ + 0x91) = 1;       /* 0x030c */
    Ord44Relink(this_);                 /* 0x0319 add sp,4 */
}

void far PairSet45(void far *this_, void far *slot, LONG d1, LONG d2,
                   LONG flag)
{
    if (*(LONG far *)((char far *)slot + 0) != d1 &&
        *(BYTE far *)((char far *)slot + 9) == 0) {    /* 0x033c/0x034a */
        *(LONG far *)((char far *)slot + 0) = d1;      /* 0x0353 */
        *(LONG far *)((char far *)slot + 4) = d2;      /* 0x035e */
        *(BYTE far *)((char far *)slot + 8) = 1;       /* 0x0366 */
        Gate45(this_, flag);            /* 0x0377 NEAR add sp,8 */
        *(BYTE far *)((char far *)slot + 9) = 1;       /* 0x0380 */
    }
}

void far PairClear45(void far *slot)
{
    if (*(BYTE far *)((char far *)slot + 9) == 0 &&
        *(LONG far *)((char far *)slot + 0) != 0L) {   /* 0x039d/0x03a7 */
        *(LONG far *)((char far *)slot + 0) = 0L;      /* 0x03b1 */
        *(LONG far *)((char far *)slot + 4) = 0L;      /* 0x03bc */
        *(BYTE far *)((char far *)slot + 8) = 1;       /* 0x03c8 */
    }
}

void far PairApply45(void far *this_, void far *slot, WORD c, WORD d)
{
    WORD si = c, di = d;                /* 0x03e5/0x03e8 */
    void far *item;                     /* 0x0453 */

    if (*(BYTE far *)((char far *)slot + 8) != 0) {    /* 0x03ee */
        Ord44Bind(this_,
            *(void far * far *)((char far *)slot + 0),
            *(WORD far *)((char far *)slot + 2),
            *(void far * far *)((char far *)slot + 4), si, di);
                                        /* 0x0410 add sp,0x10 */
        if (*(LONG far *)((char far *)slot + 0) == 0L) {/* 0x041a */
            Gate45(this_, (LONG)(int)si);  /* 0x042f NEAR add sp,8 */
        }
        item = Ord24Get(*(void far * far *)((char far *)this_ + 8),
                        (LONG)(int)di); /* 0x0450 add sp,8 */
        Sync45(this_, item);            /* 0x045d NEAR add sp,8 */
        *(BYTE far *)((char far *)slot + 8) = 0;       /* 0x0466 */
        *(BYTE far *)((char far *)slot + 9) = 0;       /* 0x046e */
    }
}

void far Gate45(void far *this_, LONG gate)
{
    LONG g = *(LONG far *)((char far *)this_ + 0x88);  /* 0x04bc */

    if (g >= 0)                         /* 0x0497 jge */
        return;
    if (g == 0x12L || gate == 0x12L)    /* 0x049c/0x04a5 */
        *(LONG far *)((char far *)this_ + 0x88) = -2L;
                                        /* 0x04af feffffff */
    if (*(LONG far *)((char far *)this_ + 0x88) > gate)
        *(LONG far *)((char far *)this_ + 0x88) = gate; /* 0x04cf */
}

WORD far Sync45w(void far *this_, void far *item)
{
    LONG key = (LONG)item;              /* 0x054c [bp-6] */

    if (Find5(*(void far * far *)((char far *)this_ + 0x38), key)
        != -1L)                         /* 0x0560 + 66-pack */
        return 1;                       /* 0x0577 */
    Add5(*(void far * far *)((char far *)this_ + 0x38), key);
                                        /* 0x059a add sp,8 */
    return 0;                           /* 0x057c */
}

/* The 93-B RUN [0x04d9,0x0536) is DATA (pure literals, 0 fixups,
 * md5 964ad313); no C body - cited for the census. */
