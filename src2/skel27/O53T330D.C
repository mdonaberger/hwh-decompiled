/*
 * O53T330D.C - MAIN16.DLL ord-53 band-ladder TU 0D (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_0000).  DATA
 * TU for the cell head run [0x0000,0x0048) (72 B), byte truth
 * src2/skel27/O53_0000.ASM:32-40.  Compiled via the CMPWIN8 window;
 * tuple CLI -zCSEG53C -zR_DATA, THE CLASS RETUNE LIVES IN-SOURCE
 * (readout 038, the T32D/E/I/J/K fix verbatim).  The TU has no
 * code, hence no -WD prologue and no anchor.
 *
 * STREAM (declaration order, -a- byte alignment):
 *   q1[14] @0x0000  {DD 4:2908 [st3 EQUAL] + 10-B fields}
 *   q2[14] @0x000e  {DD 4:294a [st3 EQUAL] + 10-B fields}
 *   q3[14] @0x001c  {DD 4:294a [st3 EQUAL] + 10-B fields}
 *   q4[12] @0x002a  (the fn dyad seg-slot target 53:002a)
 *   s5a[2] @0x0036  WORD slot ->53:0000 (&q1)
 *   q5[6]  @0x0038
 *   s5b[2] @0x003e  WORD slot ->53:000e (&q2)
 *   q6[6]  @0x0040
 *   s5c[2] @0x0046  WORD slot ->53:001c (&q3)
 *
 * THE SLOT LAW (CLOSED, readout 024 / T32D boot-2): the self-seg
 * slots are 2-BYTE sites (the iso PTR32 rows ride loader-resolved
 * 2-B loc5 sites - o53_band_gate LOC_SPAN); the closed spelling is
 * the WORD-static address-cast `WORD s = (unsigned)&sym;`.
 *
 * THE CLASS LAW (readout 038): -zESEG53C -zFCODE files the far
 * statics as SEG53C class CODE, NO DGROUP membership (TLINK merges
 * the 72 B into the ord-53 CODE group at this TU's RSP seat - FIRST
 * in the T3 wave, the 53:0000 seat); -zR_DATA reverts the empty
 * initialized-data segdef to the shared _DATA (no 0-len SEG53C/DATA
 * ordinal, SEG27B law).  -z* pragmas must precede the first real
 * token (BC++ Programmer's Guide p.200).
 *
 * RSP-ORDER OBLIGATION: this TU must link FIRST in the SEG53C T3
 * wave so &q1 resolves to exactly 53:0000 - the three dyad
 * off-half rows of TUs 0A/0B/0C and slot s5a all target it.
 */

/* THE CLASS RETUNE (readout 038): must precede the first real token. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[10]; }  O53T33D_R2;

O53T33D_R2 far O53T33D_q1 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T33D_R2 far O53T33D_q2 = { (void far *)O4_294a,
                              { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T33D_R2 far O53T33D_q3 = { (void far *)O4_294a,
                              { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T33D_q4[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                            0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T33D_s5a = (unsigned)&O53T33D_q1;     /* slot ->53:0000 */
BYTE far O53T33D_q5[6] = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T33D_s5b = (unsigned)&O53T33D_q2;     /* slot ->53:000e */
BYTE far O53T33D_q6[6] = { 0x0e, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T33D_s5c = (unsigned)&O53T33D_q3;     /* slot ->53:001c */
