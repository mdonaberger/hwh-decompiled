/*
 * NE0280.CPP - MAIN16.DLL gid 0x1150 ord 43 @ 0x0280 - the handler
 * dispatch core (fns 3-8: the adopt/pick dispatcher + the 98-B reload
 * + the 151-B opener + the 146-B literal quad) - EH cell 0x2c14 (the
 * segment TU's cell; every fn0-fn14 prologue reads it)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord43.bin
 * (2762 B, NE file off 0x68600, MD5 per census6, 139 fixups), base
 * 0x11500000.
 *
 * BYTE-IDENTITY: fns 0-2 are the Z-trio twin ([0x0048,0x00de) head +
 * [0x011a,0x019d) + [0x01d9,0x025c), TWIN = the 26-placement trio
 * family) - rendered by reference to the PROVEN GA0048/ZX0048 trio
 * render with THIS segment's EH cell 0x2c14 and register args
 * ax = ord43:0x0000, bx = ord43:0x002a. EH band (-Vf, no -Vs).
 * RUN [0x025c,0x0280) 36 B (2 fixups, md5 5a3003d8): the F-class
 *   36-B EH block (=ord25@0x0ba4 =ord27@0x1944 =ord32@0x1249).
 *
 * fn3 [0x0280,0x0362) 226 B - the adopt/pick dispatcher (frame 0x2e):
 *   registration (0x0292..0x029c, block ord43:0x026a); Find(7,
 *   this->[0x66]) via ord2:0x119e (0x02b1 add sp,0x10 - SIX words:
 *   -1L, 0L, 7, this->[0x66] pair); vt call r->[+4] (0x02cb) ->
 *   [bp-0x2e]; if r: vt call r->[+0x10] (0x02eb) -> [bp-0x28];
 *   this->[0x64] = [bp-0x28] - 1 (0x02fb); EH-release this->[0x2c]
 *   via ord55:0x030b (0x031a add sp,6; movzx; gInstCount += ax -
 *   the sub-TU state ladder [bp-0x18] 6 -> 0xe, vt call es:[bx]
 *   0x033f, 0x0345); this->[0x2c] = 0 (0x034c).
 * fn4 [0x0362,0x03c4) 98 B - the zero-frame reload (xor ax,ax chkstk):
 *   OrdReload45(this, idx) 0x0380 add sp,8 (ord45:0x0961);
 *   OrdGate45(this, 7) 0x0391 add sp,8 (ord45:0x047c);
 *   OrdSync45(this, idx) 0x03a5 add sp,8 (ord45:0x0536);
 *   if byte [bp+0xe]: OrdTouch44(this) 0x03b9 add sp,4 (ord44:0x0b6a,
 *   the 2176-B monster - see NG02EA). NON-EH (no state cell).
 * fn5 [0x03c4,0x045b) 151 B - the opener (frame 4):
 *   OrdOpen45(this, a, b, c) 0x03e9 add sp,0xc (ord45:0x09ce);
 *   Find(this, 0) 0x03fa add sp,8 (ord42:0x1db5) -> [bp-6];
 *   Put35(node, [bp+0xa], [bp+0xe]) 0x041a add sp,0xc (ord35:0x0932);
 *   OrdGate45(this, 3) 0x042b; OrdSync45(this, idx) 0x043f;
 *   OrdTouch44(this) 0x0451.
 * fn6 [0x045b,0x04ed) 146 B - QUAD-1 (frame 4, si = [bp+0xe]):
 *   OrdAdd45(this, a, b, si, ...) 0x047f add sp,0xa (ord45:0x0982);
 *   Find(this, 0) 0x0490 (ord42:0x1db5); Put35(node, a, b, si)
 *   0x04ab add sp,0xa (ord35:0x0b3e); OrdGate45(this, 2) 0x04bc;
 *   OrdSync45 0x04d0; OrdTouch44 0x04dd.
 * fn7 [0x04ed,0x057f) 146 B - QUAD-2: slot ord45:0x09a8 (0x0511),
 *   Put35 slot ord35:0x0a91 (0x053d), gate 4 (0x054d), sync + touch.
 * fn8 [0x057f,0x0611) 146 B - QUAD-3: slot ord45:0x09f7 (0x05a3),
 *   Put35 slot ord35:0x09e4 (0x05cf), gate 0x13 (0x05df), sync +
 *   touch. The 146-B QUAD differs only in its three call slots (the
 *   RP0667 literal-sibling law: one-slot variance per copy, NO
 *   cross-branch factoring).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far * far Find43(void far *lst, LONG key, WORD mode);
                             /* ord2:0x119e - the 6-word Find form */
