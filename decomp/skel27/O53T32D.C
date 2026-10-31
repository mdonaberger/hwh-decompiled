/*
 * O53T32D.C - MAIN16.DLL ord-53 band-ladder TU-D (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder).  DATA TU for
 * vendor piece M-data1: run1 [0x17c8,0x1804) (60 B), byte truth
 * src2/skel27/O53_1732.ASM.  Tuple -zRSEG53C (initialized statics
 * land in the SEG53C-named segment; the TU has no code, hence no
 * -WD prologue and no anchor).
 *
 * STREAM (declaration order, -a- byte alignment): DD 4:2908 [st3
 * EQUAL] + 6-B fields + DD 4:294a + 10-B fields + DD 4:294a + 10-B
 * fields + q4[12] + st5 slot ->53:17c8 (&O53T_q1, the run head) +
 * q5[6] + st5 slot ->53:17e0 (&O53T_q3, the third DD site).
 *
 * THE SLOT LAW (CLOSED boot-2, readout 024): the two self-seg slots
 * are 2-BYTE sites in the vendor image (the NE PTR32 rows ride
 * loader-resolved 2-B loc5 sites - o53_band_gate LOC_SPAN), at
 * LEDATA 0x32 (->17c8, before q5) and 0x3a (->17e0, after q5).
 * The boot-1 spelling `void far * far` was WRONG twice over: BCC
 * moves far-QUALIFIED initialized statics into a NEW FAR_DATA
 * segment (O53T32D5_DATA) - out of SEG53C entirely (-4 B LEDATA,
 * zero slot fixups, q5 phase-shifted one byte).  The closed form is
 * the WORD-static address-cast: `WORD s = (unsigned)&sym;` - the
 * vt-store law's offset half isolated (BCC renders the far-constant
 * pair loc2+loc5; the cast keeps only the loc5 16-B offset fixup on
 * a 2-B initialized static that -zRSEG53C keeps in SEG53C).  The
 * site literal is the module-relative offset (masked both sides by
 * the gate); TLINK resolves, the G2 ledger re-binds the park.
 *
 * q4/q1/q3 are PUBLIC (non-static, source-form): fn2 (O53T32B) references
 * &O53T_q4 as its pair seg-slot target (53:17ee).
 *
 * THE CLASS LAW (T1 wiring fix, readout 038: CUT boot-#1 segdef post-mortem):
 * the tuple's -zRSEG53C names the initialized-data segment SEG53C but BCC
 * classes it DATA and - the boot-1 killer - files it as a DGROUP GRPDEF
 * member (D's OBJ: GRPDEF DGROUP={SEG53C/DATA,_BSS}), so TLINK merged the
 * two 60-B tables into the DGROUP-side SEG53C seat: DGROUP +120 B at
 * 57:0x4eb8 (seg-57 21,006 v iso 20,886).  The iso law: the tables live
 * INSIDE the ord-53 CODE group (iso 53:0x17c8/0x1887, NO SEG53C/DATA
 * DGROUP member exists in the target).  Class alone cannot fix this: any
 * -zR-named segment rides the DGROUP GRPDEF regardless of class (-zT would
 * drag the WHOLE merged SEG53C/CODE segment into DGROUP).  The BCC escape
 * is the far-data path, documented BC++ 4.0 (User's Guide table 3.1:
 * -zE = far-data SEGMENT, -zF = far-data CLASS, -zH default = NO group;
 * Programmer's Guide p.200: -z* legal in #pragma option before the first
 * real token).  Far-qualified statics + -zESEG53C -zFCODE emit
 * SEG53C class CODE with NO DGROUP membership: TLINK merges the 60 B into
 * SEG53C/CODE at this TU's RSP link seat (line 124, after O53T32A -> the
 * iso 0x17c8 slot), DGROUP untouched.  -zR reverts to _DATA so the empty
 * initialized-data segdef merges into the shared _DATA instead of minting
 * a 0-len SEG53C/DATA ordinal (the SEG27B reservation law).  The static
 * spelling keeps the closed WORD-cast form byte-for-byte (only the far
 * storage qualifier is added); the initializer expressions, DD rows and
 * publics are untouched.  The vendor's own iso records at these seats
 * (PTR32 rows riding 2-B loc5 sites, o53_band_gate LOC_SPAN) are the
 * far-compile precedent for the fixup forms.
 */

/* T1 class fix (readout 038): must precede the first real token (BC++
 * Programmer's Guide p.200: -z* is first-token-only in #pragma option).
 * -zR_DATA: the empty initialized-data segdef reverts to the shared _DATA
 *   (a 0-len SEG53C/DATA would mint its own ordinal - SEG27B law).
 * -zESEG53C -zFCODE: far-data storage named SEG53C class CODE, NO group
 *   (-zH default): TLINK merges the table into the ord-53 CODE group. */
#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[6]; }  O53T_R1;
typedef struct { void far *h; BYTE b[10]; } O53T_R2;

O53T_R1 far O53T_q1  = { (void far *)O4_2908,
                         { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T_R2 far O53T_q2  = { (void far *)O4_294a,
                         { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                           0x00, 0x00, 0x00, 0x00 } };
O53T_R2 far O53T_q3  = { (void far *)O4_294a,
                         { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                           0x00, 0x00, 0x00, 0x00 } };
BYTE far O53T_q4[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                         0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD far O53T32D_s5a = (unsigned)&O53T_q1;           /* st5 slot ->17c8 */
BYTE far O53T32D_q5[6]  = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD far O53T32D_s5b = (unsigned)&O53T_q3;           /* st5 slot ->17e0 */
