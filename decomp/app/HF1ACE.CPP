/*
 * HF1ACE.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x1ace - the 0x22-class
 * trio: ctor / dtor / script-load (fns 37-39; fn40 = the CHK stub
 * twin @ 0x1c0f)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn37 [0x1ace,0x1b26)  88 B - WaveNew(this LONG): null -> FarAlloc
 *   (0x22) 0x01ae6..0x01af8 (je 0x1b16); WaveInit7(this) lcall
 *   seg7:0xca8 (FUN_1030_0ca8) 0x01afa..0x01b05 (add sp,4); vt pair
 *   +2=seg(fix seg0x1e@0x1c9f = SELF), = 0x1ca7 literal 0x01b08..
 *   0x01b11; gInstCount inc; return this.
 * fn38 [0x1b26,0x1b7f)  89 B - WaveFree(this, flag): si=flag;
 *   gInstCount dec; vt reset 0x01b48..0x01b55; WaveDrop(this, 0)
 *   lcall seg7:0xd36 0x01b56..0x01b63 (add sp,6); test si,1 ->
 *   FarFree 0x01b6c..0x01b77.
 * fn39 [0x1b7f,0x1c0f) 144 B - WaveLoad(this, rec LONG): CHK(0);
 *   EH OFF; si=[bp+a]; [bp+6]->+8 = si 0x01b97; DynListPut(this, 0,
 *   [bp+c] dword, si) lcall seg7:0xdcf 0x01ba8..0x01bad (add sp,0xc);
 *   WaveScan(this) lcall seg7:0xf37 0x01bb0..0x01bbd (add sp,4) ->
 *   dx:ax; EntryAdopt(this+0xe <- pair) lcall seg34:0x10a6
 *   0x01bbe..0x01bcf (add sp,8); WaveCount(this) lcall seg7:0xe5e
 *   0x01bd2..0x01bdd -> +0x20 0x01be0..0x01be7; WaveCount(this)
 *   again -> +0x1e 0x01bed..0x01bf8; WaveDone(this) lcall seg7:0xda3
 *   0x01bfc..0x01c07 (add sp,4); return.
 * fn40 [0x1c0f,0x1c24)  21 B - the bare CHK stub twin (DGROUP cell
 *   0x2106). -w-par law. RUN [0x1c9f,0x1cb7) 24 B (5 fixups, md5
 *   21c1f683) ==ord27@0x045f ==ord38@0x162d ==ord39@0x0790 = the
 *   shared 6-slot far table (this class's vt anchor 0x1ca7 inside).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void       far WaveInit7(void far *p);
                             /* seg7:0x0ca8 (FUN_1030_0ca8) */
extern void       far WaveDrop(void far *p, WORD flag);
                             /* seg7:0x0d36 (FUN_1030_0d36) */
extern void       far DynListPut(void far *lst, WORD op, LONG v,
                                 WORD a);
                             /* seg7:0x0dcf (FUN_1030_0dcf) */
extern LONG       far WaveScan(void far *p);
                             /* seg7:0x0f37 (FUN_1030_0f37) */
extern WORD       far WaveCount(void far *p);
                             /* seg7:0x0e5e (FUN_1030_0e5e) */
extern void       far WaveDone(void far *p);
                             /* seg7:0x0da3 (FUN_1030_0da3) */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6 */
extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);

#define gInstCount (*(LONG near *)0x10)

void far * far WaveNew(LONG thisp)
{
    void far *p = *(void far * far *)&thisp;

    if (p == (void far *)0L) {
        p = FarAlloc(0x22);             /* 0x01ae6 */
        if (p == (void far *)0L)
            return p;
    }
    WaveInit7(p);                       /* 0x01afa */
    *(void far * far *)p = (void far *)0x1ca7L;   /* vt seg-self */
    gInstCount += 1;
    return p;
}

void far WaveFree(void far *p, WORD flag)
{
    register WORD f = flag;
    gInstCount -= 1;
    if (p == (void far *)0L)
        return;
    *(void far * far *)p = (void far *)0x1ca7L;
    WaveDrop(p, 0);
    if (f & 1)
        FarFree(p);
}

void far WaveLoad(void far *p, LONG rec)
{
    register WORD a = *(WORD far *)((char far *)&rec + 4);
    LONG r;

    *(WORD far *)((char far *)p + 8) = a;            /* 0x01b97 */
    DynListPut(p, 0, rec, a);           /* 0x01ba8 */
    r = WaveScan(p);                    /* 0x01bb0 */
    EntryAdopt((char far *)p + 0xe, &r);             /* 0x01bbe */
    *(WORD far *)((char far *)p + 0x20) = WaveCount(p);
    *(WORD far *)((char far *)p + 0x1e) = WaveCount(p);
    WaveDone(p);                        /* 0x01bfc */
}

void far WaveStub40(void)
{
    /* fn40: the bare CHK stub (DGROUP 0x2106), -w-par law */
}
