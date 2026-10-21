/*
 * PL0FF3.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x0ff3 - ProxyLoad
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 0ff3-1364 (882 B), decomp FUN_10c0_0ff3 (main16_raw.c:17089;
 * Ghidra's render is partial - "Stack frame is not setup normally" -
 * this draft is the capstone byte-walk). Atlas name ProxyLoad
 * (sprite/actor_manager.cpp @ 10c0:0ff3, map proxy_load_10c0_0ff3).
 * EH FUNCTION; EH band (-Vf, no -Vs). Frame 0x40; registration trio
 * 0x1007-0x1011; state cell [bp-0x34]; park [bp-0x40] -> ss:[0x14]
 * (0x1354/0x1357). Args: node far [bp+6/8]. The [0x0ed7,0x0ff3) data
 * = this function's EH tables (state table 6/0x16/0x26/0x36/0x4e/
 * 0x52/0x62/0x72/3 + type descs); the [0x1365,0x136d) 8 B = the
 * 4-entry cs: jump table (0x1034 0x107d 0x10c6 0x110f).
 *
 * R2 RE-RENDER (band-fixes 2026-10-21; the first shot measured 350 B
 * vs 882 = -532, NO PLACEMENT - probecompile §5: "the twin-lcall
 * staged blocks did not render"). WHY THE STAGED RENDERS DID NOT
 * FIRE - the -532 decomposes into three named causes:
 *
 *  (1) THE CASE-ARM DEDUP (approx -100): the first shot routed all
 *      four kind cases through one shared caseArm() helper - the
 *      RP0667 collapse class (p1-roll3 §4). The target's four cases
 *      are LITERAL INLINED COPIES at 0x1034/0x107d/0x10c6/0x110f
 *      (~0x49 B each), each with its OWN local slot pair ([-0xa/-8]
 *      [-0xe/-0xc] [-0x12/-0x10] [-0x16/-0x14] - four simultaneous
 *      live locals) and its own store to node->[0x16]. BCC 4.52 has
 *      no cross-branch code factoring: the arms must be spelled out.
 *
 *  (2) THE errFmt2 SIGNATURE WAS 9 WORDS SHORT (approx -30): the
 *      push-block arithmetic proves the second lcall consumes
 *      add sp,0x1a = 13 WORDS, not the draft's 4. The staged block
 *      decodes as: SEVEN constant pushes (dword 0 @0x1157, 0 @0x115a,
 *      0 @0x115c, 5 @0x115e, 0x0000 @0x1160, 0xffff @0x1163, dword 0
 *      @0x1166 = 9 words) + push ss:&[bp-0x42] @0x1169-0x116d (2
 *      words, the TOP pair) = the 11-word block; lcall #1 @0x116e
 *      takes ONLY that top pair (f1(&buf)); add sp,4 @0x1173; then
 *      push ss:&[bp-0x42] AGAIN + 0 + 0x19d1 @0x1176-0x117e (call #2's
 *      args 1-4); lcall #2 @0x1181; add sp,0x1a @0x1186. The 9 words
 *      sitting under call #2 are its OWN args 5..13 (the stale-slot
 *      passthrough - values, not slots, cross). So call #2's true
 *      signature is 13 words:
 *        f2(WORD 0x19d1, WORD 0, void far *buf, LONG 0, WORD 0,
 *           WORD 0, WORD 5, WORD 0x0000, WORD 0xffff, LONG 0)
 *      The first shot declared errFmt2(WORD, WORD, void far *) = 4
 *      words, so the render had nothing to stage. With the corrected
 *      13-word list the two-call render pushes the SAME 15 words the
 *      target pushes (11 + 4): the byte count of the block matches
 *      and only the ORDER differs (target stages call #2's trailing
 *      args around call #1; ours pushes them contiguously - the
 *      TokenMenu FLAG-b generation family, priced: author-roll
 *      "NAMED ... generation cells", p1-roll3 §3 staged-lcall row).
 *
 *  (3) THE EH CLEANUP ARM NEVER RENDERED (approx -320): the target's
 *      in-function cleanup arm 0x11df-0x131a (THREE tracked-object
 *      blocks - fresh -> [bp-0x1a]/[bp-0x1e]/[bp-0x22], states
 *      0x5a/0x6a/0x7a, TallyFree + delete + null + notify(0L,0) ×3 +
 *      notify(), state 0x4e) is EH-EMITTED (census: NOT
 *      source-authored; the -Vf tuple produces it from armed regions
 *      holding destructor-carrying objects). The first shot declared
 *      only raw void far * locals - no destructor-carrying local, no
 *      tracked blocks, no arm. This class stays EH-domain (the
 *      GA0048 FLAGged-ladder family); it is PRICED, not rendered.
 *
 * Flow (byte-cited):
 * 1. if (node->[0x10] (WORD) == 0) (0x1015) -> tail 0x1349.
 * 2. switch (node->[0x14] (WORD) - 1) (dec bx 0x1025; cmp bx,3; ja
 *    default 0x1029; jmp cs:[bx*2+0x1365]) - the DENSE word switch
 *    renders BCC's jump table natively (unlike RP0667's sparse dwords):
 *    case 0 (0x1034): fresh0 = FarAlloc(0x59); if (!=0) { ARM 0xe
 *      (0x1048); ?proxyInitN(fresh0) 2-word (add sp,4 0x1053); counter
 *      -= 0xb (0x105b); DISARM 6 (0x1062); } node->[0x16] = fresh0
 *      (0x1072-0x1076); join 0x1197.
 *    case 1 (0x107d): FarAlloc(0x17); -= 7; DISARM 0x16; [-0xe/-0xc].
 *    case 2 (0x10c6): FarAlloc(0x2d); -= 0xc; DISARM 0x26;
 *      [-0x12/-0x10].
 *    case 3 (0x110f): FarAlloc(0x37); -= 0x12; DISARM 0x36;
 *      [-0x16/-0x14].
 *    default (0x1157): THE TWIN-LCALL STAGED BLOCK - see (2) above;
 *      node->[0x16] = 0L (0x118c); join.
 * 3. Join (0x1197): if (node->[0x16] == 0) -> tail 0x1349.
 * 4. if (node->[0x10] == 1) (0x11a7): ARM 0x46 (0x11b0);
 *    ((Proxy far *)node->[0x16])->load4(node) (push node pair
 *    0x11b5/0x11b8, fresh pair es:[bx+0x18]/[0x16] 0x11be/0x11c2,
 *    les bx,es:[bx+0x16] 0x11c9, les bx,es:[bx] 0x11cd, lcall
 *    es:[bx+4] SLOT 4, add sp,8 = (fresh, node) 4 words);
 *    DISARM TO 0 (0x11d7); jmp 0x131b -> tail. The cleanup arm is
 *    EH-emitted - see (3).
 * 5. else if (node->[0x10] == 2) (0x1320):
 *    ((Proxy far *)node->[0x16])->vt0c(node) (push node pair
 *    0x1327/0x132a, fresh pair 0x1330/0x1334, les x2, lcall
 *    es:[bx+0xc] SLOT 0xc, add sp,8).
 * 6. Tail 0x1349: return node->[0x16] (dx:ax). NOTE: node->[0x10] is
 *    NOT zeroed here (unlike RP0667's tail) - byte-real difference.
 *
 * PREDICTED R2 DELTA: 350 -> ~480-510 vs 882:
 *   +100: four arms inlined (helper 45 + 4 x 12 call-site B ->
 *         4 x ~50 B inline bodies)
 *   +27:  call #2 staged to its real 13-word list (9 more word
 *         pushes + the widened add sp)
 *   +5:   the &buf re-push / buf-reload forms
 *   residual vs 882 (approx -370..-400, ALL PRICED): the EH cleanup
 *   arm (316) + the per-case EH ARM/DISARM state cells (the
 *   FLAGged-ladder class) + the stale-slot overlap order.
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
extern void far proxyInitN(void far *fresh);
                             /* the per-case 2-word init (?-name) */
