/*
 * MD03EF.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x03ef - ?MenuItemDtorEx
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 03ef-04b6 (200 B). EH FUNCTION - byte-for-byte the MCD1968
 * class (the seg-27 MenuCreateDrain verdict): registration trio
 * (b8/bb BOTH masked @ 0x0405-0x040f - this segment's table cell is
 * a fixup, unlike ord-24's plain bb), state {0xe,6} at [bp-0x18]
 * (0x0465/0x047e), park tail [bp-0x24] -> ss:[0x14] (0x04a8/0x04ab),
 * the armed region wraps ONE virtual deleting-dtor call. THIS TU
 * COMPILES IN THE EH BAND (-Vf, no -Vs). The 36-B block [0x03cb,
 * 0x03ef) ahead of the function is this function's EH block
 * (compiler-emitted).
 *
 * Args (5 words): node far [bp+6/8], flags [bp+0xa] (si @ 0x0402).
 * CHK(0x22) @ 0x03f9. si pushed 0x0401.
 *
 * Flow: counter -= 1 (0x0410); if (node != 0) (je 0x041b -> 0x04a8):
 *   stamp node->[2] = 0, node->[0] = 0x1a2a (0x0422/0x0428);
 *   if (node->[0x18] != 0) (66 26 83 7f 18 00 @ 0x0430, je 0x0436
 *   -> 0x0485):
 *     e2 = node->[0x18] (dword -> [bp-6]/[bp-4] 0x043b-0x0440);
 *     if (e2 != 0) (cmp dword [bp-6] 0x0444, je 0x0449 -> 0x0485):
 *       counter += (WORD)TallyFree(e2, 0) (push 0 0x044b, e2 pair,
 *       lcall 0x0453, add sp,6; movzx eax,ax 0x045b; 66 36 01 06 10 00
 *       add dword ss:[0x10],eax 0x045f - the MCD1968 tally idiom
 *       EXACT);
 *       ARM 0xe (0x0465); delete e2 (push 3 0x046a, e2 pair, les bx,
 *       [bp-6] 0x0472, les bx,es:[bx] 0x0475, lcall es:[bx] 0x0478 -
 *       vtable SLOT 0, the deleting dtor, add sp,6; the MCD1968
 *       `delete e2` render); DISARM 6 (0x047e); eb 00 region-exit
 *       stub 0x0483;
 *   MenuItemDtor(node, 0) via push-cs near call (push cs 0x048d,
 *   call near 0x10c002d8 `e8 47 fe` 0x048e, add sp,6);
 *   if (flags & 1) (test si,1 0x0494) farFree(node) (0x049a-0x04a5).
 * EH TAIL + pop si + lea tail; retf 0x04b6.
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

extern WORD  far TallyFree(WORD entryOff, WORD entrySeg, WORD extra);
                             /* the MCD1968 3-word form; 0x0453, add
                              * sp,6; word return feeds the count */
extern void far FarFree(void far *p);
                             /* 0x04a0, add sp,4 */
void far MenuItemDtor(WORD nodeOff, WORD nodeSeg, WORD flags);
                             /* MI02D8 @ 0x02d8 - the push-cs near
                              * callee; link-order law */
#define gInstCount (*(LONG near *)0x10)

/* the EH-carrying class (the MCD1968 delete-side shape): the virtual
 * dtor (vtable slot 0, the flag-3 deleting form the target pushes at
 * 0x046a) forces the registration + state machinery */
class MenuItem {
public:
    virtual ~MenuItem();                     /* vtable slot 0 */
};

void far MenuItemDtorEx(WORD nodeOff, WORD nodeSeg, WORD flags)
{
    void far *node;
    register WORD si;
    MenuItem far *e2;
    /* CHK(0x22): mov ax,0x22 @ 0x03f9 */
    node = MK_FP(nodeSeg, nodeOff);
    si = flags;

    gInstCount -= 1;                           /* 0x0410 */
    if (node != (void far *)0L) {              /* 0x0416 */
        *(WORD far *)((char far *)node + 2) = 0;   /* 0x0422 */
        *(WORD far *)((char far *)node) = 0x1a2a;  /* 0x0428: restamp */
        e2 = (MenuItem far *)
             *(void far * far *)((char far *)node + 0x18);
                             /* 0x042d-0x0440: the owned sub-object */
        if (e2 != (void far *)0L) {            /* 0x0444 */
            gInstCount += (WORD)TallyFree(FP_OFF(e2), FP_SEG(e2), 0);
                             /* 0x044b-0x0464 */
            delete e2;
                             /* 0x046a-0x047b: the ARMED virtual
                              * deleting dtor (state 0xe/6 at
                              * 0x0465/0x047e) */
        }
        MenuItemDtor(nodeOff, nodeSeg, 0);     /* 0x0485-0x0491 */
        if (si & 1)                            /* 0x0494 */
            FarFree(node);                     /* 0x049a-0x04a5 */
    }
}
