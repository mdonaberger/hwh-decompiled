/*
 * O53T334F.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 0AcD
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 0A00 cell's fn4: vendor fn [0x0c14,0x0cb2) (158 B), byte truth
 * src2/skel27/O53_0A00.ASM:104-123.  Tuple -zCSEG53C -zR_DATA (-3
 * axis: 66h dword forms, no 286 add/adc pair).
 *
 * ROWS: st2a0 @0x0c15 ->57:38cc (prologue).  P2 PARK @0x0c41 ->53:13f7
 * (POINTER a0, PERMANENT park, the fold family): the corridor renders
 * the vendor's UNFOLDED literal `9a ff ff 00 00` @0x0c40 - no cand
 * fixup, so TLINK can never fold it and the image stays byte-exact;
 * the iso row stays expected-missing (session-43 verdict, the
 * o53resid law).  st3 rows re-render EQUAL: 1:4106 (chkstk, frame 0),
 * 1:402a, 21:1884, 34:0fa8.
 *
 * THE 12 SURVIVAL ROWS - THIS TU OWNS TWO: st2+add @0x0c60/0x0c6e
 * ->53:1676 (the vt SEG-half stores).  Vendor shape: `c4 5e 06 /
 * 26 c7 47 02 [SEG] / 26 c7 07 7e 16 / c4 5e 06 / 26 c7 47 1a [SEG] /
 * 26 c7 47 18 da 16` - SEG-half fixups with LITERAL off-halves
 * (0x167e = 53:1676+8, 0x16da = 53:1676+0x64).  The exact C/asm
 * spelling:
 *
 *     db 0c4h, 05eh, 006h
 *     mov word ptr es:[bx+2], seg O53_1676      -> 26 c7 47 02 + imm
 *     db 026h, 0c7h, 007h, 07eh, 016h           -> 26 c7 07 7e 16
 *     db 0c4h, 05eh, 006h
 *     mov word ptr es:[bx+1ah], seg O53_1676    -> 26 c7 47 1a + imm
 *     db 026h, 0c7h, 047h, 018h, 0dah, 016h     -> 26 c7 47 18 da 16
 *
 * [FORK, the BASM SEG-operator bet] BC++ inline asm (TASM-expression
 * subset) is expected to encode `mov mem, seg sym` as c7 /0 with the
 * imm carrying the OMF loc=2 base fixup -> NE st=OFFSET alg=0 add=1
 * tgt=53:1676 = the exact iso tuple (the same tuple TASM emitted).
 * The pilot proved BCC CAN emit the add=1 base fixup (its vt rows
 * closed EQUAL via the far-const loc2 half); the SEG operator is the
 * isolated-loc2 spelling this shape needs (a C far-store would pair
 * an extra loc5/offset row at the literal off-halves = cand-only
 * rows, and an offset-only `dw sym` would pair as form-mismatch).
 * FALLBACK (documented, priced): if BASM rejects `seg`, spell both
 * imm words as literal `db 000h, 000h` - image stays exact, the two
 * survival rows drop to target-only (+2, the 035 §1 priced class).
 * O53_1676 = T3c's public at 53:1676 (name coordination, readout 047).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O1_402a(void);      /* 1:402a  (demand: mint at seat) */
extern void far O21_1884(void);     /* 21:1884 (demand: mint at seat) */
extern void far O34_0fa8(void);     /* 34:0fa8 (demand)               */

extern char far O53_1676[];         /* 53:1676 (T3c public - demand)  */

/*
 * fn4 @0x0c14 (158 B = 10-B prologue + 7-B frame-0 chkstk + 137-B
 * body + 4-B unwind).  VT-binding writer: dword null test,
 * 1:402a(0x57), dx:ax walk + or/jz, the FOLDED P2 call site (literal
 * 9a ffff 0000), cwde/push eax, 6a 09 + 21:1884, the two vt SEG
 * stores with literal off-halves, 34:0fa8, byte/word field stores,
 * ss counter INC, dx:ax return walk.
 */
void far Op53_0c14(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
                   WORD a10)
{
    asm {
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 075h, 014h                         /* jnz +0x14           */
        db 06ah, 057h                         /* push 0x57           */
        call far ptr O1_402a                  /* 9a + st3 (1:402a)   */
        db 083h, 0c4h, 002h                   /* add sp,2            */
        db 089h, 056h, 008h                   /* mov [bp+8],dx       */
        db 089h, 046h, 006h                   /* mov [bp+6],ax       */
        db 00bh, 0c2h                         /* or ax,dx            */
        db 074h, 062h                         /* jz +0x62            */
        db 09ah                               /* call (FOLDED P2 op) */
        db 0ffh, 0ffh, 000h, 000h             /* P2 PARK @0x0c41     */
        db 066h, 098h                         /* cwde                */
        db 066h, 050h                         /* push eax            */
        db 06ah, 009h                         /* push 9              */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 0ffh, 076h, 006h                   /* push [bp+6]         */
        call far ptr O21_1884                 /* 9a + st3 (21:1884)  */
        db 083h, 0c4h, 00ah                   /* add sp,0xa          */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        mov word ptr es:[bx+2], seg O53_1676  /* st2+add @0x0c60     */
        db 026h, 0c7h, 007h, 07eh, 016h       /* es:[bx]=0x167e      */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        mov word ptr es:[bx+1ah], seg O53_1676/* st2+add @0x0c6e     */
        db 026h, 0c7h, 047h, 018h, 0dah, 016h /* es:[bx+18h]=0x16da  */
        db 0ffh, 076h, 00ch                   /* push [bp+0ch]       */
        db 0ffh, 076h, 00ah                   /* push [bp+0ah]       */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
        db 005h, 044h, 000h                   /* add ax,0x44         */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 050h                               /* push ax             */
        call far ptr O34_0fa8                 /* 9a + st3 (34:0fa8)  */
        db 083h, 0c4h, 008h                   /* add sp,8            */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 08ah, 046h, 010h                   /* mov al,[bp+10h]     */
        db 026h, 088h, 047h, 056h             /* mov es:[bx+56h],al  */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 08bh, 046h, 00eh                   /* mov ax,[bp+0eh]     */
        db 026h, 089h, 047h, 054h             /* mov es:[bx+54h],ax  */
        db 066h, 036h, 0ffh, 006h, 010h, 000h /* inc dword ss:[0x10] */
        db 08bh, 056h, 008h                   /* mov dx,[bp+8]       */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
    }
}
