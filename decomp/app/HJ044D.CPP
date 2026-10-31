/*
 * HJ044D.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x044d - the five-slot
 * token merge scan (fn07, 509 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn07 [0x044d,0x064a) 509 B - CastMerge(this, key): CHK(0x62);
 *   cursor [bp-0x48] = 0 0x046a; loop head: key = ListFetch(this+4,
 *   0x3c, cursor) lcall seg34:0x15e2 0x0472..0x0487 (add sp,0xa) ->
 *   [bp-0x4c]; jmp 0x62c (loop guard: cast->+8 count vs cursor, ja
 *   0x493 - the 0f 87 386-branch row 0x0638); body: next = Fetch(..,
 *   cursor+1) -> [bp-0x50]; nxt = Fetch(.., 0x3e, cursor+1) ->
 *   [bp-0x54]; nn = Fetch(.., 0x3e, nxt+1) -> [bp-0x58]; key+1 ==
 *   next? jne 0x624 (0f 85 1d 01) : nxt+1 == nn? jne 0x600 (0f 85 eb
 *   00); on both: EH ladder [bp-0x38]=6; TextListInit([bp-0x16], 0);
 *   EntryAdopt(nxt+1, [bp-0x16]...) lcall seg34:0x1d6a 0x0531..0x053b
 *   (add sp,0x10); EntryQuery pair lcall seg34:0x14fa 0x0542..0x054c;
 *   seg19:0x163a 0x054f..0x0559 -> [bp-0x5c]; CastCellGet(this+0x17,
 *   es:[bx+0x14]) lcall SELF:0x1aab 0x056d..0x057c -> [bp-0x60];
 *   OrdPut([bp-0x60], [bp-0x5c]) lcall seg5:0x95b 0x0593..0x059e
 *   (add sp,8); cursor = nn+1 0x05a1; refetch [bp-0x4c] 0x05ab..0x05c6;
 *   == -1? -> cursor = cast->+8 + 1 0x05c9..0x05da (the 66 cmp -1
 *   dword form); Release([bp-0x26], 2) seg34:0xf3c 0x05de..0x05ea;
 *   Release33([bp-0x16], 2) lcall seg33:0x136b 0x05ed..0x05f9; arm
 *   tails jmp 0x622 shared (the shared-tail row: 0x5fe/0x622).
 *
 * The merge = the ordered token-pair walk (5-slot vt rows + the
 * +0x27 list). 66-form + 386-branch classes; EH OFF (the [bp-0x38]
 * cell write without the seg55 registration call - the
 * registration-less ladder variant).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG far Fetch34(void far *rec, WORD slot, LONG idx);
                             /* seg34:0x15e2 */
extern void far EntryAdopt34(void far *dst, void far *src);
                             /* seg34:0x1d6a */
extern void far * far EntryQuery34(void far *obj, void far *key);
                             /* seg34:0x14fa */
extern void far * far EntryKey19(void far *lst);
                             /* seg19:0x163a */
extern void far * far CastCellGet(void far *tbl, LONG idx);
                             /* SELF:0x1aab (fn28) */
extern void far OrdPut5(void far *tbl, void far *key);
                             /* seg5:0x095b */
extern void far Release34(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far ListRelease33(void far *lst, WORD flag);
                             /* seg33:0x136b (ord33 fn44) */

void far CastMerge(void far *cast, void far *key)
{
    LONG cursor;                        /* [bp-0x48] */
    LONG k1;                            /* [bp-0x4c] */
    LONG n1;                            /* [bp-0x50] */
    LONG k2;                            /* [bp-0x54] */
    LONG n2;                            /* [bp-0x58] */
    WORD tally;                         /* [bp-0x16..] cell */
    void far *cell;
    void far *ent;

    cursor = 0;                         /* 0x046a */
    k1 = Fetch34((char far *)cast + 4, 0x3c, cursor);
    goto guard;                         /* 0x0490 */
body:
    n1 = Fetch34((char far *)cast + 4, 0x3c, k1 + 1);
    k2 = Fetch34((char far *)cast + 4, 0x3e, k1 + 1);
    n2 = Fetch34((char far *)cast + 4, 0x3e, k2 + 1);
    if (k1 + 1 == n1) {                 /* 0x04f9/0x0503 (0f 85) */
        if (k2 + 1 == n2) {             /* 0x0507/0x0511 */
            EntryAdopt34((char far *)&n2 + 1, &tally); /* 0x0531 */
            ent = EntryQuery34((char far *)cast + 4, &tally);
            ent = EntryKey19(ent);      /* 0x054f */
            cell = CastCellGet((char far *)cast + 0x17,
                *(LONG far *)((char far *)ent + 0x14)); /* 0x056d */
            OrdPut5(cell, ent);         /* 0x0593 */
            cursor = n2 + 1;            /* 0x05a1 */
            k1 = Fetch34((char far *)cast + 4, 0x3c, cursor);
            if (k1 == -1L)              /* 0x05c9 */
                cursor = *(LONG far *)((char far *)cast + 8) + 1;
            Release34(ent, 2);          /* 0x05de */
            ListRelease33(ent, 2);      /* 0x05ed */
        } else {                        /* 0x0600 */
            k1 = Fetch34((char far *)cast + 4, 0x3c, k2 + 1);
        }
    } else {                            /* 0x0624 */
        k1 = n1;
    }
guard:
    if (*(LONG far *)((char far *)cast + 8) > cursor)
        goto body;                      /* 0x0638 (0f 87) */
    (void)k2;
}
