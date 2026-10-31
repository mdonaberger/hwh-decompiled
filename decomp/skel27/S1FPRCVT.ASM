; S1FPRCVT.ASM - MAIN16.DLL ord-1 spine _TEXT lane-3 cell [0x0252,0x0424) (466 B).
; realcvt2 member replacement (MATHWL.LIB realcvt2.cas = REALCVT2.CAS, TrimTrailing +
; __realcvt/__turboCvt + the 5-B vtable-filler stub). The lib member drifts 3 B vs the
; shipped band (register-encoding 67->77 @0x26d, 66->76 @0x393 + @0x3d0 - the 4.51-era
; lib build vs the 1995 RTL8 source revision), so the cell is DB-verbatim from the
; target; the member carries ZERO FP-patch hints (0 records - nothing lost).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-fp-convert; session 26 ticket
; 001-s1-fpconv. LINK ORDER LAW: rides AFTER the S1FPLDTR.OBJ member, BEFORE
; S1FPSCAN.OBJ (band order = the target's lib-pull order; word-align pads at odd
; member ends are TLINK-emitted from the members' own WORD SEGDEFs - the 0xadb/0xb1b/
; 0xc1b/0xd13 seams - never hand-planted).
; TILE: DB-verbatim (the two member fixup sites bake the target-resolved constants:
; 0x0280 = the __RealCvtVector/_CVTSEG dispatch word, 0x02d8 = the locale word - both
; DGROUP offsets pinned by the closed DGROUP corridor). ONE ABSOLUTE pub
; (the member's own PUBDEF: __turboCvt = abs 0:0 - the __RealCvtVector island's
; pre-bound offset half; the selector halves ride lane 9's records). The ONE
; EXTRN = the 005 modref-order __FPMATH pull (see below; EXTDEF-only, no fixup).
; FN SEAMS: TrimTrailing 0x0252, __realcvt(__turboCvt body) 0x0276, stub 0x041f;
; lane ends 0x0424.
; GATE: python3 src2/tools/s1fp_census.py --band iso_extract/MAIN16.DLL MATHWL.LIB
; (post-cutover: same against the built DLL - drift must be 0).
; 005-wire-finish MODREF-ORDER PULL (2026-10-23, applied for lane 001 /
; CEO spec in readout 001-seg1-finish sec.E3): the bare, unreferenced
; EXTRN __FPMATH below is the WIN87EM __FPMATH pull - it must precede
; the first USER pull (S1CTYPE's MESSAGEBOX) so TLINK renders the
; modref table [KERNEL,'',USER] = the manifest R6 order and the four
; MESSAGEBOX import records (0x3680/0x3689/0x36c1/0x36cf) cite modref 3.
; Mechanism boot-proven, not inferred: an unreferenced EXTDEF resolves
; at scan time (this link's own FIDRQQ set - S1FPLDTR's bare FIDRQQ
; resolves from S1FPINI2 in the 18:58 green link; the _fpinit_half
; law, s1fp_census.py extract_fpinit docstring: "the pull is what
; creates the modref/imptab entry"); TLINK dedupes the modref on the
; import identity, so S1EXITC's 0x4fef row and S1FPINI2's references
; reuse this modref. Position: RSP line 3 - AFTER C0D.OBJ (whose
; LOCALINIT EXTDEF creates KERNEL first) and BEFORE S1CTYPE.OBJ.
; ZERO SEGMENT BYTES: an EXTDEF-only edit - the _TEXT LEDATA image of
; S1FPRCVT.OBJ stays byte-identical (the band_gate_cli realcvt2 span
; gates from this staged image; drift must stay 0). LINK-A-ONLY:
; S27CUT-B.RSP never references this module (CEO note: link B's
; modref order is untouched by this fix).

        .286

        EXTRN   __FPMATH:FAR

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

__turboCvt equ 0                 ;member PUBDEF: abs 0:0 (see header)
        public __turboCvt
        DB 55h,8bh,0ech,0b0h,5fh,22h,0c2h,3ch,47h,75h,00eh,26h,80h,7fh,0ffh,30h          ; 0x0252
        DB 75h,007h,4bh,3bh,0d9h,77h,0f4h,0ebh,007h,26h,38h,77h,0ffh,75h,001h,4bh          ; 0x0262
        DB 0ebh,000h,5dh,0c3h,55h,8bh,0ech,83h,0ech,32h,56h,57h,0c4h,1eh,88h,48h          ; 0x0272
        DB 26h,8ah,007h,88h,46h,0fbh,006h,8bh,46h,00eh,3dh,28h,000h,76h,006h,0b8h          ; 0x0282
        DB 28h,000h,89h,46h,00eh,89h,46h,0fch,8ah,56h,008h,80h,0e2h,0dfh,80h,0fah          ; 0x0292
        DB 46h,75h,00bh,0f7h,0d8h,7eh,10h,2bh,0c0h,89h,46h,00eh,0ebh,009h,00bh,0c0h          ; 0x02a2
        DB 7fh,005h,0b8h,001h,000h,0ebh,009h,80h,0fah,45h,75h,004h,40h,0ffh,46h,00eh          ; 0x02b2
        DB 0ffh,76h,12h,0ffh,76h,10h,50h,16h,8dh,5eh,0feh,53h,16h,8dh,76h,0ceh          ; 0x02c2
        DB 56h,8bh,46h,004h,50h,0e8h,0ech,004h,93h,0c4h,7eh,00ah,0fch,81h,0fbh,0ffh          ; 0x02d2
        DB 7fh,74h,008h,81h,0fbh,0feh,7fh,74h,15h,0ebh,25h,0b8h,2bh,49h,83h,7eh          ; 0x02e2
        DB 0feh,000h,74h,002h,40h,40h,0abh,0b8h,4eh,46h,0abh,0e9h,13h,001h,0b8h,2bh          ; 0x02f2
        DB 4eh,83h,7eh,0feh,000h,74h,002h,40h,40h,0abh,0b0h,41h,0abh,0e9h,001h,001h          ; 0x0302
        DB 80h,7eh,0feh,000h,74h,003h,0b0h,2dh,0aah,8ah,56h,008h,80h,0e2h,5fh,80h          ; 0x0312
        DB 0fah,46h,74h,16h,80h,0fah,45h,74h,79h,83h,0fbh,0fdh,7ch,74h,8bh,46h          ; 0x0322
        DB 00eh,00bh,0c0h,75h,001h,40h,3bh,0d8h,7fh,68h,83h,0fbh,28h,7fh,63h,00bh          ; 0x0332
        DB 0dbh,7fh,11h,8ah,66h,0fbh,0b0h,30h,0abh,0b9h,001h,000h,74h,009h,0b0h,30h          ; 0x0342
        DB 0aah,43h,75h,0fch,0b9h,000h,000h,36h,0ach,00ah,0c0h,74h,00bh,0aah,4bh,75h          ; 0x0352
        DB 0f6h,8ah,46h,0fbh,0aah,41h,0ebh,0efh,8bh,46h,00eh,003h,4eh,0fch,3bh,0c1h          ; 0x0362
        DB 76h,00dh,2bh,0c1h,8bh,0c8h,003h,0d8h,0b0h,30h,0f3h,0aah,4bh,74h,19h,4bh          ; 0x0372
        DB 74h,16h,80h,7eh,006h,000h,75h,10h,8ah,56h,008h,8bh,4eh,00ah,87h,0dfh          ; 0x0382
        DB 8ah,76h,0fbh,0e8h,0bah,0feh,87h,0fbh,3bh,7eh,00ah,75h,003h,0b0h,30h,0aah          ; 0x0392
        DB 0ebh,6fh,36h,0adh,0aah,8ah,46h,0fbh,00ah,0e4h,75h,009h,80h,7eh,006h,000h          ; 0x03a2
        DB 74h,23h,0aah,0ebh,20h,0aah,8ah,0c4h,0aah,36h,0ach,00ah,0c0h,75h,0f9h,80h          ; 0x03b2
        DB 7eh,006h,000h,75h,10h,8ah,56h,008h,8bh,4eh,00ah,87h,0dfh,8ah,76h,0fbh          ; 0x03c2
        DB 0e8h,7dh,0feh,87h,0fbh,0b0h,20h,22h,46h,008h,00ch,45h,0aah,0b8h,2bh,2dh          ; 0x03d2
        DB 4bh,7dh,004h,86h,0c4h,0f7h,0dbh,0aah,93h,0b9h,30h,30h,3dh,63h,000h,76h          ; 0x03e2
        DB 19h,3dh,0e7h,003h,76h,00ah,99h,0bbh,0e8h,003h,0f7h,0f3h,002h,0c1h,0aah,92h          ; 0x03f2
        DB 0b3h,64h,0f6h,0f3h,002h,0c1h,0aah,86h,0c4h,98h,0b3h,00ah,0f6h,0f3h,003h,0c1h          ; 0x0402
        DB 0abh,32h,0c0h,0aah,007h,0ebh,000h,5fh,5eh,0c9h,0c2h,10h,000h,55h,8bh,0ech          ; 0x0412
        DB 5dh,0c3h          ; 0x0422
_TEXT   ENDS
        END