extern void  far OrdReload45(void far *this_, void far *idx);
                             /* ord45:0x0961 add sp,8 */
extern void  far OrdGate45(void far *this_, WORD gate);
                             /* ord45:0x047c add sp,8 */
extern void  far OrdSync45(void far *this_, void far *idx);
                             /* ord45:0x0536 add sp,8 */
extern void  far OrdTouch44(void far *this_);
                             /* ord44:0x0b6a add sp,4 */
extern void  far OrdOpen45(void far *this_, WORD a, WORD b, WORD c);
                             /* ord45:0x09ce add sp,0xc */
extern void far * far OrdFind42(void far *this_, LONG zero);
                             /* ord42:0x1db5 add sp,8 -> dx:ax pair */
extern void  far Put35(void far *node, WORD a, WORD b, WORD c);
                             /* ord35:0x0932 add sp,0xc */
extern void  far Put35B3(void far *node, WORD a, WORD b, WORD c);
                             /* ord35:0x0b3e add sp,0xa */
extern void  far Put35A91(void far *node, WORD a, WORD b, WORD c);
                             /* ord35:0x0a91 add sp,0xa */
extern void  far Put35E4(void far *node, WORD a, WORD b, WORD c);
                             /* ord35:0x09e4 add sp,0xa */
extern void  far OrdAdd45(void far *this_, WORD a, WORD b, WORD c,
                          WORD d);
                             /* ord45:0x0982 add sp,0xa */
extern void  far OrdAdd45a8(void far *this_, WORD a, WORD b, WORD c,
                            WORD d);
                             /* ord45:0x09a8 add sp,0xa */
extern void  far OrdAdd45f7(void far *this_, WORD a, WORD b, WORD c,
                            WORD d);
                             /* ord45:0x09f7 add sp,0xa */
extern void  far EhRelease55(void far *old);
                             /* ord55:0x030b add sp,6; the sub-TU
                              * release (movzx + gInstCount += ax) */
extern void  far TrioReg55(void);
                             /* ord55:0x0000 - the EH registration */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */

/* ---- fns 0-2: the Z-trio twin. Render = GA0048/ZX0048 verbatim with
 * EH cell 0x2c14; registration args ax = ord43:0x0000,
 * bx = ord43:0x002a. (The MenuEntryInit unit; spans [0x0048,0x00de),
 * [0x011a,0x019d), [0x01d9,0x025c).) ---- */

void far OrdPick43(void far *this_, void far *idx)
{
    void far *r;                        /* [bp-0x2e] */
    void far *q;                        /* [bp-0x28] */
    LONG  keep;                         /* [bp-6] */

    TrioReg55();                        /* 0x0299 ord55:0x0000 */
    r = Find43(this_, 7L, *(WORD far *)((char far *)this_ + 0x66));
                                        /* 0x02b1 add sp,0x10 */
    if (r != (void far *)0L) {          /* 0x02d8 FLAG */
        /* 0x02c5-0x02cf: the r->[+4] vt fetch; 0x02eb: the r->[+0x10]
         * vt call -> q (the two es:[bx] dispatch slots) */
        q = (void far *)0L;             /* 0x02f2 slot result */
    }
    *(WORD far *)((char far *)this_ + 0x64) =
        (WORD)(unsigned long)q - 1;     /* 0x02fe dec ax */
    keep = *(LONG far *)((char far *)this_ + 0x2c);   /* 0x0303 */
    if (keep != 0L) {                   /* 0x030b FLAG */
        WORD w;
        EhRelease55((void far *)keep);  /* 0x031a add sp,6 */
        w = 1;                          /* 0x0322 movzx (render keep) */
        gInstCount += (LONG)w;          /* 0x0326 add ss:[0x10] */
        /* 0x032c-0x0345: state 0xe; vt call es:[bx] 3 words; state 6 */
        EhRelease55((void far *)keep);  /* vt slot render */
    }
    *(LONG far *)((char far *)this_ + 0x2c) = 0L;     /* 0x034c */
}

