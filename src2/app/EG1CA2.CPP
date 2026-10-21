/*
 * EG1CA2.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x1ca2 - the scene
 * cast importer (fn25, 745 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn25 [0x1ca2,0x1f8b) 745 B - CastImport(p, rec LONG):
 *   CHK(0xa4) 0x01cac; si/di saved; ax=seg bx=0x1c6c, lcall seg55:0
 *   0x01cb6..0x01cc0; EH ladders 6/0xe/0x16/0x1e/0x26/0x2e at cell
 *   [bp-0x3c]; null p -> FarAlloc(0x64), je 0x1f6f (0f 84 91 02 at
 *   0x01cda); CastCount() cwde push (fn18) 0x01cde..0x01ce4;
 *   CastInit(p, 0x11, n) lcall seg21:0x1884 0x01cee..0x01cf3; vt
 *   pairs (0x1f93 + 0x1fef, seg fix 0x1f8b) 0x01cf6..0x01d0d;
 *   TextListInit(+0x44) and (+0x54) 0x01d13..0x01d3a; THE BLOCK
 *   MOVES: si=0x1e00, di=&[bp-0x86], es=ss, cld, cx=0xf, rep
 *   movsw + movsb (31 bytes from DGROUP 0x1e00 -> [bp-0x86]) and
 *   si=0x1e20 -> [bp-0xa6] 0x01d3d..0x01d5c - the two DGROUP
 *   template records copied to the stack; eax = es:[bx+8] of
 *   [bp+a] -> [bp-0x54] 0x01d5d..0x01d68; ScanFields([bp-0x52],
 *   [bp-0x54], ds:0x1e52, ss:&[bp-0x4c], ss:&[bp-0x7a], ss:&[bp-0x86])
 *   lcall seg1:0x2c65 (FUN_1000_2c65) add sp,0x14 0x01d69..0x01d89
 *   -> [bp-0x4a]; == 3 -> ok 0x01d8f..0x01d93 (je 0x1dc7); else
 *   ErrBuild7(&[bp-0x56], 0,0,0, 5, 0xffff:0x1a05, 0) lcall
 *   seg54:0xeeb 0x01dac..0x01db1 (add sp,4); RecFail10(&[bp-0x56],
 *   ds:0x19d1) lcall seg55:0x18c9 0x01db9..0x01dc4 (add sp,0x1a);
 *   ladder 6; TextListInit([bp-0x12] <- &[bp-0x86]) 0x01dcc..0x01ddc;
 *   -> [bp-0x5a]; EntryAdopt(+0x44 <- pair) seg34:0x10a6
 *   0x01de5..0x01dff; EntryRelease([bp-0x12], 2) 0x01e02..0x01e0e;
 *   DynListFetch(+0x44, [bp+c]) lcall seg34:0x1c0f 0x01e11..0x01e20
 *   -> [bp-0x50]; [bp-0x5e] = it; EntryAdopt(+0x44 <- [bp-0x5e]
 *   pair) 0x01e29..0x01e4b; ObjDrop/free ladders 0x16/0xe
 *   0x01e4e..0x01e95; ladder 0x1e; TextListInit([bp-0x26] <-
 *   &[bp-0xa6]) 0x01e9c..0x01eac -> [bp-0x62]; EntryAdopt(+0x54 <-
 *   pair) 0x01eb5..0x01ecf; EntryRelease([bp-0x26], 2) 0x01ed2..
 *   0x01ede; DynListFetch(+0x54) 0x01eeb..0x01ef3 -> [bp-0x50];
 *   [bp-0x66] = it; EntryAdopt(+0x54 <- [bp-0x66] pair)
 *   0x01ef9..0x01f1b; ObjDrop/free ladders 0x2e/0x26 0x01f1e..;
 *   byte +0x41 = 0 0x01f67; gInstCount inc 0x01f6f; return [bp-0x48].
 *
 * DATA [0x1f8b,0x1fff) 116 B (25 fixups, md5 43de4d24) ==
 * ord27@0x0dd4 byte-equal (census4 twin walk): the APIV/vt shared
 * table - 29 dword slots (25 fixed), the vt cells 0x1f93/0x1fef
 * live inside it. ZERO code bytes.
 *
 * The DGROUP 0x1e00/0x1e20 template records + ds:0x1e52 fmt +
 * seg8 0x1a05/0x19d1 error lits = the import grammar (the p1-roll2
 * AD1730 0x4f0c+0x54c slot law's callers' side).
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

extern void far * far FarAlloc(WORD cb);
extern void       far TextListInit(void far *buf, void far *src);
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6 */
extern void       far EntryRelease(void far *obj, WORD flag);
extern void       far DynListFetch(void far *lst, WORD idx,
                                   void far *out);
                             /* seg34:0x1c0f */
