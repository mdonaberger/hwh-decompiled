/*
 * RS136D.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x136d - ResRelease
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 136d-13fd (145 B), decomp FUN_10c0_136d (main16_raw.c:17334),
 * atlas name ResRelease (sprite/actor_manager.cpp @ 10c0:136d, map
 * res_release_10c0_136d). Zero-locals CHK(0) 0x1377-0x013d. No EH.
 * One far arg ([bp+6]/[bp+8]).
 *
 * Flow (the release DISPATCH on node->[0x10]):
 * if (node->[0x10] == 0) (cmp word es:[bx+0x10],0 0x01381):
 *   ((ResProxy far *)node->[0x16])->vt8(node)
 *   (push node pair 0x01388/0x0138b, proxy pair es:[bx+0x18]/[0x16]
 *   0x01391/0x01395, les bx,es:[bx+0x16] 0x0139c, les bx,es:[bx]
 *   0x01a0, lcall es:[bx+8] SLOT 8, add sp,8); return.
 * else if (node->[0x10] == 2) (cmp 2 0x013af):
 *   ((ResProxy far *)node->[0x16])->vt0c(node) (push node pair
 *   0x013d8/0x013db, proxy pair, les x2 0x013ec/0x013f0, lcall
 *   es:[bx+0xc] SLOT 0xc, add sp,8);
 *   THEN ALSO ((ResProxy far *)node->[0x16])->vt8(node) (push node
 *   pair 0x013f3... exactly 0x013e9? - the SECOND dispatch: push node
 *   pair 0x013d8-class repeated at 0x013d8/0x013db, proxy pair
 *   0x013e1/0x013e5, les x2 0x013ec/0x013f0, lcall es:[bx+8] 0x013f3,
 *   add sp,8); return.
 * (node->[0x10] == 1: NOTHING - jne 0x013b4 -> tail.)
 * Plain pop-ds epilogue, retf 0x013fd.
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

class ResProxy {
public:
    virtual ~ResProxy();                     /* slot 0 */
    virtual void far vt8(void far *node);    /* slot 8 */
    virtual void far vt0c(void far *node);   /* slot 0xc */
private:
    BYTE _body[0x0c];
};

void far ResRelease(WORD nodeOff, WORD nodeSeg)
{
    void far *node;
    /* CHK(0): xor ax,ax @ 0x01377 (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);

    if (*(WORD far *)((char far *)node + 0x10) == 0) {   /* 0x01381 */
        ((ResProxy far *)
         *(void far * far *)((char far *)node + 0x16))->vt8(node);
                             /* 0x01388-0x01a7: the slot-8 dispatch */
    } else if (*(WORD far *)((char far *)node + 0x10) == 2) {
                             /* 0x013af */
        ((ResProxy far *)
         *(void far * far *)((char far *)node + 0x16))->vt0c(node);
                             /* 0x013b6-0x013d5: slot 0xc FIRST */
        ((ResProxy far *)
         *(void far * far *)((char far *)node + 0x16))->vt8(node);
                             /* 0x013d8-0x013f7: then slot 8 */
    }
}
