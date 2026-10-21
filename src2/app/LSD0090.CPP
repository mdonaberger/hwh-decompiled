/*
 * LSD0090.CPP — HH16.EXE seg 28 (gid 0x10d8), the list-record family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 draft — the list-record dtor @ 10d8:0090 (P3 census row ?Fn0090).
 *
 *   span   [0x0090,0x00d9) 73 B
 *   bytes  /tmp/hh16_10d8.bin (capstone CS_ARCH_X86 CS_MODE_16, base
 *          0x10d80000); offsets below are segment-relative
 *   census src2/target/p3-census-2026-10-20.md §10d8 row 0x0090
 *   twin   decomp/main16_raw.c:18032-18053 (FUN_10d8_0039 ListDtor —
 *          this row is the HH16 content-twin of the MAIN16 dtor)
 *
 * The shape is a real destructor (the twin of the MAIN16 ListDtor):
 *   0x00a5: 66 36 ff 0e 10 00   dec dword ss:[0x10]  live count
 *   0x00ab: 8b 46 06 cmp dword [bp+6], 0   node non-NULL?
 *   0x00b0: 74 22  je 0xd4
 *   0x00b5: mov word es:[bx+2], 0          methodOff = 0
 *   0x00bb: mov word es:[bx], 0xde4        tag = 0x0de4 (same family tag
 *          the ctor writes — fixup'd word, HH16 stored form)
 *   0x00c0: 85 f0  test si, 1              (si = arg2, the flag)
 *   0x00c4: 74 0e  je 0xd4
 *   0x00c6/c9: push the node (seg, off)
 *   0x00cc: 9a ff ff 00 00  lcall 0,0xffff  FarFree(node)
 *   0x00d1: 83 c4 04
 * i.e. dec count; if node { clear method, set the tag; if flag&1
 * FarFree(node) } — the MAIN16 ListDtor's dec-count + tag + FarFree,
 * with the 0x1e27 tag the MAIN16 dtor writes as HH16's 0x0de4 (module-
 * relative fixup word). The 0x009c lcall is the compiler __stkchk
 * thunk. The flag arg (arg2, [bp+0xa]) drives the conditional free,
 * exactly as the MAIN16 twin's param_2&1.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The 0x23-byte list record (see LSD10D8.CPP for the full layout). */
typedef struct {
    WORD  tag;        /* +0x00 = 0x0de4 (the dtor's written value) */
    WORD  methodOff;  /* +0x02 = 0 (the dtor's written value) */
    BYTE  _04[0x1f];
} LISTREC;            /* 0x23 */
typedef LISTREC far *LISTNODE;

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void far FarFree(WORD nodeOff, WORD nodeSeg);  /* FUN_1000_3f8a */

/* Fn0090 @ 10d8:0090 (census ?Fn0090; the HH16 dtor twin of the MAIN16
 * ListDtor, FUN_10d8_0039) — dec the live count, clear method + set the
 * tag, and FarFree the node when flag&1. */
void far ListDtor(LISTNODE node, WORD flag)
{
    (*(long near *)0x10) -= 1;             /* the module live-object count
                                              at DGROUP:0x10 — near-cast,
                                              ss-relative (the target
                                              stores it ss:-prefixed) */
    if (node != NULL) {
        node->methodOff = 0;
        node->tag       = 0x0de4;
        if (flag & 1)
            FarFree(FP_OFF(node), FP_SEG(node));
    }
}
