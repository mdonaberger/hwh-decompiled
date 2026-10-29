/*
 * O53T335E.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 5E (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  CODE TU for the 0CB2
 * cell's fn3: vendor [0x0eb8,0x10a5) (493 B), byte truth
 * src2/skel27/O53_0CB2.ASM.  Tuple -zCSEG53C -zR_DATA.
 *
 * CODEGEN AXIS -2 (the T1 A/B/C + T2 F/G/H tuple law): the vendor's
 * 286-class add/adc pair `83 46 aa 04 / 83 56 ac 00` @0x1089 (the
 * long increment at [bp-0x56/-0x54]) collapses to the 66h dword form
 * under -3 (REBUILD session-45 sec.iv).  The fn's 66h-prefixed dword
 * ops (66 0f bf movsx forms etc.) are corridor db literals and
 * unaffected by the flag (T1 TU-A fn4 precedent).
 *
 * ROWS: st2a0 @0x0eb9 ->57:38cc (AUTO).  Frame 0x76 -> mov-ax
 * F_CHKSTK@ (AUTO).  Pair @0x0ecc/0x0ecf (ledata 0x14/0x17 - the
 * push-si-first layout, T2 G/H pattern): `dw O53_09b8` (O-half,
 * demand _O53_09b8) + `dw O53T35D_e92` (st5 half ->53:0e92, TU 5D's
 * public at the vendor's recorded site).  st3 call rows 55:0 /
 * 34:0e42 x2 / 34:1486 / 34:0f3c x4 / 34:11fd / 34:0fa8 re-render
 * EQUAL (O34_11fd = demand _O34_11fd; others standing mints).
 *
 * THE FRAME LAW: ONE 118-B struct (frame 0x76); its f14 field at
 * +0x14 = bp-0x64 IS the vendor's four `c7 46 9c imm` stores (real
 * C), its lv long at +0x22 = bp-0x56 IS the add/adc pair (real C,
 * the -2 axis).  The `5e` pop-si ends the last asm block before
 * BCC's generated `8d 66 fe 1f 5d 4d cb`.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_09b8[];         /* O-half target 53:09b8 (demand) */
extern char far O53T35D_t0[];       /* pair bx-half target 53:0e92    */
extern void far O55_0000(void);     /* 55:0 */
extern void far O34_0e42(void);     /* 34:0e42 */
extern void far O34_1486(void);     /* 34:1486 */
extern void far O34_0f3c(void);     /* 34:0f3c */
extern void far O34_11fd(void);     /* 34:11fd (demand: _O34_11fd) */
extern void far O34_0fa8(void);     /* 34:0fa8 */

/*
 * fn3 @0x0eb8 (493 B = 10-B -WD prologue + 8-B F_CHKSTK@ at frame
 * 0x76 + body + 7-B unwind 8d 66 fe 1f 5d 4d cb).
 */
