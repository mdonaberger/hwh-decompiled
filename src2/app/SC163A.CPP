/*
 * SC163A.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x163a - ?BufScanCreate
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 163a-172f (246 B). EH FUNCTION; EH band (-Vf, no -Vs). Frame
 * 0x36; registration trio 0x164c-0x01656; state {0xe,6} at [bp-0x18]
 * (0x16d1/0x16f0); park [bp-0x24] -> ss:[0x14] (0x01721/0x01724).
 * The 36-B block [0x1616,0x163a) = this function's EH block. Args
 * (3 words): src far [bp+6/8].
 *
 * Flow:
 * 1. THE SCAN: ?Scan5(&b1, &b2, &b3, &b4, ds:0x1d9b, src) - four
 *    ss:lea buffer pushes ([bp-0x30] 0x01657-0x0165b, [bp-0x2e]
 *    0x0165c-0x01660, [bp-0x2c] 0x01661-0x01665, [bp-0x28]
 *    0x01666-0x0166a), ds:0x1d9b (0x0166b-0x0166c), src pair
 *    (es:[bx+0xa]/[bx+8] 0x01672/0x01676) = 12 words, lcall 0x0167a,
 *    add sp,0x18 - the sscanf-family call (4 output fields + format
 *    + source). r = ax -> [bp-0x32] (0x01682).
 * 2. if (r != 4) (cmp word [bp-0x32],4 0x01685): the TWIN-LCALL
 *    STAGED BLOCK (the PL0FF3 FLAG-a family): 9-word staged push
 *    (dword 0 0x0168b, 0 0x0168e, 0 0x01690, 5 0x01692, 0x0000
 *    0x01694, 0xffff 0x01697, dword 0 0x0169a, ss:&[bp-0x34]
 *    0x0169d-0x01a1); lcall #1 0x01a2 (top pair only); add sp,4;
 *    ss:&[bp-0x34], 0, 0x19d1 0x016aa-0x016b2; lcall #2 0x016b5;
 *    add sp,0x1a. (0x19d1 = the same DGROUP error string the
 *    ProxyLoad default arm uses.)
 * 3. fresh = FarAlloc(0x22) (push 0x22 0x016bd, add sp,2; result
 *    [bp-6]/[bp-4] 0x016c7/0x016ca); if (fresh != 0) (or ax,dx; je
 *    0x016cf -> 0x016f7):
 *    ARM 0xe (0x16d1); BufInit(fresh, b1) PUSH-CS NEAR (push [bp-0x30]
 *    0x016d6, push [bp-0x2e] 0x016d9 - the first TWO buffer words =
 *    the parsed far pair; push [bp-4]/[bp-6] = fresh; push cs 0x016e2;
 *    call near 0x10c00c55 `e8 6f f5` 0x016e3 = BufInit; add sp,8) -
 *    same-TU to BU0C55, the link-order law; counter -= 3 (66 36 83
 *    2e 10 00 03 0x016e9 - the RF0575 -3 idiom); DISARM 6 (0x16f0);
 *    eb 00 0x016f5.
 * 4. result = fresh ([bp-0x36]/[-0x38] 0x016f7-0x01700);
 *    fresh->[0x1e] = b4 (dword [bp-0x28] -> es:[bx+0x1e]
 *    0x01706-0x0170a); fresh->[0x1a] = b3 (dword [bp-0x2c] ->
 *    es:[bx+0x1a] 0x01712-0x01716).
 * 5. return fresh (dx:ax [bp-0x36]/[-0x38] 0x0171b-0x0171e); lea
 *    tail; retf 0x172f.
 *
 * FLAGS: (a) the twin-lcall staged block (FLAG-a); (b) the {0xe,6}
 * armed region around the BufInit call + the -3 tally = the DD0947
 * FLAG class (the render keeps the plain call; the state pair is the
 * named divergence); (c) the b1/b2 pair crossing to BufInit as its
 * (id, kind) args is byte-cited.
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

extern char far scanStr1d9b[];
                             /* the ds:0x1d9b scan-format cell */
extern WORD  far scan5(void far *b1, void far *b2, void far *b3,
                       void far *b4, char far *fmt, void far *src);
                             /* 0x0167a: the 12-word sscanf-family
                              * (?-name, target masked) */
extern void far errFmt1(void far *buf);
extern void far errFmt2(WORD msg19d1, WORD zero, void far *buf);
                             /* the staged-block twin calls */
extern void far * far FarAlloc(WORD cb);
                             /* 0x016bf, add sp,2 */
void far * far BufInit(WORD nodeOff, WORD nodeSeg, WORD id, WORD kind);
                             /* BU0C55 @ 0x0c55 - the push-cs near
                              * callee; link-order law */
#define gInstCount (*(LONG near *)0x10)

void far * far BufScanCreate(WORD srcOff, WORD srcSeg)
{
    WORD b1[2], b2[2], b3[2], b4[2];
    WORD scanR;    /* [bp-0x32] */
    char errbuf1[0x10];   /* [bp-0x34] */
    void far *node, *fresh;
    /* CHK(0x36): mov ax,0x36 @ 0x01647 */
    node = MK_FP(srcSeg, srcOff);

    scanR = scan5(b1, b2, b3, b4, scanStr1d9b, node);
                             /* 0x01657-0x01682 */
    if (scanR != 4) {                          /* 0x01685 */
        errFmt1(errbuf1);                      /* staged 0x0168b */
        errFmt2(0x19d1, 0, errbuf1);           /* 0x016aa-0x016ba */
    }
    fresh = FarAlloc(0x22);                    /* 0x016bd-0x016ca */
    if (fresh != (void far *)0L) {             /* 0x016cd-0x016cf */
        BufInit(FP_OFF(fresh), FP_SEG(fresh), b1[0], b1[1]);
                             /* 0x016d6-0x016e6: push b1 pair + fresh
                              * pair; the push-cs near call */
        gInstCount -= 3;                       /* 0x016e9 */
    }
    *(LONG far *)((char far *)fresh + 0x1a) =
        *(LONG far *)&b3[0];                   /* 0x0170f-0x01716 */
    *(LONG far *)((char far *)fresh + 0x1e) =
        *(LONG far *)&b4[0];                   /* 0x01706-0x0170a */
    return fresh;                              /* 0x0171b-0x0171e */
}
