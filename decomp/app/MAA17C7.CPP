/*
 * MAA17C7.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * seg-27-finish derivation — the ZONE-B function (own TU):
 *   MenuAppendAll @ 10d0:17c7 (FUN_10d0_17c7)   199 B  [0x17c7,0x188e)
 *   bytes: /tmp/main16_seg27.bin 0x17c7..0x188d (prologue..retf)
 *   decomp: NONE — Ghidra has no entry between FUN_10d0_1706
 *           (main16_raw.c:17563) and FUN_10d0_18b2 (17599); derived
 *           from bytes only (no pilot cite).
 *   EH:     the NEW-3 class shape (src2/target/eh-shape-2026-10-20.md);
 *           this is the function the eh-shape census predicted as "the
 *           loop sibling @0x17c7 = the append-all loop, the
 *           `new MenuEntry(fetch(i))` form" — confirmed byte-for-byte.
 *
 * OWN-TU EVIDENCE: the function's EH data block [0x17a3,0x17c7) (the
 * type-descriptor far ptr at 0x17a3 -> seg4:0x294a + the 20-B
 * descriptor [0x17b1,0x17c5)) chains to ITSELF (selector-class fixup
 * at 0x17c5 -> 0x17a3): it is the FIRST EH function of its unit. The
 * preceding function PSD1706 [0x1706,0x17a3) carries NO EH (eh-shape
 * §7), so no earlier sibling opened the chain — this TU starts here.
 * MA18B2's block [0x188e,0x18b2) chains to its own 0x188e, and
 * MCD1968's chain points at 0x1944 (MA's retf): {MA18B2, MCD1968} form
 * the NEXT unit — MAA17C7 is alone in this one.
 *
 * Frame 0x32 (50 B); state stores at [bp-0x18] {0xe, 6}; park slot
 * [bp-0x24] -> ss:[0x14] tail (0x1880-0x1883); the NEW-1 lea-form
 * epilogue `lea sp,[bp-2]` (0x1887 — trivially satisfied: 50 B of
 * locals is past any pop-chain threshold in our own corpus too).
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;
typedef unsigned long  DWORD;

/* MenuEntry — the EH-carrying class (NEW-3 shape, see MA18B2.CPP for
 * the derivation). Identical view: non-virtual dtor in this TU, the
 * ctor = EntryInit10, the allocator = the house FarAlloc (sizeof 0x10
 * = the word pushed ahead of the allocator call, 0x17ef: push 0x10). */
class MenuEntry {
public:
    MenuEntry(void far *entry);              /* = EntryInit10 */
    ~MenuEntry();
    void far * far operator new(unsigned cb); /* = FarAlloc; NULL on
                                               * exhaustion (the new's
                                               * null test at 0x17ff) */
private:
    BYTE _body[0x10];
};

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void  far * far FarAlloc(WORD cb);          /* FUN_1000_402a
                                                    * (fixup 0x17f2 ->
                                                    * seg1:0x402a) */
extern void  far   EntryInit10(void far *fresh, void far *entry);
                             /* FUN_1108_0fa8 — the MenuEntry ctor
                              * (fixup 0x182b -> seg34:0xfa8) */
extern void  far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* FUN_10b8_0f0e — the fetch SIBLING: this
                              * call resolves to seg24:0xf0e (fixup
                              * 0x181b), NOT the FUN_10b8_0ec1 the
                              * MF1CE0/POP1AE2 renders use (seg24:0xec1)
                              * — two distinct entry points of the fetch
                              * family; the (list, LONG idx) shape is the
                              * MF1CE0-confirmed far-pointer form */
extern void  far   RefArrayAppend(WORD listOff, WORD listSeg,
                                  WORD entryOff, WORD entrySeg);
                             /* FUN_1020_095b (fixup 0x1865 -> seg5:0x95b)
                              * — the MA18B2 4-word form */

