/*
 * TT025C.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x025c - ?ThingTabCtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 025c-048c (561 B; the census span [0x025c,0x048d) is one clean
 * function - no interior retf, no EH). ZERO-LOCALS form: prologue +
 * `33 c0` + chkstk lcall (0x0266-0x026c, -N xor ax,ax; frame 0) - the
 * function declares NO locals; every value lives in the arg slots or
 * dx:ax/es:bx.
 *
 * R2 RE-RENDER (band-fixes 2026-10-21; the first shot measured 894 B
 * vs 561 = +333, NO PLACEMENT - probecompile §4). The +333 decomposes
 * as three local-materialization classes, each now removed:
 *   (a) THE NODE LOCAL + MK_FP CONSTRUCTION (15 sites ~+150): the
 *       first shot declared `void far *node` local and built
 *       MK_FP(nodeSeg, nodeOff + 6) at every fetch - a long-shift
 *       construction (~17 B: mov/xor/mov/xor/or/add) where the target
 *       pushes the PARAMETER HALVES directly. THE PLACEMENT LAW: the
 *       target's args are a FAR POINTER PARAMETER (off [bp+6], seg
 *       [bp+8] - BCC's far-pointer param layout), the heapAlloc result
 *       is assigned BACK INTO THE PARAMETER (0x027e/0x0281 write the
 *       arg slots - the param doubles as the return carrier), and every
 *       fetch list is POINTER ADD on it (`push seg; mov ax,[bp+6];
 *       add ax,6; push ax`).
 *   (b) THE ITEM LOCAL ROUNDTRIP (13 sites ~+91): the first shot
 *       stored each fetch result into the `item` local then re-loaded
 *       it (mov [bp-x],ax / mov [bp-x+2],dx / les bx,[bp-x] = +11 B)
 *       where the target consumes the result IN REGISTERS
 *       (mov bx,ax 0x02e5-class; mov es,dx 0x02e7-class; the tag then
 *       rides ONE dword store `66 26 c7 07 imm32`). The direct-deref
 *       spelling `*(LONG far *)fetch(...) = tag` renders the
 *       register-consumed form.
 *   (c) THE FRAME ITSELF: node+item locals forced a real frame
 *       (mov ax,0x8-class head) where the target's zero-locals form
 *       carries `33 c0` (2 B); the null tests read the param slots as
 *       ONE dword (`66 83 7e 06 00` @ 0x026d) not a local or/je.
 *
 * Identity: a thing-type TABLE constructor. 13 dword tags written into
 * fetched items: 'ACTR' 'AMBT' 'SCNE' 'VOX ' 'ROLE' 'HBBY' 'ACTN'
 * 'POSE' 'MOOD' 'EXPR' 'Im08' 'snd ' 'sndF' (the dwords at 0x02e9/
 * 0x030a/0x032b/0x034c/0x036d/0x038e/0x03af/0x03d0/0x03f1/0x0412/
 * 0x0433/0x0454/0x0475) - the actor/scene thing-type id list.
 *
 * Flow (byte-cited): if (node == 0) (dword cmp @ 0x026d):
 *   node = heapAlloc(0x1e) (push 0x1e 0x0274, add sp,2); the result
 *   WRITES THE ARG SLOTS ([bp+8]/[bp+6] 0x027e/0x0281); if (node == 0)
 *   (or ax,dx; je 0x0286 -> 0x047d) return node.
 * ?ThingInit(node) (push node pair 0x028a-0x028d, lcall 0x0290,
 *   add sp,4 - a 2-word (far) ABI; ?-name, target masked).
 * stamp: node->[2] = 0, node->[0] = 0x8e5 (les bx,[bp+6] 0x0298;
 *   mov word es:[bx+2],0 0x029b; mov word es:[bx],0x8e5 0x02a1).
 * 15 RefArrayFetchAt calls, idx as ONE 66 dword push each (66 6a N;
 *   all idx <= 0xe ride the sign-extended imm8 form), list = the param
 *   seg half + (param off half + 6 / + 0x12), add sp,8 = the RF0C20
 *   4-slot ABI:
 *   (node+6, 0x10)   @ 0x02a6-02b8  RESULT DISCARDED (FLAG: the
 *     fetch-and-discard pair - the byte-exact render IS the bare
 *     statement; the discard-vs-use choice is the compiler's dead-result
 *     handling, not a source cell)
 *   (node+0x12, 0x10) @ 0x02bb-02cd  RESULT DISCARDED (same FLAG)
 *   (node+0x12, 0)    -> 'ACTR'  (02d0-02e9)
 *   (node+0x12, 1)    -> 'AMBT'  (02f1-030a)
 *   (node+0x12, 2)    -> 'SCNE'  (0312-032b)
 *   (node+0x12, 4)    -> 'VOX '  (0333-034c)
 *   (node+0x12, 5)    -> 'ROLE'  (0354-036d)
 *   (node+0x12, 6)    -> 'HBBY'  (0375-038e)
 *   (node+0x12, 7)    -> 'ACTN'  (0396-03af)
 *   (node+0x12, 8)    -> 'POSE'  (03b7-03d0)
 *   (node+0x12, 9)    -> 'MOOD'  (03d8-03f1)
 *   (node+0x12, 0xa)  -> 'EXPR'  (03f9-0412)
 *   (node+0x12, 0xb)  -> 'Im08'  (041a-0433)
 *   (node+0x12, 0xc)  -> 'snd '  (043b-0454)
 *   (node+0x12, 0xe)  -> 'sndF'  (045c-0475)
 * counter += 1: inc dword ss:[0x10] (66 36 ff 06 10 00 @ 0x047d).
 *   (The ss:-override tally is the F-class compiler-anchor family -
 *   probecompile §2.1: NOT source-reachable; our render gives the ds:
 *   form `66 ff 06 10 00`, a priced 1-B/site class.)
 * Return: dx:ax = the (possibly overwritten) arg slots 0x0483/0x0486;
 * pop ds/pop bp/dec bp/retf.
 *
 * PREDICTED R2 DELTA: 894 -> 561 +/-
 *   -30: (13 stored sites x ~-23: MK_FP->pointer-add -10, local
 *         roundtrip->register consume -7, les commoned by -O -6)
 *   -42: (2 discard sites x ~-21)
 *   -25: entry MK_FP + local frame + local null-test forms
 *   residual: the per-site seg-half push spelling (push [bp+8] vs
 *   mov dx,[bp+8]; push dx, 1 B/site) and the stamp-les commoning are
 *   -O-level choices; measure at the next compile window.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

/* BCC-side shim (closer-compile boot-4): Borland DOS.H's own macro
 * spellings; the ACTR10D0 shape omits DOS.H. Host-parse: real BCC
 * defines MK_FP in DOS.H so this block never fires there. */