void far Op53_0eb8(void)
{
    struct {                        /* 118 B -> bp-0x78..bp-0x03 */
        char pad0[20];              /* +0x00 bp-0x78                 */
        WORD f14;                   /* +0x14 bp-0x64 (c7 46 9c site) */
        char pad1[12];              /* +0x16 bp-0x62                 */
        long lv;                    /* +0x22 bp-0x56 (83 46 aa pair) */
        char pad2[80];              /* +0x26 bp-0x52                 */
    } O53T_frm;

    asm {
        db 056h                               /* push si            */
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_09b8                           /* st2a0 ->53:09b8    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53T35D_t0                         /* st5    ->53:0e92   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
        db 08ch, 05eh, 08eh, 0c7h, 046h, 08ch, 0cdh, 03ch
    }
    O53T_frm.f14 = 0x06;                      /* c7 46 9c 06 00 */
    asm {
        db 066h, 06ah, 000h, 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0e42                 /* 9a + st3 (34:0e42) */
        db 083h, 0c4h, 008h, 033h, 0f6h, 0e9h, 0c7h, 000h
        db 066h, 00fh, 0bfh, 0c6h, 066h, 050h
        db 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch
        db 050h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h
        db 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh
        db 0c2h, 026h, 08ah, 007h, 098h, 03dh, 00dh, 000h, 074h
        db 02bh
        db 066h, 00fh, 0bfh, 0c6h, 066h, 050h
        db 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch
        db 050h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h
        db 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh
        db 0c2h, 026h, 08ah, 007h, 098h, 03dh, 00ah, 000h, 075h
        db 03dh
    }
    O53T_frm.f14 = 0x0e;                      /* c7 46 9c 0e 00 */
    asm {
        db 01eh, 068h, 0d5h, 03ch, 016h, 08dh, 046h, 0aeh, 050h
        call far ptr O34_0e42                 /* 9a + st3 (34:0e42) */
        db 083h, 0c4h, 008h, 089h, 056h, 08ah, 089h, 046h, 088h
        db 0ffh, 076h, 08ah, 0ffh, 076h, 088h, 016h, 08dh, 046h
        db 0eeh, 050h
        call far ptr O34_1486                 /* 9a + st3 (34:1486) */
        db 083h, 0c4h, 008h, 06ah, 002h, 016h, 08dh, 046h, 0aeh
        db 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c) */
        db 0ebh, 030h
        db 066h, 00fh, 0bfh, 0c6h, 066h, 050h
        db 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch
        db 050h, 0c4h, 05eh, 00ah, 026h, 0c4h, 05fh, 044h, 026h
        db 0ffh, 05fh, 004h, 083h, 0c4h, 008h, 08bh, 0d8h, 08eh
        db 0c2h, 026h, 08ah, 007h, 050h, 016h, 08dh, 046h, 0eeh
        db 050h
        call far ptr O34_11fd                 /* 9a + st3 (34:11fd) */
        db 083h, 0c4h, 006h, 046h, 083h, 0feh, 028h, 07dh, 010h
        db 066h, 00fh, 0bfh, 0c6h, 0c4h, 05eh, 00ah, 066h, 026h
        db 03bh, 047h, 048h, 00fh, 082h, 024h, 0ffh
    }
    O53T_frm.f14 = 0x06;                      /* c7 46 9c 06 00 */
    asm {
        db 08bh, 046h, 00ah, 005h, 02ch, 000h, 0ffh, 076h, 00ch
        db 050h, 016h, 016h, 08dh, 046h, 0eeh, 050h, 016h, 0ffh
        db 076h, 08eh, 0ffh, 076h, 08ch, 08bh, 046h, 00ah, 005h
        db 01ch, 000h, 0ffh, 076h, 00ch, 050h, 016h, 08dh, 046h
        db 0deh, 050h, 00eh, 0e8h, 08eh, 0fbh, 083h, 0c4h, 00ch
        db 08dh, 046h, 0deh, 050h, 016h, 08dh, 046h, 0ceh, 050h
        db 00eh, 0e8h, 0edh, 0f9h, 083h, 0c4h, 00ch, 08dh, 046h
        db 0ceh, 050h, 016h, 08dh, 046h, 0beh, 050h, 00eh, 0e8h
        db 0ddh, 0f9h, 083h, 0c4h, 00ch, 06ah, 002h, 016h, 08dh
        db 046h, 0ceh, 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c) */
        db 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0deh
        db 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c) */
        db 083h, 0c4h, 006h
    }
    O53T_frm.f14 = 0x16;                      /* c7 46 9c 16 00 */
    asm {
        db 016h, 08dh, 046h, 0beh, 050h, 0ffh, 076h, 008h, 0ffh
        db 076h, 006h
        call far ptr O34_0fa8                 /* 9a + st3 (34:0fa8) */
        db 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h
    }
    O53T_frm.f14 = 0x1e;                      /* c7 46 9c 1e 00 */
    asm {
        db 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0beh, 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c) */
        db 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh
        db 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c) */
        db 083h, 0c4h, 006h
    }
    O53T_frm.f14 = 0x16;                      /* c7 46 9c 16 00 */
    O53T_frm.lv += 4;                         /* 83 46 aa 04 / 83 56 ac 00 */
    asm {
        db 08bh, 046h, 090h                   /* ax = [bp-0x70]     */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax  */
        db 058h, 05ah, 05eh                   /* pop ax; pop dx; pop si */
    }
}
