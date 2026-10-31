/*
 * BU0C55.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0c55 - BufInit
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0c55-0cec (152 B), decomp FUN_10c0_0c55 (main16_raw.c:16990),
 * atlas name BufInit (sprite/actor_manager.cpp @ 10c0:0c55, map
 * buf_init_10c0_0c55). Zero-locals CHK(0) 0x0c5f-0x0c65. Args (5
 * words): node far [bp+6/8], id [bp+0xa], kind [bp+0xc].
 *
 * Flow: if (node == 0): node = FarAlloc(0x22) (push 0x22 0x0c6d, add
 * sp,2; result WRITES THE ARG SLOTS 0x0c77/0x0c7a); if still 0 (or
 * ax,dx; je 0x0c7f -> 0x0cdd) return.
 * MenuItemBaseCtor(node) - PUSH-CS NEAR CALL (push cs 0x0c87, call
 * near 0x10c0025c `e8 d1 f5` 0x0c88, add sp,4) - same-TU to MI025C;
 * the RF0575 definition-order law.
 * stamp node->[2] = 0, node->[0] = 0x1a1e (0x0c91/0x0c97 - the THIRD
 * adjacent 12-B method-table cell: 0x1a1e / 0x1a2a (MI0331) /
 * 0x1a36 (MI025C); the cells sit in the [0x177a,0x1a84) EH type-name
 * table region - the stamps are offsets into that data).
 * node->[0x10] = 1 (0x0c9f); node->[0x16] = 0L (0x0ca8);
 * node->[0x1e] = -1L (0x0cb4); node->[0x12] = id (0x0cc0-0x0cc3);
 * node->[0x14] = kind (0x0cca-0x0ccd); node->[0x1a] = 0L (0x0cd4).
 * counter += 1 (0x0cdd); return dx:ax = the arg slots (0x0ce3/0x0ce6);
 * pop ds/retf.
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
                             /* FUN_1000_402a; 0x0c6f, add sp,2 */
void far * far MenuItemBaseCtor(WORD nodeOff, WORD nodeSeg);
                             /* MI025C @ 0x025c - the push-cs near
                              * callee; link-order law */
#define gInstCount (*(LONG near *)0x10)

void far * far BufInit(WORD nodeOff, WORD nodeSeg, WORD id, WORD kind)
{
    void far *node;
    /* CHK(0): xor ax,ax @ 0x0c5f (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);

    if (node == (void far *)0L) {              /* 0x0c66 */
        node = FarAlloc(0x22);                 /* 0x0c6d-0x0c7a */
        if (node == (void far *)0L)            /* 0x0c7d-0x0c7f */
            return node;                       /* 0x0cdd tail */
    }
    MenuItemBaseCtor(nodeOff, nodeSeg);        /* 0x0c81-0x0c8b */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x0c91 */
    *(WORD far *)((char far *)node) = 0x1a1e;  /* 0x0c97: the stamp */
    *(WORD far *)((char far *)node + 0x10) = 1;    /* 0x0c9f */
    *(LONG far *)((char far *)node + 0x16) = 0L;   /* 0x0ca8 */
    *(LONG far *)((char far *)node + 0x1e) = -1L;  /* 0x0cb4 */
    *(WORD far *)((char far *)node + 0x12) = id;   /* 0x0cc0 */
    *(WORD far *)((char far *)node + 0x14) = kind; /* 0x0cca */
    *(LONG far *)((char far *)node + 0x1a) = 0L;   /* 0x0cd4 */
    gInstCount += 1;                           /* 0x0cdd */
    return node;                               /* 0x0ce3-0x0ce6 */
}
