/*
 * ST025C.CPP - MAIN16.DLL gid 0x1130 ord 39 @ 0x025c - the script
 * object family (3 functions, 0x025c..0x0307)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 3 (2026-10-21). Byte evidence: /tmp/main16_ord39.bin
 * (1964 B, NE file off 0x5d600, shift 9, MD5
 * e08edeff8de3b28a611058ff7bd691b2), capstone CS_MODE_16, base
 * 0x11300000.
 *
 * Per-function census:
 *   03 [0x025c,0x0294)  56 ScriptStop   decomp FUN_1130_025c (CHK(0)
 *      0x0266; the [0x4f0c]+0x400 dispatch: script = [0x4f58] pair;
 *      push script->[0x14], script->[0x12] (26ff7714/26ff7712),
 *      3, ds:0x2944; lcall es:[bx+0x400]; add sp,0xa 0x026d-0x0288;
 *      byte [0x5088] = 0 0x028b)
 *   04 [0x0294,0x0307) 115 ScriptGetOrCreate (CHK(0) 0x029e; if !p:
 *      p = alloc 0x1c 0x02ac-0x02bb; if !p return 0x02be; h(p, key,
 *      1, 2, -1) - pushes -1,2,1,[bp+0xa],hi,lo -> add sp,0xc
 *      0x02c0-0x02d4; tag cells [2]=0/[0]=0x798 0x02d7-0x02e4;
 *      [6]=0xf 0x02e5-0x02ec; [8]=0xd 0x02ed-0x02f4; tally++ 0x02f7;
 *      return p dx:ax 0x02fd-0x0302)
 *   05 [0x0307,0x0360)  89 ScriptRelease (CHK(0) 0x0311; si=flag
 *      0x0319; tally-- 0x031c; if p: tag cells 0x0329-0x0336;
 *      h(p, 0) add sp,6 0x0337-0x0344; flag&1: free(p) add sp,4
 *      0x034d-0x0358)
 * The 0x798 stamp = the script-object class tag (the ord-38 0x798
 * cell is fn04's literal here; the same word the trio's DGROUP cells
 * reference). NOTE: [0x4f58] = the script handle pair; the +0x400
 * dispatch cell = the shared api table (as FUN_1130_025c's decomp
 * shows). App band, NON-EH (no state cells in 03-05).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far FarAlloc(WORD cb);        /* FUN_1000_402a */
extern void far farFree(void far *p);
extern WORD far api400(WORD a2, WORD a3, WORD a4, void far *str);
                             /* the [0x4f0c]+0x400 cell; args pushed
                              * str-seg, str-off... byte-cited
                              * 0x026d-0x0288: push ds, 0x2944, 3,
                              * script->[0x14], script->[0x12];
                              * add sp,0xa (?-name, masked) */
extern WORD far scriptHelp6(void far *p, WORD key, WORD one, WORD two,
                            WORD minus1);
                             /* 0x02c0-0x02d4: pushes -1, 2, 1, key,
                              * p-hi, p-lo; add sp,0xc (?-name) */
extern void far scriptFree2(void far *p, WORD zero);
                             /* the (p, 0) add sp,6 lcall 0x033f */

#define gInstCount (*(LONG near *)0x10)
#define gScriptStop (*(BYTE near *)0x5088)

#define SCRIPT_VT 0x798           /* fn04's literal 0x02e0 */

/* MK_FP_STR: the ds:xxxx far-string arg the push ds/push imm pair
 * marshals; DS is fixup-masked in the target. */
#define MK_FP_STR(ofs) ((void far *)(unsigned)(ofs))

void far ScriptStop(void)                        /* fn03, FUN_1130_025c */
{
    /* CHK(0) 0x0266 */
    {
        void far *script = *(void far * far *)0x4f58;
        api400(*(WORD far *)((char far *)script + 0x12),
               *(WORD far *)((char far *)script + 0x14),
               3, MK_FP_STR(0x2944));            /* 0x026d */
    }
    gScriptStop = 0;                             /* 0x028b */
}

void far * far ScriptGetOrCreate(void far *p, WORD key)   /* fn04 */
{
    /* CHK(0) 0x029e */
    if (p == (void far *)0L) {                   /* 0x02a5 */
        p = FarAlloc(0x1c);                      /* 0x02ac */
        if (p == (void far *)0L)                 /* 0x02be */
            return (void far *)0L;               /* 0x02f7 tail */
    }
    scriptHelp6(p, key, 1, 2, (WORD)-1);         /* 0x02c0 */
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x02da */
    *(WORD far *)((char far *)p) = SCRIPT_VT;    /* 0x02e0 */
    *(WORD far *)((char far *)p + 6) = 0xf;      /* 0x02e5 */
    *(WORD far *)((char far *)p + 8) = 0xd;      /* 0x02ed */
    gInstCount += 1;                             /* 0x02f7 */
    return p;                                    /* 0x02fd */
}

void far ScriptRelease(void far *p, WORD flag)   /* fn05 */
{
    register WORD si = flag;                     /* 0x0319 */

    /* CHK(0) 0x0311 */
    gInstCount -= 1;                             /* 0x031c */
    if (p != (void far *)0L) {                   /* 0x0322 */
        *(WORD far *)((char far *)p + 2) = 0;    /* 0x032c */
        *(WORD far *)((char far *)p) = SCRIPT_VT;/* 0x0332 */
        scriptFree2(p, 0);                       /* 0x0337 */
        if (si & 1)                              /* 0x0347 */
            farFree(p);                          /* 0x034d */
    }
}