/* MenuAppendAll @ 10d0:17c7 (FUN_10d0_17c7) — append EVERY entry of
 * the source array (the interior RefArrayBase at node+5, count read at
 * src+4) into node's list as freshly constructed MenuEntry objects:
 *
 *   for (LONG i = 0; i < ((LONG far *)src)[1]; i++)     test 0x1870-0x187c
 *   {
 *       fresh = new MenuEntry(RefArrayFetchAt(src, i)); 0x17ef-0x1839
 *       RefArrayAppend(node+5, fresh);                   0x1840-0x1869
 *   }
 *
 * Byte pins (the decode, in order):
 *   0x17e4  mov dword [bp-0x28],0        i = 0        (LONG local)
 *   0x17ec  jmp 0x1870                   while-rewrite (bottom test)
 *   0x17ef  push 0x10; lcall FarAlloc      the new-expression alloc
 *   0x17f9  mov [bp-4],dx / mov [bp-6],ax  fresh (0x10 bytes at [bp-6..-3])
 *   0x17ff  or ax,dx; je 0x1840          operator-new NULL TEST — the
 *                                        null path SKIPS to the join
 *                                        (no ctor, no disarm)
 *   0x1803  mov word [bp-0x18],0xe       ARM (state 0xe)
 *   0x1808  eax = i -> [bp-0x30]; push dword [bp-0x30]
 *                                        ix = i — the spill COPY local
 *                                        (the MF1CE0-confirmed LONG-idx
 *                                        pass-through shape)
 *   0x1814  push [bp+0xc]; push [bp+0xa] src (param2 far)
 *   0x181a  lcall RefArrayFetchAt; add sp,8
 *   0x1822  push dx; push ax; push [bp-4]; push [bp-6]
 *                                        ctor(this=fresh, entry=fetch)
 *   0x182a  lcall EntryInit10; add sp,8
 *   0x1832  sub dword ss:[0x10],4        the live count −4 INSIDE the
 *                                        armed region (between ctor and
 *                                        disarm — the MA18B2 §5 risk-1
 *                                        position, CONFIRMED here too)
 *   0x1839  mov word [bp-0x18],6         DISARM
 *   0x183e  jmp 0x1840                   region-exit stub (the eb 00
 *                                        family — here 2-byte, joins
 *                                        the null path)
 *   0x1840  dx:ax = fresh -> [bp-0x2a]/[bp-0x2c]   copy slot 1
 *   0x184c  eax = copy1 -> [bp-0x34]                copy slot 2
 *   0x1854  push [bp-0x32]; push [bp-0x34]          push copy2 (off,seg)
 *   0x185a  ax = [bp+6]+5; push [bp+8]; push ax     list = node+5
 *           (compute-then-push: seg LAST — the PSC1594/round-3
 *           far-pointer argument evaluation order)
 *   0x1864  lcall RefArrayAppend; add sp,8
 *   0x186c  inc dword [bp-0x28]          i++
 *   0x1870  les bx,[bp+0xa]; mov eax,es:[bx+4]; cmp eax,i; ja 0x17ef
 *           UNSIGNED ja — the count is the dword at src+4 (the
 *           RefArrayBase count field — cf. PoseNode +9 = header+4)
 *
 * COMPILE-WINDOW ACCEPTANCE: the module must open the registration
 * trio + frame 0x32, carry `c7 46 e8 0e 00`/`c7 46 e8 06 00` around
 * the ctor+fetch+tally block with the `66 36 83 2e 10 00 04` tally
 * INSIDE the arm, close `8b 46 dc | 36 a3 14 00 | 8d 66 fe | 1f 5d
 * 4d cb`, and place into [0x17c7,0x188e) with the EH block emitted at
 * [0x17a3,0x17c7). Known iteration risks (from MA18B2's R1-R2): the
 * RefDestructorCount bookkeeping may displace the −4 tally out of the
 * arm (NEW-5 class); the copy slots may need explicit pass-through
 * locals (`MenuEntry far *e1 = fresh, *e2 = e1;`) if the class form
 * doesn't produce them.
 */
typedef struct {
    WORD tag;        /* +0x00 = 0x1e37 */
    WORD methodOff;  /* +0x02 = 0x1e47 */
    BYTE mode;       /* +0x04 */
    WORD dataOff;    /* +0x05 interior RefArrayBase header */
    WORD dataSeg;    /* +0x07 */
    LONG count;      /* +0x09 */
    BYTE _0d[8];     /* +0x0d..+0x14 (the round-1 8-byte gap) */
    WORD popupId;    /* +0x15 */
    WORD popupSeg;   /* +0x17 */
    WORD labels[4];  /* +0x19..+0x1f */
    WORD selection;  /* +0x21 */
    WORD cbOff;      /* +0x23 */
    WORD cbSeg;      /* +0x25 */
    WORD argOff;     /* +0x27 */
    WORD argSeg;     /* +0x29 */
} PoseNode;
typedef PoseNode far *POSENODE;

/* MenuAppendAll @ 10d0:17c7 — see the byte pins above. node = the
 * destination pose record (append list = node+5); src = the source
 * RefArrayBase (count at src+4 — i.e. the caller passes node+5, whose
 * +4 IS PoseNode's +9 count).
 *
 * ROUND-5 (app-compile3 2026-10-20) — W1 module 246 B / 66.49%, three
 * source defects decoded:
 * (a) the `ix = i;` STATEMENT hoisted the long copy BEFORE the
 *     allocator call (BCC evaluates independent statements in order);
 *     the target's ix copy [bp-0x30] sits INSIDE the armed region,
 *     after alloc+null-test — the copy is part of the new's ARGUMENT
 *     evaluation: `RefArrayFetchAt(src, ix = i)`.
 * (b) `e2` — the append's entry words are pushed DIRECTLY from one
 *     long temp slot (target: copy e1->[bp-0x34] once, then
 *     push [bp-0x32]; push [bp-0x34] — memory word pushes, no
 *     register loads). VALUE reads (FP_OFF/FP_SEG, (WORD)e2) make BCC
 *     re-materialize e2 (W2: two extra dword copies); the render
 *     dereferences the slot: `*(WORD far *)&e2` / the +2 word.
 * KNOWN RESIDUAL CLASSES (documented, not source-reachable in this
 * tuple): the in-arm tally — target `66 36 83 2e 10 00 04` (direct
 * static dec) vs our `lcall @__RefDestructorCount; mov bx,ax;
 * mov es,dx; dec dword es:[bx]` (the MA18B2 NEW-5 codegen-constant
 * class), and the EH tail `push [bp-0x24]; lcall ___ExitExceptBlocks`
 * vs the target's inline park restore (same class). */
void far MenuAppendAll(POSENODE node, void far *src)
{
    LONG i;
    LONG ix;
    LONG e2;
    MenuEntry far *fresh;
    void far *e1;

    for (i = 0; (DWORD)i < *(LONG far *)((char far *)src + 4); i++) {
        fresh = new MenuEntry(RefArrayFetchAt(src, ix = i));
        e1 = fresh;
        e2 = (LONG)e1;
        RefArrayAppend(FP_OFF((char far *)node + 5), FP_SEG(node),
                       *(WORD far *)&e2,
                       *(WORD far *)((char far *)&e2 + 2));
    }
}
