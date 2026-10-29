/*
 * O53T32K.C - MAIN16.DLL ord-53 band-ladder TU-K (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder T2).  DATA TU for
 * the 19B9 cell's tail run: [0x1cb1,0x1cd7) (38 B), byte truth
 * src2/skel27/O53_19B9.ASM.  Same -zRSEG53C class as O53T32I/J.
 *
 * STREAM (declaration order, -a- byte alignment): head[10] (the f7
 * switch dispatch table - image law L9, literal, NO fixups) + DD
 * 29:16ef [st3 EQUAL] + DD 0 (literal zeros, no fixup) + DD
 * 53:19b9 (TU-F's Op53_19b9) + DD 53:1a2e (TU-G's Op53_1a2e) + DD
 * 53:1b51 (TU-G's Op53_1b51) + DD 7:3ae + DD 53:1b8c (TU-H's
 * Op53_1b8c) = the cell's fn table.
 *
 * The three self-seg DDs ride the same far-const initializer form as
 * TU-D/E's DDs (one loc3-span4 fixup per 4-B site): from K each
 * sibling fn is an EXTDEF - the species is TU-proven, the targets
 * resolve at TLINK.  The null pointer renders 4 zero bytes with no
 * fixup (asserted by the gate's dd census: 6 far PTRs, not 7).
 *
 * THE CLASS LAW (T2 class retune, readout 038 - the O53T32D/E fix
 * verbatim): the -zRSEG53C tuple files the 38 B as a DGROUP GRPDEF
 * member in class DATA; the iso law keeps the tail run INSIDE the
 * ord-53 CODE group (iso 53:0x1cb1).  Far-data storage (-zESEG53C
 * -zFCODE, -zH default = no group) is the only BCC form outside the
 * DGROUP GRPDEF; -zR reverts to _DATA (SEG27B 0-len-ordinal law).
 * Byte bodies, DD rows, publics and initializers untouched (the far
 * OBJECT qualifier lands on the definitions only - the initializer
 * expressions are already far-const casts).
 */

/* T2 class retune (readout 038): must precede the first real token
 * (BC++ Programmer's Guide p.200).  See O53T32D.C for the law chain. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O29_16ef(void);     /* 29:16ef */
extern void far O7_03ae(void);      /* 7:3ae */
extern void far Op53_19b9(void);    /* TU-F's fn (53:19b9) */
extern void far Op53_1a2e(void);    /* TU-G's f5 (53:1a2e) */
extern void far Op53_1b51(void);    /* TU-G's f6 (53:1b51) */
extern void far Op53_1b8c(void);    /* TU-H's f7 (53:1b8c) */

BYTE far O53TK_head[10] = { 0x20, 0x1c, 0x25, 0x1c, 0x2a, 0x1c,
                            0x2f, 0x1c, 0x34, 0x1c };
void far * far O53TK_d29 = (void far *)O29_16ef;  /* DD 29:16ef      */
void far * far O53TK_nul = (void far *)0;         /* literal 0 (parked raw) */
void far * far O53TK_f4  = (void far *)Op53_19b9; /* DD 53:19b9      */
void far * far O53TK_f5  = (void far *)Op53_1a2e; /* DD 53:1a2e      */
void far * far O53TK_f6  = (void far *)Op53_1b51; /* DD 53:1b51      */
void far * far O53TK_d7  = (void far *)O7_03ae;   /* DD 7:3ae        */
void far * far O53TK_f7  = (void far *)Op53_1b8c; /* DD 53:1b8c      */
