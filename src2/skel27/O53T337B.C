/*
 * O53T337B.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 7B (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  DATA TU for the 13C0
 * cell's run [0x140f,0x1449) (58 B), byte truth
 * src2/skel27/O53_13C0.ASM.  The 038 pragma class law verbatim.
 *
 * STREAM (declaration order, -a- byte alignment, 58 B): DD 4:2908 +
 * 10-B fields (q1, @0x140f) + DD 4:294a + b1[10] + b2[12] (q2,
 * @0x141d, 26 B) + slot @0x1437 ->53:140f (&O53T37B_q1, the 035
 * sec.6 park) + t[14] + slot @0x1447 ->53:141d (&O53T37B_q2).
 *
 * O53T37B_b2 is PUBLIC: fn 1449 (TU 7C) references it as its pair
 * bx-half target (53:0x142b = &b2, the vendor's recorded site).
 * Standing mints only, no demands.
 */

/* THE CLASS LAW (readout 038): must precede the first real token. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[10]; } O53T37B_RA;

O53T37B_RA far O53T37B_q1 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T37B_RA far O53T37B_q2 = { (void far *)O4_294a,
                              { 0x8f, 0x40, 0xea, 0xff, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T37B_b2[12] = { 0x00, 0x00, 0x00, 0x00, 0xcc,
                            0xff, 0x00, 0x00, 0x05, 0x00, 0x10, 0x00 };
WORD far O53T37B_s37 = (unsigned)&O53T37B_q1;    /* slot ->53:140f   */
BYTE far O53T37B_t[14] = { 0x00, 0x00, 0x05, 0x00, 0x00, 0x00,
                           0xff, 0xff, 0x0e, 0x00, 0x05, 0x00,
                           0x10, 0x00 };
WORD far O53T37B_s47 = (unsigned)&O53T37B_q2;    /* slot ->53:141d   */
