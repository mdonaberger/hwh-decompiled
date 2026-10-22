/* DGDDE.CPP — ord-43 block-1 TU-A: the Theatrix-Net DDE init data (HH16-ONLY).
   UNLOCK links none of the DGD*.CPP TUs (whole-TU absence = the S1 twin law).
   Content measured from iso_extract/HH16.EXE ord 43 [0x00B8,0x01CA); the two
   far pointers are PTR32 fixup sites (file renders ff ff + 00 00, stype-3
   post-image records — dgroup-s1-2026-10-21.md §2). Link position: directly
   after C0W's CodeGuard block; renders 272 B (264 + 2x4).
   BOOT-1..4 ANATOMY (EHMach, 2026-10-21): the C0W is the RTL 8.0 (BCRTL8)
   drop — boot-3 linked it and its _TEXT head came out BYTE-IDENTICAL to the
   target's ord 1 (jmp/CGINITCB/dw 0x00B8 at [0,0x0C)). Its _DATA ends with
   CGFail dw at [0x00B8,0x00BA) (the ord-1 signature word pins it). The zero
   field is therefore [0x00BA,0x01C2) = 264 B — the staged 266 double-counted
   CGFail's 2 B. Static {0} form is proven to render in _DATA (boot-1/2 map:
   dgDdeZero at DGROUP 0x0076/0x00BA). */
extern char dgDdePool1[];                       /* DGDDS.CPP, block 0x01CA */

static char dgDdeZero[264] = {0};             /* block 0x00BA..0x01C2, 264-B zero field */

static char far *dgDdeP1 = dgDdePool1 + 0x00B1; /* -> block 0x027B "Set-up allows ..."  */
static char far *dgDdeP2 = dgDdePool1 + 0x0367; /* -> block 0x0531 "If you have access ..." */

/* ---------------------------------------------------------------------------
   BSS (dgd-author-2026-10-21): the Delta-298 Theatrix DDE buffer cluster.

   LAW (tool-printed, all three EXEs): the C0W BSS-clear loop pins each twin's
   _BSS segment.  At ord1 0x0047 every image renders
   `33 c0 1e 07 bf <BeginBSS> b9 <EndBSS> 2b cf fc f3 aa`:
      HH16    bf b6 4e / b9 d2 8e  -> _BSS [0x4EB6,0x8ED2)  = 16,412 B
      UNLOCK  bf c8 46 / b9 ba 85  -> _BSS [0x46C8,0x85BA)  = 16,114 B
      DGH16   bf c8 10 / b9 64 11  -> _BSS [0x10C8,0x1164)  (boot-4 MAP row)
   Delta = 298 B, ALL of it inside [0x4EB6,0x4FE0):
      BSS+0  0x4EB6  2 B  head cell (BeginBSS anchor; "seg-1/seg-2
                     neighborhood descriptor" of the readout)
      BSS+2  0x4EB8  296 B  the unreferenced DDE buffer cluster
      0x4FE0        first POST-cluster cell (the counter; pairs U 0x46C8 at
                     shift 2328 = 2030 _DATA-delta + 298) -- owned by the NEXT
                     app BSS contributor, NOT by this TU.
   Corrections this law forces vs dgroup-link-2026-10-21.md par.4:
      - the "lead pair [0x4EB4,0x4EB6)" is _DATA (BeginBSS = 0x4EB6 proves the
        _DATA/_BSS boundary); the H-only 2 B are [0x4EB6,0x4EB8);
      - the ladder's "one same-site pair at 2030 H 0x4EB6 <-> U 0x46C8" is the
        C0W BeginBSS CODE sites, not a shared cell;
      - DGD* _BSS rows total 298 B (2 + 296), closing ticket test (a); zero
        fixup sites (both statics are uninitialized -> pure _BSS).
   Position: this OBJ is the first app-TU BSS contributor (DGMAIN.C carries
   zero data), so dgDdeHead lands at BSS+0 = 0x4EB6 and the C0W clear loop
   zeroes the whole cluster at startup.  Declaration order pins head->buf. */

static char dgDdeHead[2];                     /* BSS+0   0x4EB6..0x4EB8 */
static char dgDdeBuf[296];                    /* BSS+2   0x4EB8..0x4FE0 */
