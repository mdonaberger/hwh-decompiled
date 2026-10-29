/*
 * O53T335C.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 5C (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  CODE TU for the 0CB2
 * cell's fn2: vendor [0x0d52,0x0e3c) (234 B), byte truth
 * src2/skel27/O53_0CB2.ASM.  Tuple -zCSEG53C -zR_DATA, codegen axis
 * -3 (no 286 add/adc pair in this fn).
 *
 * ROWS: st2a0 @0x0d53 ->57:38cc (AUTO).  Frame 0x2a -> BCC generates
 * the mov-ax F_CHKSTK@ call `b8 2a 00 9a [DD->1:4106]` (the chkstk
 * law: arg = exact local-byte sum).  Pair @0x0d65/0x0d68 (ledata
 * 0x13/0x16): `dw O53_09b8` (the O-half, OFFSET a0 ->53:09b8; demand
 * _O53_09b8 - the 06FB-cell run site, G2 re-binds when T3b lands it)
 * + `dw O53T35B_d3c` (the st5 half ->53:0d3c, TU 5B's public).
 * st3 call rows 55:0 / 1:402a / 21:1962 / 34:10a6 re-render EQUAL
 * (O21_1962 = demand _O21_1962; others standing mints).
 *
 * THE FRAME LAW (readout 024): ONE 42-B struct forces the frame
 * (unreferenced locals are dropped - boot-3); its f14 field at +0x14
 * = bp-0x18 IS the vendor's `c7 46 e8 imm` store pair, converted to
 * real C (the vendor-proven BCC encoding).  The FarAlloc result
 * stores `89 56 fc / 89 46 fa` stay corridor dbs (the pilot's
 * corridor-max law for reg-pair stores).  Epilogue: BCC-generated
 * `8d 66 fe 1f 5d 4d cb` (the 024 17-site law), gate verifies
 * 0x0e35..0x0e3b.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_09b8[];         /* O-half target 53:09b8 (demand) */
extern char far O53T35B_d3c[];      /* st5 half target 53:0d3c (TU 5B) */
extern void far O55_0000(void);     /* 55:0 */
extern void far O1_402a(void);      /* 1:402a */
extern void far O21_1962(void);     /* 21:1962 (demand: _O21_1962) */
extern void far O34_10a6(void);     /* 34:10a6 */

/*
 * fn2 @0x0d52 (234 B = 10-B -WD prologue + 8-B F_CHKSTK@ at frame
 * 0x2a + body + 7-B unwind 8d 66 fe 1f 5d 4d cb).
 */
void far Op53_0d52(void)
{
    struct {                        /* 42 B -> bp-0x2c..bp-0x03 */
        char pad0[20];              /* +0x00 bp-0x2c                 */
        WORD f14;                   /* +0x14 bp-0x18 (c7 46 e8 site) */
        char pad2[20];              /* +0x16 bp-0x16                 */
    } O53T_frm;

    asm {
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_09b8                           /* st2a0 ->53:09b8    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53T35B_d3c                        /* st5    ->53:0d3c   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
        db 066h, 083h, 07eh, 00ah, 000h, 075h, 05bh
        db 06ah, 057h
        call far ptr O1_402a                  /* 9a + st3 (1:402a)  */
        db 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah
        db 00bh, 0c2h, 074h, 039h
    }
    O53T_frm.f14 = 0x0e;                      /* c7 46 e8 0e 00 */
    asm {
        db 0c4h, 05eh, 006h, 026h, 08ah, 047h, 056h, 050h
        db 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 054h
        db 08bh, 046h, 006h, 005h, 044h, 000h, 0ffh, 076h, 008h
        db 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah
        db 00eh, 0e8h, 062h, 0feh
        db 083h, 0c4h, 00ch
        db 066h, 036h, 083h, 02eh, 010h, 000h, 011h
    }
    O53T_frm.f14 = 0x06;                      /* c7 46 e8 06 00 */
    asm {
        db 0ebh, 000h
        db 08bh, 056h, 0fch, 08bh, 046h, 0fah, 089h, 056h, 0dah
        db 089h, 046h, 0d8h, 0ebh, 008h
        db 066h, 08bh, 046h, 00ah, 066h, 089h, 046h, 0d8h
        db 0ffh, 076h, 0dah, 0ffh, 076h, 0d8h
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O21_1962                 /* 9a + st3 (21:1962) */
        db 083h, 0c4h, 008h
        db 08bh, 046h, 008h, 08bh, 056h, 006h, 083h, 0c2h, 044h
        db 089h, 046h, 0d6h, 089h, 056h, 0d4h
        db 0c4h, 05eh, 0d4h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh
        db 077h, 008h, 08bh, 046h, 0d8h, 005h, 044h, 000h, 0ffh
        db 076h, 0dah, 050h
        call far ptr O34_10a6                 /* 9a + st3 (34:10a6) */
        db 083h, 0c4h, 008h
        db 0c4h, 05eh, 006h, 026h, 08ah, 047h, 056h, 0c4h, 05eh
        db 0d8h, 026h, 088h, 047h, 056h, 08bh, 056h, 0dah, 08bh
        db 046h, 0d8h, 08bh, 05eh, 0dch
        db 036h, 089h, 01eh, 014h, 000h       /* ss: mov [0x14],bx  */
    }
}
