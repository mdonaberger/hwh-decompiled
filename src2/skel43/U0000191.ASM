; U0000191.ASM - UNLOCK.EXE ord-26 cell [0x0000,0x0191) (401 B of 7084; seg 26 gid 0x10c8, census band).
; NEAR TWIN (measured this session): fixup tables identical (17/17); data differs at TWO per-binary immediate sites ([0x013c,0x013e) H=08 1f U=f4 17; [0x0160,0x0162) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 10 fns (1E-class) 5,562 B + 2 runs 1,522 B = 7,084 checksum-true (both binaries, identical span tables); 17 fixups by-tgt 1:10 37:2 IMP:5; by-stype st3 12 / st5 5; 12 far-call sites; IMP:5 = st5 DDEML imm-lits (parked RAW/DEBT, drags NO IMPORT.LIB rows).
; zone md5 3ed6abf1c5d2a566ad481f942dcf1848 fixups 7 span 401 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold; (37,0x0e33) neighbor provider (already minted); st5 IMPORT#2:113 x5 DDEML imm-lits (target-true, parked per the import-debt convention; re-bind at the EXE import wiring window).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG26C group in both EXE RSPs target-offset order (splits S43PB2H around the band); WORD SEGDEF at the 0x0000 start; mints 1.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR

        PUBLIC  @Op26_0000$qnv, @Op26_00ce$qnv

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG26C

FN0000:
@Op26_0000$qnv:                          ; = FN0000 (the SEG26C wiring public)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ah, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 066h, 08bh, 046h, 00ah, 066h, 089h ; 0x0012
        DB 046h, 0f4h, 0ebh, 053h, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 088h, 046h, 0f9h, 033h, 0c0h, 0bbh ; 0x0020
        DB 001h, 000h, 003h, 05eh, 0fah, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h, 0fch ; 0x0030; st5@0x0039 IMPORT#2:113 RAW/DEBT
        DB 08eh, 0c0h, 026h, 08ah, 007h, 0c4h, 05eh, 0fah, 026h, 088h, 007h, 033h, 0c0h, 0bbh, 001h, 000h ; 0x0040
        DB 003h, 05eh, 0fah, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h, 0fch, 08ah, 056h ; 0x0050; st5@0x0057 IMPORT#2:113 RAW/DEBT
        DB 0f9h, 08eh, 0c0h, 026h, 088h, 017h, 033h, 0c0h, 083h, 046h, 0fah, 002h, 015h, 000h, 000h, 0b9h ; 0x0060
        DB 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0fch, 066h, 08bh, 046h, 0f4h, 066h, 0ffh, 04eh, 0f4h, 066h ; 0x0070; st5@0x0070 IMPORT#2:113 RAW/DEBT
        DB 083h, 0f8h, 000h, 075h, 09fh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0080
FN008c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x008c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0090
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0098 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 008h                            ; 0x009d
        DB 0ffh, 076h, 006h                            ; 0x00a0
        CALL    FAR PTR @Op37_0e33$qnv                 ; 0x00a3 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h, 0e0h, 010h, 066h, 00fh, 0ach, 0d0h ; 0x00a8
        DB 010h, 083h, 0c4h, 004h, 066h, 0d1h, 0e8h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 002h ; 0x00b0; e8 -> 0x511f cross-cell
        DB 026h, 0ffh, 037h, 00eh, 0e8h, 039h, 0ffh, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x00c0; e8 -> 0x0000 intra-cell
FN00ce:
@Op26_00ce$qnv:                         ; mint @ 0x00ce (XL1628 provider round)
        DB 08ch, 0d0h    ; 0x00ce (XL1628)
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x00d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x00db 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 056h, 00ah, 066h, 08bh, 046h, 006h, 066h, 089h, 046h, 0fah, 080h, 07eh, 00ch, 000h, 074h ; 0x00e0
        DB 061h, 0ebh, 056h, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 0b4h, 000h, 02dh, 0cah, 000h, 08bh, 0d8h ; 0x00f0
        DB 083h, 0fbh, 00bh, 077h, 02bh, 003h, 0dbh, 02eh, 0ffh, 0a7h, 079h, 001h, 0c4h, 05eh, 0fah, 026h ; 0x0100
        DB 0c6h, 007h, 022h, 0ebh, 031h, 0c4h, 05eh, 0fah, 026h, 0c6h, 007h, 022h, 0ebh, 028h, 0c4h, 05eh ; 0x0110
        DB 0fah, 026h, 0c6h, 007h, 027h, 0ebh, 01fh, 0c4h, 05eh, 0fah, 026h, 0c6h, 007h, 020h, 0ebh, 016h ; 0x0120
        DB 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 0b4h, 000h, 08bh, 0d8h, 08ah, 087h, 0f4h, 017h, 0c4h, 05eh ; 0x0130
        DB 0fah, 026h, 088h, 007h, 0ebh, 000h, 0ffh, 046h, 0fah, 08bh, 0c2h, 04ah, 00bh, 0c0h, 07fh, 0a3h ; 0x0140
        DB 0ebh, 020h, 0ebh, 017h, 0c4h, 05eh, 0fah, 026h, 08ah, 007h, 0b4h, 000h, 08bh, 0d8h, 08ah, 087h ; 0x0150
        DB 0f4h, 017h, 0c4h, 05eh, 0fah, 026h, 088h, 007h, 0ffh, 046h, 0fah, 08bh, 0c2h, 04ah, 00bh, 0c0h ; 0x0160
        DB 07fh, 0e2h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 027h, 001h, 030h, 001h, 030h, 001h, 030h ; 0x0170
        DB 001h, 030h, 001h, 030h, 001h, 030h, 001h, 030h, 001h, 00ch, 001h, 015h, 001h, 030h, 001h, 01eh ; 0x0180
        DB 001h                                        ; 0x0190

; DEBT rows:
;   0x0039 st5 -> IMPORT#2:113
;   0x0057 st5 -> IMPORT#2:113
;   0x0070 st5 -> IMPORT#2:113

SEG26C  ENDS
        END
