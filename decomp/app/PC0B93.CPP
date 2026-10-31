/*
 * PC0B93.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0b93 - ?PtrListCreate
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0b93-0c1f (141 B). No EH. The 0x8cd-class create (PD0B27's
 * twin). Args (5 words): node off [bp+6], node seg [bp+8], idx LONG
 * [bp+0xa/0xc] (`66 ff 76 0a` push dword @ 0x0bbf - param 3 is a
 * LONG). CHK(0) 0x0b9d-0x0ba3.
 *
 * Flow: if (node == 0): node = heapAlloc(0xc) (push 0xc 0x0bab, add
 * sp,2; result WRITES THE ARG SLOTS 0x0bb5/0x0bb8); if still 0 (or
 * ax,dx; je 0x0bbd -> 0x0c10) return node.
 * ?FetchAt(node, idxL) (push dword [bp+0xa] 0x0bbf, node pair,
 * lcall 0x0bc9, add sp,8 - the 4-slot fetch ABI on the node itself;
 * RESULT DISCARDED - FLAG: the TT025C fetch-and-discard cell; note
 * this call target sits at 0x0bc9 = INSIDE RF0C20's span [0x0c20)?
 * no - masked; the ABI is FetchAt's).
 * stamp node->[2] = 0, node->[0] = 0x8cd (0x0bd4/0x0bda).
 * alloc'd = heapAlloc((WORD)idx * 4) (mov ax,[bp+0xa] LOW word
 * 0x0bdf, shl ax,2 0x0be2, push ax, lcall 0x0be6, add sp,2) - the
 * result goes STRAIGHT to the store: NO null test, NO armed region
 * (unlike DC09E9's 0x8d9 twin - the 0x8cd class carries no tracked
 * scope).
 * node->[8]/[0xa] = alloc'd (dword store 0x0bee-0x0bf5).
 * if (node->[8] == 0) (cmp dword es:[bx+8],0 66 26-form 0x0bfc):
 *   arrayAssert(ptrMsg1cfc) (push ds + push 0x1cfc 0x0c04/0x0c05,
 *   add sp,4 - the assert family, a FOURTH DGROUP message cell).
 * counter += 1 (66 36 ff 06 10 00 @ 0x0c10); return dx:ax = the arg
 * slots (0x0c16/0x0c19); pop ds/pop bp/dec bp/retf (plain epilogue).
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
                             /* 0x0bad/0x0be6: (n) -> dx:ax; add sp,2 */
extern void far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* 0x0bc9: the 4-slot ABI (FLAG: result
                              * discarded, the TT025C cell) */
extern char far ptrMsg1cfc[];
                             /* the ds:0x1cfc assert message cell */
extern void far arrayAssert(char far *msg);
                             /* the RF0AD0/RF0C20 assert family */
#define gInstCount (*(LONG near *)0x10)

void far * far PtrListCreate(WORD nodeOff, WORD nodeSeg, LONG idx)
{
    void far *node;
    /* CHK(0): xor ax,ax @ 0x0b9d (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);

    if (node == (void far *)0L) {              /* 0x0ba4 */
        node = heapAlloc(0xc);                 /* 0x0bab-0x0bb8 */
        if (node == (void far *)0L)            /* 0x0bbb-0x0bbd */
            return node;                       /* 0x0c10 tail */
    }
    RefArrayFetchAt(node, idx);
                             /* 0x0bbf-0x0bce (FLAG: result discarded) */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x0bd4 */
    *(WORD far *)((char far *)node) = 0x8cd;   /* 0x0bda: the stamp */
    *(void far * far *)((char far *)node + 8) =
        heapAlloc((WORD)idx * 4);
                             /* 0x0bdf-0x0bf5: no null test, no arm */
    if (*(void far * far *)((char far *)node + 8) ==
        (void far *)0L)                        /* 0x0bfc */
        arrayAssert(ptrMsg1cfc);               /* 0x0c04-0x0c0d */
    gInstCount += 1;                           /* 0x0c10 */
    return node;                               /* 0x0c16-0x0c19 */
}
