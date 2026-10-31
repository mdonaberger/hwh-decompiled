/*
 * LG0A16.CPP - MAIN16.DLL gid 0x1120 ord 37 @ 0x0a16 - the reset/
 * show module (fns 11-15: the gizmo reset, the 41-B forwarder twin,
 * the tl show/hide pair, the +0x49/+0x6f arming)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord37.bin,
 * base 0x11200000.
 *
 * fn11 [0x0a16,0x0a9f) 137 B - ResetGizmo(this): +0x96 dword = 0
 *   0x0a2c; si-loop to +0x1c count 0x0a6d-0x0a79: Fetch24(this+
 *   0x18, i) 0x0a51 add sp,8; Op11_1dad(item) 0x0a65 add sp,4; then
 *   WalkAll(this) 0x0a83 (push cs near call 0x1b30, add sp,4);
 *   Op48_1d4a(this) 0x0a90 add sp,4. NON-EH.
 * fn12 [0x0a9f,0x0ac8) 41 B - fwd Op48_1d29(this, a) 0x0abd add
 *   sp,8 (TWIN ord28@0xdd =ord33@0xdd =ord38@0x84 - the 41-B
 *   accessor law; the masked target resolves to seg48:0x1d29).
 * fn13 [0x0ac8,0x0b79) 177 B - ShowTl(this, on) (decomp
 *   FUN_1120_0ac8): if on && +0x9d == 0: Op21_049a(this+0x49)
 *   0x0af7 add sp,4; Op21_049a(this+0x6f) 0x0b09 add sp,4; +0x9d = 1
 *   0x0b13; if +0x9c == 0: si-loop 0x17 0x0b26-0x0b54: Fetch24
 *   (this+0x18, i) 0x0b3f add sp,8; Op11_1c91(item) 0x0b49 add
 *   sp,4; Op12_1e34(this+0x3a) 0x0b61 add sp,4; +0x9c = 1 0x0b6b.
 *   NON-EH.
 * fn14 [0x0b79,0x0bec) 115 B - HideTl(this) (decomp FUN_1120_0b79):
 *   if +0x9c != 0: si-loop 0x17: Fetch24 0x0bb2 add sp,8;
 *   Op11_1d14(item) 0x0bbc add sp,4; Op12_1ea6(this+0x3a) 0x0bd4
 *   add sp,4; +0x9c = 0 0x0bde. NON-EH.
 * fn15 [0x0bec,0x0c34) 72 B - ArmTl(this, on) (decomp
 *   FUN_1120_0bec): if on: Op21_049a(this+0x49) 0x0c0e; Op21_049a
 *   (this+0x6f) 0x0c20; +0x9d = 1 0x0c2a. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far Op11_1dad(void far *item);
                             /* seg11:0x1dad add sp,4 */
extern void       far Op11_1c91(void far *item);
                             /* seg11:0x1c91 add sp,4 */
extern void       far Op11_1d14(void far *item);
                             /* seg11:0x1d14 add sp,4 */
extern void       far Op48_1d29(void far *w, WORD a);
                             /* seg48:0x1d29 add sp,8 */
extern void       far Op48_1d4a(void far *w);
                             /* seg48:0x1d4a add sp,4 */
extern void       far Op21_049a(void far *sub);
                             /* seg21:0x049a add sp,4 */
extern void       far Op12_1e34(void far *r);
                             /* seg12:0x1e34 add sp,4 */
extern void       far Op12_1ea6(void far *r);
                             /* seg12:0x1ea6 add sp,4 */
extern void far * far Fetch24(void far *arr, LONG idx);
                             /* seg24:0x0ec1 add sp,8 */

extern void      far WalkAll(void far *w);
                             /* fn51 (LO1ACE) - the landed spelling */

void far ResetGizmo(void far *w)
{
    LONG i;
    void far *item;

    *(LONG far *)((char far *)w + 0x96) = 0L;        /* 0x0a2c */
    for (i = 0; *(LONG far *)((char far *)w + 0x1c) > i; i += 1L) {
                                        /* 0x0a6d-0x0a79 */
        item = Fetch24((char far *)w + 0x18, i);     /* 0x0a51 */
        Op11_1dad(item);                /* 0x0a65 add sp,4 */
    }
    WalkAll(w);                         /* 0x0a83 push cs, add sp,4 */
    Op48_1d4a(w);                       /* 0x0a90 add sp,4 */
}

void far Fwd12(void far *w, WORD a)
{
    Op48_1d29(w, a);                    /* 0x0abd add sp,8 */
}

void far ShowTl(void far *w, WORD on)
{
    WORD i;
    void far *item;

    if (on != 0 && *(BYTE far *)((char far *)w + 0x9d) == 0) {
                                        /* 0x0adb/0x0aea */
        Op21_049a((char far *)w + 0x49);             /* 0x0af7 */
        Op21_049a((char far *)w + 0x6f);             /* 0x0b09 */
        *(BYTE far *)((char far *)w + 0x9d) = 1;     /* 0x0b13 */
    }
    if (*(BYTE far *)((char far *)w + 0x9c) == 0) {  /* 0x0b1c */
        for (i = 0; i < 0x17; i += 1) { /* 0x0b26-0x0b54 the 23 loop */
            item = Fetch24((char far *)w + 0x18, (LONG)i);
                                        /* 0x0b3f add sp,8 */
            Op11_1c91(item);            /* 0x0b49 add sp,4 */
        }
        Op12_1e34((char far *)w + 0x3a);             /* 0x0b61 */
        *(BYTE far *)((char far *)w + 0x9c) = 1;     /* 0x0b6b */
    }
}

void far HideTl(void far *w)
{
    WORD i;
    void far *item;

    if (*(BYTE far *)((char far *)w + 0x9c) != 0) {  /* 0x0b8f */
        for (i = 0; i < 0x17; i += 1) { /* 0x0b97-0x0bc7 */
            item = Fetch24((char far *)w + 0x18, (LONG)i);
                                        /* 0x0bb2 add sp,8 */
            Op11_1d14(item);            /* 0x0bbc add sp,4 */
        }
        Op12_1ea6((char far *)w + 0x3a);             /* 0x0bd4 */
        *(BYTE far *)((char far *)w + 0x9c) = 0;     /* 0x0bde */
    }
}

void far ArmTl(void far *w, WORD on)
{
    if (on != 0) {                      /* 0x0bfd */
        Op21_049a((char far *)w + 0x49);             /* 0x0c0e */
        Op21_049a((char far *)w + 0x6f);             /* 0x0c20 */
        *(BYTE far *)((char far *)w + 0x9d) = 1;     /* 0x0c2a */
    }
}
