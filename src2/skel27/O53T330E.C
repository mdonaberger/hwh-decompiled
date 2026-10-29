/*
 * O53T330E.C - MAIN16.DLL ord-53 band-ladder TU 0E (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_0000).  DATA
 * TU for run [0x00de,0x011a) (60 B), byte truth
 * src2/skel27/O53_0000.ASM:59-66.  Compiled via the CMPWIN8 window;
 * tuple CLI -zCSEG53C -zR_DATA, THE CLASS RETUNE LIVES IN-SOURCE
 * (readout 038).
 *
 * STRUCTURAL LAW: byte-identical table to the boot-proven tranche-1
 * stem O53T32D.C (60 B, "DD 3/3, slots @0x32/0x3a") - same DD
 * targets (4:2908/4:294a/4:294a), same payloads; only the slot
 * self-targets differ (53:00de / 53:00f6 = this run's own q1/q3,
 * SELF-referential like T32D's 17c8/17e0).
 *
 * STREAM: q1[10] @0x00de {DD 4:2908 + 6-B} / q2[14] @0x00e8 {DD
 * 4:294a + 10-B} / q3[14] @0x00f6 {DD 4:294a + 10-B} / q4[12]
 * @0x0104 (TU 0B's dyad seg-slot target 53:0104) / s5a[2] @0x0110
 * ->&q1 (53:00de) / q5[6] @0x0112 / s5b[2] @0x0118 ->&q3 (53:00f6).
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

typedef struct { void far *h; BYTE b[6]; }   O53T33E_R1;
typedef struct { void far *h; BYTE b[10]; }  O53T33E_R2;

O53T33E_R1 far O53T33E_q1 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T33E_R2 far O53T33E_q2 = { (void far *)O4_294a,
                              { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T33E_R2 far O53T33E_q3 = { (void far *)O4_294a,
                              { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T33E_q4[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                            0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T33E_s5a = (unsigned)&O53T33E_q1;     /* slot ->53:00de */
BYTE far O53T33E_q5[6] = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T33E_s5b = (unsigned)&O53T33E_q3;     /* slot ->53:00f6 */
