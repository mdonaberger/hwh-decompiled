/*
 * GD10A4.CPP — MAIN16.DLL seg 27 (gid 0x10d0), the Z-UNIT record family
 * (seven functions of the zone-A class; the pose-record create/destroy/
 * setup that precede the drafted MenuId+Z-run)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * gap-tickets 2026-10-21. decomp: no FUN_10d0_ bodies — capstone
 * byte-walk. EH: NONE in any of the seven (no registration trios).
 *
 *   GD10A4 PoseRecCreate @ 10d0:10a4   97 B  [0x10a4,0x1105)
 *   GD1105 PoseRecDestroy@ 10d0:1105   89 B  [0x1105,0x115e)
 *   GD115E PoseRecSetup  @ 10d0:115e  174 B  [0x115e,0x120c)
 *   GD120C PoseRecNoop   @ 10d0:120c   21 B  [0x120c,0x1221)
 *   GD1221 PoseRecGetMinus1 @ 10d0:1221 27 B [0x1221,0x123c)
 *   GD123C PoseRecCount  @ 10d0:123c  114 B  [0x123c,0x12ae)
 *   GD12AE PoseRecDrop8  @ 10d0:12ae   44 B  [0x12ae,0x12da)
 *   DATA  ZUnitMethods   25 B  [0x131f,0x1338)  (+ the zone-A block
 *         tail [0x1338,0x1380) — MEI1380's module EH data)
 *
 * TU: the zone-A function-address table [0x131f,0x1338) lists FOUR of
 * these (entries: s14:0x11ff, NULL, 0x1105, 0x115e, 0x120c, 0x1221 —
 * fixups 0x131f/0x1327/0x132b/0x132f/0x1333) and GD10A4/GD1105 stamp
 * its &entry[2] (seg27:0x1327) into their records — the same class
 * pointer GB07E5 stamps for the menu table. seg27-finish §5 already
 * pinned 0x10a4/0x1105/0x115e/0x120c/0x1221/0x12ae as "the MID12DA-Z
 * unit's earlier members". MERGE DISPOSITION: the table's home is the
 * zone-A TU (MEI1380.CPP's module — the table sits between MID12DA's
 * retf and Z1); these seven ride the same TU at the cutover (staged
 * here as a separate file; the fold appends this file's bodies into
 * MEI1380.CPP and moves the include of MID12DA.CPP ahead of them —
 * source order then matches segment order 0x10a4..0x12ae, 0x12da
 * MenuId, 0x131f table, 0x1380 Z1). No near calls exist among the
 * seven, so a separate-TU link is byte-legal; only the table's
 * definition must be singular (extern far data below).
 *
 * CALLEES: seg1:0x402a FarAlloc (0x10bf); seg7:0x0ca8 PoseInit7b
 * (0x10d7); seg7:0x0d36 PoseCleanup7b (0x113e); seg1:0x3f8a FarFree
 * (0x1152); seg7:0x0dcf PoseSet7 (0x1188, 6 words); seg7:0x0e5e
 * PoseGet7 (0x1196, 0x11a4); seg7:0x0f37 PosePair7 (0x11b9, dword
 * return); seg34:0x10a6 ListAppendStr (0x11cd); seg29:0x1963
 * Warn29 (0x11f2, 1 word — DGROUP str); seg7:0x0da3 PoseDone7
 * (0x1200); seg24:0x0ec1 RefArrayFetch (0x126d — the FUN_10b8_0ec1
 * surface, LONG index); seg24:0x0727 RefArrayCall727 (0x128a);
 * seg24:0x07a5 RefArrayDrop7 (0x12cf).
 *
 * DGROUP cells (near-abs): the global ref-array pointer ds:[0x5074]
 * (dword), the vtable pointer ds:[0x4f44] (dword), the live tally
 * ss:[0x10], the warning string ds:0x1f94.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

extern void far * far FarAlloc(WORD size);
extern void  far FarFree(void far *p);
extern LONG  far PoseInit7b(void far *node);
                             /* seg7:0x0ca8 (fix 0x10d7) */
extern void  far PoseCleanup7b(void far *node, WORD flag);
                             /* seg7:0x0d36 (fix 0x113e) */
extern void  far PoseSet7(void far *node, WORD w, LONG v, WORD z);
                             /* seg7:0x0dcf (fix 0x1188, add sp,0xc) */
extern WORD  far PoseGet7(void far *node);
                             /* seg7:0x0e5e (fixes 0x1196, 0x11a4) */
