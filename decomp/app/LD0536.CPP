/*
 * LD0536.CPP - MAIN16.DLL gid 0x1118 ord 36 @ 0x0536 - the resource
 * module (fns 21-26, ALL NEW bodies; decomp FUN_1118_0638/0x0691/
 * 0x0788) - EH cell 0x26f0 = THE ORD-37 TU's cell (this module is the
 * ord-37 TU's opening block; the linker placed its head here)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord36.bin,
 * base 0x11180000. Object: +0 tag 0x7cc raw, +2 vt offset FX
 * ord36:0x07c4 (the efbecc9e 12-B vt cell's placement at this
 * segment's tail), +4 res word, +8 handle dword, +0xc/+0xe args,
 * +0x10 state word. THE [0x4f0c] APIVTBL SLOT LAW: +0xac query /
 * +0xb0 set / +0xb4 clear (the RR0727 law; slots byte-cited).
 *
 * fn21 [0x0536,0x05bd) 135 B - RsrcCtor(this in/out, w1, w2):
 *   if !this: this = FarAlloc(0x12) 0x0551 add sp,2; RsrcOpA1c(this,
 *   w1, w2) 0x056f add sp,8 (seg22:0x0a1c); stamp +2 = ord36:0x07c4
 *   0x057d, +0 = 0x7cc raw 0x057f; +0xe = w1 0x058a; +0xc = w2
 *   0x0594; +8 dword = 0 0x059b; +0x10 = 1 0x05a7; inc gInstCount
 *   0x05ad; return this (dx:ax). NON-EH.
 * fn22 [0x05bd,0x0638) 123 B - RsrcDtor(this, flag): dec gInstCount
 *   0x05d2; stamp; if +8 dword != 0 0x05f0: apiClrB4(this->handle)
 *   0x0607 add sp,4; RsrcOpA80(0, this) 0x0618 add sp,6 (seg22:
 *   0x0a80); if flag&1: FarFree(this) 0x062c add sp,4. NON-EH.
 * fn23 [0x0638,0x0691) 89 B - RsrcReload(this) (decomp
 *   FUN_1118_0638): if +8 != 0: apiClrB4 0x0663; apiSetB0(this->arg
 *   dword [+0xc], this->res [+4]? no - push +0xc dword, +0xa word
 *   arg [bp+0xa]) 0x067a add sp,6 -> +8 = dx:ax. NON-EH.
 * fn24 [0x0691,0x071c) 139 B - RsrcSetRes(this, w1 [bp+0xa], w2
 *   [bp+0xc]) (decomp FUN_1118_0691): +0xe = w1 0x06a9; +0xc = w2
 *   0x06b3; if +8 != 0: old = apiQryAc(this->handle) 0x06d1 add
 *   sp,4 -> [bp-4]; apiClrB4 0x06eb; apiSetB0(+0xc dword, old word)
 *   0x0702 add sp,6 -> +8 = dx:ax. NON-EH.
 * fn25 [0x071c,0x0788) 108 B - RsrcFlush(this): if +8 == 0: +0x10 =
 *   1 0x073b; else: +0x10 = apiQryAc 0x0752; apiClrB4 0x0770; +8
 *   dword = 0 0x077b. NON-EH.
 * fn26 [0x0788,0x07c4) 60 B - RsrcEnsure(this, w) (decomp
 *   FUN_1118_0788): if +0x10 == 1 return 0x07a1; push +0x10 word,
 *   this far; push cs + near call 0x638 0x07b1 (THE PUSH-CS NEAR-
 *   CALL LAW - fn23 far-called) add sp,6; +0x10 = 1 0x07ba.
 *   NON-EH.
 *
 * RUN [0x07c4,0x07d0) 12 B (2 fixups, md5 efbecc9e) = the shared
 * type-desc/vt cell (=ord24@0x8c5 =ord25@0x1a16 =ord26@0x10c0
 * =ord27@0x045f =ord28@0xcc6 =ord29@0x17c3 =ord30@0x580
 * =ord32@0x1960 =ord33@0x63a =ord34@0xbd9 =ord35@0x21e2
 * =ord38@0x9d6 =ord39@0x790 - the FOURTEENTH placement).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far RsrcOpA1c(void far *r, WORD w1, WORD w2);
                             /* seg22:0x0a1c add sp,8 */
extern void       far RsrcOpA80(void far *a, void far *r);
                             /* seg22:0x0a80 (0, this) add sp,6 */
extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a add sp,2 */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a add sp,4 */

/* the [0x4f0c] APIVTBL slots (the RR0727 law; les bx,[0x4f0c] then
 * lcall es:[bx+slot]) */
extern WORD       far apiQryAc(void far *handle);
                             /* es:[bx+0xac] slot, add sp,4 */
extern void far * far apiSetB0(LONG key, WORD arg);
                             /* es:[bx+0xb0] slot, add sp,6 (dx:ax) */
