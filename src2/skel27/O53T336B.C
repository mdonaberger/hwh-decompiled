/*
 * O53T336B.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 6B (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  MERGED code+data TU
 * for the 10A5 cell's fn [0x110b,..) + its tail run:
 * [0x110b,0x129f) (404 B), byte truth src2/skel27/O53_10A5.ASM.
 * Tuple -zCSEG53C -zR_DATA.
 *
 * [FORK 6B-MERGE] the 035 sec.6 packet split fn [110b,1175) (106 B,
 * code) from run [1175,129f) (298 B, "data") - but the vendor fn's
 * body CONTINUES through the "run" (the arg pushes, the 55:030b /
 * 34:0e42 / 34:0fa8 / 34:0f3c calls and the add/adc pair ride
 * 0x118f..0x1255) and its BCC-generated epilogue `8d 66 fe 1f 5d 4d
 * cb` seats at [0x1256,0x125c) INSIDE the run span, immediately
 * before the run's first DD row @0x125d.  A TU boundary at 0x1175
 * would strand the generated epilogue mid-stream (+7 B drift); the
 * vendor's own module is code-then-data (035 sec.6 axis e).  ONE TU
 * covers [0x110b,0x129f); spans still tile (102+404+289 = 795).
 *
 * CODEGEN AXIS -2: the 286-class add/adc pair `83 46 e6 04 / 83 56
 * e8 00` @0x1245 (the long increment) = real C `frm.lv += 4`.
 *
 * ROWS: st2a0 @0x110c ->57:38cc (AUTO).  Frame 0x43a -> mov-ax
 * F_CHKSTK@ (AUTO).  Pair @0x111e/0x1121 (ledata 0x13/0x16): `dw
 * O53_09b8` (O-half, demand _O53_09b8) + `dw O53T36A_t1` (st5 half
 * ->53:10dd, TU 6A's public).  THE SURVIVAL ROWS (035 sec.1): the
 * two PUSH SEG st2+add rows @0x11cc ->8:1bf3 and @0x11e7 ->8:1bbf,
 * spelled [FORK 6B-SEG] as in-fn BASM `dw SEG O8_xxx` (segment-class
 * fixup; the BASM DGROUP idiom proves segment-valued operands) with
 * the companion X row @0x11cf ->8:1bf3 as `dw O8_1bf3` (the loc5
 * PTR32->8 closure on the wired seg-8 surface; @Op8_1bf3$qnv stands).
 * The @0x11e9 companion = the vendor's LITERAL `68 bf 1b` (no
 * record) and stays dbs.  st3 call rows 55:0 / 34:1a28 / _sprintf
 * (1:2bdf, the standing C-lib public - no demand) / 55:30b / 54:0f2e
 * / 55:18c9 / 34:0e42 / 34:0fa8 / 34:0f3c re-render EQUAL (O34_1a28,
 * O54_0f2e, O55_030b, O55_18c9 = alias-class demands to the standing
 * @Op publics; the rest are standing mints).
 *
 * THE FRAME LAW: ONE 0x43a-B struct: buf[0x402] at +0 (the lea
 * [bp-0x43c] sprintf buffer), v at +0x402 = bp-0x3a (the 89 56 c8 /
 * 89 46 c6 reg-pair store stays dbs), f28 at +0x414 = bp-0x28 (the
 * six `c7 46 d8 imm` stores = real C: 0e, 06, 16, 1e, 26, 1e), lv
 * at +0x422 = bp-0x1a (the add/adc pair = real C).
 *
 * DATA STREAM (ledata 0x152 = 0x125d on, 66 B): DD 35:2171 + 6-B
 * fields (q1 body = 87 20 FA ff 00 00 - the fa, boot-3 gate diff) +
 * DD 0 x4 (literal, no fixup) + DD 53:1654 (TU 7C's Op53_1654
 * public, intra-campaign - NO mint) + q2 body[14] = 87 20 f6 ff +
 * 10 zeros (the 0x126f-row IS the whole body - the row-overhang trap
 * cost the f6 record in round 1) + t79[4] @0x1279 (TU 6C's dw
 * target) + t2a[16] + slot @0x128d ->53:125d (&O53T36B_q1) + t2b[14]
 * + slot @0x129d ->53:1279 (&O53T36B_t79, the gate-masked WORD-cast
 * law).  Data after code = the per-module stream order (axis e,
 * gate-asserted).
 */

