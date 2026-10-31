/*
 * PDP09C1.CPP — HH16.EXE seg 3 (gid 0x1010), the popup-window family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 draft — ?PopupDispatch @ 1010:09c1 (P3 census row 0x09c1,
 * in-degree-11 hub) + its same-segment callee ?Fn0a0d @ 1010:0a0d
 * (census row 0x0a0d, called only from 09c1's two arms). One file:
 * 0a0d has in-segment in-degree 1 (both arms of 09c1) and is
 * mechanically a near callee of the hub — drafting it here, the hub's
 * extern surface, per the one-function-plus-extern convention.
 *
 * LEDGER app-window2 2026-10-20: iteration promoted (hub defined
 * first, NodeScale per arm, arms <<2/*3 — measured in the -WD cell;
 * see the PopupDispatch comment below).
 *
 *   spans  [0x09c1,0x0a0d) 76 B  /  [0x0a0d,0x0a9a) 141 B
 *   bytes  /tmp/hh16_1010.bin (capstone CS_ARCH_X86 CS_MODE_16, base
 *          0x10100000); offsets below are segment-relative
 *   census src2/target/p3-census-2026-10-20.md §1010 rows 0x09c1/0x0a0d
 *   twin   decomp/main16_raw.c:6704 (FUN_1010_0073 PopupWindowPulse, the
 *          MAIN16 1010 family head — a different function; the HH16
 *          copies of these segments have no decomp bodies, the bytes
 *          are the ground truth)
 *
 * SHAPE (byte-cited): the hub takes ONE far-ptr node (the 11 caller
 * sites 1010:0881/090b/0dfc/0ef8/0f84/114a/1202/148b/16c2/1920/19b5
 * each push an (off,seg) pair — e.g. 0x87a/0x87b `push ss; lea ax,
 * [bp-0x38]; push ax` = a node pointer to a local) and returns a WORD:
 *   0x09d5: 66 26 83 3f 28   cmp dword es:[bx], 0x28    node tag == 0x28?
 *   0x09da: 75 17            jne 0x9f3
 *   0x09e3: push cs; call 0xa0d (near)   + 0x09e7: add sp,4
 *   0x09ea: c1 e0 02         shl ax, 2            tag arm: result * 4
 *   0x09f3: push cs; call 0xa0d (near)   + 0x09fe: add sp,4
 *   0x0a01: mov dx,ax; 03 d2; 03 d0; 8b c2   dx = ax*5
 *                                                  other arm: result * 5
 * i.e. `return tag==0x28 ? Fn0a0d(node)*4 : Fn0a0d(node)*5;` — a
 * per-node-type scale factor (the 11 callers use the return as an
 * unsized multiplier, e.g. 0x887 `movzx eax, ax` then `add eax,
 * [bp-0x38]` — an index/scale, never a sign-extended WORD, confirming
 * the WORD return).
 *
 * Fn0a0d (the near callee, byte-cited):
 *   0x0a17: b8 04 00         mov ax, 4
 *   0x0a1a: 9a ff ff 00 00   lcall 0,0xffff      a far call, arg 4 in AX
 *          (result clobbered/unused — the call is kept for its side
 *          effect; see FLAG)
 *   0x0a22: cmp dword es:[bx], 0x28   node tag?
 *   0x0a2c: mov eax, es:[bx+0x20]; mov [bp-6], eax; cmp 0; je
 *          0xa46; mov ax, word [bp-6]
 *          tag arm: LOWORD(dword at node+0x20), 0 if the dword is 0
 *   0x0a49: cmp dword es:[bx], 0x28; jne 0xa59
 *   0x0a53: mov dx, es:[bx+0xe]     tag arm field  (else 0xa5c:
 *   0x0a5c: mov dx, es:[bx+0xa]     other arm field)
 *   0x0a62: cmp ax,1; je->2; cmp ax,4; je->0x10; cmp ax,8; je->0x100;
 *          default 0
 * i.e. a field query + scale table (1 -> 2, 4 -> 0x10, 8 -> 0x100,
 * else 0), gated by the same tag 0x28. The 0x28 is a fixup'd node tag
 * (stored raw in both module copies — HH16 and the MAIN16 family use
 * module-relative tags, the twin-map's fixup-masked words).
 *
 * FLAG (the 0xa17 far call): `mov ax,4; lcall 0,0xffff` is a span-4
 * NE-loader-fixup'd far call with the WORD arg 4 in AX; its result is
 * never used. Semantics unknown (likely a same-family node query with
 * a side effect) — rendered as a named extern, the compile-measure
 * window will settle it.
 *
 * Near-cast idiom: no DGROUP access in this pair; the nodes are far
 * (es: stores via the les-bx idiom, the seg-27/10d0 family pattern).
 * No windows.h; minimal typedefs.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* the node — layout pinned by 0a0d's field accesses (09c1/0a0d cite):
 * +0x00 a tag dword (compared == 0x28), +0x0a/+0x0e the per-tag mode
 * fields, +0x20 a dword whose LOWORD is the tag-arm result. */
typedef struct {
    LONG  tag;        /* +0x00 compared as a dword against 0x28 */
    BYTE  _04[6];     /* +0x04..+0x09 */
    WORD  mode0a;     /* +0x0a the other-tag mode field */
    WORD  mode0e;     /* +0x0e the tag-0x28 mode field */
    BYTE  _10[0x10];
    LONG  f20;        /* +0x20 the tag-arm result source */
} POPUPNODE;
typedef POPUPNODE far *POPUPNODEP;

#define POPUPNODE_TAG 0x28

/* the 0xa17 far call (span-4 fixup'd; arg 4 in AX; result unused) —
 * FLAG: semantics open, side-effect assumed (see header). */
extern void far EngineNodeQuery(WORD what);

static WORD far NodeScale(POPUPNODEP node);   /* forward: defined below */

/* ?PopupDispatch @ 1010:09c1 (census ?PopupDispatch, in-degree 11) —
 * the per-node scale factor: *4 for tag-0x28 nodes, *3 otherwise.
 * LEDGER app-window2 2026-10-20: iteration promoted (65.79→ —
 * measured +21.7 class in the -WD cell): defined FIRST (BCC emits in
 * definition order — the target has the hub at 0x09c1 BEFORE the
 * callee at 0x0a0d), NodeScale called once PER ARM (the target has
 * two call sites 0x09e4/0x09fb), arms `<< 2` (target `c1 e0 02`) and
 * `* 3` (target `8b d0/03 d2/03 d0/8b c2` = the x3 add-chain — the
 * census's *5 label was a decode error; the bytes are 2ax+ax). */
WORD far PopupDispatch(POPUPNODEP node)
{
    return (node->tag == POPUPNODE_TAG) ? NodeScale(node) << 2
                                        : NodeScale(node) * 3;
}

/* Fn0a0d @ 1010:0a0d (census ?Fn0a0d) — the near callee: tag-gated
 * field query + scale table. */
static WORD far NodeScale(POPUPNODEP node)
{
    WORD m;
    EngineNodeQuery(4);
    if (node->tag == POPUPNODE_TAG && node->f20 != 0)
        return (WORD)node->f20;          /* LOWORD of the +0x20 dword */
    m = (node->tag == POPUPNODE_TAG) ? node->mode0e : node->mode0a;
    if (m == 1)
        return 2;
    if (m == 4)
        return 0x10;
    if (m == 8)
        return 0x100;
    return 0;
}
