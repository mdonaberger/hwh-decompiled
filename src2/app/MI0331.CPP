/*
 * MI0331.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0331 - MenuItemCtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0331-03ca (154 B), decomp FUN_10c0_0331 (main16_raw.c:16895),
 * atlas name MenuItemCtor (sprite/actor_manager.cpp @ 10c0:0331).
 * Zero-locals CHK(0) 0x033b-0x0341. Args (6 words): node far
 * [bp+6/8], id [bp+0xa] (WORD), thing LONG [bp+0xc/0xe].
 *
 * Flow: if (node == 0): node = FarAlloc(0x1c) (push 0x1c 0x0349,
 * add sp,2; result WRITES THE ARG SLOTS 0x0353/0x0356); if still 0
 * (or ax,dx; je 0x035b -> 0x03bb) return.
 * MenuItemBaseCtor(node) - the PUSH-CS NEAR CALL (push cs 0x0363,
 * call near 0x10c0025c `e8 f5 fe` 0x0364, add sp,4) - same-TU
 * linkage to MI025C, the RF0575 definition-order law (MI025C.CPP
 * defines the base ahead of this TU in the link order).
 * stamp node->[2] = 0, node->[0] = 0x1a2a (0x036d/0x0373 - the
 * DERIVED stamp, +0x14 past the base's 0x1a36... actually -0xc:
 * 0x1a2a = 0x1a36 - 12, the adjacent 12-B method-table cell, the
 * ord-24 triple pattern).
 * node->[0x10] = 1 (word 0x037b); node->[4] = 0L (0x0384);
 * node->[8] = 0L (0x0390); node->[0x18] = 0L (0x039c - the owned
 * sub-object cell MD03EF deletes);
 * node->[0x12] = id (mov ax,[bp+0xa] / mov es:[bx+0x12],ax
 * 0x03a8-0x03ab);
 * node->[0x14] = thing (dword: mov eax,[bp+0xc] 66-form / mov
 * es:[bx+0x14],eax 0x03b2-0x03b6).
 * counter += 1 (0x03bb); return dx:ax = the arg slots (0x03c1/
 * 0x03c4); pop ds/retf.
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
                             /* FUN_1000_402a; 0x034b, add sp,2 */
void far * far MenuItemBaseCtor(WORD nodeOff, WORD nodeSeg);
                             /* MI025C @ 0x025c - the push-cs near
                              * callee; DEFINED ahead of this TU in
                              * the link order */
#define gInstCount (*(LONG near *)0x10)

void far * far MenuItemCtor(WORD nodeOff, WORD nodeSeg, WORD id,
                            LONG thing)
{
    void far *node;
    /* CHK(0): xor ax,ax @ 0x033b (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);

    if (node == (void far *)0L) {              /* 0x0342 */
        node = FarAlloc(0x1c);                 /* 0x0349-0x0356 */
        if (node == (void far *)0L)            /* 0x0359-0x035b */
            return node;                       /* 0x03bb tail */
    }
    MenuItemBaseCtor(nodeOff, nodeSeg);        /* 0x035d-0x0367 */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x036d */
    *(WORD far *)((char far *)node) = 0x1a2a;  /* 0x0373: the stamp */
    *(WORD far *)((char far *)node + 0x10) = 1;    /* 0x037b */
    *(LONG far *)((char far *)node + 4) = 0L;  /* 0x0384 */
    *(LONG far *)((char far *)node + 8) = 0L;  /* 0x0390 */
    *(LONG far *)((char far *)node + 0x18) = 0L;   /* 0x039c */
    *(WORD far *)((char far *)node + 0x12) = id;   /* 0x03a8-0x03ab */
    *(LONG far *)((char far *)node + 0x14) = thing;
                             /* 0x03b2-0x03b6: the dword VALUE */
    gInstCount += 1;                           /* 0x03bb */
    return node;                               /* 0x03c1-0x03c4 */
}
