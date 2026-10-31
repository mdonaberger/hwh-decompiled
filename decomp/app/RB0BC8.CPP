/*
 * RB0BC8.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0bc8 - ?ResProxyRelease
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0bc8-0c54 (141 B). EH FUNCTION (the MCD1968 delete shape);
 * EH band (-Vf, no -Vs). Frame 0x22; registration trio 0x0bda-0x0be4
 * (b8/bb both masked); state {0xe,6} at [bp-0x18] (0x0c1b/0x0c34);
 * park tail [bp-0x24] -> ss:[0x14] (0x0c47/0x04a... exactly
 * 0x0c47/0x0c4a). One far arg ([bp+6]/[bp+8]).
 *
 * Flow: node->[0x10] = 1 (word 0x0be8); fresh = node->[0x18] (dword
 * -> [bp-6]/[bp-4] 0x0bf1-0x0bf6); if (fresh != 0):
 *   counter += (WORD)TallyFree(fresh, 0) (push 0, pair, lcall 0x0c09,
 *   add sp,6; movzx 0x0c11; 66 36 01 06 10 00 0x0c15);
 *   ARM 0xe (0x0c1b); delete fresh (push 3 0x0c20, pair, les bx,[bp-6]
 *   0x0c28, les bx,es:[bx] 0x0c2b, lcall es:[bx] 0x0c2e, add sp,6);
 *   DISARM 6 (0x0c34); eb 00 stub 0x0c39;
 * node->[0x18] = 0L (66 26 c7 47 18 @ 0x0c3e); EH tail; lea tail;
 * retf 0x0c54.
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
                             /* 0x0c09: 3-word form; word return feeds
                              * the live count (movzx + dword add) */
#define gInstCount (*(LONG near *)0x10)

/* the EH-carrying class (the MCD1968 delete-side shape) */
class ResProxy {
public:
    virtual ~ResProxy();                     /* vtable slot 0 */
};

void far ResProxyRelease(WORD nodeOff, WORD nodeSeg)
{
    void far *node;
    ResProxy far *fresh;
    /* CHK(0x22): mov ax,0x22 @ 0x0bd2 */
    node = MK_FP(nodeSeg, nodeOff);

    *(WORD far *)((char far *)node + 0x10) = 1;    /* 0x0be8 */
    fresh = (ResProxy far *)
            *(void far * far *)((char far *)node + 0x18);
                             /* 0x0bf1-0x0bf6 */
    if (fresh != (void far *)0L) {             /* 0x0bfa */
        gInstCount += (WORD)TallyFree(FP_OFF(fresh), FP_SEG(fresh), 0);
                             /* 0x0c01-0x0c1a */
        delete fresh;
                             /* 0x0c20-0x0c31: the ARMED virtual
                              * deleting dtor (state 0xe/6) */
    }
    *(void far * far *)((char far *)node + 0x18) = (void far *)0L;
                             /* 0x0c3e-0x0c46 */
}
