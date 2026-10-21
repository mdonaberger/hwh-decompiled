/*
 * RD06BB.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x06bb - RefArrayRemoveAll
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 06bb-0726 (108 B), NOT in the decomp's function list
 * (byte-walked; it sits between FUN_10b8_0575 and FUN_10b8_0727). Args
 * (6 words): a [bp+6], b [bp+8], idx [bp+0xa], listOff [bp+0xc],
 * listSeg [bp+0xe], (f [bp+0x10] unobserved). CHK(4) @ 06c5; si=di=0.
 * The loop (06d5-071b): idx-dword = (LONG)(int)si (movsx, parked
 * [bp-6] 66 89 46 fa); item = RefArrayFetchAt(listOff, listSeg, idx)
 * (06dd-06ec, add sp,8); the item's far VALUE (es:[bx+2]:es:[bx])
 * rides the remove call: RemoveEntry(a, b, idx, itemOff, itemSeg) via
 * the PUSH-CS NEAR call (0703 nop / 0e / call 0x727 @ 0703-0705, add
 * sp,0xa - the `nop` before push cs is a byte-real alignment cell, NOT
 * source-reachable, FLAG); di += the result (070b); si++ (070d);
 * while (LONG)(int)si < list->count (070e-071a: les bx,[bp+0xc];
 * cmp eax,es:[bx+4]; jb). Returns di (ax @ 071c).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

/* BCC-side shim (closer-compile boot-4): the drafts were host-parsed
 * with a gcc far/MK_FP shim, but BCC has no builtins for these names
 * without DOS.H, which the ACTR10D0 shape deliberately omits. These
 * are Borland DOS.H's own macro spellings. */
#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* RF0C20 @ 0x0c20 */
extern WORD far RefArrayRemoveEntry(WORD nodeOff, WORD nodeSeg,
                                    WORD idx, WORD a, WORD b);
                             /* RR0727 @ 0x0727 - NEAR call (push-cs) */

WORD far RefArrayRemoveAll(WORD a, WORD b, WORD idx, WORD listOff,
                           WORD listSeg)
{
    register WORD si, di;
    void far *item;
    /* CHK(4): mov ax,4 @ 06c5 */
    si = 0;                                        /* 06cf */
    di = 0;                                        /* 06d1 */
    for (;;) {
        if ((LONG)(int)si >=
            *(unsigned long far *)((char far *)
               MK_FP(listSeg, listOff) + 4))
            break;                                 /* 070e-071a */
        item = RefArrayFetchAt(MK_FP(listSeg, listOff),
                               (LONG)(int)si);
                             /* 06dd-06ec */
        di += RefArrayRemoveEntry(a, b, idx,
                                  FP_OFF(item), FP_SEG(item));
                             /* 06f3-070b: the item far VALUE pushed
                              * es:[bx+2] then es:[bx] */
        si++;                                      /* 070d */
    }
    return di;                                     /* 071c */
}
