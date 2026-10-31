/*
 * IF08EE.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x08ee - the sound/wave
 * object trio (fns 22-24; the ord30 HF1ACE-class family)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn22 [0x08ee,0x0970) 130 B - WaveNew(this LONG): null -> FarAlloc
 *   (0x42) seg1:0x402a 0x0906..0x090d (je 0x960); WaveInit7(seg7:0xca8)
 *   0x091a..0x0925; vt pair {0xc50, sel(seg33-self - SEG fixup
 *   0x21:0xc48 + literal 0xc50)} 0x0928..0x0935; TextListInit
 *   (this+0x1e, 0) 0x0936..0x0948 (add sp,8); TextListInit
 *   (this+0x2e, 0) 0x094b..0x095d; gInstCount inc 0x0960. NON-EH.
 * fn23 [0x0970,0x09f1) 129 B - WaveFree(this, flag): si=flag;
 *   gInstCount dec 0x0985; null skip (74 5a); vt reset {0xc50, sel}
 *   0x0992..0x099f; Release(this+0x2e, 2) seg34:0xf3c 0x09a0..0x09b1;
 *   Release(this+0x1e, 2) 0x09b4..0x09c5; WaveDrop(seg7:0xd36)
 *   (this, 0) 0x09c8..0x09d5 (add sp,6); test si,1 -> FarFree
 *   seg1:0x3f8a 0x09de..0x09e9. NON-EH.
 * fn24 [0x09f1,0x0ac5) 212 B - WaveLoad(this, rec LONG, a WORD):
 *   si=a [bp+0xa]; this->+8 = si 0x0a06..0x0a0c; DynListPut
 *   (seg7:0xdcf)(this, 0, rec, si) 0x0a0d..0x0a1f (add sp,0xc);
 *   r1 = WaveScan(seg7:0xf37)(this) 0x0a22..0x0a2d -> EntryAdopt
 *   (this+0x0e <- pair) seg34:0x10a6 0x0a30..0x0a41; r2 = Scan ->
 *   EntryAdopt(this+0x1e) 0x0a44..0x0a63; r3 = Scan -> EntryAdopt
 *   (this+0x2e) 0x0a66..0x0a85; this->+0x3e = WaveCount(seg7:0xe5e)
 *   (this) 0x0a88..0x0a9c; this->+0x40 = Count(this) 0x0a9d..0x0ab1;
 *   WaveDone(seg7:0xda3)(this) 0x0ab2..0x0abd. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far WaveInit7(void far *p);
                             /* seg7:0x0ca8 */
extern void       far WaveDrop7(void far *p, WORD flag);
                             /* seg7:0x0d36 */
extern void       far DynListPut7(void far *lst, WORD op, LONG v,
                                  WORD a);
                             /* seg7:0x0dcf (add sp,0xc) */
extern LONG       far WaveScan7(void far *p);
                             /* seg7:0x0f37 */
extern WORD       far WaveCount7(void far *p);
                             /* seg7:0x0e5e */
extern void       far WaveDone7(void far *p);
                             /* seg7:0x0da3 */
extern void       far EntryAdopt34(void far *dst, void far *src);
                             /* seg34:0x10a6 */
extern void       far Release34(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */

#define gInstCount (*(LONG near *)0x10)
#define WAVE_VT    ((void far *)0xc50L)   /* = seg33:0x0c50 (SELF) */

void far * far WaveNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x42);             /* 0x0906 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    WaveInit7(p);                       /* 0x091a */
    *(void far * far *)p = WAVE_VT;     /* 0x0928 vt pair */
    TextListInit((char far *)p + 0x1e, (void far *)0L);  /* 0x0936 */
    TextListInit((char far *)p + 0x2e, (void far *)0L);  /* 0x094b */
    gInstCount += 1;                    /* 0x0960 */
    return p;
}

void far WaveFree(void far *p, WORD flag)
{
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x0985 */
    if (p == (void far *)0L)            /* 0x098b */
        return;
    *(void far * far *)p = WAVE_VT;     /* 0x0992 */
    Release34((char far *)p + 0x2e, 2);           /* 0x09a0 */
    Release34((char far *)p + 0x1e, 2);           /* 0x09b4 */
    WaveDrop7(p, 0);                    /* 0x09c8 */
    if (f & 1)                          /* 0x09d8 */
        FarFree(p);                     /* 0x09de */
}

void far WaveLoad(void far *p, LONG rec, WORD a)
{
    LONG r;                             /* scan result */

    *(WORD far *)((char far *)p + 8) = a;         /* 0x0a06 */
    DynListPut7(p, 0, rec, a);          /* 0x0a0d */
    r = WaveScan7(p);                   /* 0x0a22 */
    EntryAdopt34((char far *)p + 0x0e, &r);       /* 0x0a30 */
    r = WaveScan7(p);                   /* 0x0a44 */
    EntryAdopt34((char far *)p + 0x1e, &r);       /* 0x0a52 */
    r = WaveScan7(p);                   /* 0x0a66 */
    EntryAdopt34((char far *)p + 0x2e, &r);       /* 0x0a74 */
    *(WORD far *)((char far *)p + 0x3e) = WaveCount7(p);
    *(WORD far *)((char far *)p + 0x40) = WaveCount7(p);
    WaveDone7(p);                       /* 0x0ab2 */
}
