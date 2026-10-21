/*
 * RR0727.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0727 - RefArrayRemoveEntry
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0727-0780 (90 B), decomp FUN_10b8_0727 (main16_raw.c:16599).
 * Args (5 words): node off [bp+6], node seg [bp+8], idx [bp+0xa]
 * (SIGN-EXTENDED: movsx eax, word [bp+0xa] @ 0739, pushed as a dword
 * 66 50 - the LONG idx of the fetch), a [bp+0xc], b [bp+0xe].
 * CHK(6) @ 0731. Body: item = RefArrayFetchAt(node+0x12, seg,
 * (LONG)(int)idx) (073e-074f - the +0x12 item list, add sp,8); the
 * dx:ax parks in the [bp-6] dword (66 89 46 fa @ 075a); then the
 * 0x4f0c TABLE DISPATCH: les bx,[0x4f0c]; lcall es:[bx+0x4c4]
 * (0768-076c) with the pushed (item dword BY VALUE, a, b) = 4 slots,
 * add sp,8 - the ApiPopup-class slot dispatch (the DRAFT-10d0
 * "0x4f0c table dispatch rendered as named externs" law). The result
 * WORD round-trips a named local ([bp-8]: mov [bp-8],ax @ 0774 /
 * mov ax,[bp-8] @ 0777) and is returned.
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

/* the [0x4f0c] near-abs table pair + the slot-0x4c4 entry */
#define api4f0cOff (*(WORD near *)0x4f0c)
extern WORD far apiRemoveItem(LONG item, WORD a, WORD b);
                             /* the es:[bx+0x4c4] slot entry; (item
                              * dword BY VALUE rides ONE 66 push
                              * @ 0764, then b, a) -> ax */
extern void far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* RF0C20 @ 0x0c20 - the seg-27 extern ABI;
                              * the far value pushes seg then off
                              * (0746/0749) = the bytes */

WORD far RefArrayRemoveEntry(WORD nodeOff, WORD nodeSeg, WORD idx,
                             WORD a, WORD b)
{
    void far *item;
    WORD r;
    /* CHK(6): mov ax,6 @ 0731 */
    item = RefArrayFetchAt(MK_FP(nodeSeg, nodeOff + 0x12),
                           (LONG)(int)idx);
                             /* 073e-075a: movsx + the +0x12 list */
    r = apiRemoveItem(*(LONG far *)&item, a, b);
                             /* 075e-0771: the table dispatch */
    return r;                                      /* 0774-0777 */
}
