/*
 * RP0667.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0667 - ResProxyLoad
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0667-0b5b (1269 B), decomp FUN_10c0_0667 (main16_raw.c:16928),
 * atlas name ResProxyLoad (sprite/actor_manager.cpp @ 10c0:0667,
 * ResProxy::load). EH FUNCTION; EH band (-Vf, no -Vs). Frame 0x5a;
 * registration trio 0x067b-0x0685; state cell [bp-0x4c]; park tail
 * [bp-0x58] -> ss:[0x14] (0x0b4b/0x0b4e). Args: node far [bp+6/8],
 * flag byte [bp+0xa] (al @ 0x0a61).
 *
 * X87 VERDICT (the PLAN risk-note check): ZERO FPU instructions in
 * this function (capstone span scan; the regex hits at 0x06b9/0x0883
 * etc. are modrm bytes of ordinary mov/cmp). The "Borland x87
 * extended-precision" risk for MAIN16's FUN_10c0_0667 is REFUTED at
 * byte level - the function is pure integer/pointer code.
 *
 * R2 RE-RENDER (band-fixes 2026-10-21; the first shot measured 492 B
 * vs 1269 = -777, NO PLACEMENT - probecompile §5; p1-roll3 §4 names
 * the collapse: "RP0667-class long if/else chains dedupe"). THE
 * PLACEMENT LAW: the target's 12 case arms are LITERAL INLINED COPIES,
 * not a shared helper - each arm occupies ~0x48-0x4a B at its own
 * offset (0x06be/0x0707/0x0750/0x0799/0x07e2/0x082b/0x0874/0x08bd/
 * 0x0907/0x0950/0x0999/0x09e1), each stores its fresh pointer into
 * ITS OWN local slot pair ([-0xa/-8] [-0xe/-0xc] [-0x12/-0x10]
 * [-0x16/-0x14] [-0x1a/-0x18] [-0x1e/-0x1c] [-0x22/-0x20]
 * [-0x26/-0x24] [-0x2a/-0x28] [-0x2e/-0x2c] [-0x32/-0x30]
 * [-0x36/-0x34] - 12 simultaneous live locals, so 12 declarations in
 * arm order), each performs its own `node->[0x18] = fresh` store and
 * jumps to the common join 0x0a43. The first shot's caseArm() helper
 * rendered ONE ~40-B body + 12 near call sites = the -777. The dedup
 * is a SOURCE shape (BCC 4.52 has no cross-branch code factoring): the
 * arms must be spelled out 12 times, exactly like the ord-31 fn06/fn07
 * literal-unrolled arms that held their size (p1-roll3 §4).
 *
 * Flow:
 * 1. if (node->[0x10] (WORD) == 0) (0x0689) -> tail 0x0b40.
 * 2. ver = node->[0x14] (dword -> [bp-0x5c] 0x0695-0x069a).
 * 3. 12-case dispatch on ver (cx=12; cs: version table at 0x0b5c -
 *    the ASCII TAGS 'VOX ' 'snd ' 'MOOD' 'ROLE' 'SCNE' 'POSE' 'sndF'
 *    'ACTN' 'EXPR' 'ACTR' 'AMBT' 'HBBY'; arm table at 0x0b8c:
 *    0x08bd 0x09e1 0x082b 0x0707 0x0950 0x07e2 0x0999 0x0799 0x0874
 *    0x06be 0x0907 0x0750; no match -> default 0x0a29). The switch
 *    tables live in the [0x0b5c,0x0bc8) data run (census-verified).
 *    DISPATCH RESIDUAL (priced, the switch-collapse class - p1-roll3
 *    §3): the target walks the cs: tag table with a linear compare +
 *    `jmp cs:[bx+0x18]`; BCC renders an if/else compare chain for
 *    sparse dword tags - no in-box spelling produces the table walk.
 *    The compare-chain ORDER below follows the target's tag-table
 *    order so the arm BLOCKS land in target offset order.
 * 4. EVERY case arm (N = the alloc size, M = the counter sub; the EH
 *    ladder K = the disarm state - 6/0x16/0x26/0x36/0x46/0x56/0x66/
 *    0x76/0x86/0x96/0xa6/0xb6):
 *      freshI = FarAlloc(N) (add sp,2; local [-0xa-4i]);
 *      if (freshI != 0) { ARM 0xe (0x0a5c-class); ?proxyInitN(
 *      freshI) 2-word call (add sp,4); counter -= M (66 36 83 2e
 *      10 00 imm); DISARM K; } node->[0x18] = freshI; jmp join
 *      0x0a43.
 *    EH-LADDER RESIDUAL (priced, the GA0048 FLAGged-ladder class):
 *    the per-arm ARM 0xe / DISARM K state stores are compiler-owned
 *    (~12-16 B/arm); the render's plain statements produce the
 *    registration trio + park but not the exact per-arm K stores.
 * 5. Default (0x0a29): arrayAssert(loadMsg1d6a) (push ds + 0x1d6a,
 *    add sp,4); node->[0x18] = 0L (0x0a38); join.
 * 6. Join (0x0a43): if (node->[0x18] == 0) -> tail 0x0b40.
 * 7. if (node->[0x10] == 1) (0x0a53): ARM 0xc6 (0x0a5c);
 *    ((ResProxy far *)node->[0x18])->load4(flag, ver, node->[0x12])
 *    (push (BYTE)[bp+0xa] 0x0a61-0x0a64, push ver dword 0x0a68, push
 *    node->[0x12] word 0x0a70, push node->[0x18] pair 0x0a77-0x0a7b,
 *    les bx,es:[bx+0x18] 0x0a82, les bx,es:[bx] 0x0a86, lcall
 *    es:[bx+4] SLOT 4, add sp,0xc = 6 words); DISARM TO 0 (0x0a90);
 *    jmp 0x0b07.
 *    0x0a97..0x0b06 = the in-function EH CLEANUP ARM for that region
 *    (state 0xc6): TallyFree += ; delete ; null ; notify(0L,0) +
 *    notify(). NOT source-authored - the EH tuple emits it (FLAGGED
 *    as compiler region; the render must NOT contain it).
 * 8. else if (node->[0x10] == 2) (0x0b0c):
 *    ((ResProxy far *)node->[0x18])->store8(node->[0xc]) (push dword
 *    es:[bx+0xc] 0x0b16, pair, les x2, lcall es:[bx+8] SLOT 8,
 *    add sp,8).
 * 9. 0x0b37: node->[0x10] = 0 (word 0x0b3a). Tail 0x0b40: return
 *    node->[0x18] (dx:ax es:[bx+0x1a]/[0x18]).
 *
 * PREDICTED R2 DELTA: 492 -> 1269 - (priced residuals), arithmetic:
 *   +12 arms inlined: the helper was ~40 B once + ~15 B/call site
 *   (~220 total); 12 inline arms at ~50-52 B of renderable body
 *   (alloc push/call/cleanup 11, local store 7, null test 6, init
 *   call 13, counter sub 6, node->[0x18] store 12) = ~610
 *   => +390.
 *   +11 stores x2 extra word? no: store already counted.
 *   remaining vs 1269 after unroll (~880 renderable): the per-arm EH
 *   ladder (~12-16 x 12 = 150-190), the EH cleanup arm (~111),
 *   the dispatch-table delta (compare chain ~120 vs the target's
 *   shorter in-switch walk + the 108-B table DATA run is OUTSIDE the
 *   function span), and the [0x10]==1 read-back forms.
 *   HONEST PREDICTION: ~880-940 B (off the -777 miss; the residual
 *   ~-330 is the two priced EH classes + the dispatch class above).
 *
 * FLAGS: (a) the cs: switch tables + the 12-state EH ladder are
 * compiler data ([0x04b7,0x0667) = ResProxyLoad's EH tables; the
 * render emits the registration machinery via the EH tuple, not
 * authored); (b) the [0x10]==1 DISARM-TO-0 (0x0a90) has no source
 * spelling (state 0).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(unsigned long)(void far *)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far FarAlloc(WORD cb);
                             /* the N pushes 0x06be/0x0707/...; add sp,2 */