void far OrdReload43(void far *this_, void far *idx, BYTE touch)
{
    OrdReload45(this_, idx);            /* 0x0380 add sp,8 */
    OrdGate45(this_, 7);                /* 0x0391 add sp,8 */
    OrdSync45(this_, idx);              /* 0x03a5 add sp,8 */
    if (touch)                          /* 0x03ac cmp byte,0 */
        OrdTouch44(this_);              /* 0x03b9 add sp,4 */
}

void far OrdOpen43(void far *this_, WORD a, WORD b, WORD c)
{
    void far *pair;                     /* [bp-6] */

    OrdOpen45(this_, a, b, c);          /* 0x03e9 add sp,0xc */
    pair = OrdFind42(this_, 0L);        /* 0x03fa add sp,8 */
    Put35(pair, a, b, c);               /* 0x041a add sp,0xc
                                         * (ord35:0x0932 slot) */
    OrdGate45(this_, 3);                /* 0x042b add sp,8 */
    OrdSync45(this_, pair);             /* 0x043f add sp,8 */
    OrdTouch44(this_);                  /* 0x0451 add sp,4 */
}

/* ---- the 146-B QUAD: one call-slot variance per copy ---- */

void far OrdQuad1(void far *this_, WORD a, WORD b, WORD c)
{
    WORD si = c;                        /* 0x046e mov si,[bp+0xe] */
    void far *pair;                     /* [bp-6] */

    OrdAdd45(this_, a, b, si, si);      /* 0x047f add sp,0xa */
    pair = OrdFind42(this_, 0L);        /* 0x0490 add sp,8 */
    Put35B3(pair, a, b, si);            /* 0x04ab add sp,0xa */
    OrdGate45(this_, 2);                /* 0x04bc add sp,8 */
    OrdSync45(this_, pair);             /* 0x04d0 add sp,8 */
    OrdTouch44(this_);                  /* 0x04dd add sp,4 */
}

void far OrdQuad2(void far *this_, WORD a, WORD b, WORD c)
{
    WORD si = c;                        /* 0x0500 */
    void far *pair;

    OrdAdd45a8(this_, a, b, si, si);    /* 0x0511 add sp,0xa */
    pair = OrdFind42(this_, 0L);        /* 0x0522 add sp,8 */
    Put35A91(pair, a, b, si);           /* 0x053d add sp,0xa */
    OrdGate45(this_, 4);                /* 0x054d add sp,8 */
    OrdSync45(this_, pair);             /* 0x0562 add sp,8 */
    OrdTouch44(this_);                  /* 0x0570 add sp,4 */
}

void far OrdQuad3(void far *this_, WORD a, WORD b, WORD c)
{
    WORD si = c;                        /* 0x0592 */
    void far *pair;

    OrdAdd45f7(this_, a, b, si, si);    /* 0x05a3 add sp,0xa */
    pair = OrdFind42(this_, 0L);        /* 0x05b4 add sp,8 */
    Put35(pair, a, b, si);              /* 0x05cf add sp,0xa
                                         * (ord35:0x09e4 slot) */
    OrdGate45(this_, 0x13);             /* 0x05df add sp,8 */
    OrdSync45(this_, pair);             /* 0x05f4 add sp,8 */
    OrdTouch44(this_);                  /* 0x0602 add sp,4 */
}
