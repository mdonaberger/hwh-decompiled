/*
 * O53T336A.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 6A (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  DATA TU for the 10A5
 * cell's run1: [0x10a5,0x110b) (102 B), byte truth
 * src2/skel27/O53_10A5.ASM.  The 038 pragma class law verbatim.
 *
 * STREAM (declaration order, -a- byte alignment, 102 B): four DD
 * objects (4:2908 @0x10a5 + 4:294a @0x10b3/0x10c1/0x10cf, st3
 * EMITTED rows; standing mints) + the 035 sec.6 park slots (st5,
 * WORD-cast loc5 sites): 0x10f1 ->53:10b3 (&O53T36A_q2), 0x10f9
 * ->53:10a5 (&O53T36A_q1, the run head), 0x1101 ->53:10c1
 * (&O53T36A_q3), 0x1109 ->53:10cf (&O53T36A_q4).
 *
 * O53T36A_t1 is PUBLIC: fn 110b (TU 6B) references it as its pair
 * bx-half target (53:0x10dd).  No mints.
 */

/* THE CLASS LAW (readout 038): must precede the first real token. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[10]; } O53T36A_R;

O53T36A_R far O53T36A_q1 = { (void far *)O4_2908,
                             { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00,
                               0x00, 0x00, 0x00, 0x00 } };
O53T36A_R far O53T36A_q2 = { (void far *)O4_294a,
                             { 0x8f, 0x40, 0xea, 0xff, 0x00, 0x00,
                               0x00, 0x00, 0x00, 0x00 } };
O53T36A_R far O53T36A_q3 = { (void far *)O4_294a,
                             { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                               0x00, 0x00, 0x00, 0x00 } };
O53T36A_R far O53T36A_q4 = { (void far *)O4_294a,
                             { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                               0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T36A_t1[20] = { 0x00, 0x00, 0x00, 0x00, 0xcc, 0xff,
                            0x00, 0x00, 0x05, 0x00, 0x00, 0x00,
                            0xff, 0xff, 0x06, 0x00, 0x05, 0x00,
                            0x00, 0x00 };
WORD far O53T36A_sf1 = (unsigned)&O53T36A_q2;    /* slot ->53:10b3   */
BYTE far O53T36A_t2[6] = { 0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T36A_sf9 = (unsigned)&O53T36A_q1;    /* slot ->53:10a5   */
BYTE far O53T36A_t3[6] = { 0x16, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T36A_s01 = (unsigned)&O53T36A_q3;    /* slot ->53:10c1   */
BYTE far O53T36A_t4[6] = { 0x1e, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T36A_s09 = (unsigned)&O53T36A_q4;    /* slot ->53:10cf   */