extern LONG  far PosePair7(void far *node);
                             /* seg7:0x0f37 (fix 0x11b9) */
extern void  far ListAppendStr(void far *list, LONG v);
                             /* seg34:0x10a6 (fix 0x11cd) */
extern void  far Warn29(void far *str);
                             /* seg29:0x1963 (fix 0x11f2) */
extern void  far PoseDone7(void far *node);
                             /* seg7:0x0da3 (fix 0x1200) */
extern void far * far RefArrayFetch(void far *arr, LONG idx);
                             /* seg24:0x0ec1 (fix 0x126d) */
extern WORD  far RefArrayCall727(void far *vtbl, WORD slot,
                                 void far *item);
                             /* seg24:0x0727 (fix 0x128a, add sp,0xa) */
extern void  far RefArrayDrop7(void far *vtbl, WORD w, WORD a, WORD b);
                             /* seg24:0x07a5 (fix 0x12cf, add sp,0xa) */

#ifndef MK_FP
#define MK_FP(s,o) ((void far *)(((unsigned long)(s) << 16) | (unsigned)(o)))
#endif
#define STR_1F94    MK_FP(_DS, 0x1f94)          /* @0x11ee */
#define G_ARRAY     (*(void far * near *)0x5074) /* ds:[0x5074] dword */
#define G_VTB1      (*(void far * near *)0x4f44) /* ds:[0x4f44] dword */

/* the Z-unit method table — home: the zone-A TU (MEI1380.CPP merge).
 * This file only externs it; the stamps take &entry[2] = 0x1327. */
extern void far * far ZUnitMethods[6];

void far * far PoseRecCreate(void far *node);
void       far PoseRecDestroy(void far *node, WORD flags);
void       far PoseRecSetup(void far *node, WORD w, LONG v);
void       far PoseRecNoop(void);
LONG       far PoseRecGetMinus1(void);
WORD       far PoseRecCount(void);
void       far PoseRecDrop8(WORD w);

/* GD10A4 @ 10d0:10a4 — PoseRecCreate. Byte walk:
 *   xor ax,ax chkstk 0x10ae-0x10b4 (frame 0)
 *   if (!node) { node = FarAlloc(0x20) 0x10bc-0x0c9; if (!node) goto
 *        done 0x10ce (je 0x10f5 -> the tally) }
 *   PoseInit7b(node) 0x10d0-0x0db (push [bp+8],[bp+6]; add sp,4)
 *   node->classPtr = seg27:0x1327: les [bp+6] 0x10de, mov es:[bx+2],0
 *        <OFF fix 0x10e5> 0x10e1, mov es:[bx],0x1327 0x10e7
 *   node->[0x1e] = 0xffff 0x10ec-0x0f2 (mov word es:[bx+0x1e],0xffff)
 *   done: inc dword ss:[0x10] 0x10f5 (66 36 ff 06)
 *   return node: mov dx,[bp+8] 0x10fb / mov ax,[bp+6] 0x10fe;
 *   pop ds / pop bp / dec bp / retf 0x1104
 */
void far * far PoseRecCreate(void far *node)
{
    if (node == NULL) {
        node = FarAlloc(0x20);
        if (node == NULL)
            goto done;
    }
    PoseInit7b(node);
    *(void far * far *)node =
        (void far *)&ZUnitMethods[2];
    *(WORD far *)((char far *)node + 0x1e) = 0xffff;
done:
    (*(long near *)0x10) += 1;
    return node;
}

/* GD1105 @ 10d0:1105 — PoseRecDestroy. Byte walk:
 *   push si 0x1116; si = [bp+0xa] 0x1117
 *   dec dword ss:[0x10] 0x111a (66 36 ff 0e — tally FIRST)
 *   if (!node) goto out 0x1125 (je 0x1159)
 *   node->classPtr = seg27:0x1327 (re-stamp 0x1127-0x1133)
 *   PoseCleanup7b(node, 0) 0x1135-0x1142 (push 0,[bp+8],[bp+6]; add
 *        sp,6)
 *   if (si & 1) FarFree(node) 0x1145-0x1156
 *   out: pop si 0x1159 / pop ds / pop bp / dec bp / retf 0x115d
 */
void       far PoseRecDestroy(void far *node, WORD flags)
{
    (*(long near *)0x10) -= 1;
    if (node) {
        *(void far * far *)node =
            (void far *)&ZUnitMethods[2];
        PoseCleanup7b(node, 0);
        if (flags & 1)
            FarFree(node);
    }
}

