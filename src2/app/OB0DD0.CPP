/*
 * OB0DD0.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0dd0 - ObjLoad
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0dd0-0e7e (175 B), decomp FUN_10c0_0dd0 (main16_raw.c:17023),
 * atlas name ObjLoad (sprite/actor_manager.cpp @ 10c0:0dd0, map
 * obj_load_10c0_0dd0). CHK(2) @ 0x0dda (frame 2 - the [bp-4] spill).
 * Args (7 words): node far [bp+6/8], thing LONG [bp+0xa/0xc], id
 * [bp+0xe] (si @ 0x0de3), kind [bp+0x10].
 *
 * Flow: if (node == 0): node = FarAlloc(0x22) (push 0x22 0x0ded, add
 * sp,2; result WRITES THE ARG SLOTS 0x0df7/0x0dfa); if still 0 (or
 * ax,dx; je 0x0dff -> 0x0e6b) return.
 * MenuItemBaseCtor(node) PUSH-CS NEAR (push cs 0x0e07, call near
 * 0x10c0025c `e8 51 f4` 0x0e08, add sp,4).
 * stamp node->[2] = 0, node->[0] = 0x1a1e (0x0e11/0x0e17 - the
 * BU0C55 stamp).
 * node->[0x10] = 0 (0x0e1f - NOTE: BufInit sets 1, ObjLoad sets 0);
 * node->[0x16] = thing (the WHOLE LONG param: `66 8b 46 0a` load /
 * `66 26 89 47 16` store 0x0e28-0x02c - the PROXY FIELD as a raw
 * dword, no validation);
 * node->[0x1e] = -1L (0x0e34); node->[0x12] = id/si (0x0e40-0x0e43);
 * node->[0x14] = kind ([bp+0x10] 0x0e47-0x04a); node->[0x1a] = 0L
 * (0x0e51).
 * si spills to [bp-4] (0x0e5a); proxy = node->[0x16] (les 0x0e5d-
 * 0x0e60); proxy->[0x15] (BYTE) = si (0x0e64-0x0e67 - the decomp's
 * ((char**)param_1)[10]..+1 write: the id byte lands at proxy+0x15).
 * counter += 1 (0x0e6b); return dx:ax = the arg slots (0x0e71/0x0e74);
 * pop si; lea tail.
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
                             /* FUN_1000_402a; 0x0def, add sp,2 */
void far * far MenuItemBaseCtor(WORD nodeOff, WORD nodeSeg);
                             /* MI025C @ 0x025c - the push-cs near
                              * callee; link-order law */
#define gInstCount (*(LONG near *)0x10)

void far * far ObjLoad(WORD nodeOff, WORD nodeSeg, LONG thing,
                       WORD id, WORD kind)
{
    void far *node;
    register WORD si;
    /* CHK(2): mov ax,2 @ 0x0dda */
    node = MK_FP(nodeSeg, nodeOff);
    si = id;

    if (node == (void far *)0L) {              /* 0x0de6 */
        node = FarAlloc(0x22);                 /* 0x0ded-0x0dfa */
        if (node == (void far *)0L)            /* 0x0dfd-0x0dff */
            return node;                       /* 0x0e6b tail */
    }
    MenuItemBaseCtor(nodeOff, nodeSeg);        /* 0x0e01-0x0e0b */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x0e11 */
    *(WORD far *)((char far *)node) = 0x1a1e;  /* 0x0e17: the stamp */
    *(WORD far *)((char far *)node + 0x10) = 0;    /* 0x0e1f */
    *(LONG far *)((char far *)node + 0x16) = thing;
                             /* 0x0e28-0x02c: the raw dword store */
    *(LONG far *)((char far *)node + 0x1e) = -1L;  /* 0x0e34 */
    *(WORD far *)((char far *)node + 0x12) = si;   /* 0x0e40 */
    *(WORD far *)((char far *)node + 0x14) = kind; /* 0x0e47 */
    *(LONG far *)((char far *)node + 0x1a) = 0L;   /* 0x0e51 */
    *(BYTE far *)(*(char far * far *)((char far *)node + 0x16) + 0x15)
        = (BYTE)si;
                             /* 0x0e5a-0x0e67: les the proxy; the id
                              * byte at proxy+0x15 */
    gInstCount += 1;                           /* 0x0e6b */
    return node;                               /* 0x0e71-0x0e74 */
}
