/*
 * O53T32J.C - MAIN16.DLL ord-53 band-ladder TU-J (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder T2).  DATA TU for
 * the 19B9 cell's run4: [0x1b66,0x1b8c) (38 B), byte truth
 * src2/skel27/O53_19B9.ASM.  Same -zRSEG53C class as O53T32I.
 *
 * STREAM (declaration order, -a- byte alignment): DD 4:2908 [st3
 * EQUAL] + 6-B fields + DD 4:2908 + 6-B fields + pad[4] + q3[12] +
 * st5 slot ->53:1b66 (&O53TJ_q1, the run head).
 *
 * THE SLOT LAW (CLOSED, readout 024): the one self-seg slot is a
 * 2-BYTE site (iso PTR32 @0x1b8a ->53:1b66, the last 2 B of the
 * run), spelled as the WORD-static address-cast.  The site literal
 * is the module-relative offset (masked both sides); TLINK resolves,
 * the G2 ledger re-binds the park.
 *
 * O53TJ_q3 is PUBLIC (non-static, source-form): f7 (O53T32H)
 * references &O53TJ_q3 as its pair seg-slot target (53:1b7e).
 *
 * THE CLASS LAW (T2 class retune, readout 038 - the O53T32D/E fix
 * verbatim): far-data storage (-zESEG53C -zFCODE, no group) keeps the
 * 38 B inside the ord-53 CODE group (iso 53:0x1b66) instead of the
 * DGROUP GRPDEF member the -zRSEG53C tuple files; -zR reverts to
 * _DATA (SEG27B 0-len-ordinal law).  Byte bodies, DD rows, publics
 * and the WORD-cast slot spelling untouched.
 */

/* T2 class retune (readout 038): must precede the first real token
 * (BC++ Programmer's Guide p.200).  See O53T32D.C for the law chain. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */

typedef struct { void far *h; BYTE b[6]; }  O53TJ_R1;

O53TJ_R1 far O53TJ_q1 = { (void far *)O4_2908,
                          { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53TJ_R1 far O53TJ_q2 = { (void far *)O4_2908,
                          { 0x04, 0x00, 0xde, 0xff, 0x00, 0x00 } };
BYTE far O53TJ_pad[4] = { 0x00, 0x00, 0x00, 0x00 };
BYTE far O53TJ_q3[12] = { 0x00, 0x00, 0x00, 0x00, 0xc0, 0xff,
                          0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53TJ_s5 = (unsigned)&O53TJ_q1;          /* st5 slot ->1b66 */