/* GD115E @ 10d0:115e — PoseRecSetup (the table's [3]). Byte walk:
 *   push si 0x116f; si = [bp+0xa] 0x1170
 *   node->[8] = si: les [bp+6] 0x1173, mov es:[bx+8],si 0x1176
 *   PoseSet7(node, si, v([bp+0xc] dword), 0): push 0 0x117a, 66 ff 76
 *        0c 0x117c (the 66-form dword param push), push si 0x1180,
 *        push [bp+8] 0x1181, push [bp+6] 0x1184, lcall 0x1187, add
 *        sp,0xc 0x118c
 *   PoseGet7(node) 0x118f-0x019a (add sp,4) — result DISCARDED
 *   PoseGet7(node) again 0x019d-0x01a8 — ax kept
 *   node->[0x1e] = ax 0x01ab-0x01b1 (mov es:[bx+0x1e],ax)
 *   PosePair7(node) 0x01b2-0x01bd (dword return dx:ax)
 *   ListAppendStr(node+0xe, pair): push dx/ax 0x01c0/0x01c1, node+0xe
 *        0x01c2-0x01cb, lcall 0x01cc, add sp,8 0x01d1
 *   the 100-check: mov ax,es:[bx+8] 0x01d4-0x01db (node->[8]),
 *        mov bx,0x64 0x01db, cdq 0x01de, idiv bx 0x01df (dx =
 *        node->[8] % 100, signed); mov ax,es:[bx+0x1e] 0x01e1-0x01e8
 *        (node->[0x1e]), dec ax 0x01e8; cmp dx,ax 0x01e9; je skip
 *        0x01eb
 *   Warn29(STR_1F94) 0x01ed-0x01f6 (push ds/0x1f94; lcall seg29:0x1963;
 *        add sp,4)
 *   PoseDone7(node) 0x01f9-0x0204 (add sp,4)
 *   pop si 0x0207 / pop ds / pop bp / dec bp / retf 0x020b
 *
 * FLAG (?-semantic): the remainder test `node->[8] % 100 ==
 * node->[0x1e] - 1` with the warn-and-continue mismatch path — the
 * rendered C keeps the warn (no early return: the target falls into
 * PoseDone7 either way).
 */
#define NODE_W8(n) (*(WORD far *)((char far *)(n) + 8))

void       far PoseRecSetup(void far *node, WORD w, LONG v)
{
    WORD rem;                     /* dx after idiv */
    WORD expect;                  /* ax after dec */

    NODE_W8(node) = w;            /* +8 (0x1176) */
    PoseSet7(node, w, v, 0);
    PoseGet7(node);               /* discarded (0x1196) */
    *(WORD far *)((char far *)node + 0x1e) = PoseGet7(node);
    ListAppendStr((char far *)node + 0xe, PosePair7(node));
    /* cdq;idiv 0x64 = SIGNED remainder of node->[8] % 100 (0x11db) */
    rem = (WORD)((int)NODE_W8(node) % 100);
    expect = (WORD)(*(WORD far *)((char far *)node + 0x1e) - 1);
    if (rem != expect)
        Warn29(STR_1F94);
    PoseDone7(node);
}

/* GD120C @ 10d0:120c — PoseRecNoop (the table's [4]). 21 B.
 *   mov ax,DGROUP (fix 0x120d) / 45 55 8b ec / 1e / 8e d8 / xor ax,ax /
 *   lcall F_CHKSTK (fix 0x1219) / pop ds / pop bp / dec bp / retf
 *   0x121d-0x1220. Empty function (GA044A's twin).
 */
void       far PoseRecNoop(void)
{
}

/* GD1221 @ 10d0:1221 — PoseRecGetMinus1 (the table's [5]). 27 B.
 *   prologue + xor-ax chkstk (fix 0x122e); mov dx,0xffff 0x1232; mov
 *   ax,0xffff 0x1235 (BOTH literals — no fixups, not masked cells);
 *   pop ds / pop bp / dec bp / retf 0x1238-0x123b. Returns -1L.
 */
LONG       far PoseRecGetMinus1(void)
{
    return -1L;
}

