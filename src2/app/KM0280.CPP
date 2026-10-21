/*
 * KM0280.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x0280 - the scene
 * object ctor/dtor (fns 3-4; fn3's walk span [0x0280,0x0360) is
 * TRUNCATED by the 0xC8-operand artifact of mov [bp-0x38],ax at
 * 0x035e - the TRUE span is [0x0280,0x0493) = 531 B, whose tail is
 * the census's run [0x0360,0x0493) 307 B + the F-36 table
 * [0x0493,0x04b7) 36 B a648f10c =ord25@0x3cb)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn03 [0x0280,0x0493) 531 B - SceneNew(this LONG): CHK; EH ON; null
 *   -> FarAlloc(0x68) seg1:0x402a 0x02a4..0x02ab (je 0x479 - 0f 84
 *   bf 01); Ops(seg28:0xf96)(this, 0x12, 2) 0x02ba..0x02ce (add
 *   sp,0xa); vt pair {0x21fa, sel(seg35-self)} 0x02d1..0x02de; the
 *   SECOND pair {0x225a, sel} at +0x18/+0x1a 0x02df..0x02ed; ListNew
 *   (seg24:0x279)(this+0x44) 0x02ee..0x02fd; ListNew2(seg18:0x315)
 *   (this+0x54) 0x0300..0x030f; the copy loop i < src->+0x48 (ja
 *   0x31d): p2 = FarAlloc(0xa) 0x031d..0x0327; ent = ListFetch24
 *   (this+0x44? no: (c, b args) seg18:0xec1) 0x0335..0x0347; Bond
 *   (seg12:0x71c)(ent) 0x034d..0x0358 -> [bp-0x36]... [tail after
 *   the truncation:] the field-copy chain (+4/+6/+8/+2/+0 stores
 *   via the five ListFetch24 fetches) + OrdPut(seg5:0x95b) 0x080f..
 *   0x0824 + i++ - fn5's shared copy arm (the twin ctor bodies).
 * fn04 [0x04b7,0x05db) 292 B - SceneFree(this, flag): si=flag; EH ON
 *   (cell [bp-0x18], states 6/0xe; ax=seg35/bx=0x4a1 pair + lcall
 *   seg55:0 0x04cd..0x04d7); gInstCount dec 0x04d8; null skip (0f 84
 *   e5 00); vt reset {0x21fa, sel} + the second pair {0x225a, sel}
 *   0x04e7..0x0503; vcall es:[bx+0x44]+4 (the +0x44 object's release
 *   slot) 0x050e..0x0519 (add sp,4); +0x64 brush live (je 0x580):
 *   PushFree(seg55:0x30b)(+0x64, 0) 0x053a..0x0547 (add sp,6);
 *   gInstCount += ax; ladder 0xe: vcall es:[bx+0] arg 3 0x0559..
 *   0x056a; ladder 6; +0x64 = 0 0x0574..0x057f; Release2(seg18:0x39)
 *   (this+0x54, 2) 0x0580..0x0591 (add sp,6); Release2(seg24:0x15)
 *   (this+0x44, 2) 0x0594..0x05a5; Drop(seg28:0x100c)(this, 0)
 *   0x05a8..0x05b5 (add sp,6); test si,1 -> FarFree seg1:0x3f8a
 *   0x05be..0x05c9.
 * EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);
                             /* seg1:0x402a */
extern void       far FarFree(void far *p);
                             /* seg1:0x3f8a */
extern void       far SceneOps28(void far *p, WORD a, WORD b);
                             /* seg28:0x0f96 (add sp,0xa) */
extern void       far SceneDrop28(void far *p, WORD flag);
                             /* seg28:0x100c */
extern void       far ListNew24(void far *lst);
                             /* seg24:0x0279 */
extern void       far ListNew18(void far *lst);
                             /* seg18:0x0315 */
extern void       far ListRelease18(void far *lst, WORD flag);
                             /* seg18:0x0039 */
extern void       far ListRelease24(void far *lst, WORD flag);
                             /* seg24:0x0015 */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg18:0x0ec1 - the fetch family */
extern void far * far Bond12(void far *ent);
                             /* seg12:0x071c */
extern void far * far SceneDup5(void far *dst, void far *src);
                             /* SELF:0x061d (fn5) */
extern WORD far PushFree55(void far *p, WORD flag);
                             /* seg55:0x030b (add sp,6) */

#define gInstCount (*(LONG near *)0x10)
#define SCENE_VT   ((void far *)0x21faL)  /* = seg35:0x21fa (SELF) */
#define SCENE_VT2  ((void far *)0x225aL)  /* = seg35:0x225a (SELF) */

void far * far SceneNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x68);             /* 0x02a4 */
        if (p == (void far *)0L)
            return p;
        *(void far * far *)&thisp = p;
    }
    SceneOps28(p, 0x12, 2);             /* 0x02c9 */
    *(void far * far *)p = SCENE_VT;    /* 0x02d1 vt pair */
    *(void far * far *)((char far *)p + 0x18) = SCENE_VT2;
                                        /* 0x02df second pair */
    ListNew24((char far *)p + 0x44);    /* 0x02f8 */
    ListNew18((char far *)p + 0x54);    /* 0x030a */
    gInstCount += 1;
    return p;                           /* the ctor core; fn5 carries
                                           the copy loop */
}

void far SceneFree(void far *p, WORD flag)
{
    void far *ent;                      /* [bp-6] */
    LONG tally;                         /* [bp-0x18] */
    register WORD f = flag;

    gInstCount -= 1;                    /* 0x04d8 */
    if (p == (void far *)0L)            /* 0x04de (0f 84) */
        return;
    *(void far * far *)p = SCENE_VT;    /* 0x04ea */
    *(void far * far *)((char far *)p + 0x18) = SCENE_VT2;
                                        /* 0x04f8 */
    ((void(far *)(void far *))
        *(void far * far *)
        *(void far * far *)((char far *)p + 0x44))
        ((char far *)p + 0x44);         /* 0x0511 vcall +4 */
    if (*(LONG far *)((char far *)p + 0x64) != 0L) {  /* 0x051f */
        ent = *(void far * far *)((char far *)p + 0x64);
        gInstCount += (LONG)(WORD)PushFree55(ent, 0); /* 0x053a */
        ((void(far *)(WORD))
            *(void far * far *)*(void far * far *)ent)(3);
    }
    *(LONG far *)((char far *)p + 0x64) = 0;      /* 0x0577 */
    ListRelease18((char far *)p + 0x54, 2);       /* 0x0588 */
    ListRelease24((char far *)p + 0x44, 2);       /* 0x05a0 */
    SceneDrop28(p, 0);                  /* 0x05b0 */
    if (f & 1)                          /* 0x05b8 */
        FarFree(p);                     /* 0x05be */
}
