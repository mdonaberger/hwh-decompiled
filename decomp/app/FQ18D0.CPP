/*
 * FQ18D0.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x18d0 - the menu
 * base object family (fns 29-32; decomp defs 18d0/191a/1963)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn29 [0x18d0,0x191a)  74 B - MenuBaseNew(this LONG) (decomp
 *   FUN_10e0_18d0 = menuBaseInit18d0, the p1-roll2 note): null ->
 *   FarAlloc(4) 0x018e8..0x018fa (je 0x190a); vt pair +2=seg(fix
 *   seg0x1d@0x1ae0 = SELF), = 0x1ae8 literal 0x018fc..0x01905;
 *   gInstCount inc 0x0190a; return this.
 * fn30 [0x191a,0x1963)  73 B - MenuBaseFree(this, flag) (decomp
 *   FUN_10e0_191a = menuBaseCleanup191a): si=flag; gInstCount dec;
 *   vt reset 0x0193c..0x01949; test si,1 -> FarFree 0x01950..0x0195b.
 * fn31 [0x1963,0x198e)  43 B - MenuMsg(lit LONG) (decomp
 *   FUN_10e0_1963): push [bp+8]/[bp+6]; push ds:0x2046; vcall
 *   es:[bx+0x54c] through [0x4f0c] (the APIVTBL msg slot - the
 *   AD1730 0x54c law) 0x0197e..0x01986 (add sp,8). NON-EH.
 * fn32 [0x198e,0x19e3)  85 B - MenuBaseNew1(this LONG, lit LONG):
 *   null -> FarAlloc(4); vt pair; then MenuMsg(ds:0x2053) push cs;
 *   call 0x1963 (fn31 SAME-TU) 0x019c8..0x019d0 (add sp,4);
 *   gInstCount inc 0x019d3; return this.
 *
 * The 4-byte object = the menu-base root (vt only). RUN
 * [0x1ae0,0x1aec) 12 B (2 fixups, md5 efbecc9e) = the 12-B
 * type-desc cell (the =ord24@0x8c5 law family).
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

extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);
extern void       far MenuMsgW(LONG lit);
                             /* fn31 @ 0x1963 (same TU) - the
                              * [0x4f0c]+0x54c APIVTBL slot */
extern void       far ApiMsg(void far *lit, LONG a);
                             /* the [0x4f0c]+0x54c APIVTBL msg cell
                              * (callee pops 8; rendered __pascal) */

#define gInstCount (*(LONG near *)0x10)

void far * far MenuBaseNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(4);                /* 0x018e8 */
        if (p == (void far *)0L)
            return p;
    }
    *(void far * far *)p = (void far *)0x1ae8L;   /* vt seg-self */
    gInstCount += 1;                    /* 0x0190a */
    return p;
}

void far MenuBaseFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)            /* 0x0193a je 0x195e */
        return;
    *(void far * far *)p = (void far *)0x1ae8L;   /* 0x0193f */
    if (f & 1)
        FarFree(p);
}

void far MenuMsgW(LONG lit)
{
    /* 0x0196f: push lit pair; push ds:0x2046; vcall +0x54c */
    ApiMsg(MK_FP(0 /*ds*/, 0x2046), lit);
}

void far * far MenuBaseNew1(LONG thisp, LONG lit)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(4);                /* 0x019a6 */
        if (p == (void far *)0L)
            return p;
    }
    *(void far * far *)p = (void far *)0x1ae8L;
    MenuMsgW((LONG)(void far *)MK_FP(0 /*ds*/, 0x2053));  /* 0x019c8 */
    gInstCount += 1;
    return p;
}