/* GD123C @ 10d0:123c — PoseRecCount. Byte walk:
 *   frame 4: mov ax,0x4 0x1246; push si 0x124e; push di 0x124f;
 *   di = 0 0x1250 (66 33 ff); si = 0 0x1252, di = 0 again 0x1254
 *   (xor si,si; xor di,di — the double init the -O pass left in)
 *   jmp 0x1294 0x1256 (the loop bottom test first)
 *   loop: movsx eax,si 0x1258 (66 0f bf c6); [bp-6] = eax 0x125c
 *        (66 89 46 fa); push [bp-6] 0x1260 (66 ff 76 fa — the LONG
 *        index); push [0x5076] 0x1264; push [0x5074] 0x1268;
 *        RefArrayFetch(G_ARRAY, i) lcall 0x126c, add sp,8 0x1271;
 *        mov bx,ax 0x1274, mov es,dx 0x1276; push es:[bx+2] 0x1278;
 *        push es:[bx] 0x127c (the item's far — off,seg);
 *        push 8 0x127f; push [0x4f46] 0x1281; push [0x4f44] 0x1285;
 *        RefArrayCall727(G_VTB1, 8, item) lcall 0x1289, add sp,0xa
 *        0x128e; di = ax 0x1291; inc si 0x1293
 *   test: movsx eax,si 0x1294; les bx,[0x5074] 0x1298; cmp eax,
 *        es:[bx+4] 0x129c (66 26 3b 47 04 — the array's dword count at
 *        +4); jb loop 0x12a1
 *   return di: mov ax,di 0x12a3; pop di 0x12a5; pop si 0x12a6;
 *   lea sp,[bp-2] 0x12a7; pop ds / pop bp / dec bp / retf 0x12ad
 *
 * FLAG (?-semantic): the loop keeps only the LAST vtbl result (di = ax
 * per iteration) — a count-of-last or an accumulate-zero idiom; the
 * bytes cannot distinguish; the render returns the last value.
 */
WORD       far PoseRecCount(void)
{
    WORD i;                       /* si */
    WORD last;                    /* di */

    last = 0;
    for (i = 0; (LONG)(int)i < *(LONG far *)((char far *)G_ARRAY + 4);
         i++) {
        void far *item = RefArrayFetch(G_ARRAY, (LONG)(int)i);
        last = RefArrayCall727(G_VTB1, 8, item);
    }
    return last;
}

/* GD12AE @ 10d0:12ae — PoseRecDrop8. Byte walk:
 *   xor ax,ax chkstk 0x12b8-0x12be (frame 0)
 *   RefArrayDrop7(G_VTB1, [bp+6], 8, 0): push 0 0x12bf, push 8 0x12c1,
 *        push [bp+6] 0x12c3, push [0x4f46] 0x12c6, push [0x4f44]
 *        0x12ca, lcall 0x12ce (seg24:0x7a5), add sp,0xa 0x12d3
 *   pop ds / pop bp / dec bp / retf 0x12d6-0x12d9
 * (arg order: (0, 8, w, vtbl) — top = 0.)
 */
void       far PoseRecDrop8(WORD w)
{
    RefArrayDrop7(G_VTB1, 0, 8, w);
                             /* the target pushes (0, 8, w, vtbl) — the
                              * C arg order is (vtbl, w, 8, 0) read
                              * right-to-left; the extern above is
                              * spelled in target push order — the
                              * window verifies which spelling BCC
                              * keeps (FLAG, byte-pinned 0x12bf..0x12d3). */
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 97/89/174/21/27/114/44 B; frames 0 (GD123C: 4).
 * - stamps: (0x1327, OFF fix 0x10e5) create + (0x1327, fix 0x112e)
 *   destroy — both render imm + seg fixup.
 * - GD115E: the 66-form dword param push 66 ff 76 0c (0x117c); the
 *   double PoseGet7 (0x1195/0x11a3); the cdq/idiv-0x64 check
 *   (0x11db-0x01e9); Warn29's add sp,4 (0x11f6).
 * - GD123C: the 66-form loop (movsx/push/cmp 0x1258-0x12a1); les
 *   ds-absolute 0x1298; add sp,8/0xa (0x1271/0x128e); the double
 *   zero-init (0x1250/0x1254); lea tail 0x12a7.
 * - GD1221's two 0xffff literals carry NO fixups (plain retf -1).
 * MERGE NOTE (for the cutover): fold these seven bodies into
 * MEI1380.CPP ABOVE its MID12DA include, define ZUnitMethods there as
 * the far static {s14:0x11ff, NULL, PoseRecDestroy, PoseRecSetup,
 * PoseRecNoop, PoseRecGetMinus1} — wait: the table lists 1105, 115e,
 * 120c, 1221 at entries [2..5]; entry [0] = s14:0x11ff (external),
 * entry [1] = NULL. GD10A4/GD123C/GD12AE are NOT in the table — the
 * extern-decl form above stands for the merged TU.
 */