extern void far errFmt1(void far *buf);
                             /* lcall #1 of the staged block 0x116e
                              * (its args = the block's TOP pair) */
extern void far errFmt2(WORD msg19d1, WORD zero, void far *buf,
                        LONG z1, WORD z2, WORD z3, WORD five,
                        WORD w0000, WORD wffff, LONG z4);
                             /* lcall #2 0x1181 - THE 13-WORD ABI
                              * (add sp,0x1a): the draft's 4-word
                              * signature was the render-killer; the
                              * 9 trailing words are the ones the
                              * target stages across call #1 */
extern char far errStr19d1[];
                             /* the 0x19d1 DGROUP string cell (the
                              * msg word rides as the LITERAL offset
                              * push 68 9d 01 - no fixup) */
#define gInstCount (*(LONG near *)0x10)
#define NODE(x)    (*(void far * far *)((char far *)node + (x)))
#define NODEW(x)   (*(WORD far *)((char far *)node + (x)))

class LoadProxy {
public:
    virtual ~LoadProxy();                    /* slot 0 */
    virtual void far load4(void far *parent);
                             /* slot 4: (this, parent far) */
    virtual void far vt0c(void far *parent);
                             /* slot 0xc: (this, parent far) */
private:
    BYTE _body[0x0c];
};

