/*
 * RF0575.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0575 - RefArrayFindItem
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0575-06ba (326 B), decomp FUN_10b8_0575 (main16_raw.c:16544).
 * Args (4 words): node off [bp+6], node seg [bp+8], key [bp+0xa] -> di
 * (0589), listIdx [bp+0xc]. CHK(0x3a) @ 057f; si/di pushed (0587/
 * 0588).
 *
 * FLAG CELL (the head trace): `mov ax,0xffff; mov bx,0xffff; lcall`
 * (058c-0592, both immediates fixup-maskable) - a register-arg call
 * the decomp renders FUN_1000_4106(string, bp+1); not expressible as
 * ANSI source under BCC (no register-arg ABI in the tuple). Rendered
 * as the named no-arg extern below - the call emits, the ax/bx setup
 * does not (a NAMED divergence for the window, the same family as
 * M0.CPP's retired moduleTrace cell).
 *
 * Flow: res = 0:0 (0597, the 66-form dword store); lists =
 * RefArrayFetchAt(node+6, seg, (LONG)(int)listIdx) (059f-05bb, the +6
 * list-of-lists, add sp,8, parked [bp-0x2c]/[bp-0x2a]); the scan loop
 * (05c2-061a): item = FetchAt(list2, (LONG)(int)si) (05ca-05df, parked
 * [bp-0x38]/[bp-0x36]); if item->[0x12] == key (05e2-05e9): res =
 * FetchAt(list2, (LONG)(int)si) AGAIN - the RE-FETCH is byte-real
 * (05eb-0608) - parked res [bp-0x28]/[bp-0x26], break (060b); loop
 * while (LONG)(int)si < list2->count (060e-061a).
 * Miss arm (061c-067a): if res == 0 (061c, cmp dword [bp-0x28]):
 * fresh = alloc(0x1c) (0625-0632, add sp,2); if fresh != 0 (0635):
 * [bp-0x18] = 0xe (0639); tmp = FetchAt(node+0x12, seg,
 * (LONG)(int)listIdx) (063e-0654); itemInit(fresh, key, *(LONG far *)tmp)
 * (065b-066b: push dword es:[bx] (the dword VALUE), push di (key),
 * push fresh pair; add sp,0xa - 5 slots); the counter -= 3
 * (66 36 83 2e 10 00 03 @ 066e - the ss:-prefixed near-abs dword);
 * [bp-0x18] = 6 (0675); res = fresh (067c-0685).
 * Append arm (0688-06a1): [bp-0x30]/[bp-0x2e] = res (the dword copy);
 * RefArrayAppend(list2Off, list2Seg, resOff, resSeg) (0690-069c, add
 * sp,8 - the seg-27 extern ABI, 4 word args).
 * Return (06a4-06ba): dx:ax = res; bx = [bp-0x24] then
 * `mov word ss:[0x14], bx` (06ad - the DGROUP:0x14 flag store, the
 * MA18B2 0x1936 cell class; the value is the uninitialized [bp-0x24]
 * slot - byte-faithful pass-through, FLAG); pop di/si; epilogue.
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

extern void far findItemTrace(void);
                             /* 058c-0592: FLAG - the register-arg trace
                              * (ax/bx masked); only the lcall renders */
extern void far * far heapAlloc(WORD n);
                             /* 0625: (n) -> dx:ax; add sp,2 */
extern void far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* RF0C20 @ 0x0c20 */
extern void far itemInit(void far *fresh, WORD key, LONG data);
                             /* 0666: (fresh off, seg, key, dword data)
                              * - the masked lcall; add sp,0xa */
extern void far RefArrayAppend(WORD listOff, WORD listSeg,
                               WORD itemOff, WORD itemSeg);
                             /* 069c: the seg-27 extern ABI (MA18B2/
                              * MAA17C7); add sp,8 */
#define gInstCount (*(LONG near *)0x10)
#define gFlag14    (*(WORD near *)0x14)

void far * far RefArrayFindItem(WORD nodeOff, WORD nodeSeg, WORD key,
                                WORD listIdx)
{
    void far *lists, *item, *res, *fresh, *tmp;
    register WORD si, di;
    WORD f;
    WORD u24;            /* the [bp-0x24] slot - NEVER assigned; the
                          * 0x06ad store passes it through (FLAG) */

    /* CHK(0x3a): mov ax,0x3a @ 057f */
    findItemTrace();                               /* 058c-0592 (FLAG) */
    di = key;                                      /* 0589 */
    res = (void far *)0L;                          /* 0597 */
    lists = RefArrayFetchAt(MK_FP(nodeSeg, nodeOff + 6),
                            (LONG)(int)listIdx);
                             /* 059f-05bb: the +6 list-of-lists */
    for (si = 0;; si++) {                          /* 05be / 060d */
        if ((LONG)(int)si >=
            *(unsigned long far *)((char far *)lists + 4))
            break;                                 /* 060e-061a */
        item = RefArrayFetchAt(lists, (LONG)(int)si);
                             /* 05ca-05df */
        if (*(WORD far *)((char far *)item + 0x12) == di) {
                             /* 05e2-05e9 */
            res = RefArrayFetchAt(lists, (LONG)(int)si);
                             /* 05eb-0608: the RE-FETCH is byte-real */
            goto found;
        }
    }
found:
    if (res == (void far *)0L) {                   /* 061c */
        fresh = heapAlloc(0x1c);                   /* 0625-0632 */
        if (fresh != (void far *)0L) {             /* 0635 */
            f = 0xe;                               /* 0639 */
            tmp = RefArrayFetchAt(MK_FP(nodeSeg, nodeOff + 0x12),
                                  (LONG)(int)listIdx);
                             /* 063e-0654 */
            itemInit(fresh, di, *(LONG far *)tmp);
                             /* 065b-066b: the dword VALUE rides one
                              * 66 push @ 065b */
            gInstCount -= 3;                       /* 066e */
            f = 6;                                 /* 0675 */
        }
        res = fresh;                               /* 067c-0685 */
        RefArrayAppend(FP_OFF(lists), FP_SEG(lists),
                       FP_OFF(res), FP_SEG(res));
                             /* 0688-069c */
    }
    gFlag14 = u24;
                             /* 06ad: FLAG - the ss:[0x14] store of the
                              * UNINITIALIZED [bp-0x24] slot (the
                              * byte-faithful pass-through; MA18B2
                              * 0x1936 cell class) */
    return res;                                    /* 06a4-06a7 */
}
