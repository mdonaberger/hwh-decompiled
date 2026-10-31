; O8_030D.ASM - MAIN16.DLL ord-8 cell [0x030d,0x0691) (900 B of 9192; seg 8 gid 0x1038, run [0x030d,0x0691) - BYTE at the odd seam).
; Segment md5 3e49b65f8d6b0e534a71e5f2c45879f4. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 82: st3 x49, st5 x33; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op8_ rows in any
; skel27 cell; the landed inbound demand is 197
; records from 27 LANDED sources (by-st st2 87 / st3 68 / st5 42;
; distinct target offsets 47; top 0x1a05 x50, 0x1bf3 x34, 0x19d1 x26, 0x1bbf x18) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O8_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; the
; SEG08C block then the SEG04C block as the wave-W4A group AFTER
; the wave-W3E group (uniform cost-rank order: ord 8 rank 42, then
; ord 4 rank 44; after the W1/W2/W3A/W3B/W3C/W3D/W3E groups - all
; between the wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27A.ASM's SEG08C/SEG04C stub
; bytes retire (empty SEGDEFs retained - the stub-byte retirement
; law).  See src2/target/w4a-manifest.md for the full
; choreography, census reconciliation, and the hub verdicts.
; BYTE SEGDEF (start 0x030d ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-wave-w4a, org run 20261024-0401, lane WaveW4a.

        .286

SEG08C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG08C

        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x030d | st3@ (4,0x2908) park @0x030d
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x031b | st3@ (8,0x1a20) park @0x0325; st3@ (4,0x2908) park @0x031b
        DB 087h, 020h, 0eah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0329 | st3@ (8,0x1a20) park @0x0333
        DB 08fh, 040h, 0e6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0337 | st3@ (4,0x2908) park @0x0341
        DB 004h, 000h, 0d6h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0345 | st3@ (4,0x2908) park @0x034f
        DB 004h, 000h, 0d6h, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0d2h, 0ffh ; 0x0353 | st3@ (8,0x1a37) park @0x0359
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0c2h, 0ffh ; 0x0361 | st3@ (4,0x2908) park @0x0367
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0c2h, 0ffh ; 0x036f | st3@ (4,0x2908) park @0x0375
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0beh, 0ffh, 000h, 000h, 000h, 000h ; 0x037d | st3@ (8,0x1a52) park @0x037f
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0aeh, 0ffh, 000h, 000h, 000h, 000h ; 0x038b | st3@ (4,0x2908) park @0x038d
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0aeh, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x0399 | st3@ (8,0x1a69) park @0x03a5; st3@ (4,0x2908) park @0x039b
        DB 000h, 000h, 087h, 020h, 0aah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x03a7 | st3@ (4,0x2908) park @0x03b3
        DB 000h, 000h, 004h, 000h, 09ah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x03b5 | st3@ (4,0x2908) park @0x03c1
        DB 000h, 000h, 004h, 000h, 09ah, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h ; 0x03c3 | st3@ (8,0x1a81) park @0x03cb
        DB 096h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x03d1 | st3@ (4,0x2908) park @0x03d9
        DB 086h, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x03df | st3@ (4,0x2908) park @0x03e7
        DB 086h, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 082h, 0ffh, 000h, 000h ; 0x03ed | st3@ (8,0x1a97) park @0x03f1
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 072h, 0ffh, 000h, 000h ; 0x03fb | st3@ (4,0x2908) park @0x03ff
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 072h, 0ffh, 000h, 000h ; 0x0409 | st3@ (4,0x2908) park @0x040d
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 06eh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0417 | st3@ (8,0x1aad) park @0x0417
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 05eh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0425 | st3@ (4,0x2908) park @0x0425
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 05eh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0433 | st3@ (8,0x1ac3) park @0x043d; st3@ (4,0x2908) park @0x0433
        DB 087h, 020h, 05ah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0441 | st3@ (4,0x2908) park @0x044b
        DB 004h, 000h, 04ah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x044f | st3@ (4,0x2908) park @0x0459
        DB 004h, 000h, 04ah, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 046h, 0ffh ; 0x045d | st3@ (8,0x1ac3) park @0x0463
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 036h, 0ffh ; 0x046b | st3@ (4,0x2908) park @0x0471
        DB 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 036h, 0ffh ; 0x0479 | st3@ (4,0x2908) park @0x047f
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 032h, 0ffh, 000h, 000h, 000h, 000h ; 0x0487 | st3@ (8,0x1ad9) park @0x0489
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 022h, 0ffh, 000h, 000h, 000h, 000h ; 0x0495 | st3@ (4,0x2908) park @0x0497
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 022h, 0ffh, 000h, 000h, 0ffh, 0ffh ; 0x04a3 | st3@ (8,0x1aee) park @0x04af; st3@ (4,0x2908) park @0x04a5
        DB 000h, 000h, 087h, 020h, 01eh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x04b1 | st3@ (4,0x2908) park @0x04bd
        DB 000h, 000h, 004h, 000h, 00eh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x04bf | st3@ (4,0x2908) park @0x04cb
        DB 000h, 000h, 004h, 000h, 00eh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h ; 0x04cd | st3@ (8,0x1b05) park @0x04d5
        DB 00ah, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x04db | st3@ (4,0x2908) park @0x04e3
        DB 0fah, 0feh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h ; 0x04e9 | st3@ (4,0x2908) park @0x04f1
        DB 0fah, 0feh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0f6h, 0feh, 000h, 000h ; 0x04f7 | st3@ (8,0x1b1b) park @0x04fb
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0e6h, 0feh, 000h, 000h ; 0x0505 | st3@ (4,0x2908) park @0x0509
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0e6h, 0feh, 000h, 000h ; 0x0513 | st3@ (4,0x2908) park @0x0517
        DB 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0e2h, 0feh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0521 | st3@ (8,0x1b30) park @0x0521
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0d2h, 0feh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x052f | st3@ (4,0x2908) park @0x052f
        DB 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0d2h, 0feh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x053d | st3@ (8,0x1b47) park @0x0547; st3@ (4,0x2908) park @0x053d
        DB 087h, 020h, 0ceh, 0feh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x054b | st3@ (4,0x2908) park @0x0555
        DB 004h, 000h, 0beh, 0feh, 000h, 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0559 | st3@ (4,0x2908) park @0x0563
        DB 004h, 000h, 0beh, 0feh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 087h, 020h, 0bah, 0feh ; 0x0567 | st3@ (8,0x1b62) park @0x056d
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 09ch, 0feh, 000h, 000h ; 0x0575
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0583 | st5@ (8,0x031b) park @0x058f; st5@ (8,0x030d) park @0x0587
        DB 006h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 016h, 000h, 005h, 000h, 004h, 000h ; 0x0591
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 026h, 000h, 005h, 000h ; 0x059f | st5@ (8,0x0341) park @0x05a7; st5@ (8,0x0333) park @0x059f
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 036h, 000h ; 0x05ad | st5@ (8,0x0367) park @0x05b7; st5@ (8,0x034f) park @0x05af
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x05bb | st5@ (8,0x038d) park @0x05c7; st5@ (8,0x0375) park @0x05bf
        DB 046h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x05c9 | st5@ (8,0x039b) park @0x05cf
        DB 0ffh, 0ffh, 056h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x05d7 | st5@ (8,0x03c1) park @0x05df; st5@ (8,0x03b3) park @0x05d7
        DB 000h, 000h, 0ffh, 0ffh, 066h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x05e5 | st5@ (8,0x03e7) park @0x05ef; st5@ (8,0x03d9) park @0x05e7
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 076h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x05f3 | st5@ (8,0x040d) park @0x05ff; st5@ (8,0x03ff) park @0x05f7
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 086h, 000h, 005h, 000h, 000h, 000h ; 0x0601 | st5@ (8,0x0425) park @0x0607
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 096h, 000h, 005h, 000h ; 0x060f | st5@ (8,0x044b) park @0x0617; st5@ (8,0x0433) park @0x060f
        DB 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0a6h, 000h ; 0x061d | st5@ (8,0x0471) park @0x0627; st5@ (8,0x0459) park @0x061f
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x062b | st5@ (8,0x0497) park @0x0637; st5@ (8,0x047f) park @0x062f
        DB 0b6h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x0639 | st5@ (8,0x04a5) park @0x063f
        DB 0ffh, 0ffh, 0c6h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h ; 0x0647 | st5@ (8,0x04cb) park @0x064f; st5@ (8,0x04bd) park @0x0647
        DB 000h, 000h, 0ffh, 0ffh, 0d6h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; 0x0655 | st5@ (8,0x04f1) park @0x065f; st5@ (8,0x04e3) park @0x0657
        DB 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0e6h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh ; 0x0663 | st5@ (8,0x0517) park @0x066f; st5@ (8,0x0509) park @0x0667
        DB 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 0f6h, 000h, 005h, 000h, 000h, 000h ; 0x0671 | st5@ (8,0x052f) park @0x0677
        DB 0ffh, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh, 0ffh, 006h, 001h, 005h, 000h ; 0x067f | st5@ (8,0x0555) park @0x0687; st5@ (8,0x053d) park @0x067f
        DB 000h, 000h, 0ffh, 0ffh                          ; 0x068d | st5@ (8,0x0563) park @0x068f

SEG08C  ENDS
        END
