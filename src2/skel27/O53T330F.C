/*
 * O53T330F.C - MAIN16.DLL ord-53 band-ladder TU 0F (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_0000).  DATA
 * TU for run [0x019d,0x01d9) (60 B), byte truth
 * src2/skel27/O53_0000.ASM:82-89.  Compiled via the CMPWIN8 window;
 * tuple CLI -zCSEG53C -zR_DATA, THE CLASS RETUNE LIVES IN-SOURCE
 * (readout 038).
 *
 * STRUCTURAL LAW: the O53T32D table shape again (60 B, byte-identical
 * payloads, self-referential slots): q1[10] @0x019d {DD 4:2908 + 6-B}
 * / q2[14] @0x01a7 {DD 4:294a + 10-B} / q3[14] @0x01b5 {DD 4:294a +
 * 10-B} / q4[12] @0x01c3 (TU 0C's dyad seg-slot target 53:01c3) /
 * s5a[2] @0x01cf ->&q1 (53:019d) / q5[6] @0x01d1 / s5b[2] @0x01d7
 * ->&q3 (53:01b5).
 *
 * THE SLOT LAW: WORD-cast 2-B sites (T32D boot-2 closed form).  THE
 * CLASS LAW: readout 038 pragmas, far statics, no DGROUP member.
 */

/* THE CLASS RETUNE (readout 038): must precede the first real token. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[6]; }   O53T33F_R1;
typedef struct { void far *h; BYTE b[10]; }  O53T33F_R2;

O53T33F_R1 far O53T33F_q1 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T33F_R2 far O53T33F_q2 = { (void far *)O4_294a,
                              { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T33F_R2 far O53T33F_q3 = { (void far *)O4_294a,
                              { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T33F_q4[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                            0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T33F_s5a = (unsigned)&O53T33F_q1;     /* slot ->53:019d */
BYTE far O53T33F_q5[6] = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T33F_s5b = (unsigned)&O53T33F_q3;     /* slot ->53:01b5 */
