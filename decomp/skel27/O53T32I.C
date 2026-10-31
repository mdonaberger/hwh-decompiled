/*
 * O53T32I.C - MAIN16.DLL ord-53 band-ladder TU-I (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder T2).  DATA TU for
 * the 19B9 cell's run3: [0x1a12,0x1a2e) (28 B), byte truth
 * src2/skel27/O53_19B9.ASM.  Tuple -zRSEG53C (initialized statics
 * land in the SEG53C-named segment; the TU has no code, hence no -WD
 * prologue and no anchor).
 *
 * STREAM (declaration order, -a- byte alignment): DD 4:2908 [st3
 * EQUAL] + 10-B fields + q2[12] + st5 slot ->53:1a12 (&O53TI_q1, the
 * run head).
 *
 * THE SLOT LAW (CLOSED, readout 024): the one self-seg slot is a
 * 2-BYTE site in the vendor image (iso PTR32 @0x1a2c ->53:1a12, the
 * last 2 B of the run; the fixdiff span-4 display overshoots into
 * f5's prologue per the o53_band_gate LOC_SPAN law).  The closed
 * spelling is the WORD-static address-cast `WORD s5 = (unsigned)
 * &sym;` - the vt-store law's offset half isolated (no `far`
 * qualifier -> no FAR_DATA exile; -zRSEG53C keeps it in SEG53C).
 * The site literal is the module-relative offset (masked both sides
 * by the gate); TLINK resolves, the G2 ledger re-binds the park.
 *
 * O53TI_q2 is PUBLIC (non-static, source-form): f5 (O53T32G)
 * references &O53TI_q2 as its pair seg-slot target (53:1a20).
 *
 * THE CLASS LAW (T2 class retune, readout 038 - the O53T32D/E fix
 * verbatim): the tuple's -zRSEG53C files the table as a DGROUP GRPDEF
 * member in class DATA (the boot-#1 DGROUP +120 B defect class); the
 * iso law keeps the 28 B INSIDE the ord-53 CODE group (iso
 * 53:0x1a12).  Far-data storage is the only BCC form outside the
 * DGROUP GRPDEF (BC++ 4.0: -zE names the far segment, -zF classes it,
 * -zH default = no group; -z* is #pragma option-legal before the
 * first real token).  -zR reverts to _DATA so the empty segdef never
 * mints a 0-len SEG53C/DATA ordinal (SEG27B law).  Byte bodies, DD
 * rows, publics and the WORD-cast slot spelling untouched.
 */

/* T2 class retune (readout 038): must precede the first real token
 * (BC++ Programmer's Guide p.200).  See O53T32D.C for the law chain. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */

typedef struct { void far *h; BYTE b[10]; }  O53TI_R2;

O53TI_R2 far O53TI_q1 = { (void far *)O4_2908,
                          { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00,
                            0x00, 0x00, 0x00, 0x00 } };
BYTE far O53TI_q2[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                          0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53TI_s5 = (unsigned)&O53TI_q1;          /* st5 slot ->1a12 */
