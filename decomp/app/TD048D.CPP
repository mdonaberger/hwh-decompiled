/*
 * TD048D.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x048d - ?ThingTabDtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 048d-0550 (196 B). CENSUS CORRECTION: the DRAFT-10b8 span
 * [0x048d,0x0575) 232 B folds a 36-B data block [0x0551,0x0575)
 * (`ff ff 00 00 04 00 ee ff ...` - the self-chained per-function EH
 * block template, cf. seg-27's GB0871 36-B class) into the function.
 * The function ends at retf 0x0550; the block is compiler-emitted.
 *
 * No EH registration in the function itself. Args (5 words): node off
 * [bp+6], node seg [bp+8], flags [bp+0xa] (si @ 0x04a1). CHK(4)
 * @ 0x0497. si/di pushed 0x049f/0x04a0.
 *
 * Flow: counter -= 1 (66 36 ff 0e 10 00 @ 0x04a4); if (node != 0)
 * (cmp dword [bp+6],0 @ 0x04aa, je -> 0x0548):
 *   stamp node->[2] = 0, node->[0] = 0x8e5 (0x04b6/0x04bc - the SAME
 *   0x8e5 stamp as TT025C's ctor; the seg-27 re-stamp idiom);
 *   loop di = 0..15 (xor di,di 0x04c1; cmp di,0x10 jl 0x04fa):
 *     item = RefArrayFetchAt(node+6, (LONG)(int)di) (0x04c5-0x04da,
 *     movsx + 66 push, add sp,8; parked [bp-6]/[bp-4] 0x04dd/0x04e0);
 *     VIRTUAL DTOR: push [bp-4]/[bp-6] (0x04e3/0x04e6), les bx,[bp-6]
 *     (0x04e9), les bx,es:[bx] (0x04ec - the vtable), lcall es:[bx+4]
 *     (0x04ef - SLOT 4 = the deleting dtor), add sp,4 (0x04f3).
 *   ?ListRelease(node+0x12, 2) (push 2 0x04fc, ax=node+0x12, push
 *   seg/ax, lcall 0x0508, add sp,6 - the (far, word) 3-slot ABI);
 *   ?ListRelease(node+6, 2) (0x0510-0x0521, same ABI);
 *   ?NodeRelease(node, 0) (push 0 0x0524, node pair, lcall 0x052c,
 *   add sp,6 - same ABI);
 *   if (flags & 1) (test si,1 0x0534) ?FarFree(node) (pair push,
 *   lcall 0x0540, add sp,4 - the flag-guarded free, the seg-27
 *   PoseDestroy pattern).
 * Epilogue: pop di/si; lea-form tail (lea sp,[bp-2] 0x054a - the
 * TU-global frame-release idiom); retf 0x0550.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

/* BCC-side shim (closer-compile boot-4): Borland DOS.H's own macro
 * spellings; the ACTR10D0 shape omits DOS.H. */
#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* RF0C20 @ 0x0c20 - the 4-slot ABI */
extern void far listRelease(void far *list, WORD flag);
                             /* 0x0508/0x051c/0x052c: (far, word); add
                              * sp,6 (?-name; the seg-34 EntryRelease
                              * ABI family, targets masked here) */
extern void far farFree(void far *p);
                             /* 0x0540: (far); add sp,4 (?-name; the
                              * flag&1 free arm) */
#define gInstCount (*(LONG near *)0x10)

/* the item vtable class (the MCD1968 declared-class render): the
 * target calls vtable SLOT 4 with `this` only (les bx,[bp-6] 0x04e9;
 * les bx,es:[bx] 0x04ec; lcall es:[bx+4] 0x04ef; add sp,4) - two
 * declared virtuals put the entry at +4 (4 B per far slot). */
class ArrayItem {
public:
    virtual void far vt0();
    virtual void far vt4();
};

void far ThingTabDtor(WORD nodeOff, WORD nodeSeg, WORD flags)
{
    void far *node, *item;
    register WORD di;
    /* CHK(4): mov ax,4 @ 0x0497 */
    node = MK_FP(nodeSeg, nodeOff);

    gInstCount -= 1;                           /* 0x04a4 */
    if (node != (void far *)0L) {              /* 0x04aa */
        *(WORD far *)((char far *)node + 2) = 0;   /* 0x04b6 */
        *(WORD far *)((char far *)node) = 0x8e5;   /* 0x04bc: restamp */
        for (di = 0; di < 0x10; di++) {        /* 0x04c1 / 0x04f7 */
            item = RefArrayFetchAt(MK_FP(nodeSeg, nodeOff + 6),
                                   (LONG)(int)di);
                             /* 0x04c5-0x04e0 */
            ((ArrayItem far *)item)->vt4();
                             /* 0x04e3-0x04f3: push item pair; les bx,
                              * [bp-6]; les bx,es:[bx]; lcall es:[bx+4]
                              * - vtable slot 4, this-only ABI */
        }
        listRelease(MK_FP(nodeSeg, nodeOff + 0x12), 2);
                             /* 0x04fc-0x050d */
        listRelease(MK_FP(nodeSeg, nodeOff + 6), 2);
                             /* 0x0510-0x0521 */
        listRelease(node, 0);                  /* 0x0524-0x0531 */
        if (flags & 1)                         /* 0x0534 */
            farFree(node);                     /* 0x053a-0x0545 */
    }
}
