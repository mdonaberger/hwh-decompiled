/*
 * FC0396.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x0396 - the list
 * accessors + stub + add/fetch pair (fns 10-19; fn17 = the CHK
 * stub twin @ 0x04cc)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin,
 * base 0x10d80000.
 *
 * fn10 [0x0396,0x03bf) 41 B - fwd seg5:0x841 (FUN_1020_0841 cell),
 *   add sp,8 (twin ord38@0x396).
 * fn11 [0x03bf,0x03e8) 41 B - fwd seg5:0x90e (FUN_1020_090e cell),
 *   add sp,8 (twin ord38@0x3bf).
 * fn12 [0x03e8,0x0417) 47 B - ListLast(this): eax = count - 1
 *   (66 8b/66 48 forms); push eax; fwd lcall seg5:0xaa1, add sp,8
 *   (twin ord38@0x3e8 - the 47-B fetch-by-index).
 * fn13 [0x0417,0x0440) 41 B - fwd seg5:0xc72, add sp,8 (twin
 *   ord38@0x417).
 * fn14 [0x0440,0x046d) 45 B - fwd seg5:0xcd2, add sp,0xc (twin
 *   ord38@0x440 - the 5-word form).
 * fn15 [0x046d,0x0496) 41 B - fwd seg5:0xd30, add sp,8 (twin
 *   ord38@0x46d).
 * fn16 [0x0496,0x04cb) 53 B - ListHas1(this, item LONG) (twin
 *   ord38@0x496): local = [bp+a]; fwd lcall seg5:0xb5b, add sp,8
 *   (the value dropped - the void-returning has).
 * fn17 [0x04cc,0x04e1) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x28ee - this TU's EH base). -w-par law.
 * RUN [0x04e1,0x0505) 36 B (1 fixup, md5 f22372f3): the F-class
 *   36-B EH block variant serving fn18 (type-desc cell + state
 *   pair; precedes its fn per the ord-25 convention).
 * fn18 [0x0505,0x0538) 51 B - ListAddRaw(this, item LONG) (twin
 *   ord38@0xd41 = DynArrayAddB): local = [bp+a] (66 8b/89 pair);
 *   push dword local; fwd lcall seg24:0xf0e (RG0F0E - the ord-24
 *   band's add slot), add sp,8. The cross-segment twin of roll3's
 *   WB0AC5 fn33 whose masked target is now RESOLVED: seg24:0xf0e.
 * fn19 [0x0538,0x055e) 38 B - ListGet0(this) (twin ord38@0x3e8
 *   family/ord38@0xea7): push 0; fwd lcall seg5:0xaa1, add sp,8.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far ListOp841(void far *lst, LONG a);
                             /* seg5:0x0841 cell */
extern void       far ListOp90e(void far *lst, LONG a);
                             /* seg5:0x090e cell */
extern LONG       far ListFetch(void far *lst, LONG idx);
                             /* seg5:0x0aa1 (FUN_1020_0aa1) */
extern void       far ListOpC72(void far *lst, LONG a);
                             /* seg5:0x0c72 cell */
extern void       far ListOpCd2(void far *lst, LONG a, LONG b);
                             /* seg5:0x0cd2 cell */
extern void       far ListOpD30(void far *lst, LONG a);
                             /* seg5:0x0d30 cell */
extern LONG       far ListFind(void far *lst, LONG item);
                             /* seg5:0x0b5b */
extern void       far ListAddRaw(void far *lst, LONG item);
                             /* seg24:0x0f0e (RG0F0E) - the ord-24
                              * band's add slot, add sp,8 */

void far ListOp841w(void far *lst, LONG a)  { ListOp841(lst, a); }
void far ListOp90ew(void far *lst, LONG a)  { ListOp90e(lst, a); }

LONG far ListLast(void far *lst)
{
    return ListFetch(lst,
        *(LONG far *)((char far *)lst + 4) - 1L);     /* 0x03f9 */
}

void far ListOpC72w(void far *lst, LONG a)  { ListOpC72(lst, a); }

void far ListOpCd2w(void far *lst, LONG a, LONG b)
{
    ListOpCd2(lst, a, b);
}

void far ListOpD30w(void far *lst, LONG a)  { ListOpD30(lst, a); }

void far ListHas1(void far *lst, LONG item)
{
    LONG local = item;                  /* [bp-6] */

    ListFind(lst, local);               /* 0x04bc, add sp,8 */
}

void far ListStub17(void)
{
    /* fn17: the bare CHK stub (DGROUP 0x28ee), -w-par law */
}

void far ListAddRawW(void far *lst, LONG item)
{
    LONG local = item;                  /* [bp-6]: the slot copy
                                         * (66 8b 46 0a -> 66 89 46 fa,
                                         * 0x0517) - the CHK(4) frame and
                                         * the 66 ff 76 fa dword push
                                         * ride on it (0x051f) */
    ListAddRaw(lst, local);             /* 0x0529; add sp,8 */
}

LONG far ListGet0(void far *lst)
{
    return ListFetch(lst, 0L);          /* 0x0552 */
}
