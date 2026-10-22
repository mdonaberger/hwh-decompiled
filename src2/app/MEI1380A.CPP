/*
 * MEI1380A.CPP — MAIN16.DLL seg 27 (gid 0x10d0), pose/verb menu family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * SPLIT (zum-ticket-2026-10-21, applied by CutoverBoot): this file is
 * the [0x10a4,0x131f) half of the former MEI1380.CPP — the seven
 * GD10A4 pose-record functions + MenuId (MID12DA.CPP, #included LAST,
 * rendering [0x12da,0x131f)). TLINK word-pads 1 B at the odd 0x131f
 * (the target spends that byte as entry[0]'s high seg-half —
 * union-masked by the target's own s14:11ff fixup); ZUM27.OBJ owns
 * [0x1320,0x1338); MEI1380B.CPP renders the Z trio [0x1338,0x1594).
 * 635+1+24+604 = 1264 = the zone EXACT. The MEI1380.CPP monolith
 * retires from staging and stays as the census record.
 *
 * Emission order here: seven [0x10a4,0x12ae) then MenuId — the target
 * order (the monolith rendered trio->seven->MenuId; the split forces
 * seven->MenuId->table->trio).
 */

#include <stddef.h>
#include <dos.h>

#ifndef GDTOOLS_DEFINED
#define GDTOOLS_DEFINED
#define GD_MK_FP(s,o) ((void far *)(((unsigned long)(s) << 16) | (unsigned)(o)))
#define GD_STR_1F94   GD_MK_FP(_DS, 0x1f94)        /* @0x11ee */
#define GD_ARRAY      (*(void far * near *)0x5074) /* ds:[0x5074] dword */
#define GD_VTB1       (*(void far * near *)0x4f44) /* ds:[0x4f44] dword */
#define GD_NODE_W8(n) (*(WORD far *)((char far *)(n) + 8))
/* the module live-count cell at DGROUP:0x10 — the target reads it
 * THROUGH SS (66 36 ff/83 2e 10 00); only BCC knows the __ss
 * qualifier, so g++ host-parses the plain near form. */
#ifdef __BORLANDC__
#define GD_TALLY16 ((long __ss *)0x10)
#else
#define GD_TALLY16 ((long near *)0x10)
#endif
#endif                              /* GDTOOLS_DEFINED */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;
typedef unsigned long  DWORD;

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
extern char GD_WARNSTR[4];    /* the DGROUP stand-in for STR_1F94: the
                              * target's push imm16 is a DGROUP-offset
                              * fixup (masked), so any _DATA address
                              * renders the same push ds / push imm16 */
extern void  far PoseDone7(void far *node);
                             /* seg7:0x0da3 (fix 0x1200) */
extern void far * far RefArrayFetch(void far *arr, LONG idx);
                             /* seg24:0x0ec1 (fix 0x126d) */
extern WORD  far RefArrayCall727(void far *vtbl, WORD slot,
                                 LONG item);
                             /* seg24:0x0727 (fix 0x128a, add sp,0xa) */
extern void  far RefArrayDrop7(void far *vtbl, WORD w, WORD a, WORD b);
                             /* seg24:0x07a5 (fix 0x12cf, add sp,0xa) */

/* the Z-unit method table — ZUM27.OBJ defines it IN-BAND at 0x131f
 * (zum-ticket disposition; the EXT27 data stub retires). The stamps
 * take &entry[2]. */
extern void far * far ZUnitMethods[6];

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
    register WORD f;

    f = flags;                    /* target hoists flags to si (0x1117) */
    (*(GD_TALLY16)) -= 1;
    if (node) {
        *(void far * far *)node =
            (void far *)&ZUnitMethods[2];
                             /* session-12 stamps (ext27a row 6b): the
                              * address-constant far*-store idiom (the
                              * G27B06D8/PoseRecCreate law) — target
                              * 0x1127-0x1133: les; [bx+2]<-0 +ADDITIVE
                              * OFFSET(&_ZUnitMethods); [bx]<-lit(0x1327
                              * = base+8 = &[2]). The old two-WORD
                              * literal form parked the right 00 00
                              * bytes but emitted NO record and kept
                              * the extra les between the stores */
        PoseCleanup7b(node, 0);
        if (f & 1)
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
void       far PoseRecSetup(void far *node, WORD w, LONG v)
{
    GD_NODE_W8(node) = w;         /* +8 (0x1176) */
    PoseSet7(node, w, v, 0);
    PoseGet7(node);               /* discarded (0x1196) */
    *(WORD far *)((char far *)node + 0x1e) = PoseGet7(node);
    ListAppendStr((char far *)node + 0xe, PosePair7(node));
    /* the remainder test keeps dx:ax LIVE (cmp dx,ax 0x01e9): no named
     * spill cells. cdq;idiv 0x64 = SIGNED remainder of node->[8] % 100 */
    if ((WORD)((int)GD_NODE_W8(node) % 100) !=
        (WORD)(*(WORD far *)((char far *)node + 0x1e) - 1))
        Warn29(GD_WARNSTR);
                             /* push ds / push <DGROUP-offset fixup>
                              * (0x01ed) — the string's address converts
                              * near->far as seg-register + imm16; the
                              * offset half is fixup-masked either way */
    PoseDone7(node);
}

char GD_WARNSTR[4] = { '!', '!', '!', 0 };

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
    LONG k;                       /* [bp-6]: the named LONG index the
                                   * loop spills per iteration */
    register WORD i;              /* si */
    register WORD last = 0;       /* di */

    i = 0;                        /* xor si,si between the two di inits */
    last = 0;
    for (i = 0; (DWORD)(int)i <
         *(DWORD far *)((char far *)GD_ARRAY + 4); i++) {
        k = (LONG)(int)i;         /* movsx eax,si; mov [bp-6],eax */
        last = RefArrayCall727(GD_VTB1, 8,
                               *(LONG far *)RefArrayFetch(GD_ARRAY, k));
                             /* mov bx,ax / mov es,dx; di = ax — the
                              * nested-call deref (the named-item home
                              * spilled and grew +6) */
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
    RefArrayDrop7(GD_VTB1, 0, 8, w);
                             /* the target pushes (0, 8, w, vtbl) — the
                              * C arg order is (vtbl, w, 8, 0) read
                              * right-to-left; the extern above is
                              * spelled in target push order — the
                              * window verifies which spelling BCC
                              * keeps (FLAG, byte-pinned 0x12bf..0x12d3). */
}
/* ---- end the seven (walk cites + acceptance cells live in
 * src2/app/GD10A4.CPP, retained as the census record) ---- */

#include "MID12DA.CPP"
