/*
 * O53T335B.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 5B (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  DATA TU for the 0CB2
 * cell's run1: [0x0d2e,0x0d52) (36 B), byte truth
 * src2/skel27/O53_0CB2.ASM.  Same CLI tuple as the code stems; the
 * class retune lives in-source (the 038 pragma law, verbatim D/E/I/J/
 * K form): the 36 B emit as SEG53C class CODE far-data, NO DGROUP
 * membership; -zR reverts the empty normal segdef to _DATA.
 *
 * STREAM (declaration order, -a- byte alignment, 36 B):
 *   DD 8:1a52 [st3 EMITTED row @0x0d2e, wired-surface DD target - the
 *     seg-8 public @Op8_1a52$qnv stands; demand = _O8_1a52 alias
 *     class, NOT retf (the record target must stay (8,0x1a52))]
 *   + 10-B fields + q_d3c[20] + st5 slot @0x0d50 ->53:0d2e
 *     (&O53T35B_a52, the run head; the 035 sec.6 "PTR32 0d50" park).
 *
 * THE SLOT LAW (CLOSED, readout 024): the WORD-static address-cast
 * `WORD s = (unsigned)&sym;` renders the 2-B loc5 site; TLINK
 * resolves, the gate masks both sides, the G2 ledger re-binds the
 * park.  O53T35B_d3c is PUBLIC (source-form): fn 0d52 (TU 5C)
 * references it as its pair bx-half target (53:0x0d3c, the dw form).
 */

/* THE CLASS LAW (readout 038): must precede the first real token. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O8_1a52(void);      /* 8:1a52 - WIRED SURFACE (alias) */

void far * far O53T35B_a52 = (void far *)O8_1a52; /* DD 8:1a52 @0d2e  */
BYTE far O53T35B_b1[10] = { 0x87, 0x20, 0xfa, 0xff, 0x00, 0x00,
                            0x00, 0x00, 0x00, 0x00 };
BYTE far O53T35B_d3c[20] = { 0x00, 0x00, 0x00, 0x00, 0xdc, 0xff,
                             0x00, 0x00, 0x05, 0x00, 0x00, 0x00,
                             0xff, 0xff, 0x06, 0x00, 0x05, 0x00,
                             0x00, 0x00 };
WORD far O53T35B_s50 = (unsigned)&O53T35B_a52;   /* slot ->53:0d2e   */
