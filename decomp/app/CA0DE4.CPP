/*
 * CA0DE4.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0de4 - ?CountListCreate
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0de4-0e61 (126 B). No EH. The 0xf63-class create (a FOURTH
 * stamp, +0x96 past 0x8cd - outside the 0x8cd/0x8d9/0x8e5 triple).
 * Args (5 words): node off [bp+6], node seg [bp+8], count LONG
 * [bp+0xa/0xc]. CHK(0) 0x0dee-0x0df4.
 *
 * Flow: if (node == 0): node = heapAlloc(0xc) (push 0xc 0x0dfc, add
 * sp,2; result WRITES THE ARG SLOTS 0x0e06/0x0e09); if still 0 (or
 * ax,dx; je 0x0e0e -> 0x0e52) return node.
 * thingInit(node) (push node pair 0x0e10-0x0e13, lcall 0x0e16,
 * add sp,4 - the 2-word init, the TT025C thingInit ABI).
 * stamp node->[2] = 0, node->[0] = 0xf63 (0x0e21/0x0e27).
 * alloc'd = heapAlloc((WORD)count * 4) (mov ax,[bp+0xa] LOW word
 * 0x0e2c, shl ax,2 0x0e2f, push ax, lcall 0x0e33, add sp,2) - no
 * null test.
 * node->[8]/[0xa] = alloc'd (dword store 0x0e3b-0x0e42).
 * node->[4] = count (the WHOLE LONG: `66 8b 46 0a` load dword
 * [bp+0xa] 0x0e49, `66 26 89 47 04` store dword es:[bx+4] 0x0e4d -
 * the COUNT FIELD of the class, CD0E62's loop bound).
 * counter += 1 (66 36 ff 06 10 00 @ 0x0e52); return dx:ax = the arg
 * slots (0x0e58/0x0e5b); plain epilogue.
 *
 * NO assert in this create (unlike PC0B93/DC09E9) - the 0xf63 class
 * carries no range check.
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

extern void far * far heapAlloc(WORD n);
                             /* 0x0dfe/0x0e33: (n) -> dx:ax; add sp,2 */
extern void far thingInit(void far *node);
                             /* 0x0e16: (node) far; add sp,4 (?-name;
                              * the TT025C init ABI) */
#define gInstCount (*(LONG near *)0x10)

void far * far CountListCreate(WORD nodeOff, WORD nodeSeg, LONG count)
{
    void far *node;
    /* CHK(0): xor ax,ax @ 0x0dee (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);

    if (node == (void far *)0L) {              /* 0x0df5 */
        node = heapAlloc(0xc);                 /* 0x0dfc-0x0e09 */
        if (node == (void far *)0L)            /* 0x0e0c-0x0e0e */
            return node;                       /* 0x0e52 tail */
    }
    thingInit(node);                           /* 0x0e10-0x0e1b */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x0e21 */
    *(WORD far *)((char far *)node) = 0xf63;   /* 0x0e27: the stamp */
    *(void far * far *)((char far *)node + 8) =
        heapAlloc((WORD)count * 4);
                             /* 0x0e2c-0x0e42: no null test */
    *(LONG far *)((char far *)node + 4) = count;
                             /* 0x0e49-0x0e51: the count field */
    gInstCount += 1;                           /* 0x0e52 */
    return node;                               /* 0x0e58-0x0e5b */
}
