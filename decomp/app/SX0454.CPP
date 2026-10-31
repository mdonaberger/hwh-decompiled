/*
 * SX0454.CPP - MAIN16.DLL gid 0x1130 ord 39 @ 0x0454 - ScriptCmdExec
 * (290 B, fn07) + run50 EH-block note
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main_ord39.bin ->
 * /tmp/main16_ord39.bin (1964 B, MD5
 * e08edeff8de3b28a611058ff7bd691b2), capstone CS_MODE_16, base
 * 0x11300000. Bytes [0x0454,0x0576). NOT in the decomp - byte-walked.
 * App band, NON-EH. Its EH-table slot = run50 [0x0576,0x05a8) 50 B
 * (the trio-head variant block: ff ff 0000 0400 eeff ... 04 00 de ff
 * - a 50-B module-class EH block with state words c0ff/0500/0600
 * 0500 0400; fixups at 0x576/0x584 (dwords), 0x59e/0x5a6 (words))
 * - compiler-emitted, not authored data.
 *
 * Params: a=[bp+6] pair (the script node), c=[bp+0xa], e=[bp+0xe]
 * = cmd word, 0x10=[bp+0x10] = type. si = e 0x0468, di = 0x10
 * 0x046b. CHK(2) 0x045e. The 386 jcc forms: je 0x0f84f4 00 at
 * 0x0475, jne 0x0f85e8 00 at 0x0481 - the -3 multi-byte branch
 * FLAG row.
 *
 * Flow: doneFlag [bp-3] = 0 0x046e; if (e == 0x63) return-ish
 * 0x0472-0x0475 (jmp 0x56d tail); if (type != 1 && type != 2) jmp
 * tail 0x0479-0x0485; if (e == 3 && [0x5088] == 0) doneFlag = 1
 * 0x0485-0x0494; [0x4f0c]+0x2d4(1) add sp,2 0x0495-0x04a0; ScriptStop
 * (0x25c, 0) add sp,2 0x04a3-0x04ab (push-cs call); if (e == 5):
 * ExpressionCompile(p+0x1a, p, c) add sp,0xc 0x04b1-0x04cc (pushes
 * hi,lo,hi(p+0x1a),lo,c-hi,c-lo; the 703 call) -> doneFlag = al
 * 0x04cf; if (e == 4): h(p, 4, 1) add sp,8 0x04d7-0x04e6 -> ax--;
 * [0x508a] = ax 0x04e9-0x04ea; ScriptOptimize(p, [0x508a]) add
 * sp,6 0x04ed-0x04fc; if (doneFlag): [0x5088] = 1 0x0505; +0x400
 * dispatch (c pair, 3, ds:0x294e) add sp,0xa 0x050a-0x0521; the
 * vt[+0x1a] block: pushes 1,1,0,ffff,ffff, p->[0x1a]; [0x4f0c]+0x2bc
 * add sp,0xc 0x0522-0x053e (the 6-word masked dispatch, two ffff
 * literal words = the (0xffff,0xffff) cursor pair); h(p, 5, 1)
 * add sp,8 0x0541-0x0550; if ax > 0: push 1 else push 0 0x0553-0x055d;
 * h(p, 3, that) add sp,8 0x055d-0x056a. Tail 0x056d.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP_STR
#define MK_FP_STR(ofs) ((void far *)(unsigned)(ofs))
#endif

extern WORD far api2d4(WORD one);
                             /* the [0x4f0c]+0x2d4 cell 0x0495-0x04a0;
                              * add sp,2 */
extern void far ScriptStop(void);
                             /* fn03 (ST025C.CPP); push-cs call
                              * 0x04a3-0x04ab; add sp,2 */
extern BYTE far ExpressionCompile(void far *p, void far *cursor,
                                  WORD cpair);
                             /* fn10 (EC0703.CPP); 0x04b1-0x04cc;
                              * add sp,0xc = THREE far-param slots:
                              * pushes [bp+0xc],[bp+0xa],[bp+8],ax,
                              * [bp+8],[bp+6] - p1 = p, p2 = p+0x1a
                              * (the out cursor), p3 = the c pair */
extern WORD far cmdHelp4(void far *p, WORD four, WORD one);
                             /* 0x04d7-0x04e6 add sp,8 */
extern void far ScriptOptimize(void far *p, WORD idx);
                             /* fn08; 0x04ed-0x04fc add sp,6 */
extern WORD far api400b(WORD a2, WORD a3, WORD a4, void far *str);
                             /* the +0x400 cell (as ST025C.CPP);
                              * 0x050a-0x0521 */
extern void far api2bc(WORD one, WORD two, WORD zero, WORD ffff1,
                       WORD ffff2, WORD cursor);
                             /* the [0x4f0c]+0x2bc cell 0x0522-0x053e;
                              * add sp,0xc; the ffff/ffff pair are
                              * LITERALS here (0x0528/0x052b), not
                              * masked cells */
extern WORD far cmdSet5(void far *p, WORD five, WORD one);
                             /* 0x0541-0x0550 add sp,8 */
extern void far cmdSet3(void far *p, WORD three, WORD v);
                             /* 0x055d-0x056a add sp,8 */

#define gScriptStop (*(BYTE near *)0x5088)
#define gScriptIdx (*(WORD near *)0x508a)

void far ScriptCmdExec(void far *p, WORD c, WORD e, WORD type)
{
    BYTE doneFlag;            /* [bp-3] 0x046e */
    WORD ax;

    /* CHK(2) 0x045e */
    doneFlag = 0;                                /* 0x046e */
    if (e == 0x63)                               /* 0x0472 */
        return;                                  /* 0x056d tail */
    if (type != 1 && type != 2)                  /* 0x0479-0x0481 */
        return;
    if (e == 3 && gScriptStop == 0)              /* 0x0485-0x0494 */
        doneFlag = 1;
    api2d4(1);                                   /* 0x0495 */
    ScriptStop();                                /* 0x04a3 */
    if (e == 5) {                                /* 0x04ac */
        doneFlag = ExpressionCompile(p,
            (void far *)((char far *)p + 0x1a), c);   /* 0x04b1 */
    }
    if (e == 4) {                                /* 0x04d2 */
        ax = cmdHelp4(p, 4, 1);                  /* 0x04d7 */
        ax -= 1;                                 /* 0x04e9 */
        gScriptIdx = ax;                         /* 0x04ea */
        ScriptOptimize(p, gScriptIdx);           /* 0x04ed */
    }
    if (doneFlag) {                              /* 0x04ff */
        gScriptStop = 1;                         /* 0x0505 */
        api400b(c, c, 3, MK_FP_STR(0x294e));     /* 0x050a */
        api2bc(1, 1, 0, (WORD)-1, (WORD)-1,
               *(WORD far *)((char far *)p + 0x1a));  /* 0x0522 */
    }
    ax = cmdSet5(p, 5, 1);                       /* 0x0541 */
    cmdSet3(p, 3, (ax > 0) ? 1 : 0);             /* 0x0541+0x055d */
}
