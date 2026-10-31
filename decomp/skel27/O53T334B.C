/*
 * O53T334B.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 0AdA
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  DATA TU for
 * the 0A00 cell's run1: [0x0a96,0x0ad2) (60 B), byte truth
 * src2/skel27/O53_0A00.ASM:55-66.  The exact O53T32D.C shape (the T1
 * D-table law, readouts 024/038): rec {DD,b[6]} + rec {DD,b[10]} +
 * rec {DD,b[10]} + q4[12] + slot ->53:0a96 + q5[6] + slot ->53:0aae.
 *
 * ROWS: P (PTR32->53) x2 = the st5 parks @0x0ac8/0x0ad0, closed via
 * the WORD-cast slot law; the 3 DD rows re-render EQUAL.
 *
 * THE CLASS LAW (readout 038 verbatim - see O53T32D.C): far-data
 * pragmas keep the 60 B inside the ord-53 CODE group, no DGROUP
 * GRPDEF membership, no 0-len SEG53C/DATA ordinal.
 *
 * PUBLICS: O53_0a96 (the run head - 0AcC's... no: 0AcB's slot-adjacent
 * consumers and the st5 target), O53_0aa0, O53_0aae, O53_0abc (the
 * literal - 0AcB's `dw` pair target).  The st5 row @0x0ad0's 4-B
 * span overshoots into fn 0ad2's prologue per the o53_band_gate
 * LOC_SPAN law - the site is the last 2 B of the run.
 */

#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908  (T1-resolved) */
extern void far O4_294a(void);      /* 4:294a  (T1-resolved) */

typedef struct { void far *h; BYTE b[6]; }  O53T_R1;
typedef struct { void far *h; BYTE b[10]; } O53T_R2;

O53T_R1 far O53_0a96 = { (void far *)O4_2908,
                         { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T_R2 far O53_0aa0 = { (void far *)O4_294a,
                         { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                           0x00, 0x00, 0x00, 0x00 } };
O53T_R2 far O53_0aae = { (void far *)O4_294a,
                         { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                           0x00, 0x00, 0x00, 0x00 } };
BYTE far O53_0abc[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                          0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T334B_s5a = (unsigned)&O53_0a96;      /* slot ->0a96 @0x0ac8 */
BYTE far O53T334B_q5[6] = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T334B_s5b = (unsigned)&O53_0aae;      /* slot ->0aae @0x0ad0 */
