/*
 * O53T334D.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 0AdB
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  DATA TU for
 * the 0A00 cell's run2: [0x0b55,0x0b91) (60 B), byte truth
 * src2/skel27/O53_0A00.ASM:89-100.  The exact O53T334B shape one run
 * later: rec {DD,b[6]} + rec {DD,b[10]} + rec {DD,b[10]} + q4[12] +
 * slot ->53:0b55 + q5[6] + slot ->53:0b6d.
 *
 * ROWS: P (PTR32->53) x2 = the st5 parks @0x0b87/0x0b8f (the WORD-
 * cast slot law); the 3 DD rows re-render EQUAL.  The st5 @0x0b8f's
 * span overshoots into fn 0b91's prologue per the LOC_SPAN law.
 *
 * THE CLASS LAW (readout 038 verbatim - see O53T32D.C).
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

O53T_R1 far O53_0b55 = { (void far *)O4_2908,
                         { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T_R2 far O53_0b5f = { (void far *)O4_294a,
                         { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                           0x00, 0x00, 0x00, 0x00 } };
O53T_R2 far O53_0b6d = { (void far *)O4_294a,
                         { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                           0x00, 0x00, 0x00, 0x00 } };
BYTE far O53_0b7b[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                          0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T334D_s5a = (unsigned)&O53_0b55;      /* slot ->0b55 @0x0b87 */
BYTE far O53T334D_q5[6] = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T334D_s5b = (unsigned)&O53_0b6d;      /* slot ->0b6d @0x0b8f */