/* THE CLASS LAW (readout 038): must precede the first real token.
 * The fn is unaffected (-zE/-zF gate far DATA only); the tail-run
 * statics emit as SEG53C class CODE far-data, NO DGROUP membership. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_09b8[];         /* O-half target 53:09b8 (demand) */
extern char far O53T36A_t1[];       /* pair bx-half target 53:10dd    */
extern void far O8_1bf3(void);      /* 8:1bf3 - WIRED SURFACE (alias) */
extern void far O8_1bbf(void);      /* 8:1bbf - WIRED SURFACE (alias) */
extern void far O55_0000(void);     /* 55:0 */
extern void far O34_1a28(void);     /* 34:1a28 (demand: _O34_1a28) */
extern void far sprintf();          /* 1:2bdf - the standing C-lib public */
extern void far O55_30b(void);      /* 55:30b (demand: _O55_030b) */
extern void far O54_0f2e(void);     /* 54:0f2e (demand: _O54_0f2e) */
extern void far O55_18c9(void);     /* 55:18c9 (demand: _O55_18c9) */
extern void far O34_0e42(void);     /* 34:0e42 */
extern void far O34_0fa8(void);     /* 34:0fa8 */
extern void far O34_0f3c(void);     /* 34:0f3c */
extern void far O35_2171(void);     /* 35:2171 (demand: _O35_2171) */
extern char far Op53_1654[];        /* 53:1654 (TU 7C public, intra)  */

/*
 * fn 110b (338 B of code = 10-B -WD prologue + 8-B F_CHKSTK@ at frame
 * 0x43a + body + 7-B unwind 8d 66 fe 1f 5d 4d cb).
 */
