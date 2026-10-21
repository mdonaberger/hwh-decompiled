/*
 * KO0850.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x0850 - the scene
 * init + the sound-live probe (fns 6-7)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn06 [0x0850,0x08e4) 148 B - SceneInit(this LONG): null -> FarAlloc
 *   (0x68) seg1:0x402a 0x0868..0x086f (je 0x8d4); Ops(seg28:0xf96)
 *   (this, 0x12, 2) 0x087c..0x0890 (add sp,0xa); vt pair {0x21fa,
 *   sel} 0x0893..0x08a0; second pair {0x225a, sel} +0x18/+0x1a
 *   0x08a1..0x08af; ListNew(seg24:0x279)(this+0x44) 0x08b0..0x08bf;
 *   ListNew2(seg18:0x315)(this+0x54) 0x08c2..0x08d1; gInstCount inc
 *   0x08d4. NON-EH. (KN061D's near-call target.)
 * fn07 [0x08e4,0x0932) 78 B - SoundLive(this) -> WORD: CHK(4); h =
 *   +0x64->+6->+0x28 (the two-level handle chase) 0x08f6..0x0901;
 *   r = ApiFind([0x4f0c]+0x4bc)(0x20646e73 = "snd " dword lit, h)
 *   0x0905..0x0914 (add sp,6) -> [bp-6]; r != 0 -> 1 else 0.
 *   NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far SceneOps28(void far *p, WORD a, WORD b);
                             /* seg28:0x0f96 (add sp,0xa) */
extern void       far ListNew24(void far *lst);
                             /* seg24:0x0279 */
extern void       far ListNew18(void far *lst);
                             /* seg18:0x0315 */
extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
#define SND_SLOT 0x4bc                  /* the +0x4bc sound-find slot */

#define gInstCount (*(LONG near *)0x10)
#define SCENE_VT   ((void far *)0x21faL)  /* = seg35:0x21fa (SELF) */
#define SCENE_VT2  ((void far *)0x225aL)  /* = seg35:0x225a (SELF) */

void far * far SceneInit(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x68);             /* 0x0868 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    SceneOps28(p, 0x12, 2);             /* 0x088b */
    *(void far * far *)p = SCENE_VT;    /* 0x0893 vt pair */
    *(void far * far *)((char far *)p + 0x18) = SCENE_VT2;
                                        /* 0x08a4 second pair */
    ListNew24((char far *)p + 0x44);    /* 0x08ba */
    ListNew18((char far *)p + 0x54);    /* 0x08cc */
    gInstCount += 1;                    /* 0x08d4 */
    return p;
}

WORD far SoundLive(void far *p)
{
    void far *h;                        /* [bp-6] */

    h = *(void far * far *)
        ((char far *)
         *(void far * far *)
           ((char far *)
            *(void far * far *)((char far *)p + 0x64) + 6) + 0x28);
                                        /* 0x08f6 */
    if (((void far * far(*)(LONG, void far *))
        *(void far * far *)((char far *)ApiVtbl() + SND_SLOT))(
        0x20646e73L, h) != (void far *)0L)        /* 0x090f "snd " */
        return 1;
    return 0;
}
