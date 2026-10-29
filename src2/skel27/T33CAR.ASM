; T33CAR.ASM - MAIN16.DLL ord-53 T3-wave CARVE stem: the O53_06FB cell's
; fn4 slice [0x074b,0x081b) (208 B) as TASM DB-verbatim. T3 stem O53T333C
; RETIRED to this cell form (org run 20261027-1100, boot-4 adjudication):
; BCC 4.0 renders the frame-4 prologue epilogue as pop cx x2 where the
; vendor bytes are the lea sp,[bp-2] unwind (`8d 66 fe`) - the MTC0C6A
; precedent (MTC0C6AT header: "target lea sp,[bp-2] vs the render's pop
; cx / pop cx"); T3FixB readout 057 iteration-2 (BYTE[4], the unpoppable-
; local law) reproduced 59 59 at boot-4 = the readout's own falsifier
; FIRED: no C species remains at frame 4. The MTC0C6AT route lands.
;
; FORM: the cell twin src2/skel27/O53_06FB.ASM rows 64-87 verbatim (the
; obj_gate 0-drift iso-anchored byte truth): DB-verbatim bytes, the 28-B
; fn4 head at 0x074b, st2 (57,0x38cc) park RAW at 0x074c (G2 record-debt
; ledger; the anchor row stays target-only per the 035 park class), 5
; EMITTED far-call/DD fixups site-for-site vs the target NE PTR set
; (0x0767/0x0791/0x07b4/0x07d9/0x07f5). BYTE align = the odd-start law
; (the cell twin SEG53C BYTE PUBLIC 'CODE').
;
; PUBLICS: NONE in-slice (the cell twin publishes no 0x074b symbol; the
; next cell label is @Op53_081b$qnv, the 333D stem's own PUBDEF).
; Wave consumption: the 025C-region DDs reference 53:0x074b-region bytes
; via _Op53_* C-spelled demands bound by the landed owner-cell label
; mints (049-mint-wiring 44 (b) rows, 056 census) - none demand this
; slice's interior, so no mint rides this file.
;
; RETIRED: O53T333C.C stays in skel27/ as the derivation record (the
; EC1354.CPP precedent); its CMPW8_3C.RSP tuple stays (the compile rig
; keeps the OBJ green as the record); the wave RSP slot 333C is THIS
; OBJ (T33CAR.OBJ), same seat, iso order 333B -> T33CAR -> 333D.
; GATE: python3 src2/skel27/obj_gate.py --asm T33CAR.ASM=0x74b-0x81b
; (CEO wiring round 2026-10-27; lane T3FixB 057 sec.1 = the byte model).

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op34_0e42$qnv:FAR
        EXTRN   @Op34_10a6$qnv:FAR
        EXTRN   @Op44_2c2b$qnv:FAR
        EXTRN   @Op52_025c$qnv:FAR
        EXTRN   SCOPY@:FAR

SEG53C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG53C

; ---- fn4 [0x074b,0x081b) - the cell-twin rows 64-87 verbatim ----
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h  ; 0x0743 tail | fn4 head 0x074b | st2@ (57,0x38cc) park @0x074c
        DB      0b8h, 004h, 000h, 09ah                                  ; 0x074f
        DD      FAR PTR @Op1_4106$qnv                                   ; 0x0759 EMITTED (m16tail) -> (1,0x4106)
        DB      066h, 083h, 07eh, 006h, 000h, 075h, 016h, 06ah, 04bh, 09ah ; 0x075d
        DD      FAR PTR @Op1_402a$qnv                                   ; 0x0767 EMITTED (m16tail) -> (1,0x402a)
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 00fh, 084h, 08eh ; 0x076b
        DB 000h, 066h, 0ffh, 076h, 012h, 066h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0779
        DB 00ah, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h   ; 0x0787
        CALL   FAR PTR @Op52_025c$qnv                                   ; 0x0791 st3@ (52,0x25c) EMITTED
        DB 083h, 0c4h, 014h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h ; 0x0796 | st2@ (53,0x08d7) park @0x07a0
        DB 007h, 0dfh, 008h, 066h, 06ah, 000h, 08bh, 046h, 006h, 005h, 019h, 000h, 0ffh, 076h ; 0x07a4
        DB 008h, 050h                                                   ; 0x07b2
        CALL   FAR PTR @Op34_0e42$qnv                                   ; 0x07b4 st3@ (34,0xe42) EMITTED
        DB 083h, 0c4h, 008h, 066h, 08bh, 046h, 016h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah ; 0x07b9
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 08bh, 046h, 006h, 005h, 019h, 000h ; 0x07c7
        DB 0ffh, 076h, 008h, 050h                                       ; 0x07d5
        CALL   FAR PTR @Op34_10a6$qnv                                   ; 0x07d9 st3@ (34,0x10a6) EMITTED
        DB 083h, 0c4h, 008h, 08bh, 046h, 006h, 005h, 029h, 000h, 0ffh, 076h, 008h, 050h, 0ffh ; 0x07de
        DB      076h, 01Ch, 0FFh, 076h, 01Ah, 0B9h, 022h, 000h, 09Ah    ; 0x07ec
        DD      FAR PTR SCOPY@                                          ; 0x07f5 EMITTED (m16tail) -> (1,0x47c9)
        DB      090h                                                    ; 0x07f9
        DB 00eh, 0e8h, 0c1h, 000h, 066h, 098h, 0c4h, 05eh, 006h, 066h, 026h, 089h, 047h, 010h ; 0x07fa
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 08dh, 066h ; 0x0808
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                                 ; 0x0816 | epilogue lea sp,[bp-2] = THE carve reason

SEG53C  ENDS
        END
