/*
 * BS0E7F.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0e7f - BufSave
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0e7f-0ed6 (88 B), decomp FUN_10c0_0e7f (main16_raw.c:17057),
 * atlas name BufSave (sprite/actor_manager.cpp @ 10c0:0e7f, map
 * buf_save_10c0_0e7f_2/_3). Zero-locals CHK(0) 0x0e89-0x08f. Args
 * (5 words): node far [bp+6/8], flags [bp+0xa] (si @ 0x0e91).
 *
 * SHAPE NOTE: the atlas maps "buf_save" here but the body is the
 * MI02D8 MenuItemDtor pattern (counter--, restamp, cleanup, flag&1
 * free) chained to the 0x1a1e stamp class - a Buf-family DTOR; the
 * atlas name is kept with this caveat (?-hypothesis on the label).
 *
 * Flow: counter -= 1 (66 36 ff 0e 10 00 @ 0x0e94); if (node != 0)
 * (cmp dword @ 0x0e9a, je -> 0x0ed2):
 *   stamp node->[2] = 0, node->[0] = 0x1a1e (0x0ea4/0x0eaa - the
 *   BU0C55 restamp idiom);
 *   MenuItemDtor(node, 0) PUSH-CS NEAR (push 0 0x0eaf, node pair,
 *   push cs 0x0eb7, call near 0x10c002d8 `e8 1d f4` 0x0eb8, add
 *   sp,6) - same-TU to MI02D8;
 *   if (flags & 1) (test si,1 0x0ebe) farFree(node) (0x0ec4-0x0ecf,
 *   add sp,4).
 * Epilogue: pop si; pop ds/pop bp/dec bp/retf (plain).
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

extern void far FarFree(void far *p);
                             /* FUN_1000_3f8a; 0x0eca, add sp,4 */
void far MenuItemDtor(WORD nodeOff, WORD nodeSeg, WORD flags);
                             /* MI02D8 @ 0x02d8 - the push-cs near
                              * callee; link-order law */
#define gInstCount (*(LONG near *)0x10)

void far BufSave(WORD nodeOff, WORD nodeSeg, WORD flags)
{
    void far *node;
    register WORD si;
    /* CHK(0): xor ax,ax @ 0x0e89 (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);
    si = flags;

    gInstCount -= 1;                           /* 0x0e94 */
    if (node != (void far *)0L) {              /* 0x0e9a */
        *(WORD far *)((char far *)node + 2) = 0;   /* 0x0ea4 */
        *(WORD far *)((char far *)node) = 0x1a1e;  /* 0x0eaa: restamp */
        MenuItemDtor(nodeOff, nodeSeg, 0);     /* 0x0eaf-0x0ebb */
        if (si & 1)                            /* 0x0ebe */
            FarFree(node);                     /* 0x0ec4-0x0ecf */
    }
}