void far * far ProxyLoad(WORD nodeOff, WORD nodeSeg)
{
    void far *node;
    /* the four case locals, DECLARED IN CASE ORDER - the target's
     * slots [-0xa/-8] [-0xe/-0xc] [-0x12/-0x10] [-0x16/-0x14] are
     * four simultaneous live locals (the R2 unroll) */
    void far *fresh0, *fresh1, *fresh2, *fresh3;
    char errbuf[0x20];         /* [bp-0x42], the staged buffer */
    /* CHK(0x40): mov ax,0x40 @ 0x0ffd */
    node = MK_FP(nodeSeg, nodeOff);

    if (NODEW(0x10) == 0)                      /* 0x1015 */
        goto tail;                             /* -> 0x1349 */

    switch (NODEW(0x14) - 1) {                 /* 0x1021-0x102f */
    case 0:                                    /* 0x1034 */
        fresh0 = FarAlloc(0x59);
        if (fresh0 != (void far *)0L) {
            proxyInitN(fresh0);
            gInstCount -= 0xb;
        }
        NODE(0x16) = fresh0;
        break;
    case 1:                                    /* 0x107d */
        fresh1 = FarAlloc(0x17);
        if (fresh1 != (void far *)0L) {
            proxyInitN(fresh1);
            gInstCount -= 7;
        }
        NODE(0x16) = fresh1;
        break;
    case 2:                                    /* 0x10c6 */
        fresh2 = FarAlloc(0x2d);
        if (fresh2 != (void far *)0L) {
            proxyInitN(fresh2);
            gInstCount -= 0xc;
        }
        NODE(0x16) = fresh2;
        break;
    case 3:                                    /* 0x110f */
        fresh3 = FarAlloc(0x37);
        if (fresh3 != (void far *)0L) {
            proxyInitN(fresh3);
            gInstCount -= 0x12;
        }
        NODE(0x16) = fresh3;
        break;
    default:                                   /* 0x1157 */
        errFmt1(errbuf);                       /* 0x116e-0x1173 */
        errFmt2(0x19d1, 0, errbuf, 0L, 0, 0, 5, 0x0000, 0xffff, 0L);
                             /* 0x1176-0x1186: the 13-word call (FLAG
                              * a: the target STAGES these 9 trailing
                              * words across call #1 - the TokenMenu
                              * FLAG-b generation family, priced) */
        NODE(0x16) = (void far *)0L;           /* 0x118c */
        break;
    }

    if (NODE(0x16) == (void far *)0L)          /* 0x119a */
        goto tail;                             /* 0x1349 */

    if (NODEW(0x10) == 1) {                    /* 0x11a7 */
        ((LoadProxy far *)NODE(0x16))->load4(node);
                             /* 0x11b0-0x11d4: the ARMED slot-4 call
                              * (FLAG b: the 0x46 -> 0 ladder is
                              * compiler-owned) */
    } else if (NODEW(0x10) == 2) {             /* 0x1320 */
        ((LoadProxy far *)NODE(0x16))->vt0c(node);
                             /* 0x1327-0x1346: the slot-0xc call */
    }
tail:
    return NODE(0x16);                         /* 0x1349-0x1353. NOTE:
                              * node->[0x10] NOT zeroed (the byte-real
                              * difference vs RP0667) */
}
