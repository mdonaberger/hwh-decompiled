/*
 * PB114C.CPP - MAIN16.DLL gid 0x1170 ord 47 @ 0x114c - the THIRTEEN
 * 41-B setter siblings + the SIX 39-B forwarder siblings + the scroll
 * engine (fns 23-36, decomp def at 0x1355) - EH cell DGROUP 0x2c8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord47.bin
 * (8698 B, NE file off 0x72800, MD5 per census6, 353 fixups), base
 * 0x11700000.
 *
 * fn23-29 [0x114c/0x1175/0x119e/0x11c7/0x11f0/0x1219/0x1242,0x126b)
 *   41 B x7 - the LITERAL SIBLING FAMILY (the RP0667 law: one-slot
 *   variance per copy, NO cross-branch factoring): xor ax,ax chkstk;
 *   push 1; push gate-id; push [0x2c8e]/[0x2c8c] (the singleton
 *   dword); call fn50 0x1b03 (0x116b e8 95 09 etc.) add sp,8.
 *   Gate ids in order: 0 / 1 / 2 / 3 / 4 / 5 / 6.
 * fn30-35 [0x126b/0x1292/0x12b9/0x12e0/0x1307/0x132e,0x1355) 39 B x6 -
 *   the SECOND sibling family: push flag (0/1/2/3/4/5); push
 *   [0x2c8e]/[0x2c8c]; call fn37 0x13b5 (0x1288 e8 2a 01 etc.) add
 *   sp,6.
 * fn36 [0x1355,0x13b5) 96 B (decomp FUN_1170_1355) - the scroll
 *   engine (frame 0; si = [bp+0x10] step):
 *   if [bp+0xe] (the add flag): [arg] += si (0x1373 es add) else
 *   [arg] -= si (0x137b es sub);
 *   0x137e lcall [bp+0x12] (the far CALLBACK POINTER argument);
 *   cdq; idiv si; imul si (snap to step multiple, 0x1381-0x1384);
 *   if ax < [arg] (0x1389): recompute callback/idiv/imul (0x138e) and
 *   [arg] = ax (0x1399); if [arg] < 0: [arg] = 0 (0x13a8);
 *   0x13ad lcall [bp+0x16] (the second callback, the repaint).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far Ord47Toggle50(void far *p, WORD gate, WORD flag);
                                        /* ord47:0x1b03 add sp,8 */
extern void  far Ord47Sel37(void far *p, WORD flag);
                                        /* ord47:0x13b5 add sp,6 */

#define DG_2c8c  (*(WORD near *)0x2c8c)     /* the singleton dword */
#define DG_2c8e  (*(WORD near *)0x2c8e)

void far Ord47Sel23(void far *p) { Ord47Toggle50(p, 1, 0); }
/* 0x115d-0x116e: push 1; push 0; push [0x2c8e]/[0x2c8c]; call 0x1b03 */
void far Ord47Sel24(void far *p) { Ord47Toggle50(p, 1, 1); }
void far Ord47Sel25(void far *p) { Ord47Toggle50(p, 1, 2); }
void far Ord47Sel26(void far *p) { Ord47Toggle50(p, 1, 3); }
void far Ord47Sel27(void far *p) { Ord47Toggle50(p, 1, 4); }
void far Ord47Sel28(void far *p) { Ord47Toggle50(p, 1, 5); }
void far Ord47Sel29(void far *p) { Ord47Toggle50(p, 1, 6); }

void far Ord47Sel30(void far *p) { Ord47Sel37(p, 0); }
/* 0x127c-0x128b: push 0; push [0x2c8e]/[0x2c8c]; call 0x13b5 */
void far Ord47Sel31(void far *p) { Ord47Sel37(p, 1); }
void far Ord47Sel32(void far *p) { Ord47Sel37(p, 2); }
void far Ord47Sel33(void far *p) { Ord47Sel37(p, 3); }
void far Ord47Sel34(void far *p) { Ord47Sel37(p, 4); }
void far Ord47Sel35(void far *p) { Ord47Sel37(p, 5); }

void far Ord47Scroll36(void far *arg, WORD add, WORD step,
                       void (far *cb1)(void far *),
                       void (far *cb2)(void far *))
{
    WORD v;

    if (add)                                /* 0x136a cmp byte,0 */
        *(WORD far *)arg = *(WORD far *)arg + step;   /* 0x1373 */
    else
        *(WORD far *)arg = *(WORD far *)arg - step;   /* 0x137b */
    cb1((void far *)0L);                    /* 0x137e lcall [bp+0x12] */
    v = (WORD)(0 / step) * step;            /* 0x1381 cdq/idiv/imul */
    if (v < *(WORD far *)arg) {             /* 0x1389 */
        cb1((void far *)0L);                /* 0x138e lcall */
        v = (WORD)(0 / step) * step;
        *(WORD far *)arg = v;               /* 0x1399 */
    }
    if (*(WORD far *)arg < 0)               /* 0x139f cmp 0 */
        *(WORD far *)arg = 0;               /* 0x13a8 */
    cb2((void far *)0L);                    /* 0x13ad lcall [bp+0x16] */
}
