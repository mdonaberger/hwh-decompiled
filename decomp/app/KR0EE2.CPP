/*
 * KR0EE2.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x0ee2 - the world-op
 * wrappers (fns 14-17; fn15/16 are the 43-B TWIN pair
 * ==ord29@0x1336/0x164e ==ord30@0x0db1)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn14 [0x0e0c,0x0ee2) 214 B - WorldBrush(this, i LONG): CHK(0x26);
 *   EH ON (cell [bp-0x18], states 6/0xe; the ax=seg35/bx=0xdf6 pair
 *   + lcall seg55:0 0x0e1e..0x0e28); Deselect(seg44:0x1e01)
 *   (WorldH, 6, 1) 0x0e31..0x0e42 (add sp,8); b = FarAlloc(0x19)
 *   seg1:0x402a 0x0e45..0x04c -> [bp-6]; ladder 0xe: Fill(seg34:
 *   0x13ec = Grow34-family)(b, i, i+1, this, this) 0x0e59..0x0e7b
 *   (add sp,0x10); gInstCount -= 3 0x0e7e; ladder 6; Select(seg44:
 *   0xeec)(WorldH, b, 1) 0x0e9f..0x0eb4 (add sp,0xa); al = Test
 *   (seg51:0x3e4)() 0x0eb7..0x0ebc; != 0 -> Deselect(WorldH, 7, 1)
 *   0x0ec0..0x0ed1; [0x14] = [bp-0x24]. EH band.
 * fn15 [0x0ee2,0x0f0d) 43 B - WorldRel(a, b): Op(seg45:0x80f)
 *   (WorldH, a, b) 0x0ef3..0x0f06 (add sp,8). NON-EH. TWIN
 *   ord29@0x1336/0x164e == ord30@0x0db1.
 * fn16 [0x0f0d,0x0f38) 43 B - WorldRel2: the fn15 twin copy.
 * fn17 [0x0f38,0x0f79) 65 B - WorldRelGo(a, b): Op(seg45:0x80f)
 *   (WorldH, a, b) 0x0f49..0x0f5c; then Go(seg44:0x2a55)(WorldH, a,
 *   b) 0x0f5f..0x0f72. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far Deselect44(void far *h, WORD a, WORD b);
                             /* seg44:0x1e01 */
extern void       far Select44(void far *h, void far *b, WORD f);
                             /* seg44:0x0eec (add sp,0xa) */
extern void       far Go44(void far *h, WORD a, WORD b);
                             /* seg44:0x2a55 */
extern void       far Op45(void far *h, WORD a, WORD b);
                             /* seg45:0x080f */
extern BYTE far Test51(void);
                             /* seg51:0x03e4 */
extern void       far Fill34(void far *b, LONG i, LONG j, void far *p,
                             void far *q);
                             /* seg34:0x13ec (add sp,0x10) */

#define WorldH (*(void far * near *)0x4f50)

void far WorldBrush(void far *p, LONG i)
{
    void far *b;                        /* [bp-6] */
    LONG tally;                         /* [bp-0x18] */
    BYTE al;

    Deselect44(WorldH, 6, 1);           /* 0x0e3d */
    b = FarAlloc(0x19);                 /* 0x0e45 */
    if (b != (void far *)0L) {
        Fill34(b, i, i + 1, p, p);      /* 0x0e76 */
        (*(LONG near *)0x10) -= 3;      /* 0x0e7e */
    }
    Select44(WorldH, b, 1);             /* 0x0eaf */
    al = Test51();                      /* 0x0eb7 */
    if (al != 0)                        /* 0x0ebe */
        Deselect44(WorldH, 7, 1);       /* 0x0ecc */
}

void far WorldRel(WORD a, WORD b)
{
    Op45(WorldH, a, b);                 /* 0x0f01 */
}

void far WorldRel2(WORD a, WORD b)
{
    Op45(WorldH, a, b);                 /* 0x0f2c */
}

void far WorldRelGo(WORD a, WORD b)
{
    Op45(WorldH, a, b);                 /* 0x0f57 */
    Go44(WorldH, a, b);                 /* 0x0f6d */
}