void far Op53_110b(void)
{
    struct {                        /* 0x43a B -> bp-0x43c..bp-0x03 */
        char buf[0x402];            /* +0x000 bp-0x43c (lea site)   */
        void far *v;                /* +0x402 bp-0x3a (db stores)   */
        char pad1[0x0e];            /* +0x406                       */
        WORD f28;                   /* +0x414 bp-0x28 (c7 46 d8)    */
        char pad2[0x0c];            /* +0x416                       */
        long lv;                    /* +0x422 bp-0x1a (add/adc)     */
        char pad3[0x14];            /* +0x426                       */
    } O53T_frm;

    asm {
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_09b8                           /* st2a0 ->53:09b8    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53T36A_t1                         /* st5    ->53:10dd   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
        db 08bh, 046h, 00ah, 005h, 044h, 000h, 0ffh, 076h, 00ch
        db 050h
        call far ptr O34_1a28                 /* 9a + st3 (34:1a28) */
        db 083h, 0c4h, 004h, 089h, 056h, 0c8h, 089h, 046h, 0c6h
        db 0c4h, 05eh, 00ah, 026h, 08ah, 047h, 056h, 0b4h, 000h
        db 050h, 0c4h, 05eh, 0c6h, 026h, 0ffh, 077h, 00ah, 026h
        db 0ffh, 077h, 008h, 0c4h, 05eh, 00ah, 026h, 0ffh, 077h
        db 054h, 06ah, 009h, 01eh, 068h, 0d7h, 03ch, 016h, 08dh
        db 086h, 0c4h, 0fbh, 050h
        call far ptr sprintf                  /* 9a + st3 (_sprintf)*/
        db 083h, 0c4h, 012h, 089h, 046h, 0cah, 066h, 08bh, 046h
        db 0c6h, 066h, 089h, 046h, 0eah, 066h, 083h, 07eh, 0eah
        db 000h, 074h, 03ah, 06ah, 000h, 0ffh, 076h, 0ech, 0ffh
        db 076h, 0eah
        call far ptr O55_30b                  /* 9a + st3 (55:30b)  */
        db 083h, 0c4h, 006h, 066h, 00fh, 0b7h, 0c0h, 066h, 036h
        db 001h, 006h, 010h, 000h
    }
    O53T_frm.f28 = 0x0e;                      /* c7 46 d8 0e 00 */
    asm {
        db 06ah, 003h, 0ffh, 076h, 0ech, 0ffh, 076h, 0eah
        db 0c4h, 05eh, 0eah, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh
        db 083h, 0c4h, 006h
    }
    O53T_frm.f28 = 0x06;                      /* c7 46 d8 06 00 */
    asm {
        db 0ebh, 000h, 083h, 07eh, 0cah, 0ffh, 075h, 032h
        db 066h, 06ah, 000h, 06ah, 000h, 06ah, 000h, 06ah, 005h
        db 068h
        dw SEG O8_1bf3                        /* st2+add ->8:1bf3 (SURVIVAL) */
        db 068h
        dw O8_1bf3                            /* st5 PTR32->8 (the X row)    */
        db 066h, 06ah, 000h, 016h, 08dh, 046h, 0c4h, 050h
        call far ptr O54_0f2e                 /* 9a + st3 (54:0f2e) */
        db 083h, 0c4h, 004h, 08dh, 046h, 0c4h, 016h, 050h
        db 068h
        dw SEG O8_1bbf                        /* st2+add ->8:1bbf (SURVIVAL) */
        db 068h, 0bfh, 01bh                   /* the vendor LITERAL, no record */
        call far ptr O55_18c9                 /* 9a + st3 (55:18c9) */
        db 083h, 0c4h, 01ah
    }
    O53T_frm.f28 = 0x16;                      /* c7 46 d8 16 00 */
    asm {
        db 016h, 08dh, 086h, 0c4h, 0fbh, 050h, 016h, 08dh, 046h
        db 0eeh, 050h
        call far ptr O34_0e42                 /* 9a + st3 (34:0e42) */
        db 083h, 0c4h, 008h
    }
    O53T_frm.f28 = 0x1e;                      /* c7 46 d8 1e 00 */
    asm {
        db 016h, 08dh, 046h, 0eeh, 050h, 0ffh, 076h, 008h, 0ffh
        db 076h, 006h
        call far ptr O34_0fa8                 /* 9a + st3 (34:0fa8) */
        db 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h
    }
    O53T_frm.f28 = 0x26;                      /* c7 46 d8 26 00 */
    asm {
        db 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c) */
        db 083h, 0c4h, 006h
    }
    O53T_frm.f28 = 0x1e;                      /* c7 46 d8 1e 00 */
    O53T_frm.lv += 4;                         /* 83 46 e6 04 / 83 56 e8 00 */
    asm {
        db 08bh, 046h, 0cch                   /* ax = [bp-0x34]     */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax  */
        db 058h, 05ah                         /* pop ax; pop dx - the vendor's
                                                 cleanup of the 52 50 arg pair,
                                                 seated at 0x1254 before the
                                                 generated lea (boot-2 gate
                                                 diff: the 2 B the corridor
                                                 lost; the ASM 124b-row comment
                                                 overhangs the same 2 B) */
    }
}

/* ---- the tail-run statics (ledata 0x152 = 53:0x125d on, 66 B) ---- */

typedef struct { void far *h; BYTE b[6]; }  O53T36B_R6;
typedef struct { void far *h; BYTE b[10]; } O53T36B_RA;

O53T36B_R6 far O53T36B_q1 = { (void far *)O35_2171,
                              { 0x87, 0x20, 0xfa, 0xff, 0x00, 0x00 } };
BYTE far O53T36B_nul[4] = { 0x00, 0x00, 0x00, 0x00 };
O53T36B_RA far O53T36B_q2 = { (void far *)Op53_1654,
                              { 0x87, 0x20, 0xf6, 0xff, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T36B_t79[4] = { 0x00, 0x00, 0x00, 0x00 };
BYTE far O53T36B_t2a[16] = { 0xd8, 0xff, 0x00, 0x00, 0x05, 0x00,
                             0x00, 0x00, 0xff, 0xff, 0x06, 0x00,
                             0x05, 0x00, 0x00, 0x00 };
WORD far O53T36B_s8d = (unsigned)&O53T36B_q1;    /* slot ->53:125d   */
BYTE far O53T36B_t2b[14] = { 0x00, 0x00, 0x05, 0x00, 0x00, 0x00,
                             0xff, 0xff, 0x16, 0x00, 0x05, 0x00,
                             0x00, 0x00 };
WORD far O53T36B_s9d = (unsigned)&O53T36B_t79;   /* slot ->53:1279   */
