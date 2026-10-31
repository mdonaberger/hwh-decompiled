/*
 * FR19E3.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x19e3 - the six
 * bool getters + the help sender + the help builder (fns 33-40)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn33 [0x19e3,0x19fa) 23 B - Q1(): CHK(0); return al=1 0x019f4.
 * fn34 [0x19fa,0x1a11) 23 B - Q2(): return al=1 0x01a0b.
 * fn35 [0x1a11,0x1a28) 23 B - Q3(): return al=1 0x01a22.
 * fn36 [0x1a28,0x1a3f) 23 B - Q4(): return al=0 0x01a39.
 * fn37 [0x1a3f,0x1a56) 23 B - Q5(): return al=0 0x01a50.
 * fn38 [0x1a56,0x1a6d) 23 B - Q6(): return al=0 0x01a67.
 *   (ALL six: CHK(0) + the al constant + pop-ds epilogue - the
 *   23-B getter family; NON-EH; the -w-par law applies per TU.)
 * fn39 [0x1a6d,0x1a98) 43 B - HelpMsg(lit LONG) (decomp
 *   FUN_10e0_1a6d): push [bp+8]/[bp+6]; push ds:0x2073; vcall
 *   es:[bx+0x554] through [0x4f0c] (the APIVTBL help slot - the
 *   0x554 cell beside FQ18D0's 0x54c) 0x01a88..0x01a91 (add sp,8).
 *   NON-EH.
 * fn40 [0x1a98,0x1ae0)  72 B - HelpBuild(dst LONG, src WORD):
 *   CHK(0x80) 0x01aa2; si=[bp+6]; si==0 -> skip 0x01aae..0x01ab0
 *   (je 0x1ad8); RecFmt(&[bp-0x82], ds:0x2080, [bp+8], [bp+a], si)
 *   lcall seg1:0x2bdf 0x01ac3..0x01ac8 (add sp,0xe); MenuMsg
 *   ([bp-0x82] pair) push cs; call 0x1963 (fn31 - the SAME-TU
 *   near) 0x01ad1..0x01ad5 (add sp,4); return.
 *
 * The ds:0x2073/0x2080 lits = the help grammar (the s_Click_on_
 * the_Theater_button callers' target - the decomp cites
 * FUN_10e0_1a6d at 0x7b6/0xee7/0xf08 etc.).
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

extern void       far MenuMsgW(LONG lit);
                             /* fn31 @ 0x1963 (same TU) */
extern WORD       far RecFmt(void far *buf, void far *fmt,
                             ...);
                             /* seg1:0x2bdf (FUN_1000_2bdf) */
extern void       far ApiHelp(void far *lit, LONG a);
                             /* the [0x4f0c]+0x554 APIVTBL help cell
                              * (callee pops 8) */

BYTE far Q1(void) { return 1; }         /* 0x019f4 */
BYTE far Q2(void) { return 1; }         /* 0x01a0b */
BYTE far Q3(void) { return 1; }         /* 0x01a22 */
BYTE far Q4(void) { return 0; }         /* 0x01a39 */
BYTE far Q5(void) { return 0; }         /* 0x01a50 */
BYTE far Q6(void) { return 0; }         /* 0x01a67 */

void far HelpMsgW(LONG lit)
{
    /* 0x01a79: push lit pair; push ds:0x2073; vcall +0x554 */
    ApiHelp(MK_FP(0 /*ds*/, 0x2073), lit);
}

void far HelpBuild(LONG dst, WORD src)
{
    BYTE buf[0x80];                     /* [bp-0x82] */
    register WORD s = src;              /* si 0x01aab */

    if (s == 0)                         /* 0x01aae je 0x1ad8 */
        return;
    RecFmt(buf, MK_FP(0 /*ds*/, 0x2080),
           *(WORD far *)((char far *)&dst + 4),
           *(WORD far *)((char far *)&dst), s);      /* 0x01ac3 */
    MenuMsgW(*(LONG far *)&buf[0]);     /* 0x01ad1 push cs; call */
}
