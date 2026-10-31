/*
 * O53T336C.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 6C (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  CODE TU for the 10A5
 * cell's fn [0x129f,0x13c0) (289 B), byte truth
 * src2/skel27/O53_10A5.ASM.  Tuple -zCSEG53C -zR_DATA, codegen axis
 * -3 (the cell's add/adc pair lives in TU 6B; this fn is 66h-dword
 * form throughout).
 *
 * ROWS: st2a0 @0x12a0 ->57:38cc (AUTO).  Frame 0x2a -> mov-ax
 * F_CHKSTK@ (AUTO).  Pair @0x12b2/0x12b5 (ledata 0x13/0x16): `dw
 * O53_09b8` (O-half, demand _O53_09b8) + `dw O53T36B_t79` (st5 half
 * ->53:1279, TU 6B's public).  st3 call rows 55:0 / 1:402a x2 /
 * 52:13ec / 44:0eec x2 / 34:0e42 / 34:0fa8 / 34:0f3c re-render EQUAL
 * (O52_13ec, O44_0eec = alias-class demands to the standing @Op
 * publics; O1_402a/O34_* = standing mints).  The `90 0e e8 a1 f2`
 * block = the vendor's push-cs/near-call bytes, corridor dbs (the
 * P2-fold shape, no record either side).
 *
 * THE FRAME LAW: ONE 42-B struct; its f1c field at +0x10 = bp-0x1c
 * IS the four `c7 46 e4 imm` stores (real C).  The FarAlloc result
 * stores stay corridor dbs (the corridor-max law).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_09b8[];         /* O-half target 53:09b8 (demand) */
extern char far O53T36B_t79[];      /* pair bx-half target 53:1279    */
extern void far O55_0000(void);     /* 55:0 */
extern void far O1_402a(void);      /* 1:402a */
extern void far O52_13ec(void);     /* 52:13ec (demand: _O52_13ec) */
extern void far O44_0eec(void);     /* 44:0eec (demand: _O44_0eec) */
extern void far O34_0e42(void);     /* 34:0e42 */
extern void far O34_0fa8(void);     /* 34:0fa8 */
extern void far O34_0f3c(void);     /* 34:0f3c */

/*
 * fn 129f (289 B = 10-B -WD prologue + 8-B F_CHKSTK@ at frame 0x2a +
 * body + 7-B unwind 8d 66 fe 1f 5d 4d cb).
 */
void far Op53_129f(void)
{
    struct {                        /* 42 B -> bp-0x2c..bp-0x03 */
        char pad0[16];              /* +0x00 bp-0x2c                 */
        WORD f1c;                   /* +0x10 bp-0x1c (c7 46 e4 site) */
        char pad2[24];              /* +0x12 bp-0x1a                 */
    } O53T_frm;

    asm {
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_09b8                           /* st2a0 ->53:09b8    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53T36B_t79                        /* st5    ->53:1279   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
        db 066h, 0c7h, 046h, 0d4h, 000h, 000h, 000h, 000h
        db 06ah, 019h
        call far ptr O1_402a                  /* 9a + st3 (1:402a)  */
        db 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah
        db 00bh, 0c2h, 074h, 033h
    }
    O53T_frm.f1c = 0x0e;                      /* c7 46 e4 0e 00 */
    asm {
        db 066h, 08bh, 046h, 00ah, 066h, 040h, 066h, 050h, 066h
        db 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h
        db 0ffh, 076h, 0fch, 0ffh, 076h, 0fah
        call far ptr O52_13ec                 /* 9a + st3 (52:13ec) */
        db 083h, 0c4h, 010h, 066h, 036h, 083h, 02eh, 010h, 000h
        db 003h
    }
    O53T_frm.f1c = 0x06;                      /* c7 46 e4 06 00 */
    asm {
        db 0ebh, 000h, 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h
        db 056h, 0d6h, 089h, 046h, 0d4h, 066h, 083h, 07eh, 0d4h
        db 000h, 074h, 018h, 06ah, 001h, 0ffh, 076h, 0d6h, 0ffh
        db 076h, 0d4h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h
        db 04fh
        call far ptr O44_0eec                 /* 9a + st3 (44:0eec) */
        db 083h, 0c4h, 00ah, 06ah, 01bh
        call far ptr O1_402a                  /* 9a + st3 (1:402a)  */
        db 083h, 0c4h, 002h, 089h, 056h, 0f8h, 089h, 046h, 0f6h
        db 00bh, 0c2h, 074h, 03dh
    }
    O53T_frm.f1c = 0x1e;                      /* c7 46 e4 1e 00 */
    asm {
        db 066h, 06ah, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h
        db 054h, 066h, 08bh, 046h, 00ah, 066h, 040h, 066h, 050h
        db 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h
        db 006h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 090h, 00eh
        db 0e8h, 0a1h, 0f2h, 083h, 0c4h, 016h, 066h, 036h, 083h
        db 02eh, 010h, 000h, 003h
    }
    O53T_frm.f1c = 0x16;                      /* c7 46 e4 16 00 */
    asm {
        db 0ebh, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 089h
        db 056h, 0d6h, 089h, 046h, 0d4h, 066h, 083h, 07eh, 0d4h
        db 000h, 074h, 018h, 06ah, 001h, 0ffh, 076h, 0d6h, 0ffh
        db 076h, 0d4h, 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h
        db 04fh
        call far ptr O44_0eec                 /* 9a + st3 (44:0eec) */
        db 083h, 0c4h, 00ah, 08bh, 046h, 0d8h
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax  */
    }
}
