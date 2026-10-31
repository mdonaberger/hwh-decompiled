/*
 * FL0F0A.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x0f0a - the stage
 * lifecycle + the script send (fns 15-19)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn15 [0x0f0a,0x0f49) 63 B - StageClose(): CHK(0); EH OFF; dword
 *   [0x2c8c] != 0 -> StageAbort([0x2c8c] pair) lcall seg47:0xa91
 *   0x0f2b..0x0f30 (add sp,4); ScriptWinClose([0x4f4c] pair, 2)
 *   lcall seg50:0xe6e (FUN_1188_0e6e cell) 0x0f35..0x0f42 (add
 *   sp,6). (The 66-B run [0x0f49,0x0f8b) md5 f83aded1 follows -
 *   the type-name pair.)
 * fn16 [0x0f8b,0x105e) 211 B - StageOpen(): CHK(0x26) 0x0f95; EH
 *   ON (cell [bp-0x1c], ladders 0xe/6/0x1e/0x16); ax=seg bx=0xf65,
 *   lcall seg55:0 0x0f9d..0x0fa7; FarAlloc(0x7e9) 0x0fa8..0x0fbb
 *   (je 0xfe1); ladder 0xe; StageInit50([bp-6], 0xc9) lcall
 *   seg50:0x88a (FUN_1188_088a cell) 0x0fc2..0x0fd0 (add sp,6);
 *   tally -= 3; ladder 6; join: gCache2 ([0x4f58]/[0x4f5a]) =
 *   result 0x0fe1..0x0fea; CachePut(gCache2) lcall seg7:0x35c
 *   0x0fee..0x0ffb; ObjDrop + tally += + ObjFree 0x100d..0x1045
 *   (ladders 0x1e/0x16); gCache2 = 0 0x1047; return [bp-0x28].
 * fn17 [0x105e,0x1089) 43 B - ScriptGoto(p, line WORD): CHK(0);
 *   push [bp+a]; push [bp+6]->+4/+6 dword; lcall seg50:0x1388
 *   0x107d..0x1082 (add sp,6). NON-EH.
 * fn18 [0x1089,0x10ae)  37 B - ScriptGoto2(p, dead, line WORD):
 *   CHK(0); push [bp+e]; push [bp+8]/[bp+6]; push cs; call 0x105e
 *   (fn17 SAME-TU) 0x10a3..0x10a7 (add sp,6). NON-EH.
 * fn19 [0x10ae,0x10ec)  62 B - ScriptSend(p, arg WORD): CHK(2);
 *   ax=[bp+a] -> [bp-4]; push [bp-4]; push 0xffff:0x1dab (seg12
 *   literal); push [bp+6]->+0x20/+0x22 dword; vcall es:[bx+0x2c]
 *   through [0x4f0c] (the APIVTBL script-send slot) 0x10da..0x10e2
 *   (add sp,0xa). NON-EH. (The 605-B run [0x1673,0x18d0) holds the
 *   vt/desc region behind these.)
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

extern void       far StageAbort(void far *st);
                             /* seg47:0x0a91 (FUN_1170_0a91) */
extern void       far ScriptWinClose(void far *w, WORD mode);
                             /* seg50:0x0e6e (FUN_1188_0e6e cell) */
extern void far * far FarAlloc(WORD cb);
extern void       far StageInit50(void far *p, WORD tag);
                             /* seg50:0x088a (FUN_1188_088a cell) */
extern void       far CachePut(void far *p);     /* seg7:0x035c */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x030b */
extern void       far ObjFree(void far *p);
extern void       far ScriptGoto(void far *target, WORD line);
                             /* seg50:0x1388 (FUN_1188_1388 cell);
                              * target = the dword field at p+4 */
extern void       far ScriptSend(void far *p, WORD arg);
                             /* the [0x4f0c]+0x2c APIVTBL slot */

#define gCache2  (*(void far * near *)0x4f58)
#define StagePtr (*(void far * near *)0x2c8c)
#define gTally   (*(LONG near *)0x10)

void far StageClose(void)
{
    if (StagePtr != (void far *)0L)     /* 0x0f1b */
        StageAbort(StagePtr);           /* 0x0f2b */
    ScriptWinClose(*(void far * near *)0x4f4c, 2);   /* 0x0f35 */
}

void far * far StageOpen(void)
{
    void far *cell = (void far *)0L;    /* [bp-6] */
    LONG  tally;                        /* [bp-0x1c] */

    cell = FarAlloc(0x7e9);             /* 0x0fa8 */
    if (cell != (void far *)0L) {
        StageInit50(cell, 0xc9);        /* 0x0fc2 */
        gTally -= 3;
    }
    gCache2 = cell;                     /* 0x0fe1 */
    CachePut(gCache2);                  /* 0x0fee */
    if (gCache2 != (void far *)0L) {
        gTally += ObjDrop(gCache2, 0);
        ObjFree(gCache2);
        gCache2 = (void far *)0L;       /* 0x1047 */
    }
    return gCache2;
}

void far ScriptGotoW(void far *p, WORD line)
{
    ScriptGoto(*(void far * far *)((char far *)p + 4),
               line);                                   /* 0x107d */
}

void far ScriptGoto2(void far *p, WORD dead, WORD line)
{
    (void)dead;
    ScriptGotoW(p, line);               /* push cs; call 0x10a3 */
}

void far ScriptSendW(void far *p, WORD arg)
{
    register WORD a = arg;              /* [bp-4] 0x10c3 */

    ScriptSend(p, a);                   /* 0x10da */
}
