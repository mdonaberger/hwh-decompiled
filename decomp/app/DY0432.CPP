/*
 * DY0432.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x0432 - the sound
 * dispatch (fn06, 251 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn06 [0x0432,0x052d) 251 B - SndDispatch(this, w1, w2, which,
 * dead): CHK(0x136) 0x043c; EH OFF (non-registering); ax=seg(self)
 * bx=0x424, lcall seg55:0 (FUN_11b0_0000 - the module-block EH
 * partner entry, 0x0448..0x0452; the run [0x0416,0x0432) 28 B sits
 * before this fn = its 2-slot far table, md5 b6bbde63, fixups ->
 * seg0x1a@0x11f6 class); si=[bp+0xe]=which 0x0445.
 *   which == 0x63 (99) -> skip to tail 0x0453/0x0456 (0f 84 3f 01).
 *   SceneGet/SceneReset via the DGROUP far pair [0x4f50]/[0x4f52]:
 *   lcall seg40:0x2111 0x0462 (add sp,4), lcall seg40:0xcad 0x0472
 *   (add sp,4; result -> [bp-0x34]).  NOTE the byte-real pair: both
 *   calls push the SAME two cells - the SceneThis query + fetch.
 *   which==3 -> 0x0485 (0f 84 82 00): arm A.
 *   which==5 -> 0x048c je 0x498: arm B.
 *   which==6 -> 0x0491 (0f 84 e1 00): arm C; else jmp tail 0x0495.
 * arm B (5) [0x0498,0x0508]: push 0xff, ss:&[bp-0x138], 5, w1, w2;
 *   vcall es:[bx+0x3f8] through word [0x4f0c] (the APIVTBL slot -
 *   p1-roll2's AD1730 law) 0x04a9..0x04b2, add sp,0xc; strlen
 *   (ss:&[bp-0x138]) lcall seg1:0xf52 (FUN_1000_0f52) 0x04bb..;
 *   cmp ax,0x1e / jbe 0x508 0x04c3; push 2; vcall es:[bx+0x590]
 *   0x04ca..0x04d3 (add sp,2); byte [bp-0x11a]=0 0x04d6; the 5-word
 *   vcall es:[bx+0x400] again 0x04ed..0x04f2 (add sp,0xa); then
 *   DynListFill(this, 5, 0x7d00) lcall seg7:0x520 0x04f5..0x0505.
 * arm A (3) [0x050b,0x0508]: EH register 6 0x050b; DynListAdd
 *   (this, 5, w2, w1, ss:&[bp-0x12]) lcall seg7:0x635 0x0510..0x0522
 *   (add sp,0xa); [bp-0x36]=ss 0x0528 (the [bp-0x32]/[bp-0x34] far
 *   result pair split - the body ends mid-ladder at the retf).
 *
 * CLASS FLAGS: which==3/5/6 arms share ONE tail (0x0599) = the
 * shared-tail generation class (NEW-2/MEI1380 ROUND-6 family). The
 * three APIVTBL slots (+0x3f8/+0x590/+0x400) join the slot law.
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

extern void far * far SceneGet(void far *h);
                             /* seg40:0x0cad (FUN_1138_0cad) via the
                              * DGROUP far pair [0x4f50]/[0x4f52] */
extern void       far SceneReset(void far *h);
                             /* seg40:0x2111 (FUN_1138_2111 cell) */
extern WORD       far strlen1(const BYTE far *s);
                             /* seg1:0x0f52 (FUN_1000_0f52) */
extern WORD       far DynListFill(void far *lst, WORD op, WORD v);
                             /* seg7:0x0520 (FUN_1030_0520) */
extern void       far DynListAdd(void far *lst, WORD op, WORD a,
                                 WORD b, void far *buf);
                             /* seg7:0x0635 (FUN_1030_0635 cell) */
extern void far * far SndHandle(void);
                             /* the [0x4f50]/[0x4f52] far-cell read
                              * (byte-cited: the SceneGet arg rides
                              * the DGROUP pair, not a fixup in THIS
                              * segment) */

/* APIVTBL slots through word [0x4f0c] (the table pointer cell):
 *   +0x3f8  play-buffer build (5-word + ss:buf)
 *   +0x590  stop/flush (1 word)
 *   +0x400  the 5-word family again (arm B's second vcall)
 * rendered as the __pascal spellings (callee pops). */
extern void far apivPly3f8(WORD mode, void far *buf, WORD n,
                           WORD w1, WORD w2);
extern void far apivStp590(WORD mode);
extern void far apivPly400(void far *buf, WORD n, WORD w1, WORD w2);

#define SndWhich99 0x63
#define APIVPTR    (*(void far * near *)0x4f0c)

WORD far SndDispatch(void far *self, WORD w1, WORD w2, WORD which,
                     WORD dead)
{
    void far *sc;                       /* [bp-0x34] pair */
    BYTE sndbuf[0x11a];                 /* [bp-0x138] 0x049c lea */
    WORD len;

    (void)dead;
    if (which == SndWhich99)            /* 0x0453 */
        return 0;
    sc = SceneGet(SndHandle());         /* 0x0472 cell */
    switch (which) {                    /* 0x0480..0x0495 */
    case 3:
        DynListAdd(self, 5, w2, w1, &sc);       /* 0x0510..0x0522 */
        break;
    case 5:
        apivPly3f8(0xff, sndbuf, 5, w1, w2);    /* 0x04a9 */
        len = strlen1(sndbuf);                  /* 0x04bb */
        if (len > 0x1e) {                       /* 0x04c3 */
            apivStp590(2);                      /* 0x04ca */
            sndbuf[0x1e] = 0;                   /* 0x04d6 */
        }
        apivPly400(sndbuf, 5, w1, w2);          /* 0x04ed */
        DynListFill(self, 5, 0x7d00);           /* 0x04f5 */
        break;
    case 6:
        /* arm C joins the shared tail at 0x0599 (outside this
         * census span view: the 0x0491 je lands past 0x052d's
         * window into the fn07-side continuation) */
        break;
    default:
        break;
    }
    return 0;
}
