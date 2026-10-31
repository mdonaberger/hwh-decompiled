/*
 * GA0048.CPP — MAIN16.DLL seg 27 (gid 0x10d0), gap-run G27A unit 1
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21 — the FIRST MenuEntryInit unit of the unnamed
 * prefix [0x0000,0x06d8). THREE functions, one TU (near-call evidence:
 * GA011A/GA01D9 reach GA0048 with `push cs; call near`, 0x015d/0x021c
 * `0e e8` — the intra-TU form). Structure is byte-for-byte the Z1/Z2
 * class of MEI1380.CPP (seg27-finish §1), third instance in the band:
 *
 *   GA0048 MenuEntryInit1     @ 10d0:0048  150 B  [0x0048,0x00de)
 *   GA011A MenuEntryInitList1 @ 10d0:011a  131 B  [0x011a,0x019d)
 *   GA01D9 MenuEntryInitKey1  @ 10d0:01d9  131 B  [0x01d9,0x025c)
 *
 * decomp: NONE of the three has a FUN_10d0_ body in
 * decomp/main16_raw.c (Ghidra skipped the whole prefix) — this draft is
 * a pure capstone byte-walk of /tmp/main16_seg27.bin.
 *
 * EH: all three register (0x005a/0x005d/0x0060, 0x012c/0x012f/0x0132,
 * 0x01eb/0x01ee/0x01f1: mov ax,<OFF s27:0000> / mov bx,<SEL> / lcall
 * s55:0 ___InitExceptBlocks) on the UNIT-1 module block [0x0000,0x0048)
 * (72-B class: three 14-B type-descriptor cells -> seg4:0x2908/0x294a×2
 * at fixups 0x0000/0x000e/0x001c, three selector self-chains at
 * 0x0036/0x003e/0x0046). Per-function blocks: [0x00de,0x011a) GA011A,
 * [0x019d,0x01d9) GA01D9 (60-B templates; SEL chains point at the block
 * itself). The blocks are emitted by the EH tuple, not authored here.
 *
 * Data lands: the [0x0000,0x0048)/[0x00de,0x011a)/[0x019d,0x01d9) runs
 * retire into this TU's EH emission (MEI1380 precedent: the module
 * carries its block bytes in-band); G27A.OBJ shrinks accordingly.
 *
 * CALLEES (fixup-resolved, all far): seg34:0x0fa8 EntryInit10 (0x0075,
 * 0x009d), seg34:0x1486 EntryQuery (0x008d), seg34:0x0f3c EntryRelease
 * (0x00b9), seg34:0x0e42 TextListInit (0x014d, 0x0206). Same surface as
 * MEI1380.CPP's Z-run — the extern block below is copied verbatim from
 * that file's derivation (seg27-finish §1, ROUND-5/6 verdicts apply).
 *
 * FLAGS carried over from the Z derivation (MEI1380.CPP ROUND-6): the
 * state-ladder stores {0x16,0xe} this render cannot emit; the r-spill
 * (BCC has no dx:ax forwarding for named locals); the word add/adc
 * tally form (66-form-free older generation). The lea epilogues here
 * (0x00d7/0x0196/0x0255 `8d 66 fe`) are the target's own bytes — the
 * per-function lea mode of this generation (NEW-1 TU-global mode was
 * FALSIFIED in ROUND-6; no pairing obligation follows from them).
 *
 * LANDED-BY-TASM (2026-10-22, session 9): this zone's production path
 * is src2/skel27/GA48T.ASM — the whole 604 B as ONE period-TASM module
 * (the M1 ruling: no acquired compiler emits the aggregated EH form).
 * This file stays as the derivation record ONLY; it no longer stages
 * (S27CUTEH tuple trimmed to 6 TUs; GA48T.OBJ holds the S27CUT slot).
 * Boot numbers: band 7,586→7,640; zone [0,0x25c) raw-exact except 6
 * loader cells. See ga0048-ladder-2026-10-22.md.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    MenuEntry() {}                           /* empty inline */
    ~MenuEntry();                            /* arms the EH tracking */
private:
    BYTE _body[0x10];
};

extern void  far EntryInit10(void far *fresh, void far *entry);
                             /* FUN_1108_0fa8 (fixes 0x0076, 0x009e) */
extern void  far * far EntryQuery(void far *obj, void far *key);
                             /* FUN_1108_1486 (fix 0x008e) */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* FUN_1108_0f3c (fix 0x00ba) — (this, 2) */
extern void  far * far TextListInit(void far *buf, void far *src);
                             /* FUN_1108_0e42 (fixes 0x014e, 0x0207) */

void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key);
void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key);
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key);

