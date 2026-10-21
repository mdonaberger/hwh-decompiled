/* DGDDE.CPP — ord-43 block-1 TU-A: the Theatrix-Net DDE init data (HH16-ONLY).
   UNLOCK links none of the DGD*.CPP TUs (whole-TU absence = the S1 twin law).
   Content measured from iso_extract/HH16.EXE ord 43 [0x00B8,0x01CA); the two
   far pointers are PTR32 fixup sites (file renders ff ff + 00 00, stype-3
   post-image records — dgroup-s1-2026-10-21.md §2). Link position: directly
   after C0WL's head contribution; renders 274 B (266 + 2x4). */
extern char dgDdePool1[];                       /* DGDDS.CPP, block 0x01CA */

static char dgDdeZero[266] = {0};             /* block 0x00B8..0x01C2, 266-B zero field */

static char far *dgDdeP1 = dgDdePool1 + 0x00B1; /* -> block 0x027B "Set-up allows ..."  */
static char far *dgDdeP2 = dgDdePool1 + 0x0367; /* -> block 0x0531 "If you have access ..." */
