/*
 * BF0D11.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0d11 - ?BufFlushRelease
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0d11-0dcf (191 B). EH FUNCTION (MCD1968 delete shape); EH
 * band (-Vf, no -Vs). Frame 0x22; registration trio 0x0d23-0x02d; the
 * 36-B block [0x0ced,0x0d11) is this function's EH block.
 * State {0xe,6} at [bp-0x18] (0x0d96/0x0daf); park [bp-0x24] ->
 * ss:[0x14] (0x0dc2/0x0dc5). One far arg ([bp+6]/[bp+8]).
 *
 * Flow: if (node->[0x16] != 0 && ((Buf far *)node->[0x16])->[0x14]
 * (BYTE) != 0) (les bx,es:[bx+0x16] 0x0d31; cmp byte es:[bx+0x14],0
 * 0x0d35, je -> 0x0d60):
 *   FLUSH: vt10(node, node->[0x16]) (push node pair 0x0d3c/0x0d3f,
 *   proxy pair es:[bx+0x18]/[0x16] 0x0d45/0x049, les bx,es:[bx+0x16]
 *   0x0d50, les bx,es:[bx] 0x0d54, lcall es:[bx+0x10] SLOT 0x10,
 *   add sp,8); jmp 0x0d69;
 *   else: node->[0x10] = 1 (0x0d63).
 * proxy = node->[0x16] (dword -> [bp-6]/[-4] 0x0d6c-0x0d71); if != 0:
 *   counter += (WORD)TallyFree(proxy, 0) (0x0d7c-0x0d95);
 *   ARM 0xe (0x0d96); delete proxy (push 3 0x0d9b, les x2, lcall
 *   es:[bx] 0x0da9, add sp,6); DISARM 6 (0x0daf); eb 00 0x0db4;
 * node->[0x16] = 0L (0x0db9); EH tail; lea tail; retf 0x0dcf.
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
                             /* 0x0d84: 3-word form */
#define gInstCount (*(LONG near *)0x10)

/* the proxy class: SLOT 0x10 flush + the deleting dtor (slot 0) */
class BufProxy {
public:
    virtual ~BufProxy();                     /* slot 0 */
    virtual void far vt4();                  /* slot 4 */
    virtual void far vt8();                  /* slot 8 */
    virtual void far vt0c();                 /* slot 0xc */
    virtual void far flush10(void far *node);  /* slot 0x10 */
private:
    BYTE _body[0x14];                        /* [0x14] = the dirty byte */
};

void far BufFlushRelease(WORD nodeOff, WORD nodeSeg)
{
    void far *node;
    BufProxy far *proxy;
    /* CHK(0x22): mov ax,0x22 @ 0x0d1b */
    node = MK_FP(nodeSeg, nodeOff);

    proxy = (BufProxy far *)
            *(void far * far *)((char far *)node + 0x16);
    if (proxy != (void far *)0L &&
        *(BYTE far *)((char far *)proxy + 0x14) != 0) {
                             /* 0x0d2e-0x0d3a */
        proxy->flush10(node);
                             /* 0x0d3c-0x0d5b: push node pair + proxy
                              * pair; les x2; lcall es:[bx+0x10] */
    } else {
        *(WORD far *)((char far *)node + 0x10) = 1;   /* 0x0d63 */
    }
    proxy = (BufProxy far *)
            *(void far * far *)((char far *)node + 0x16);
                             /* 0x0d69-0x0d71: the re-fetch */
    if (proxy != (void far *)0L) {             /* 0x0d75 */
        gInstCount += (WORD)TallyFree(FP_OFF(proxy), FP_SEG(proxy), 0);
                             /* 0x0d7c-0x0d95 */
        delete proxy;
                             /* 0x0d9b-0x0dac: the ARMED delete */
    }
    *(void far * far *)((char far *)node + 0x16) = (void far *)0L;
                             /* 0x0db9-0x0dc1 */
}