#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(unsigned long)(void far *)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far heapAlloc(WORD n);
                             /* 0x0274/0x0276: (n) -> dx:ax; add sp,2 */
extern void far * far RefArrayFetchAt(void far *list, LONG idx);
                             /* RF0C20 @ 0x0c20 - the 4-slot ABI */
extern void far thingInit(void far *node);
                             /* 0x0290: (node) far; add sp,4 (?-name:
                              * the seg-24 Init-family entry) */
#define gInstCount (*(LONG near *)0x10)

/* the 13 thing-type tags, in fetch order (dwords at 0x02e9..0x0475);
 * index 3 and 0xd are SKIPPED by the target's fetch sequence */

void far * far ThingTabCtor(void far *node)
                             /* the far-pointer param: off [bp+6],
                              * seg [bp+8]; heapAlloc reassigns it in
                              * place - the param doubles as the return
                              * carrier (0x027e/0x0281) */
{
    /* zero-locals form: CHK = xor ax,ax @ 0x0266 */

    if (node == (void far *)0L) {              /* 0x026d: 66 83 7e 06 00 */
        node = heapAlloc(0x1e);                /* 0x0274-0x0281 */
        if (node == (void far *)0L)            /* 0x0284-0x0286 */
            return node;                       /* 0x047d tail */
    }
    thingInit(node);                           /* 0x0290-0x0295 */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x029b */
    *(WORD far *)node = 0x8e5;                 /* 0x02a1: the stamp */
    RefArrayFetchAt((char far *)node + 6, 0x10L);
                             /* 0x02a6-02b8 (FLAG: result discarded) */
    RefArrayFetchAt((char far *)node + 0x12, 0x10L);
                             /* 0x02bb-02cd (FLAG: result discarded) */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 0L)
        = 0x52544341L;                         /* 02e9 'ACTR' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 1L)
        = 0x54424d41L;                         /* 030a 'AMBT' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 2L)
        = 0x454e4353L;                         /* 032b 'SCNE' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 4L)
        = 0x20584f56L;                         /* 034c 'VOX ' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 5L)
        = 0x454c4f52L;                         /* 036d 'ROLE' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 6L)
        = 0x59424248L;                         /* 038e 'HBBY' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 7L)
        = 0x4e544341L;                         /* 03af 'ACTN' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 8L)
        = 0x45534f50L;                         /* 03d0 'POSE' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 9L)
        = 0x444f4f4dL;                         /* 03f1 'MOOD' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 0xaL)
        = 0x52505845L;                         /* 0412 'EXPR' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 0xbL)
        = 0x38306d49L;                         /* 0433 'Im08' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 0xcL)
        = 0x20646e73L;                         /* 0454 'snd ' */
    *(LONG far *)RefArrayFetchAt((char far *)node + 0x12, 0xeL)
        = 0x46646e73L;                         /* 0475 'sndF' */
    gInstCount += 1;                           /* 0x047d */
    return node;                               /* 0x0483-0x0486 */
}
