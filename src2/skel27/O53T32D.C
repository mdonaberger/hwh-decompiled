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
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O4_2908(void);      /* 4:2908 */
extern void far O4_294a(void);      /* 4:294a */

typedef struct { void far *h; BYTE b[6]; }  O53T_R1;
typedef struct { void far *h; BYTE b[10]; } O53T_R2;

O53T_R1 O53T_q1  = { (void far *)O4_2908,
                     { 0x04, 0x00, 0xee, 0xff, 0x00, 0x00 } };
O53T_R2 O53T_q2  = { (void far *)O4_294a,
                     { 0x94, 0x00, 0x06, 0x00, 0x00, 0x00,
                       0x00, 0x00, 0x00, 0x00 } };
O53T_R2 O53T_q3  = { (void far *)O4_294a,
                     { 0xb4, 0x00, 0x06, 0x00, 0x00, 0x00,
                       0x00, 0x00, 0x00, 0x00 } };
BYTE O53T_q4[12] = { 0x00, 0x00, 0x00, 0x00, 0xd0, 0xff,
                     0x00, 0x00, 0x05, 0x00, 0x00, 0x00 };
WORD O53T_s5a = (unsigned)&O53T_q1;               /* st5 slot ->17c8 */
BYTE O53T_q5[6]  = { 0x06, 0x00, 0x05, 0x00, 0x04, 0x00 };
WORD O53T_s5b = (unsigned)&O53T_q3;               /* st5 slot ->17e0 */
