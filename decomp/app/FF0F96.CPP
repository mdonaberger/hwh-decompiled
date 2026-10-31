/*
 * FF0F96.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x0f96 - the wave-list
 * family: ctor / dtor / swap / flag / stub x2 (fns 34-39; fn39 =
 * the CHK stub twin @ 0x131b, fn38 = the ret-0 stub @ 0x1304)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin,
 * base 0x10d80000.
 *
 * fn34 [0x0f96,0x100c) 118 B - WaveNew(this LONG, rec LONG)
 *   (decomp FUN_10d8_0f96): null this -> FarAlloc(0x44) 0x0fae..
 *   0x0fc0 (je 0xffc); WaveInit(this, [bp+a] dword) lcall
 *   seg51:0x14de 0x0fc2..0x0fd4 (add sp,0xa); vt pair +2=seg(fix
 *   seg0x1c@0x134c = SELF), = 0x1354 literal; vt2 +0x18/+0x1a =
 *   0x13b4 literal 0x0fe5..0x0fee; byte +0x3c = 0 0x0ff7;
 *   gInstCount inc; return this.
 * fn35 [0x100c,0x1074) 104 B - WaveFree(this, flag): si=flag;
 *   gInstCount dec; vt pairs reset 0x102e..0x104a; WaveDrop(this, 0)
 *   lcall seg51:0x15da 0x104b..0x1058 (add sp,6); test si,1 ->
 *   FarFree 0x1061..0x106c.
 * fn36 [0x1074,0x10c4)  80 B - WaveSwap(this, src LONG) (decomp
 *   FUN_10d8_0f96's sibling): CHK(4); [bp+a]==0 -> MsgSend29
 *   (ds:0x2000) lcall seg29:0x1963 (FUN_10e0_1963) 0x108d..0x1096
 *   else local = [bp+a] 0x109b..0x10a2; WaveBind(local, this) lcall
 *   seg51:0x167e 0x10a3..0x10b4 (add sp,8); return local pair.
 * fn37 [0x1100,0x1139)  57 B - WaveFlag(this): CHK(0xc8); si/di
 *   saved; EH ON (cell [bp-0x50], the fn's ladder at self offset
 *   0x10ea); `cmp byte es:[bx+0x3c], 0` je tail 0x1122..0x1127;
 *   return via [bp-0x50] -> ss:[0x14] 0x1129 (the census span ends
 *   mid-ladder; the body continues in the next TU view - the
 *   retf here IS the walk's terminator).
 * fn38 [0x1304,0x131b)  23 B - WaveOff(): CHK(0); return al=0
 *   0x1315. NON-EH (the negative-answer stub between the 459-B
 *   data run [0x1139,0x1304) and the tail CHK).
 * fn39 [0x131b,0x1330)  21 B - the bare CHK stub twin (DGROUP cell
 *   0x2000). -w-par law.
 * RUN [0x1330,0x13c4) 148 B (28 fixups, md5 50b7645b): the tail
 *   vt/APIV region serving this TU (the 0x1354/0x13b4 vt cells +
 *   the wave-table dwords).
 * RUN [0x10c4,0x1100) 60 B (5 fixups, md5 b77a8c0c): the fn37
 *   band's EH block (the 60-B per-fn family, NEW md5 - this
 *   segment's own block variant).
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

extern void       far WaveInit(void far *p, LONG rec);
                             /* seg51:0x14de; add sp,0xa */
extern void       far WaveDrop(void far *p, WORD flag);
                             /* seg51:0x15da */
extern void       far WaveBind(void far *dup, void far *src);
                             /* seg51:0x167e */
extern void       far MsgSend29(LONG a, LONG b);
                             /* seg29:0x1963 (FUN_10e0_1963) */
extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);

#define gInstCount (*(LONG near *)0x10)

void far * far WaveNew(LONG thisp, LONG rec)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x44);             /* 0x0fae */
        if (p == (void far *)0L)
            return p;
    }
    WaveInit(p, rec);                   /* 0x0fc2 */
    *(void far * far *)p = (void far *)0x1354L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0x13b4L;
    *(BYTE far *)((char far *)p + 0x3c) = 0;     /* 0x0ff7 */
    gInstCount += 1;
    return p;
}

void far WaveFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)
        return;
    *(void far * far *)p = (void far *)0x1354L;
    *(void far * far *)((char far *)p + 0x18) = (void far *)0x13b4L;
    WaveDrop(p, 0);
    if (f & 1)
        FarFree(p);
}

void far * far WaveSwap(void far *p, LONG src)
{
    void far *local;

    local = *(void far * far *)&src;
    if (local == (void far *)0L)        /* 0x1086 */
        MsgSend29(0x2000, 0);           /* 0x108d (ds:0x2000) */
    WaveBind(local, p);                 /* 0x10a3 */
    return local;
}

BYTE far WaveFlag(void far *p)
{
    LONG tally;                         /* [bp-0x50] */

    if (*(BYTE far *)((char far *)p + 0x3c) == 0)    /* 0x1122 */
        return 0;
    return (BYTE)(tally & 0xff);
}

BYTE far WaveOff(void)
{
    return 0;                           /* 0x1315 */
}

void far WaveStub39(void)
{
    /* fn39: the bare CHK stub (DGROUP 0x2000), -w-par law */
}
