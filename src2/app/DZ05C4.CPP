/*
 * DZ05C4.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x05c4 - the thing
 * list builder (fn07, 221 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn07 [0x05c4,0x06a1) 221 B - ThingsBuild(this, src LONG):
 *   CHK(0x32) 0x05ce; EH ON: register disp -0x24 ladder 6 0x05e1
 *   (the EH band row - registration trio with [bp-0x30]/[bp-0x24]).
 *   ax=seg bx=0x5b6, lcall seg55:0 0x05d6..0x05e0 (module-block
 *   entry; the run [0x052d,0x05c4) 151 B before this fn = this
 *   band's vt/type region, 7 fixups).
 *   DynListAdd(this, 5, src.lo, src.hi, ss:&[bp-0x12]) lcall
 *   seg7:0x635 0x05e6..0x05f8 (add sp,0xa); result pair -> the
 *   [bp-0x34] far local 0x05fb..0x0603; EntryAdopt(dst=this+0x26,
 *   src=pair at [bp-0x34]) lcall seg34:0x10a6 0x0604..0x061e;
 *   EntryRelease(this+0x26, 2) lcall seg34:0x0f3c 0x0621..0x062d;
 *   EntryAdopt(+0x26 <- +0x16) 0x0630..0x0643; the SceneGet-style
 *   far pair push ([0x4f52]/[0x4f50]) + lcall seg42:0x32e7
 *   0x064c..0x0651 (add sp,0xc - 6 words); DynListOp(this, 6)
 *   lcall seg7:0x82b 0x0654..0x0661 (add sp,6) -> bool al;
 *   `or al,al` je 0x693 0x0664..0x0666; arm: push 0 dword; push
 *   +0x26 pair; push +0x16 pair; push SceneThis[+0x66] word pair
 *   (les bx,[0x4f50]; push es:[bx+0x68]/es:[bx+0x66]) 0x0668..0x068b;
 *   nop 0x068b; push cs; call 0x06c5 (fn08 - the SAME-TU near call,
 *   5 dwords + 1 = add sp,0x10) 0x068c..0x0690; ladder 0xe/0x16
 *   epilogue reads [bp-0x30] -> ss:[0x14] 0x0693..0x0696.
 *
 * The +0x66/+0x68 payload = the scene's thing-count pair (the
 * ws0995 'sndF'-shaped far fetch); the 42:0x32e7 call joins the
 * seg42 world family.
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

extern void       far DynListAdd(void far *lst, WORD op, WORD a,
                                 WORD b, void far *buf);
                             /* seg7:0x0635 */
extern WORD       far DynListOp(void far *lst, WORD op);
                             /* seg7:0x082b */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void       far ScenePair6(void far *h, void far *a,
                                 void far *b, void far *c);
                             /* seg42:0x32e7 - 6-word call through the
                              * [0x4f50]/[0x4f52] DGROUP pair; add
                              * sp,0xc (the scene-side thing build) */
extern void       far ThingStrBuild(void far *dst, void far *src,
                                    void far *key, void far *extra);
                             /* fn08 @ 0x06c5 - same-TU (push cs;
                              * call near), 5 dwords, add sp,0x10 */
extern void far * far SceneHandle(void);
                             /* the [0x4f50] far cell (SceneThis) */

#define THING_MAX 6

LONG far ThingsBuild(void far *self, LONG src)
{
    void far *pair;                     /* [bp-0x34] */
    void far *hold;                     /* [bp-0x12] ss buf */
    LONG tally;                         /* [bp-0x16] EH-tracked */
    WORD i;
    void far *sc;

    DynListAdd(self, 5, (WORD)src, (WORD)(src >> 16), &hold);
    pair = hold;                        /* 0x05fb */
    EntryAdopt((char far *)self + 0x26, pair);
    EntryRelease((char far *)self + 0x26, 2);
    EntryAdopt((char far *)self + 0x26, (char far *)self + 0x16);
    sc = SceneHandle();
    ScenePair6(sc, (char far *)self + 0x16,
               (char far *)self + 0x26, (void far *)0);
    if (!DynListOp(self, THING_MAX))    /* 0x0664 */
        return 0;                       /* je 0x693 */
    ThingStrBuild(pair, (char far *)self + 0x26,
                  (char far *)self + 0x16,
                  MK_FP(FP_SEG(sc), (WORD)((unsigned long)(void far *)(sc) & 0xffff) + 0x66));
    return src;
}
