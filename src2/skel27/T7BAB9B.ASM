; T7BAB9B.ASM - MAIN16.DLL ord-28 cell [0x07ba,0x0b9b) (993 B of 5,060; seg 28 gid 0x10d8, the sprite/wave-list segment). The FD07BA render zone: replaces the BCC FD07BA.CPP compile (986 B) + SEG28PAD (+2) with the byte-exact tile - the chain law head4 0x7ba + 993 = 0xb9b (the tail-four wire point; SEG28PAD retires).
; SINGLE-BINARY (MAIN16.DLL only). WORD SEGDEF (0x7ba even; the TLINK pad law - no pad, chain arrives even).
; TILE: DB-verbatim from the target image; 4 st3 conversions EMITTED (fixpar2; 001-r1 reverted the fifth): 0x08da/0x09ce/0x0afc -> (55,0x0000) and 0x0a21 -> (55,0x18c9) cross-seg call FAR PTR (T0000E8 boot-proven form). The 0x07e6 -> (28,0x0b9b) same-seg rebind REVERTED 001-r1: the frame-0 (db 9Ah + DD FAR PTR) boot assertion FAILED - TLINK rewrote 9a ff ff 00 00 -> 90 0e e8 rel16 and dropped the record exactly as with the frame-5 form; the rewrite keys on the 9a opcode itself (law L8). The row is back to the literal 9a ff ff 00 00; the record is re-filed on the G2 ledger.
; DEBT CLASSES (52 rows stay RAW): st3 -> (1,*)x9, (4,*)x7 TD pool, (8,*)x4, (21,*)x2, (34,*)x6 EXT27A-stub homes (value-mismatch class), (54,*)x1; st2 -> (57,0x1fe4) EH anchors x5, (28,0x0cc6)/(28,0x055e) self OFFSET x7, (8,*)x2; st5 PTR32 x11 armed-entry/vtable slots. The fixpar program converts these as their bands land (G2 ledger).
; WIRING (lane 002, prepared): stage this cell; S27CUT-A.RSP replaces the FD07BA.OBJ+SEG28PAD.OBJ lines; S27CUT-B.RSP gains band+tail between T55E7BA and SEG27B. Ticket 001-task-fixpar2, org run 20261023-0906.

        .286

        EXTRN   @Op55_0000$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG28C

        DB 0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h,033h,0c0h,09ah,0ffh,0ffh,000h          ; 0x07ba
        DB 000h,066h,083h,07eh,006h,000h,075h,014h,06ah,046h,09ah,0ffh,0ffh,000h,000h,083h          ; 0x07ca
        DB 0c4h,002h,089h,056h,008h,089h,046h,006h,00bh,0c2h,074h,040h                              ; 0x07da
        DB      09Ah,0FFh,0FFh,000h,000h                ; 0x07e6 st3 -> (28,0x0b9b) REVERTED 001-r1 (frame-0 negative: the lcall->90 0e e8 rewrite keys on the 9a opcode, not the fixup frame method - law L8; record re-filed to the G2 ledger)
        DB 066h,098h,066h,050h,06ah,00dh,0ffh,076h,008h,0ffh,076h,006h,09ah,0ffh,0ffh,000h          ; 0x07eb
        DB 000h,083h,0c4h,00ah,0c4h,05eh,006h,026h,0c7h,047h,002h,000h,000h,026h,0c7h,007h          ; 0x07fb
        DB 0ceh,00ch,0c4h,05eh,006h,026h,0c7h,047h,01ah,000h,000h,026h,0c7h,047h,018h,02ah          ; 0x080b
        DB 00dh,0c4h,05eh,006h,08bh,046h,00ah,026h,089h,047h,044h,066h,036h,0ffh,006h,010h          ; 0x081b
        DB 000h,08bh,056h,008h,08bh,046h,006h,01fh,05dh,04dh,0cbh,0b8h,0ffh,0ffh,045h,055h          ; 0x082b
        DB 08bh,0ech,01eh,08eh,0d8h,033h,0c0h,09ah,0ffh,0ffh,000h,000h,056h,08bh,076h,00ah          ; 0x083b
        DB 066h,036h,0ffh,00eh,010h,000h,066h,083h,07eh,006h,000h,074h,041h,0c4h,05eh,006h          ; 0x084b
        DB 026h,0c7h,047h,002h,000h,000h,026h,0c7h,007h,0ceh,00ch,0c4h,05eh,006h,026h,0c7h          ; 0x085b
        DB 047h,01ah,000h,000h,026h,0c7h,047h,018h,02ah,00dh,06ah,000h,0ffh,076h,008h,0ffh          ; 0x086b
        DB 076h,006h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,006h,0f7h,0c6h,001h,000h,074h,00eh          ; 0x087b
        DB 0ffh,076h,008h,0ffh,076h,006h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,004h,05eh,01fh          ; 0x088b
        DB 05dh,04dh,0cbh,0ffh,0ffh,000h,000h,087h,020h,0fah,0ffh,000h,000h,000h,000h,000h          ; 0x089b
        DB 000h,000h,000h,000h,000h,0dch,0ffh,000h,000h,005h,000h,000h,000h,0ffh,0ffh,006h          ; 0x08ab
        DB 000h,005h,000h,000h,000h,0ffh,0ffh,0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh          ; 0x08bb
        DB 0d8h,0b8h,026h,000h,09ah,0ffh,0ffh,000h,000h,0b8h,0ffh,0ffh,0bbh,0ffh,0ffh               ; 0x08cb
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x08da 9a +st3 -> (55,0x0000) EMITTED (fixpar2; cross-seg)
        DB 066h,083h,07eh,00ah,000h,075h,049h,06ah,046h,09ah,0ffh,0ffh,000h,000h,083h,0c4h          ; 0x08df
        DB 002h,089h,056h,0fch,089h,046h,0fah,00bh,0c2h,074h,027h,0c7h,046h,0e8h,00eh,000h          ; 0x08ef
        DB 0c4h,05eh,006h,026h,0ffh,077h,044h,0ffh,076h,0fch,0ffh,076h,0fah,00eh,0e8h,0aah          ; 0x08ff
        DB 0feh,083h,0c4h,006h,066h,036h,083h,02eh,010h,000h,00dh,0c7h,046h,0e8h,006h,000h          ; 0x090f
        DB 0ebh,000h,08bh,056h,0fch,08bh,046h,0fah,089h,056h,0dah,089h,046h,0d8h,0ebh,008h          ; 0x091f
        DB 066h,08bh,046h,00ah,066h,089h,046h,0d8h,0ffh,076h,0dah,0ffh,076h,0d8h,0ffh,076h          ; 0x092f
        DB 008h,0ffh,076h,006h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,008h,0c4h,05eh,006h,026h          ; 0x093f
        DB 08bh,047h,044h,0c4h,05eh,0d8h,026h,089h,047h,044h,08bh,056h,0dah,08bh,046h,0d8h          ; 0x094f
        DB 08bh,05eh,0dch,036h,089h,01eh,014h,000h,08dh,066h,0feh,01fh,05dh,04dh,0cbh,0ffh          ; 0x095f
        DB 0ffh,000h,000h,004h,000h,0eeh,0ffh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h          ; 0x096f
        DB 000h,094h,000h,006h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,000h,0b4h          ; 0x097f
        DB 000h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d0h,0ffh,000h          ; 0x098f
        DB 000h,005h,000h,000h,000h,0ffh,0ffh,006h,000h,005h,000h,004h,000h,0ffh,0ffh,00eh          ; 0x099f
        DB 000h,005h,000h,004h,000h,0ffh,0ffh,0b8h,0ffh,0ffh,045h,055h,08bh,0ech,01eh,08eh          ; 0x09af
        DB 0d8h,0b8h,0b2h,000h,09ah,0ffh,0ffh,000h,000h,0b8h,0ffh,0ffh,0bbh,0ffh,0ffh               ; 0x09bf
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x09ce 9a +st3 -> (55,0x0000) EMITTED (fixpar2; cross-seg)
        DB 0c4h,05eh,00ah,026h,0ffh,077h,044h,06ah,00dh,01eh,068h,0e4h,01fh,016h,08dh,086h          ; 0x09d3
        DB 04ch,0ffh,050h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,00ch,089h,046h,0ceh,083h,07eh          ; 0x09e3
        DB 0ceh,0ffh,075h,032h,066h,06ah,000h,06ah,000h,06ah,000h,06ah,005h,068h,000h,000h          ; 0x09f3
        DB 068h,0ffh,0ffh,066h,06ah,000h,016h,08dh,046h,0cch,050h,09ah,0ffh,0ffh,000h,000h          ; 0x0a03
        DB 083h,0c4h,004h,08dh,046h,0cch,016h,050h,068h,000h,000h,068h,0bfh,01bh                    ; 0x0a13
        CALL    FAR PTR @Op55_18c9$qnv                       ; 0x0a21 9a +st3 -> (55,0x18c9) EMITTED (fixpar2; cross-seg)
        DB 083h,0c4h,01ah,0c7h,046h,0dch,006h,000h,016h,08dh,086h,04ch,0ffh,050h,016h,08dh          ; 0x0a26
        DB 046h,0eeh,050h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,008h,0c7h,046h,0dch,00eh,000h          ; 0x0a36
        DB 016h,08dh,046h,0eeh,050h,0ffh,076h,008h,0ffh,076h,006h,09ah,0ffh,0ffh,000h,000h          ; 0x0a46
        DB 083h,0c4h,008h,08bh,056h,008h,08bh,046h,006h,0c7h,046h,0dch,016h,000h,052h,050h          ; 0x0a56
        DB 06ah,002h,016h,08dh,046h,0eeh,050h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,006h,0c7h          ; 0x0a66
        DB 046h,0dch,00eh,000h,083h,046h,0eah,004h,083h,056h,0ech,000h,08bh,046h,0d0h,036h          ; 0x0a76
        DB 0a3h,014h,000h,058h,05ah,08dh,066h,0feh,01fh,05dh,04dh,0cbh,0ffh,0ffh,000h,000h          ; 0x0a86
        DB 004h,000h,0eeh,0ffh,000h,000h,0ffh,0ffh,000h,000h,004h,000h,0deh,0ffh,000h,000h          ; 0x0a96
        DB 000h,000h,000h,000h,0ffh,0ffh,000h,000h,094h,000h,006h,000h,000h,000h,000h,000h          ; 0x0aa6
        DB 000h,000h,0ffh,0ffh,000h,000h,0b4h,000h,006h,000h,000h,000h,000h,000h,000h,000h          ; 0x0ab6
        DB 000h,000h,000h,000h,0c0h,0ffh,000h,000h,005h,000h,000h,000h,0ffh,0ffh,006h,000h          ; 0x0ac6
        DB 005h,000h,008h,000h,0ffh,0ffh,00eh,000h,005h,000h,008h,000h,0ffh,0ffh,0b8h,0ffh          ; 0x0ad6
        DB 0ffh,045h,055h,08bh,0ech,01eh,08eh,0d8h,0b8h,03eh,000h,09ah,0ffh,0ffh,000h,000h          ; 0x0ae6
        DB 0b8h,0ffh,0ffh,0bbh,0ffh,0ffh                                                            ; 0x0af6
        CALL    FAR PTR @Op55_0000$qnv                       ; 0x0afc 9a +st3 -> (55,0x0000) EMITTED (fixpar2; cross-seg)
        DB 0c7h,046h,0cch,006h,000h,08bh,046h,00ah,005h,02ch,000h,0ffh,076h,00ch,050h,016h          ; 0x0b01
        DB 01eh,068h,0f2h,01fh,08bh,046h,00ah,005h,01ch,000h,0ffh,076h,00ch,050h,016h,08dh          ; 0x0b11
        DB 046h,0eeh,050h,00eh,0e8h,00fh,0fch,083h,0c4h,00ch,08dh,046h,0eeh,050h,016h,08dh          ; 0x0b21
        DB 046h,0deh,050h,00eh,0e8h,06eh,0fah,083h,0c4h,00ch,06ah,002h,016h,08dh,046h,0eeh          ; 0x0b31
        DB 050h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,006h,0c7h,046h,0cch,00eh,000h,016h,08dh          ; 0x0b41
        DB 046h,0deh,050h,0ffh,076h,008h,0ffh,076h,006h,09ah,0ffh,0ffh,000h,000h,083h,0c4h          ; 0x0b51
        DB 008h,08bh,056h,008h,08bh,046h,006h,0c7h,046h,0cch,016h,000h,052h,050h,06ah,002h          ; 0x0b61
        DB 016h,08dh,046h,0deh,050h,09ah,0ffh,0ffh,000h,000h,083h,0c4h,006h,0c7h,046h,0cch          ; 0x0b71
        DB 00eh,000h,083h,046h,0dah,004h,083h,056h,0dch,000h,08bh,046h,0c0h,036h,0a3h,014h          ; 0x0b81
        DB 000h,058h,05ah,08dh,066h,0feh,01fh,05dh,04dh,0cbh                                        ; 0x0b91

SEG28C  ENDS
        END
