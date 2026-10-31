/*
 * SF1510.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x1510 - ?ScanFmt1510
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 1510-1615 (262 B). EH FUNCTION - the GA0048 Z1-CLASS with a
 * FORMAT call (the MEI1380 ROUND-6 skeleton: registration, state
 * ladder {6 -> 0xe -> 0x16 -> 0xe}, local-ctor ss:& push, word
 * add/adc tally, park [bp-0x30] -> ss:[0x14], pop ax/dx reclaim, lea
 * tail). EH band (-Vf, no -Vs). Frame 0x36; trio 0x1522-0x152c; the
 * 72-B unit module block [0x14c8,0x1510) (its `d0 ff` park cell =
 * -0x30, this function's park slot). Args (4 words): A far
 * [bp+6/8], B far [bp+0xa/0xc].
 *
 * Flow:
 * 1. state 6 @0x152d; LOCAL CTOR: Obj80 local(0x80L) - push dword
 *    0x80 (66 68 0x1532), ss:&[bp-0x12] (0x01538-0x0153c), lcall
 *    0x0153d, add sp,8 - the local object at [bp-0x12], 0x80 = the
 *    LONG capacity arg (the ss:& push = the Z1 construct-LOCAL form).
 * 2. key.hi = local.[8] (dword [bp-0xa] -> [bp-0x34] 0x01545-0x01549
 *    - the object's first data dword copied out).
 * 3. FORMAT: r = ?FmtLabel(B->[0x12/0x14] pair (0x0154d-0x0157),
 *    B->[0x1a] dword (0x015e), B->[0x1e] dword (0x0166), ds:0x1d8b
 *    (0x016b-0x016c), [bp-0x32] (0x0156f), [bp-0x34] (0x01572))
 *    - 10 words, lcall 0x01575, add sp,0x14; r = ax -> [bp-0x36]
 *    (0x0157d) - the seg-27 MenuEntryFormat family (the -1 error
 *    path).
 * 4. if (r == -1) (cmp word [bp-0x36],-1 0x01580): the TWIN-LCALL
 *    STAGED BLOCK (the PL0FF3 FLAG-a family): 9-word staged push
 *    (dword 0, 0, 0, 5, 0x0000, 0xffff, dword 0, ss:&[bp-0x38])
 *    0x01586-0x0159c; lcall #1 (top pair only) 0x0159d; add sp,4;
 *    ss:&[bp-0x38], 0, 0x1bbf 0x015a5-0x015ad; lcall #2 0x015b0; add
 *    sp,0x1a (13 words). 0x1bbf = the DGROUP error string.
 * 5. ?Obj80Get(&local) (ss:&[bp-0x12] pair push 0x015b8-0x015bc,
 *    lcall, add sp,4 - the (this) getter on the local).
 * 6. ARM 0xe @0x15c5; ?Construct(A, &local) (ss:&[bp-0x12], [bp+8],
 *    [bp+6] pushed 0x015ca-0x015d2, lcall 0x015d5, add sp,8 - the
 *    Z1's EntryInit10(node, ...) slot: (this=&local, A)); r = A
 *    (dx:ax = [bp+8]/[bp+6] 0x015dd-0x015e0); DISARM 0x16 @0x15e3 -
 *    the SECOND tracked obligation.
 * 7. EntryRelease(&local, 2, A): push A pair (0x015e8/0x015e9), push
 *    2 (0x015ea), ss:&[bp-0x12] (0x015ec-0x015f0), lcall 0x015f1,
 *    add sp,6 - the GA0048 release shape (args cross: (this, 2, A)).
 * 8. ARM 0xe @0x15f9; tally += 4 (word add/adc [bp-0x16]/[bp-0x14]
 *    0x015fe/0x01602 - the GA0048 idiom EXACT); park ax = [bp-0x30]
 *    -> ss:[0x14] (0x01606/0x01609); pop ax/pop dx 0x0160d/0x0160e;
 *    lea tail; retf 0x1615. Return = A (dx:ax).
 *
 * FLAGS: (a) the twin-lcall staged block (FLAG-a generation cell);
 * (b) the {6,0xe,0x16,0xe} ladder stores are the GA0048 FLAGged
 * class (the render's class form produces registration + park; the
 * exact four stores are the named divergence); (c) 0x1d8b/0x1bbf are
 * DGROUP string cells (rendered as named extern arrays).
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

extern char far fmtStr1d8b[];
extern char far errStr1bbf[];
                             /* the DGROUP message cells */
extern WORD  far fmtLabel10(void far *src, LONG a, LONG b,
                            char far *msg, WORD w1, WORD w2);
                             /* 0x01575: 10-word ABI (the src pair + 2
                              * dwords + msg + 2 words); word return
                              * (?-name, the seg-27 FormatLabel
                              * family) */
extern void far errFmt1(void far *buf);
extern void far errFmt2(WORD msg1bbf, WORD zero, void far *buf);
                             /* the staged-block twin calls (?-names) */
extern void far constructTmp80(void far *obj, void far *a);
                             /* 0x015d5: (this=&local, A) */
extern void far releaseTmp80(void far *a, WORD flag, void far *obj);
                             /* 0x015f1: (A, 2, &local) */

/* the EH-carrying local class (the Z1 shape): ctor takes ONE LONG
 * (the 0x80 push @ 0x1532), the (this) getter @ 0x015bd, the
 * construct call @ 0x015d5 = EntryInit10-family (this, A), the
 * release @ 0x015f1 = (this, 2, A) */
class Tmp80 {
public:
    Tmp80(LONG cb);                          /* 0x0153d */
    ~Tmp80();                                /* arms the tracking */
    void far * far get();                    /* 0x015bd */
private:
    BYTE _body[0x10];
};

void far * far ScanFmt1510(WORD aOff, WORD aSeg, WORD bOff, WORD bSeg)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x015fe */
    WORD fmtR;    /* [bp-0x36] */
    char errbuf1[0x10];   /* [bp-0x38], the staged-block buffer */
    register void far *r;

    Tmp80 local(0x80L);                        /* 0x01532-0x01542 */
    fmtR = fmtLabel10(
        *(void far * far *)((char far *)MK_FP(bSeg, bOff) + 0x12),
        *(LONG far *)((char far *)MK_FP(bSeg, bOff) + 0x1a),
        *(LONG far *)((char far *)MK_FP(bSeg, bOff) + 0x1e),
        fmtStr1d8b, 0, 0);
    if (fmtR == (WORD)-1) {                    /* 0x01580 */
        errFmt1(errbuf1);                      /* staged block 0x01586 */
        errFmt2(0x1bbf, 0, errbuf1);
    }
    local.get();                               /* 0x015b8-0x015c2 */
    /* ARM 0xe @0x15c5 */
    constructTmp80(&local, MK_FP(aSeg, aOff));
                             /* 0x015ca-0x015da */
    r = MK_FP(aSeg, aOff);                     /* 0x015dd-0x015e0 */
    /* DISARM 0x16 @0x15e3 */
    releaseTmp80(MK_FP(aSeg, aOff), 2, &local);
                             /* 0x015e8-0x015f6: (A, 2, &local) */
    /* ARM 0xe @0x15f9 */
    tally += 4;                                /* 0x015fe-0x01604 */
    return r;                                  /* 0x0160d-0x0160f */
}
