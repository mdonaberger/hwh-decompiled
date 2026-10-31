/*
 * DR080C.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x080c - ?DynRefDrain16
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 080c-0877 (108 B). CENSUS CORRECTION: the DRAFT-10b8 span
 * [0x080c,0x08ea) 222 B ("retf 4") is fn [0x080c,0x0878) + 114 B of
 * EH TYPE-NAME DATA [0x0878,0x08ea): two "DynRefArray<ResProxy>
 * ( *)[]" ASCII type-descriptor strings (0x0881.. and 0x08ac..) with
 * fixup-masked cells and word pads - the Z-family type names this
 * segment's EH blocks chain to. The retf is the plain `cb` @ 0x0877
 * (the census's "retf 4" does not exist at this span; ord-24's only
 * retf-N forms are inside the data, not code).
 *
 * No EH registration IN this function (its slot-11 zero-locals form:
 * CHK(0) 0x0820). Args (3 words): node off [bp+6], node seg [bp+8],
 * pad [bp+0xa] never read. si/di pushed 0x081e/0x081f.
 *
 * Flow (the DynRefArray<ResProxy> drain, 16 entries):
 *   for (si = 0; si < 0x10; si++) (xor si,si 0x0820; cmp si,0x10 jl
 *   0x086d):
 *     item = RefArrayFetchAt(node+6, (LONG)(int)si) (movsx 0x0824,
 *     66 push 0x0828, ax=node+6, push seg/ax, lcall 0x0834, add sp,8;
 *     parked [bp-6]/[bp-4] 0x083c/0x083f);
 *     RefArrayRemoveEntry(node, si, 0, 0) (push 0L 66 6a 00 0x0842,
 *     push si 0x0845, push [bp+8]/[bp+6] 0x0846/0x0849, PUSH CS +
 *     call near 0x10b80727 (0x084c/0x084d `0e e8 d7 fe`) - the
 *     same-TU push-cs near call to RR0727's RefArrayRemoveEntry, the
 *     RF0575 link-order law; add sp,0xa = 5 words = (off, seg, idx,
 *     a=0, b=0) - the RR0727 (WORD,WORD,WORD,WORD,WORD) ABI exact);
 *     r = (WORD)ax (mov di,ax 0x0853 - the RemoveEntry WORD return);
 *     ?Fetch16(item, (LONG)(int)r) (movsx di 0x0855, 66 push 0x0859,
 *     push [bp-4]/[bp-6] 0x085b/0x085e, lcall 0x0861, add sp,8 - the
 *     4-slot (far, LONG) fetch ABI on the FETCHED LIST; result
 *     DISCARDED - FLAG: the fetch-and-discard cell, TT025C's).
 * Epilogue: pop di/si; lea-form tail; retf 0x0877.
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

extern void far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* RF0C20 @ 0x0c20 - the 4-slot ABI; the
                              * 0x0834 call. The 0x0861 call rides the
                              * same ABI on the fetched item (?-name:
                              * FetchAt vs FetchAt16 unresolved - both
                              * drafted bodies carry this ABI) */
WORD RefArrayRemoveEntry(WORD nodeOff, WORD nodeSeg, WORD idx,
                         WORD a, WORD b);
                             /* RR0727 @ 0x0727 - the push-cs near
                              * callee; DEFINED ahead of this TU in the
                              * link order (the RF0575 definition-order
                              * law) */

void far DynRefDrain16(WORD nodeOff, WORD nodeSeg, WORD pad)
{
    void far *item;
    register WORD si, di;
    /* CHK(0): xor ax,ax @ 0x0820 (zero-locals form) */

    for (si = 0; si < 0x10; si++) {            /* 0x0820 / 0x086a */
        item = RefArrayFetchAt(MK_FP(nodeSeg, nodeOff + 6),
                               (LONG)(int)si);
                             /* 0x0824-0x083f */
        di = RefArrayRemoveEntry(nodeOff, nodeSeg, si, 0, 0);
                             /* 0x0842-0x0850: the push-cs near call */
        RefArrayFetchAt(item, (LONG)(int)di);
                             /* 0x0855-0x0866 (FLAG: result discarded,
                              * the TT025C fetch-and-discard cell) */
    }
}
