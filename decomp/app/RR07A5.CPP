/*
 * RR07A5.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x07a5 - RefArrayFindAndRun
 * RD06BB.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x06bb - RefArrayRemoveAll
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * FINDANDRUN bytes 07a5-07e8 (68 B), decomp FUN_10b8_07a5
 * (main16_raw.c:16618). Args (5): off [bp+6], seg [bp+8], key
 * [bp+0xa], c [bp+0xc], flagB [bp+0xe] (BYTE). CHK(4) @ 07af. Body:
 * found = RefArrayFindItem(off, seg, key, c) via the PUSH-CS NEAR call
 * (0e/call @ 07c3-07c4 - same-TU linkage, add sp,8), the dx:ax pair
 * parked [bp-6]/[bp-4] (07ca-07cd); then the byte arg materializes
 * `mov al,[bp+0xe]; push ax` (07d0-07d3 - the byte-rvalue-in-AL idiom)
 * and the 3-slot runner runs (foundOff, foundSeg, flagB) via a masked
 * lcall, add sp,6 (07d4-07df); result discarded; the [bp-4]/[bp-6]
 * pair rides to the lea sp,[bp-2] epilogue (no explicit return value).
 *
 * REMOVEALL bytes 06bb-0726 (108 B), NOT in the decomp's function list
 * (byte-walked; it sits between FUN_10b8_0575 and FUN_10b8_0727). Args
 * (6 words): a [bp+6], b [bp+8], idx [bp+0xa], listOff [bp+0xc],
 * listSeg [bp+0xe], (f [bp+0x10] unobserved). CHK(4) @ 06c5; si=di=0.
 * The loop (06d5-071b): idx-dword = (LONG)(int)si (movsx, parked
 * [bp-6] 66 89 46 fa); item = RefArrayFetchAt(listOff, listSeg, idx)
 * (06dd-06ec, add sp,8); the item's far VALUE (es:[bx+2]:es:[bx])
 * rides the removeRef call: RemoveEntry(a, b, idx, itemOff, itemSeg)
 * via the PUSH-CS NEAR call (0703 nop / 0e / call 0x727 @ 0703-0705,
 * add sp,0xa - the `nop` before push cs is a byte-real alignment cell,
 * NOT source-reachable, FLAG); di += the result (070b); si++ (070d);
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
extern void far refRunFound(WORD foundOff, WORD foundSeg, BYTE flag);
                             /* 07da: the masked lcall; add sp,6; the
                              * decomp's FUN_10c0_0667 */

extern void far * far RefArrayFindItem(WORD off, WORD seg, WORD key, WORD c);
                             /* RF0575 @ 0x0575 - the loop-head find, NEAR from
                              * here (the push-cs idiom @ 07c3) */

BYTE far RefArrayFindAndRun(WORD off, WORD seg, WORD key, WORD c,
                            BYTE flagB)
{
    void far *found;
    /* CHK(4): mov ax,4 @ 07af */
    found = RefArrayFindItem(off, seg, key, c);
                             /* 07b7-07c7: the push-cs NEAR call - the
                              * same-TU linkage (RF0575 @ 0x0575) */
    refRunFound(FP_OFF(found), FP_SEG(found), flagB);
                             /* 07d0-07df: the flag rides
                              * mov al,[bp+0xe]; push ax */
    return 0;                      /* no observable result; the bytes
                                    * return whatever the runner left */
}


