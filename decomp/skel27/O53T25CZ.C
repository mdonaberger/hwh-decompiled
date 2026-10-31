/*
 * O53T25CZ.C - MAIN16.DLL ord-53 band-ladder SEAT TU (ticket
 * 009-m16-ladder, 035 §3.1, run 20261027-1100, CEO wiring).  The
 * DGROUP SEAT OWNER for the 38cc anchor: the 1,025 zero bytes
 * [0x38cc,0x3ccd) of MAIN16.DLL ord 57 (the ZC1 span; today carried
 * verbatim inside DG38CBT.ASM [0x38cb,0x3ccd), whose 0x38cb head
 * byte stays TASM until its owner lands - 035 §3.3).  Tuple
 * -zR_DATA: the initialized static lands in DGROUP _DATA; the TU has
 * no code, hence no -WD prologue.
 *
 * THE SEAT LAW (035 §2-3, measured): all 31 iso rows
 * OFFSET alg=0 add=0 ->57:38cc sit at fn_start+1 of the band's T3
 * cells (0000..13C0) - the -WD prologue DS-load fixups of code TUs
 * whose own _DATA is 0-LEN (the TU48/SUBALLOC anchor class); their
 * common fixup target resolves to the FIRST NON-EMPTY _DATA
 * contribution in the DGROUP stream = this payload at 0x38cc.  The
 * pilot O53T25A/C currently carry the same payload IN-PILOT
 * (O53T25CZ 1025 static); 035 §3's pilot strip empties pilot _DATA
 * to 0-len so the pilot joins the zero-width stretch (a non-empty
 * _DATA mid-wave drags every later-in-wave frame >=0x3ccd - the
 * 27 post-pilot anchors break; the strip is CEO wiring-boot scope,
 * 046 §CEO-STRIP).
 *
 * NO PUBLIC RE-BINDING ROUND (035 §3.1): ZC1's only consumers are
 * the 31 ord-53 rows themselves (DG38CBT.ASM:5 "EXCLUSIVE src ord
 * 53 consumers"), all internal to the retired cells; after closure
 * nothing EXTDEFs the payload.  The public name stays the C name
 * (underscore law); zero undefineds predicted from the seat.
 *
 * THE FIRST-APPEARANCE LAW (readout 038, the Z precedent): -zCSEG53C
 * in the tuple mints a 0-len SEG53C/CODE segdef in every TU, and a
 * seat TU linked ahead of the T3 wave (RSP: the wave sits at the
 * zero-width stretch immediately before this TU; the T1/T2 waves +
 * DG38CBT/DG3CCDT rows follow) would move SEG53C's first link
 * appearance off SEG27B.OBJ - the boot-#1 ordinal-shift defect
 * class.  #pragma option -zC* reverts the code segment to _TEXT
 * (first appears at C0D.OBJ, RSP line 2; the 0-len _TEXT anchor
 * class is name-shared, ordinal-invisible).
 */

/* must precede the first real token (BC++ Programmer's Guide p.200) */
#pragma option -zC*

typedef unsigned char  BYTE;


char O53T25CZ[1025] = { 0 };        /* 1,025 zeros @0x38cc (the ZC1 seat) */
