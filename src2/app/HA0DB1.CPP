/*
 * HA0DB1.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x0db1 - the scene
 * ping + the 2nd ctor (fns 19-20)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn19 [0x0db1,0x0dd6)  37 B - ScenePing(): CHK(0); push the
 *   [0x4f52]/[0x4f50] pair; lcall seg42:0x3502 0x0dca..0x0dcf
 *   (add sp,4). NON-EH. (RUN [0x0eda,0x0f96) 188 B =ord27@0x0dd4
 *   byte-equal follows - the APIV-side shared table.)
 * fn20 [0x0dd6,0x0eda) 260 B - PropNew2(this LONG, rec LONG):
 *   CHK(0xc) 0x0de0; EH OFF; null this -> FarAlloc(0x4c) 0x0def..
 *   0x0e01 (je 0xec7, 0f 84 c2 00 at 0x0e01); fn16() cwde push;
 *   PropInit9b(this, 3, n) lcall seg9:0xab8 (FUN_1040_0ab8 cell)
 *   0x0e0f..0x0e1a (add sp,0xa); vt pairs (0xee2/0xf3e, seg fix
 *   0xeda) 0x0e1d..0x0e39; eax = [bp+a]->+8 dword -> [bp-0xc]
 *   0x0e3a..0x0e45; ScanFields(this+0x48, this+0x4a, ss:&[bp-8],
 *   ss:&[bp-6], ds:0x20cf, [bp-0xa], [bp-0xc]) lcall seg1:0x2c65
 *   0x0e64..0x0e73 (add sp,0x18) -> [bp-4]; == 4 -> ok je 0xeb1;
 *   ErrBuild7 (0xffff:0x1a05) lcall seg54:0xeeb 0x0e96..0x0e9b;
 *   RecFail10 (ds:0x19d1) lcall seg55:0x18c9 0x0ea3..0x0eae (add
 *   sp,0x1a); TokenPut([bp-8]) lcall seg12:0x641 (FUN_1058_0641)
 *   0x0eb1..0x0eb9 (add sp,2) -> +0x44/+0x46 pair 0x0ebc..0x0ec3;
 *   gInstCount inc; return this.
 *
 * The 4-field grammar (ds:0x20cf) vs PropNew's 3 = the record
 * variants. The seg12:0x641 put cell closes the +0x44 id.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void       far PropInit9b(void far *p, WORD a, WORD n);
                             /* seg9:0x0ab8 (FUN_1040_0ab8) */
extern void far * far FarAlloc(WORD cb);
extern WORD       far ScanFields(void far *o1, void far *o2,
                                 void far *fmt, ...);
                             /* seg1:0x2c65 */
extern void       far ErrBuild7(void far *out, LONG a, LONG b,
                                LONG c, WORD n, void far *lit, LONG d);
                             /* seg54:0x0eeb */
extern void       far RecFail10(void far *rec, WORD sseg,
                                void far *lit);
                             /* seg55:0x18c9 */
extern void       far TokenPut(void far *w);
                             /* seg12:0x0641 (FUN_1058_0641) */
extern void       far ScenePing42(void far *h);
                             /* seg42:0x3502 via the [0x4f50] pair */
extern WORD        far PropClass16(void);
                             /* fn16 @ 0x0c3a (same TU) */

#define gInstCount (*(LONG near *)0x10)

void far ScenePing(void)
{
    ScenePing42(*(void far * near *)0x4f50);    /* 0x0dca */
}

void far * far PropNew2(LONG thisp, LONG rec)
{
    void far *p = *(void far * far *)&thisp;
    BYTE  l1[8];                        /* [bp-6]/[bp-8] */
    WORD  nf;                           /* [bp-4] */

    if (p == (void far *)0L) {
        p = FarAlloc(0x4c);             /* 0x0def */
        if (p == (void far *)0L)
            return p;
    }
    PropInit9b(p, 3, PropClass16());    /* 0x0e0f */
    *(void far * far *)p = (void far *)0xee2L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0xf3eL;
    nf = ScanFields((char far *)p + 0x48, (char far *)p + 0x4a,
                    MK_FP(0 /*ds*/, 0x20cf), l1,
                    *(LONG far *)((char far *)&rec + 8));
    if (nf != 4) {                      /* 0x0e79 */
        ErrBuild7(l1, 0, 0, 0, 5, MK_FP(0 /*seg8*/, 0x1a05), 0);
        RecFail10(l1, FP_SEG(l1), MK_FP(0 /*seg8*/, 0x19d1));
    }
    TokenPut(l1);                       /* 0x0eb1 -> +0x44 pair */
    gInstCount += 1;
    return p;
}
