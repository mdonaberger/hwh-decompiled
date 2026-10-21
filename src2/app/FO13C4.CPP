/*
 * FO13C4.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x13c4 - the stage
 * open/close family (fns 23-25)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn23 [0x13c4,0x13fc)  56 B - StageAlloc(): CHK(0x26) 0x013ce;
 *   EH ON (cell [bp-0x1c], ladder 0xe); ax=seg bx=0x139e, lcall
 *   seg55:0 0x013d6..0x013e0; FarAlloc(0x1c) 0x013e1..0x013f3 (je
 *   0x1419); ladder 0xe (census span ends at the retf 0x13fc; the
 *   66-B run [0x1382,0x13c4) md5 f83aded1 precedes).
 * fn24 [0x1496,0x14b0)  26 B - CacheCheck(): CHK(0); EH OFF;
 *   lcall seg26:0xb10 (ord26 fn09 CacheLoad - the CROSS-SEGMENT
 *   far into the roll4 ord-26 band) 0x014a7..0x014ac; the dx:ax
 *   result rides in the registers (void render). NON-EH.
 * fn25 [0x14f2,0x15cc) 218 B - StageOpen53(): CHK(0x26) 0x014fc;
 *   EH ON (cell [bp-0x1c], ladders 0xe/6/0x1e/0x16); ax=seg bx=
 *   0x14cc, lcall seg55:0 0x01504..0x0150e; FarAlloc(0x16)
 *   0x0150f..0x01521 (je 0x1547); ladder 0xe; StageInit53([bp-6],
 *   0xd0) lcall seg53:0x1946 (FUN_11a0_1946 cell) 0x01528..0x01536
 *   (add sp,6); tally -= 3; ladder 6; join: gCache3 ([0x4f58]/
 *   [0x4f5a]) = result 0x01547..0x01551; CachePut lcall seg7:0x35c
 *   0x01554..0x01561; ObjDrop/free ladders 0x1e/0x16 0x0156c..;
 *   gCache3 = 0 0x015b5; return [bp-0x28].
 *
 * seg53 = ord 53 (gid 0x11a0, the text/script_editor band). The
 * 0x1c/0x16 object sizes = the stage/light records.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
extern void       far StageInit53(void far *p, WORD tag);
                             /* seg53:0x1946 (FUN_11a0_1946 cell) */
extern void       far CachePut(void far *p);     /* seg7:0x035c */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x030b */
extern void       far ObjFree(void far *p);
extern void far * far CacheLoad(void far *self, LONG name);
                             /* seg26:0x0b10 (ord26 fn09 - EB0B10) */

#define gCache3 (*(void far * near *)0x4f58)
#define gTally  (*(LONG near *)0x10)

void far * far StageAlloc(void)
{
    void far *cell;                     /* [bp-6] */
    LONG  tally;                        /* [bp-0x1c] */

    cell = FarAlloc(0x1c);              /* 0x013e1 */
    return cell;
}

void far CacheCheck(void)
{
    CacheLoad((void far *)0L, 0L);      /* 0x014a7 (dx:ax dropped) */
}

void far * far StageOpen53(void)
{
    void far *cell = (void far *)0L;    /* [bp-6] */
    LONG  tally;                        /* [bp-0x1c] */

    cell = FarAlloc(0x16);              /* 0x0150f */
    if (cell != (void far *)0L) {
        StageInit53(cell, 0xd0);        /* 0x01528 */
        gTally -= 3;
    }
    gCache3 = cell;                     /* 0x01547 */
    CachePut(gCache3);                  /* 0x01554 */
    if (gCache3 != (void far *)0L) {
        gTally += ObjDrop(gCache3, 0);
        ObjFree(gCache3);
        gCache3 = (void far *)0L;       /* 0x015b5 */
    }
    return gCache3;
}