extern void far proxyInitN(void far *fresh);
                             /* the per-arm 2-word init (add sp,4);
                              * 12 masked targets, same ABI (?-name) */
extern char far loadMsg1d6a[];
                             /* the ds:0x1d6a assert message cell */
extern void far arrayAssert(char far *msg);
                             /* the RF0AD0 assert family */
#define gInstCount (*(LONG near *)0x10)
#define NODE(x)    (*(void far * far *)((char far *)node + (x)))
#define NODEW(x)   (*(WORD far *)((char far *)node + (x)))

/* the proxy base (the vtable slots the function calls: 4 = load,
 * 8 = store; slot 0 = the deleting dtor the cleanup arm uses) */
class ResProxy {
public:
    virtual ~ResProxy();                     /* slot 0 */
    virtual void far load4(BYTE flag, LONG ver, WORD id);
                             /* slot 4: (this, flag, ver dword, id) */
    virtual void far store8(LONG data);
                             /* slot 8: (this, dword) */
private:
    BYTE _body[0x0c];
};

void far * far ResProxyLoad(WORD nodeOff, WORD nodeSeg, BYTE flag)
{
    void far *node;
    /* 12 arm locals, DECLARED IN ARM ORDER - the target's slots
     * [-0xa/-8] .. [-0x36/-0x34] are 12 simultaneous live locals; the
     * declaration order fixes the slot map. ver rides last (the
     * [bp-0x5c] dword; the EH state/park cells land between -
     * compiler-owned). */
    void far *fresh0, *fresh1, *fresh2, *fresh3, *fresh4, *fresh5;
    void far *fresh6, *fresh7, *fresh8, *fresh9, *fresh10, *fresh11;
    LONG ver;
    /* CHK(0x5a): mov ax,0x5a @ 0x0671 */
    node = MK_FP(nodeSeg, nodeOff);

    if (NODEW(0x10) == 0)                      /* 0x0689 */
        goto tail;                             /* -> 0x0b40 */
    ver = *(LONG far *)((char far *)node + 0x14);  /* 0x0695 */

    /* the 12-way tag dispatch; arms IN TARGET OFFSET ORDER, each a
     * literal inline copy (the R2 unroll - see the header) */
    if (ver == 0x20584f56L) {                  /* 'VOX ' 0x06be */
        fresh0 = FarAlloc(0x60);
        if (fresh0 != (void far *)0L) {
            proxyInitN(fresh0);
            gInstCount -= 0x19;
        }
        NODE(0x18) = fresh0;
    } else if (ver == 0x20646e73L) {           /* 'snd ' 0x0707 */
        fresh1 = FarAlloc(0x42);
        if (fresh1 != (void far *)0L) {
            proxyInitN(fresh1);
            gInstCount -= 0xf;
        }
        NODE(0x18) = fresh1;
    } else if (ver == 0x444f4f4dL) {           /* 'MOOD' 0x0750 */
        fresh2 = FarAlloc(0x42);
        if (fresh2 != (void far *)0L) {
            proxyInitN(fresh2);
            gInstCount -= 0xf;
        }
        NODE(0x18) = fresh2;
    } else if (ver == 0x454c4f52L) {           /* 'ROLE' 0x0799 */
        fresh3 = FarAlloc(0x3f);
        if (fresh3 != (void far *)0L) {
            proxyInitN(fresh3);
            gInstCount -= 0x10;
        }
        NODE(0x18) = fresh3;
    } else if (ver == 0x454e4353L) {           /* 'SCNE' 0x07e2 */
        fresh4 = FarAlloc(0x20);
        if (fresh4 != (void far *)0L) {
            proxyInitN(fresh4);
            gInstCount -= 7;
        }
        NODE(0x18) = fresh4;
    } else if (ver == 0x45534f50L) {           /* 'POSE' 0x082b */
        fresh5 = FarAlloc(0x22);
        if (fresh5 != (void far *)0L) {
            proxyInitN(fresh5);
            gInstCount -= 7;
        }
        NODE(0x18) = fresh5;
    } else if (ver == 0x46646e73L) {           /* 'sndF' 0x0874 */
        fresh6 = FarAlloc(0x28);
        if (fresh6 != (void far *)0L) {
            proxyInitN(fresh6);
            gInstCount -= 7;
        }
        NODE(0x18) = fresh6;
    } else if (ver == 0x4e544341L) {           /* 'ACTN' 0x08bd */
        fresh7 = FarAlloc(0xb2);
        if (fresh7 != (void far *)0L) {
            proxyInitN(fresh7);
            gInstCount -= 0x17;
        }
        NODE(0x18) = fresh7;
    } else if (ver == 0x52505845L) {           /* 'EXPR' 0x0907 */
        fresh8 = FarAlloc(0x22);
        if (fresh8 != (void far *)0L) {
            proxyInitN(fresh8);
            gInstCount -= 7;
        }
        NODE(0x18) = fresh8;
    } else if (ver == 0x52544341L) {           /* 'ACTR' 0x0950 */
        fresh9 = FarAlloc(0x46);
        if (fresh9 != (void far *)0L) {
            proxyInitN(fresh9);
            gInstCount -= 0xb;
        }
        NODE(0x18) = fresh9;
    } else if (ver == 0x54424d41L) {           /* 'AMBT' 0x0999 */
        fresh10 = FarAlloc(0x40);
        if (fresh10 != (void far *)0L) {
            proxyInitN(fresh10);
            gInstCount -= 0x13;
        }
        NODE(0x18) = fresh10;
    } else if (ver == 0x59424248L) {           /* 'HBBY' 0x09e1 */
        fresh11 = FarAlloc(0x1e);
        if (fresh11 != (void far *)0L) {
            proxyInitN(fresh11);
            gInstCount -= 7;
        }
        NODE(0x18) = fresh11;
    } else {
        arrayAssert(loadMsg1d6a);              /* 0x0a29-0x0a32 */
        NODE(0x18) = (void far *)0L;           /* 0x0a38 */
    }

    /* the join 0x0a43 - reads node->[0x18] back through the node */
    if (NODE(0x18) == (void far *)0L)          /* 0x0a46 */
        goto tail;                             /* 0x0b40 */

    if (NODEW(0x10) == 1) {                    /* 0x0a53 */
        ((ResProxy far *)NODE(0x18))->load4(flag, ver,
             NODEW(0x12));
                             /* 0x0a5c-0x0a8d: the ARMED slot-4 call
                              * (FLAG b: the 0xc6 -> 0 ladder is
                              * compiler-owned) */
    } else if (NODEW(0x10) == 2) {             /* 0x0b0c */
        ((ResProxy far *)NODE(0x18))->store8(
             *(LONG far *)((char far *)node + 0xc));
                             /* 0x0b13-0x0b34: the slot-8 call */
    }
    NODEW(0x10) = 0;                           /* 0x0b3a */
tail:
    return NODE(0x18);                         /* 0x0b40-0x0b4a */
}