extern WORD       far CastInit(void far *p, WORD tag, WORD n);
                             /* seg21:0x1884 */
extern WORD       far CastCount(void);
                             /* fn18 */
extern WORD       far ScanFields(void far *out, LONG src,
                                 void far *fmt, ...);
                             /* seg1:0x2c65 (FUN_1000_2c65); add
                              * sp,0x14 = 6 stack words after the
                              * (off,seg,ds:fmt) head */
extern void       far ErrBuild7(void far *out, LONG a, LONG b,
                                LONG c, WORD n, void far *lit, LONG d);
                             /* seg54:0x0eeb */
extern void       far RecFail10(void far *rec, WORD sseg,
                                void far *lit);
                             /* seg55:0x18c9 */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x30b */
extern void       far ObjFree(void far *p);

#define gInstCount (*(LONG near *)0x10)

/* the DGROUP template records (copied by the rep movsw pairs at
 * 0x01d3d..0x01d5c; byte content lives in DGROUP 0x1e00/0x1e20) */
extern BYTE near TplRec1[31];            /* DGROUP 0x1e00 */
extern BYTE near TplRec2[31];            /* DGROUP 0x1e20 */

void far * far CastImport(void far *p, LONG rec)
{
    BYTE  r1[31], r2[31];               /* [bp-0x86], [bp-0xa6] */
    BYTE  l1[14], l2[14];               /* [bp-0x4c], [bp-0x26] */
    BYTE  err[10];                      /* [bp-0x56] */
    WORD  nf;                           /* [bp-0x4a] */
    void far *cell;                     /* [bp-0x50] */
    LONG  tally;                        /* [bp-0x3c] */
    WORD  i;

    p = (void far *)0L;
    if (p == (void far *)0L) {
        p = FarAlloc(0x64);             /* 0x01cc8 */
        if (p == (void far *)0L)
            return p;
    }
    CastInit(p, 0x11, (WORD)CastCount());        /* 0x01cee */
    *(void far * far *)p = (void far *)0x1f93L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0x1fefL;
    TextListInit((char far *)p + 0x44, (void far *)0L);
    TextListInit((char far *)p + 0x54, (void far *)0L);
    for (i = 0; i < 31; i++) {          /* the rep movsw x2 */
        r1[i] = TplRec1[i];             /* 0x01d3d..0x01d4c */
        r2[i] = TplRec2[i];             /* 0x01d4d..0x01d5c */
    }
    nf = ScanFields(l1, *(LONG far *)((char far *)&rec + 8),
                    MK_FP(0 /*ds*/, 0x1e52), r2, r1);
    if (nf != 3) {                      /* 0x01d8f */
        ErrBuild7(err, 0, 0, 0, 5, MK_FP(0 /*seg8*/, 0x1a05), 0);
        RecFail10(err, FP_SEG(err), MK_FP(0 /*seg8*/, 0x19d1));
    }
    TextListInit((void far *)&l1[0], r1);        /* 0x01dcc */
    EntryAdopt((char far *)p + 0x44, l1);
    EntryRelease((void far *)&l1[0], 2);
    DynListFetch((char far *)p + 0x44, *(WORD far *)&rec, &cell);
    EntryAdopt((char far *)p + 0x44, cell);
    if (cell != (void far *)0L) {
        tally += ObjDrop(cell, 0);
        ObjFree(cell);
    }
    TextListInit((void far *)&l2[0], r2);        /* 0x01e9c */
    EntryAdopt((char far *)p + 0x54, l2);
    EntryRelease((void far *)&l2[0], 2);
    DynListFetch((char far *)p + 0x54, *(WORD far *)&rec, &cell);
    EntryAdopt((char far *)p + 0x54, cell);
    if (cell != (void far *)0L) {
        tally += ObjDrop(cell, 0);
        ObjFree(cell);
    }
    *(BYTE far *)((char far *)p + 0x41) = 0;     /* 0x01f67 */
    gInstCount += 1;
    return p;
}
