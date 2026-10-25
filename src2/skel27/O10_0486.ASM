; O10_0486.ASM - MAIN16.DLL ord-10 cell [0x0486,0x078b) (773 B of 5666; seg 10 gid 0x1048, fn [0x0486,0x04bf) + the 456-B run [0x04bf,0x06a7) + fn [0x06a7,0x0743) + run [0x0743,0x078b)).
; Segment md5 56a9c9d3bca5e6f91792603be698a177. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 30: st2 x4, st3 x18, st5 x8; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C block in
; S27CUT-A/B.RSP directly after the wave-W1B block (after O54_0EA8.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG10C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0486 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w2a, org run 20261023-2235, lane WaveW2a.
; MINTS 004-st3-mint (fn=2, data=0, record-demand asserted):
;   @Op10_0486$qnv@0x0486, @Op10_06a7$qnv@0x06a7


        .286

        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_0f3c$qnv:FAR
        EXTRN   @Op34_0fa8$qnv:FAR
        EXTRN   @Op34_1486$qnv:FAR
        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op34_16ba$qnv:FAR

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

        PUBLIC  @Op10_0486$qnv, @Op10_06a7$qnv

@Op10_0486$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 0b4h, 000h     ; 0x0486 | st2@ (57,0x05ba) park @0x0487
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0493 st3@ (1,0x4106) EMITTED
        DB 056h, 057h, 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                    ; 0x0498 | st5@ (10,0x0478) park @0x049e; st2@ (10,0x0000) park @0x049b
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x04a0 st3@ (55,0x0) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 080h, 07fh, 03ch, 000h, 074h, 010h, 08bh, 046h, 0c0h, 036h; 0x04a5
        DB 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0c4h, 05eh; 0x04b3
        DB 006h, 026h, 0c6h, 047h, 03ch, 001h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 043h, 001h; 0x04c1
        DB 0c7h, 046h, 0cch, 006h, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 016h, 08dh, 046h; 0x04cf
        DB 0eeh, 050h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h, 0c4h; 0x04dd
        DB 008h, 01eh, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 048h, 000h, 074h, 005h, 0b8h, 0bah; 0x04eb
        DB 005h, 0ebh, 003h, 0b8h, 0beh, 005h, 050h, 016h, 08dh, 046h, 0deh, 050h            ; 0x04f9
        CALL   FAR PTR @Op34_0e42$qnv                                                        ; 0x0505 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 0c7h, 086h, 056h, 0ffh, 000h, 000h, 0c7h, 086h, 058h, 0ffh, 000h; 0x050a
        DB 000h, 0c7h, 086h, 05ah, 0ffh, 000h, 000h, 0c7h, 086h, 05ch, 0ffh, 0ffh, 0ffh, 0c7h; 0x0518
        DB 086h, 05eh, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 060h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 062h; 0x0526
        DB 0ffh, 000h, 000h, 0c7h, 086h, 064h, 0ffh, 009h, 000h, 0c7h, 086h, 066h, 0ffh, 000h; 0x0534
        DB 000h, 0c7h, 086h, 068h, 0ffh, 000h, 000h, 0c7h, 086h, 06ah, 0ffh, 000h, 000h, 0c7h; 0x0542
        DB 086h, 06ch, 0ffh, 000h, 000h, 0c7h, 086h, 072h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 076h; 0x0550
        DB 0ffh, 001h, 000h, 0c7h, 086h, 070h, 0ffh, 0ffh, 0ffh, 0c7h, 086h, 074h, 0ffh, 001h; 0x055e
        DB 000h, 0c7h, 086h, 06eh, 0ffh, 000h, 000h, 01eh, 068h, 0cdh, 005h, 016h, 08dh, 086h; 0x056c
        DB 056h, 0ffh, 050h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 038h, 001h, 083h, 0c4h; 0x057a
        DB 008h, 0c7h, 086h, 06eh, 0ffh, 001h, 000h, 0c7h, 086h, 064h, 0ffh, 00eh, 000h, 08dh; 0x0588
        DB 0b6h, 056h, 0ffh, 08ch, 0d0h, 08dh, 0beh, 078h, 0ffh, 016h, 007h, 01eh, 08eh, 0d8h; 0x0596
        DB 0fch, 0b9h, 011h, 000h, 0f3h, 0a5h, 01fh, 0c7h, 046h, 086h, 00bh, 000h, 08dh, 0b6h; 0x05a4
        DB 078h, 0ffh, 08ch, 0d0h, 08dh, 07eh, 09ah, 016h, 007h, 01eh, 08eh, 0d8h, 0fch, 0b9h; 0x05b2
        DB 011h, 000h, 0f3h, 0a5h, 01fh, 0c7h, 046h, 0a8h, 00eh, 000h, 066h, 0c7h, 086h, 04ah; 0x05c0
        DB 0ffh, 001h, 000h, 000h, 000h, 066h, 08bh, 046h, 0f2h, 066h, 048h, 066h, 089h, 086h; 0x05ce
        DB 04eh, 0ffh, 066h, 08bh, 046h, 0e2h, 066h, 089h, 086h, 052h, 0ffh, 016h, 08dh, 046h; 0x05dc
        DB 0deh, 050h, 016h, 08dh, 046h, 0eeh, 050h                                          ; 0x05ea
        CALL   FAR PTR @Op34_1486$qnv                                                        ; 0x05f1 st3@ (34,0x1486) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 0f6h, 066h, 089h, 046h, 0bch, 066h, 06ah, 003h; 0x05f6
        DB 016h, 08dh, 086h, 04ah, 0ffh, 050h, 016h, 08dh, 086h, 056h, 0ffh, 050h, 0ffh, 076h; 0x0604
        DB 0beh, 0ffh, 076h, 0bch, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h; 0x0612
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 008h, 083h, 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c6h; 0x0620
        DB 047h, 03ch, 000h, 06ah, 002h, 016h, 08dh, 046h, 0deh, 050h                        ; 0x062e
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0638 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                        ; 0x063d
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x0647 st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 08bh, 046h, 0c0h, 036h, 0a3h, 014h, 000h, 05fh, 05eh, 08dh, 066h; 0x064c
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h; 0x065a | st3@ (4,0x2908) park @0x065f
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h; 0x0668 | st3@ (4,0x294a) park @0x066d
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h; 0x0676 | st3@ (4,0x294a) park @0x067b
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h; 0x0684
        DB 000h, 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh; 0x0692 | st5@ (10,0x065f) park @0x0695; st5@ (10,0x066d) park @0x069d
        DB 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh                                         ; 0x06a0 | st5@ (10,0x067b) park @0x06a5; st2@ (57,0x05ba) park @0x06a8
@Op10_06a7$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech                                         ; 0x06a7
        DB 01eh, 08eh, 0d8h, 0b8h, 02eh, 000h                                                ; 0x06ae | st2@ (10,0x0000) park @0x06ba
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x06b4 st3@ (1,0x4106) EMITTED
        DB 0b8h, 0ffh, 0ffh, 0bbh, 0ffh, 0ffh                                                ; 0x06b9 | st5@ (10,0x0689) park @0x06bd; st2@ (10,0x0000) park @0x06ba
        CALL   FAR PTR @Op55_0000$qnv                                                        ; 0x06bf st3@ (55,0x0) EMITTED
        DB 0c7h, 046h, 0dch, 006h, 000h, 0c4h, 05eh, 00ah, 026h, 08bh, 047h, 044h, 005h, 019h; 0x06c4
        DB 000h, 026h, 0ffh, 077h, 046h, 050h, 016h, 08dh, 046h, 0eeh, 050h                  ; 0x06d2
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x06dd st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 016h, 08dh, 046h, 0eeh, 050h                                   ; 0x06e2
        CALL   FAR PTR @Op34_16ba$qnv                                                       ; 0x06ea st3@ (34,0x16ba) EMITTED
        DB 083h, 0c4h, 004h, 0c7h, 046h, 0dch, 00eh, 000h, 016h, 08dh, 046h, 0eeh, 050h, 0ffh; 0x06ef
        DB 076h, 008h, 0ffh, 076h, 006h                                                     ; 0x06fd
        CALL   FAR PTR @Op34_0fa8$qnv                                                        ; 0x0702 st3@ (34,0xfa8) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 056h, 008h, 08bh, 046h, 006h, 0c7h, 046h, 0dch, 016h, 000h; 0x0707
        DB 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h                              ; 0x0715
        CALL   FAR PTR @Op34_0f3c$qnv                                                        ; 0x071e st3@ (34,0xf3c) EMITTED
        DB 083h, 0c4h, 006h, 0c7h, 046h, 0dch, 00eh, 000h, 083h, 046h, 0eah, 004h, 083h, 056h; 0x0723
        DB 0ech, 000h, 08bh, 046h, 0d0h, 036h, 0a3h, 014h, 000h, 058h, 05ah, 08dh, 066h, 0feh; 0x0731
        DB 01fh, 05dh, 04dh, 0cbh, 0ffh, 0ffh, 000h, 000h, 004h, 000h, 0eeh, 0ffh, 000h, 000h; 0x073f | st3@ (4,0x2908) park @0x0743
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 094h, 000h, 006h, 000h, 000h, 000h; 0x074d | st3@ (4,0x294a) park @0x0751
        DB 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0b4h, 000h, 006h, 000h, 000h, 000h; 0x075b | st3@ (4,0x294a) park @0x075f
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h; 0x0769
        DB 000h, 000h, 0ffh, 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h; 0x0777 | st5@ (10,0x0743) park @0x0779; st5@ (10,0x0751) park @0x0781
        DB 005h, 000h, 004h, 000h, 0ffh, 0ffh                                                ; 0x0785 | st5@ (10,0x075f) park @0x0789

SEG10C  ENDS
        END
