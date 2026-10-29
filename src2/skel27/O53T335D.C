/*
 * O53T335D.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 5D (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  DATA TU for the 0CB2
 * cell's run2: [0x0e3c,0x0eb8) (124 B), byte truth
 * src2/skel27/O53_0CB2.ASM.  The 038 pragma class law verbatim.
 *
 * STREAM (declaration order, -a- byte alignment, 124 B): seven DD
 * objects (5x 4:2908 @0x0e3c/0e46/0e50/0e5a/0e68 + 2x 4:294a
 * @0x0e76/0e84 - h7's body = 10 B per the 0e88-row's first 10 items
 * - all st3 EMITTED rows re-rendering EQUAL; O4_2908/O4_294a =
 * standing mints) + t0[12] @0x0e92 (the literal head whose 90 ff
 * pair seats at 0x0e96 - boot-2 gate diff (a); the row boundaries in
 * the ASM run overhang by the same 2 B) + the 035 sec.6 park slots
 * (st5, 2-B loc5 sites via the WORD-cast law): 0x0e9e ->53:0e3c
 * (&O53T35D_h1), 0x0ea6 ->53:0e68 (&O53T35D_h5), 0x0eae ->53:0e76
 * (&O53T35D_h6), 0x0eb6 ->53:0e84 (&O53T35D_h7).
 *
 * fn 0eb8 (TU 5E) references &O53T35D_t0 as its pair bx-half target
 * (53:0x0e92 = t0's head); the slot casts and the dw target share
 * the TU's public surface, no mints.
 */

/* THE CLASS LAW (readout 038): must precede the first real token. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[6]; }  O53T35D_R6;
typedef struct { void far *h; BYTE b[4]; }  O53T35D_R4;
typedef struct { void far *h; BYTE b[10]; } O53T35D_RA;
typedef struct { void far *h; BYTE b[12]; } O53T35D_RC;
typedef struct { void far *h; BYTE b[10]; } O53T35D_RB;

O53T35D_R6 far O53T35D_h1 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T35D_R4 far O53T35D_h2 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xde, 0xff } };
BYTE far O53T35D_g2[2] = { 0x00, 0x00 };
O53T35D_R6 far O53T35D_h3 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xce, 0xff, 0x00, 0x00 } };
O53T35D_RA far O53T35D_h4 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xbe, 0xff, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T35D_RA far O53T35D_h5 = { (void far *)O4_2908,
                              { 0x04, 0x00, 0xae, 0xff, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T35D_RA far O53T35D_h6 = { (void far *)O4_294a,
                              { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
O53T35D_RB far O53T35D_h7 = { (void far *)O4_294a,
                              { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                                0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T35D_t0[12] = { 0x00, 0x00, 0x00, 0x00, 0x90, 0xff,
                            0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T35D_s9e = (unsigned)&O53T35D_h1;    /* slot ->53:0e3c   */
BYTE far O53T35D_t2[6] = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T35D_sa6 = (unsigned)&O53T35D_h5;    /* slot ->53:0e68   */
BYTE far O53T35D_t3[6] = { 0x06, 0x00, 0x05, 0x00, 0x10, 0x00 };
WORD far O53T35D_sae = (unsigned)&O53T35D_h6;    /* slot ->53:0e76   */
BYTE far O53T35D_t4[6] = { 0x16, 0x00, 0x05, 0x00, 0x10, 0x00 };
WORD far O53T35D_sb6 = (unsigned)&O53T35D_h7;    /* slot ->53:0e84   */
