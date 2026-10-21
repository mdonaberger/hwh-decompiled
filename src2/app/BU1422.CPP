/*
 * BU1422.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x1422 - ?BufUnload
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 1422-14c7 (166 B). EH FUNCTION (MCD1968 delete shape); EH
 * band (-Vf, no -Vs). Frame 0x22; registration trio 0x1434-0x143e;
 * state {0xe,6} at [bp-0x18] (0x148e/0x14a7); park [bp-0x24] ->
 * ss:[0x14] (0x14ba/0x14bd). The 36-B block [0x13fe,0x1422) = this
 * function's EH block. One far arg.
 *
 * Flow: if (node->[0x16] != 0 && ((Buf far *)node->[0x16])->[0x14]
 * (BYTE) != 0) (cmp dword 0x01442; les 0x0144d; cmp byte 0x01451):
 *   node->[0x10] = 1 (word 0x0145b);
 *   proxy = node->[0x16] (dword -> [bp-6]/[-4] 0x01464-0x01469);
 *   if (proxy != 0):
 *     counter += (WORD)TallyFree(proxy, 0) (0x01474-0x0148d);
 *     ARM 0xe (0x0148e); delete proxy (push 3 0x01493, les x2, lcall
 *     es:[bx] 0x014a1, add sp,6); DISARM 6 (0x014a7); eb 00 0x014ac;
 *   node->[0x16] = 0L (0x014b1).
 * (The BF0D11 twin WITHOUT the flush call - the unload arm skips
 * slot-0x10 entirely.) EH tail; lea tail; retf 0x14c7.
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

extern WORD  far TallyFree(WORD entryOff, WORD entrySeg, WORD extra);
                             /* 0x0147c: 3-word form */
#define gInstCount (*(LONG near *)0x10)

class BufProxy {
public:
    virtual ~BufProxy();                     /* slot 0 */
private:
    BYTE _body[0x14];                        /* [0x14] = the dirty byte */
};

void far BufUnload(WORD nodeOff, WORD nodeSeg)
{
    void far *node;
    BufProxy far *proxy;
    /* CHK(0x22): mov ax,0x22 @ 0x0142c */
    node = MK_FP(nodeSeg, nodeOff);

    proxy = (BufProxy far *)
            *(void far * far *)((char far *)node + 0x16);
    if (proxy != (void far *)0L &&
        *(BYTE far *)((char far *)proxy + 0x14) != 0) {
                             /* 0x0143f-0x01456 */
        *(WORD far *)((char far *)node + 0x10) = 1;   /* 0x0145b */
        proxy = (BufProxy far *)
                *(void far * far *)((char far *)node + 0x16);
                             /* 0x01461-0x01469: the fetch */
        if (proxy != (void far *)0L) {         /* 0x0146d */
            gInstCount +=
                (WORD)TallyFree(FP_OFF(proxy), FP_SEG(proxy), 0);
                             /* 0x01474-0x0148d */
            delete proxy;
                             /* 0x01493-0x014a4: the ARMED delete */
        }
        *(void far * far *)((char far *)node + 0x16) =
            (void far *)0L;                    /* 0x014ae-0x014b9 */
    }
}