/* GA0048 @ 10d0:0048 — the Z1 twin. Byte walk:
 *   mov ax,DGROUP (fix 0x0049) / 45 55 8b ec / 1e / 8e d8 /
 *   mov ax,0x2e / lcall F_CHKSTK (fix 0x0056 -> seg1:0x4106) /
 *   registration trio (0x005a..0x0064, block = s27:0x0000) /
 *   state 6 @0x0065 [bp-0x24]
 *   obj = MenuEntry(src): push [bp+0xc] 0x006a, push [bp+0xa] 0x006d,
 *        push ss 0x0070, lea ax,[bp-0x12] 0x0071, push 0x0074, lcall
 *        0x0075 (add sp,8 0x007a)
 *   state 0xe @0x007d
 *   r = EntryQuery(&obj, key): push [bp+0x10] 0x0082, push [bp+0xe]
 *        0x0085, ss 0x0088, &[bp-0x12] 0x0089-0x008c, lcall 0x008d
 *        (add sp,8 0x0092); result dx:ax pushed straight on 0x0095/0x0096
 *   EntryInit10(node, r): push [bp+8] 0x0097, push [bp+6] 0x009a,
 *        lcall 0x009d (add sp,8 0x00a2)
 *   r = node: mov dx,[bp+8] 0x00a5, mov ax,[bp+6] 0x00a8
 *   state 0x16 @0x00ab
 *   EntryRelease(&obj, 2): push dx/ax 0x00b0/0x00b1 (r preserved),
 *        push 2 0x00b2, ss:&obj 0x00b4-0x00b8, lcall 0x00b9
 *        (add sp,6 0x00be — cleans THREE of five words; the node pair
 *        stays for the return)
 *   state 0xe @0x00c1
 *   tally += 4: add word [bp-0x16],4 0x00c6 / adc word [bp-0x14],0
 *        0x00ca (word add/adc pair — the older-generation form)
 *   park tail: mov ax,[bp-0x30] 0x00ce / mov ss:[0x14],ax 0x00d1
 *   return node: pop ax 0x00d5 / pop dx 0x00d6 (the reclaim pair)
 *   lea sp,[bp-2] 0x00d7 / pop ds / pop bp / dec bp / retf 0x00dd
 */
void far * far MenuEntryInit1(void far *node, void far *src,
                              void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x00c6 */
    MenuEntry obj(src);
    register void far *r;

    EntryInit10(node, EntryQuery(&obj, key));
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* GA011A @ 10d0:011a — the Z2 twin (hoisted-key chained expression).
 *   registration (0x012c..0x0136, block s27:0x0000), state 6 @0x0137
 *   TextListInit(&obj, list) with the KEY PAIR HOISTED into the push
 *        block: push [bp+0x10] 0x013c, push [bp+0xe] 0x013f (the key —
 *        stays on the stack), push [bp+0xc] 0x0142, push [bp+0xa]
 *        0x0145 (the list — TextListInit's real 2nd arg), ss:&obj
 *        0x0148-0x014c, lcall 0x014d, add sp,8 0x0152 (cleans only the
 *        four real words; the key pair remains for the near call)
 *   MenuEntryInit1(node, r, key): push dx/ax 0x0155/0x0156, push
 *        [bp+8] 0x0157, push [bp+6] 0x015a, push cs 0x015d, call near
 *        0x015e (e8 e7 fe -> 0x0048), add sp,0xc 0x0161 (six words:
 *        node pair + r pair + the hoisted key pair)
 *   r = node 0x0164/0x0167; state 0xe @0x016a
 *   EntryRelease(&obj, 2) 0x016f..0x017d (add sp,6)
 *   state 6 @0x0180; tally += 4 0x0185/0x0189
 *   park 0x018d/0x0190; pop ax/dx 0x0194/0x0195; lea tail 0x0196,
 *   retf 0x019c
 */
void far * far MenuEntryInitList1(void far *node, void far *list,
                                  void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0185 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, list), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* GA01D9 @ 10d0:01d9 — the Z2 KEY-ALIAS variant: the list argument and
 * the key are ONE value. TextListInit(&obj, key) is a REAL two-arg call
 * here (push [bp+0x10] 0x01fb, push [bp+0xe] 0x01fe, ss:&obj
 * 0x0201-0x0205, lcall 0x0206, add sp,8 0x020b cleans all four) — the
 * key pair the near call reads at [bp+0xe/0x10] is the CLEANED TextList-
 * Init argument pair, still resident below the stack pointer (the
 * stale-slot passthrough; values, not slots, are what crosses).
 *   near call 0x021c/0x021d (e8 28 fe -> 0x0048), add sp,0xc 0x0220
 *   r = node 0x0223/0x0226; release 0x022e..0x023c; state 6 @0x023f;
 *   tally += 4 0x0244/0x0248; park 0x024c/0x024f; pop ax/dx
 *   0x0253/0x0254; lea tail 0x0255; retf 0x025b.
 *
 * FLAG (?-name, byte-pinned): the middle parameter [bp+0x0a/0x0c] is
 * never read — rendered `dead` to hold the frame slots. Either the
 * source carries an unused middle arg or the target prototype is
 * (node, key) with a two-word pad; 131 B pins the render either way.
 */
void far * far MenuEntryInitKey1(void far *node, void far *dead,
                                 void far *key)
{
    LONG tally;   /* [bp-0x16] += 4 at 0x0244 */
    MenuEntry obj;
    register void far *r;

    MenuEntryInit1(node, TextListInit(&obj, key), key);
    r = node;
    EntryRelease(&obj, 2);
    tally += 4;
    return r;
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 150/131/131 B modules; the trio's frames 0x2e; chkstk cells
 *   mov ax,0x2e (0x0052/0x0124/0x01e3).
 * - registration trios with ax = s27:0x0000 in all three (fixes
 *   0x005b, 0x012d, 0x01ec).
 * - GA011A push order key,list,ss,&obj (0x013c..0x014c); GA01D9 push
 *   order key,ss,&obj (0x01fb..0x0205) — the two TextListInit shapes
 *   differ by exactly the hoisted pair.
 * - near calls e8 e7 fe / e8 28 fe (0x015e/0x021d) land on GA0048.
 * - add sp,0xc after each near call (0x0161/0x0220).
 * - lea epilogues in all three (0x00d7/0x0196/0x0255).
 * TU NOTE: this file is the whole unit-1 TU. G27A.OBJ (the stub) tiles
 * [0x0000,0x06d8) today; when this TU + GA025C + GA04C4 land, the stub
 * shrinks to the residue and the EH blocks emit from these modules.
 */
