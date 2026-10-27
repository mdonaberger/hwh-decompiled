/*
 * O53T32Z.C - MAIN16.DLL ord-53 band-ladder TU-Z (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder).  The DGROUP
 * SEAT OWNER for the 3cfc anchor: "Times",0,0,0 = the 8-B payload
 * [0x3cfc,0x3d04) of MAIN16.DLL ord 57 (iso bytes 54 69 6d 65 73 00
 * 00 00; today carried verbatim inside DG3CCDT.ASM's sTimes3CFC
 * slice).  Tuple -zR_DATA: the initialized static lands in DGROUP
 * _DATA; the TU has no code, hence no -WD prologue.
 *
 * THE SEAT LAW (measured, 009 ticket census): all eight ->57:3cfc
 * prologue rows of the band (f1/f2/f3/f4 prologues across O53T32A/B/C
 * + the 19B9 cell's four) are the -WD prologue DS-load fixups of
 * code TUs whose own _DATA is 0-LEN (the TU48/SUBALLOC anchor
 * class); their common fixup target resolves to the FIRST NON-EMPTY
 * _DATA contribution in the DGROUP stream = this payload at 0x3cfc.
 * The public sTimes3CFC stays demanded by 25 live o54 EXTDEFs
 * (DG3CCDT header census) - the PUBDEF spelling (underscore law) re-binds at the CEO wiring round.
 *
 * WIRING (CEO tranche, documented not applied): this TU slots in
 * S27CUT-A.RSP adjacent to the O53T32* code TUs so the _DATA stream
 * runs ...DG3CCDT-pre-Times | O53T32Z Times | 0-len code-TU _DATAs
 * ...; the sTimes3CFC slice retires from DG3CCDT.ASM same-slot
 * (its 'TITLE: ' head [0x3ccd,0x3cfc) and aData3D04 tail
 * [0x3d04,0x3d28) stay staged until their own BCC owners land).
 */

typedef unsigned char  BYTE;


char sTimes3CFC[] = "Times\0\0";    /* 8 B: 'Times',0,0,0 @0x3cfc */