extern void       far apiClrB4(void far *handle);
                             /* es:[bx+0xb4] slot, add sp,4 */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */

static void far RsrcReload(void far *r);   /* fn23 (the push-cs target) */

void far * far RsrcCtor(void far *r, WORD w1, WORD w2)
{
    if ((char far *)r == (char far *)0L) {           /* 0x054c */
        r = FarAlloc(0x12);             /* 0x0551 add sp,2 */
        if ((char far *)r == (char far *)0L)
            return (void far *)0L;      /* 0x0560 */
    }
    RsrcOpA1c(r, w1, w2);               /* 0x056f add sp,8 */
    *(WORD far *)((char far *)r + 2) = (WORD)0x07c4;
                                        /* 0x057d FX ord36:0x07c4 vt */
    *(WORD far *)((char far *)r) = 0x7cc;            /* 0x057f tag */
    *(WORD far *)((char far *)r + 0xe) = w1;         /* 0x058a */
    *(WORD far *)((char far *)r + 0xc) = w2;         /* 0x0594 */
    *(LONG far *)((char far *)r + 8) = 0L;           /* 0x059b */
    *(WORD far *)((char far *)r + 0x10) = 1;         /* 0x05a7 */
    gInstCount += 1L;                   /* 0x05ad */
    return r;                           /* 0x05b3 dx:ax */
}

void far RsrcDtor(void far *r, WORD flag)
{
    WORD keep = flag;                   /* si */

    gInstCount -= 1L;                   /* 0x05d2 */
    if (r != (void far *)0L) {          /* 0x05d8 */
        *(WORD far *)((char far *)r + 2) = (WORD)0x07c4;
                                        /* 0x05e6 FX ord36:0x07c4 */
        *(WORD far *)((char far *)r) = 0x7cc;        /* 0x05e8 */
        if (*(LONG far *)((char far *)r + 8) != 0L) {   /* 0x05f0 */
            apiClrB4(*(void far * far *)((char far *)r + 8));
                                        /* 0x0607 add sp,4 */
        }
        RsrcOpA80((void far *)0L, r);   /* 0x0618 add sp,6 */
    }
    if (keep & 1)                       /* 0x061f */
        FarFree(r);                     /* 0x062c add sp,4 */
}

static void far RsrcReload(void far *r)
{
    if (*(LONG far *)((char far *)r + 8) != 0L) {    /* 0x064c */
        apiClrB4(*(void far * far *)((char far *)r + 8));
                                        /* 0x0663 add sp,4 */
    }
    *(void far * far *)((char far *)r + 8) =
        apiSetB0(*(LONG far *)((char far *)r + 0xc),
                 *(WORD far *)((char far *)r + 0xa));
                                        /* 0x067a add sp,6 -> +8 */
}

void far RsrcSetRes(void far *r, WORD w1, WORD w2)
{
    WORD old;                           /* [bp-4] */

    *(WORD far *)((char far *)r + 0xe) = w1;         /* 0x06a9 */
    *(WORD far *)((char far *)r + 0xc) = w2;         /* 0x06b3 */
    if (*(LONG far *)((char far *)r + 8) != 0L) {    /* 0x06ba */
        old = apiQryAc(*(void far * far *)((char far *)r + 8));
                                        /* 0x06d1 add sp,4 */
        apiClrB4(*(void far * far *)((char far *)r + 8));
                                        /* 0x06eb add sp,4 */
        *(void far * far *)((char far *)r + 8) =
            apiSetB0(*(LONG far *)((char far *)r + 0xc), old);
                                        /* 0x0702 add sp,6 */
    }
}

void far RsrcFlush(void far *r)
{
    if (*(LONG far *)((char far *)r + 8) == 0L) {    /* 0x0730 */
        *(WORD far *)((char far *)r + 0x10) = 1;     /* 0x073b */
        return;                         /* 0x0741 */
    }
    *(WORD far *)((char far *)r + 0x10) =
        apiQryAc(*(void far * far *)((char far *)r + 8));
                                        /* 0x0752 add sp,4 */
    apiClrB4(*(void far * far *)((char far *)r + 8));
                                        /* 0x0770 add sp,4 */
    *(LONG far *)((char far *)r + 8) = 0L;           /* 0x077b */
}

WORD far RsrcEnsure(void far *r, WORD w)
{
    if (*(WORD far *)((char far *)r + 0x10) == 1)    /* 0x079c */
        return 0;                       /* 0x07c0 */
    RsrcReload(r);                      /* 0x07b1 push cs + near call
                                        * 0x638, add sp,6 (arg +0x10
                                        * passed at [bp+0xa] in the
                                        * far frame) */
    *(WORD far *)((char far *)r + 0x10) = 1;         /* 0x07ba */
    return 0;
}
