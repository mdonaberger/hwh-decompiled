; UB91141C.ASM - UNLOCK.EXE ord-26 cell [0x0b91,0x141c) (2187 B of 7084; seg 26 gid 0x10c8, census band).
; NEAR TWIN (measured this session): fixup tables identical (17/17); data differs at TWO per-binary immediate sites ([0x013c,0x013e) H=08 1f U=f4 17; [0x0160,0x0162) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 10 fns (1E-class) 5,562 B + 2 runs 1,522 B = 7,084 checksum-true (both binaries, identical span tables); 17 fixups by-tgt 1:10 37:2 IMP:5; by-stype st3 12 / st5 5; 12 far-call sites; IMP:5 = st5 DDEML imm-lits (parked RAW/DEBT, drags NO IMPORT.LIB rows).
; zone md5 1634e191d5c1481516e1c62dc0cf7a0a fixups 3 span 2187 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold; (37,0x0e33) neighbor provider (already minted); st5 IMPORT#2:113 x5 DDEML imm-lits (target-true, parked per the import-debt convention; re-bind at the EXE import wiring window).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG26C group in both EXE RSPs target-offset order (splits S43PB2H around the band); BYTE SEGDEF at the 0x0b91 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR

SEG26C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG26C

        DB 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 04ch, 066h, 0c1h, 0fah, 018h, 066h, 081h ; 0x0b91
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 04ch ; 0x0ba0
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 050h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0bb0
        DB 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 050h, 066h, 0c1h, 0fah, 008h, 066h, 081h ; 0x0bc0
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h ; 0x0bd0
        DB 026h, 08bh, 057h, 050h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h ; 0x0be0
        DB 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 050h, 066h, 0c1h ; 0x0bf0
        DB 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h ; 0x0c00
        DB 026h, 089h, 047h, 050h, 083h, 0ffh, 001h, 075h, 016h, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 044h ; 0x0c10
        DB 089h, 046h, 0eeh, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 02ah, 066h, 089h, 046h, 0eah, 080h ; 0x0c20
        DB 07eh, 00ch, 000h, 074h, 069h, 083h, 07eh, 0eeh, 008h, 07eh, 063h, 033h, 0c0h, 0bah, 054h, 000h ; 0x0c30
        DB 003h, 056h, 0f0h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 003h, 046h, 0f2h, 089h, 046h ; 0x0c40; st5@0x0c47 IMPORT#2:113 RAW/DEBT
        DB 0e8h, 089h, 056h, 0e6h, 066h, 0c7h, 046h, 0e2h, 000h, 000h, 000h, 000h, 0ebh, 036h, 0c4h, 05eh ; 0x0c50; e8 -> 0x62dc cross-cell
        DB 0e6h, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0e6h, 026h, 08bh, 017h ; 0x0c60
        DB 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0e6h, 026h, 089h, 007h, 033h ; 0x0c70
        DB 0c0h, 083h, 046h, 0e6h, 002h, 015h, 000h, 000h, 0b9h, 0ffh, 0ffh, 0d3h, 0e0h, 001h, 046h, 0e8h ; 0x0c80; st5@0x0c89 IMPORT#2:113 RAW/DEBT; e8 -> 0x0bf8 intra-cell
        DB 066h, 0ffh, 046h, 0e2h, 066h, 08bh, 046h, 0e2h, 066h, 03bh, 046h, 0eah, 07ch, 0c0h, 0e9h, 070h ; 0x0c90
        DB 003h, 0c4h, 05eh, 0f8h, 026h, 08bh, 047h, 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; 0x0ca0
        DB 0f8h, 026h, 08bh, 057h, 002h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh ; 0x0cb0
        DB 0f8h, 026h, 089h, 047h, 002h, 0c4h, 05eh, 0f8h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h ; 0x0cc0
        DB 0e0h, 008h, 0c4h, 05eh, 0f8h, 026h, 08bh, 057h, 004h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h ; 0x0cd0
        DB 00bh, 0c2h, 0c4h, 05eh, 0f8h, 026h, 089h, 047h, 004h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 047h ; 0x0ce0
        DB 006h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f8h, 066h, 026h ; 0x0cf0
        DB 08bh, 057h, 006h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0d00
        DB 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 006h, 066h, 0c1h, 0fah ; 0x0d10
        DB 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h ; 0x0d20
        DB 05eh, 0f8h, 066h, 026h, 08bh, 057h, 006h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x0d30
        DB 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h, 006h, 0c4h, 05eh, 0f8h ; 0x0d40
        DB 026h, 08bh, 047h, 00ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f8h, 026h, 08bh, 057h ; 0x0d50
        DB 00ah, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 026h, 089h, 047h ; 0x0d60
        DB 00ah, 0c4h, 05eh, 0f8h, 026h, 08bh, 047h, 00ch, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; 0x0d70
        DB 0f8h, 026h, 08bh, 057h, 00ch, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh ; 0x0d80
        DB 0f8h, 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0f8h, 026h, 08bh, 047h, 00eh, 025h, 0ffh, 000h, 0c1h ; 0x0d90
        DB 0e0h, 008h, 0c4h, 05eh, 0f8h, 026h, 08bh, 057h, 00eh, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h ; 0x0da0
        DB 00bh, 0c2h, 0c4h, 05eh, 0f8h, 026h, 089h, 047h, 00eh, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 047h ; 0x0db0
        DB 010h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f8h, 066h, 026h ; 0x0dc0
        DB 08bh, 057h, 010h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0dd0
        DB 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 010h, 066h, 0c1h, 0fah ; 0x0de0
        DB 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h ; 0x0df0
        DB 05eh, 0f8h, 066h, 026h, 08bh, 057h, 010h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x0e00
        DB 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0f8h ; 0x0e10
        DB 066h, 026h, 08bh, 047h, 014h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h ; 0x0e20
        DB 05eh, 0f8h, 066h, 026h, 08bh, 057h, 014h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x0e30
        DB 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h ; 0x0e40
        DB 014h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h ; 0x0e50
        DB 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 014h, 066h, 0c1h, 0fah, 018h, 066h ; 0x0e60
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h ; 0x0e70
        DB 014h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 047h, 018h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h ; 0x0e80
        DB 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 018h, 066h, 0c1h, 0fah, 008h, 066h ; 0x0e90
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h ; 0x0ea0
        DB 066h, 026h, 08bh, 057h, 018h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h ; 0x0eb0
        DB 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 018h, 066h ; 0x0ec0
        DB 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h ; 0x0ed0
        DB 066h, 026h, 089h, 047h, 018h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 047h, 01ch, 066h, 025h, 0ffh ; 0x0ee0
        DB 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 01ch, 066h ; 0x0ef0
        DB 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh ; 0x0f00
        DB 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 01ch, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h ; 0x0f10
        DB 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h ; 0x0f20
        DB 08bh, 057h, 01ch, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh ; 0x0f30
        DB 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 047h ; 0x0f40
        DB 020h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f8h, 066h, 026h ; 0x0f50
        DB 08bh, 057h, 020h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0f60
        DB 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 020h, 066h, 0c1h, 0fah ; 0x0f70
        DB 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h ; 0x0f80
        DB 05eh, 0f8h, 066h, 026h, 08bh, 057h, 020h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x0f90
        DB 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 0f8h ; 0x0fa0
        DB 066h, 026h, 08bh, 047h, 024h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h ; 0x0fb0
        DB 05eh, 0f8h, 066h, 026h, 08bh, 057h, 024h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h ; 0x0fc0
        DB 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h ; 0x0fd0
        DB 024h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h ; 0x0fe0
        DB 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 08bh, 057h, 024h, 066h, 0c1h, 0fah, 018h, 066h ; 0x0ff0
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f8h, 066h, 026h, 089h, 047h ; 0x1000
        DB 024h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1010
FN101a:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh          ; 0x101a
        DB 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h    ; 0x1020
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1027 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh                      ; 0x102c
        DB 006h, 066h, 026h, 08bh, 007h, 066h, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h ; 0x1030
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0fah, 008h, 081h, 0e2h ; 0x1040
        DB 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 026h, 089h, 007h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h ; 0x1050
        DB 002h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 002h, 0c1h, 0fah ; 0x1060
        DB 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 002h, 0c4h, 05eh ; 0x1070
        DB 0fah, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh ; 0x1080
        DB 057h, 004h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 026h, 089h ; 0x1090
        DB 047h, 004h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 047h, 010h, 066h, 025h, 0ffh, 000h, 000h, 000h ; 0x10a0
        DB 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 057h, 010h, 066h, 0c1h, 0fah, 008h ; 0x10b0
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh ; 0x10c0
        DB 0fah, 066h, 026h, 08bh, 057h, 010h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x10d0
        DB 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 066h, 026h, 08bh, 057h, 010h ; 0x10e0
        DB 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh ; 0x10f0
        DB 0fah, 066h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 008h, 025h, 0ffh, 000h ; 0x1100
        DB 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 008h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh ; 0x1110
        DB 000h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h ; 0x1120
        DB 00ch, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 00ch, 0c1h, 0fah ; 0x1130
        DB 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 00ch, 0c4h, 05eh ; 0x1140
        DB 0fah, 026h, 08bh, 047h, 00ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh ; 0x1150
        DB 057h, 00ah, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 026h, 089h ; 0x1160
        DB 047h, 00ah, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 00eh, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h ; 0x1170
        DB 05eh, 0fah, 026h, 08bh, 057h, 00eh, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h ; 0x1180
        DB 05eh, 0fah, 026h, 089h, 047h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 016h, 025h, 0ffh, 000h ; 0x1190
        DB 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 057h, 016h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh ; 0x11a0
        DB 000h, 00bh, 0c2h, 0c4h, 05eh, 0fah, 026h, 089h, 047h, 016h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h ; 0x11b0
        DB 016h, 08bh, 046h, 0fah, 005h, 018h, 000h, 0ffh, 076h, 0fch, 050h, 00eh, 0e8h, 0c2h, 0efh, 083h ; 0x11c0; e8 -> 0x0191 cross-cell
        DB 0c4h, 006h, 0c4h, 05eh, 0fah, 026h, 08bh, 07fh, 004h, 066h, 08bh, 046h, 0fah, 066h, 089h, 046h ; 0x11d0
        DB 0f2h, 0c4h, 05eh, 0fah, 026h, 08bh, 047h, 002h, 005h, 004h, 000h, 001h, 046h, 0f2h, 033h, 0f6h ; 0x11e0
        DB 0e9h, 01ah, 002h, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 08bh ; 0x11f0
        DB 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 017h, 0c1h, 0fah, 008h ; 0x1200
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 007h, 0c4h, 05eh, 0f6h, 026h ; 0x1210
        DB 08bh, 047h, 00ah, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 00ah ; 0x1220
        DB 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 00ah ; 0x1230
        DB 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 00ch, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h ; 0x1240
        DB 026h, 08bh, 057h, 00ch, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h ; 0x1250
        DB 026h, 089h, 047h, 00ch, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 00eh, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x1260
        DB 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 00eh, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x1270
        DB 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 00eh, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 010h, 025h ; 0x1280
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 010h, 0c1h, 0fah, 008h, 081h ; 0x1290
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 010h, 0c4h, 05eh, 0f6h, 066h ; 0x12a0
        DB 026h, 08bh, 047h, 014h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh ; 0x12b0
        DB 0f6h, 066h, 026h, 08bh, 057h, 014h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x12c0
        DB 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 057h, 014h ; 0x12d0
        DB 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h ; 0x12e0
        DB 00bh, 0c2h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 057h, 014h, 066h, 0c1h, 0fah, 018h, 066h, 081h ; 0x12f0
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 066h, 026h, 089h, 047h, 014h ; 0x1300
        DB 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 01ch, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h ; 0x1310
        DB 026h, 08bh, 057h, 01ch, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h ; 0x1320
        DB 026h, 089h, 047h, 01ch, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 020h, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x1330
        DB 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 020h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x1340
        DB 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 01eh, 025h ; 0x1350
        DB 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 01eh, 0c1h, 0fah, 008h, 081h ; 0x1360
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 01eh, 0c4h, 05eh, 0f6h, 026h ; 0x1370
        DB 08bh, 047h, 022h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 022h ; 0x1380
        DB 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 022h ; 0x1390
        DB 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 024h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h ; 0x13a0
        DB 026h, 08bh, 057h, 024h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f6h ; 0x13b0
        DB 026h, 089h, 047h, 024h, 0c4h, 05eh, 0f6h, 026h, 08bh, 047h, 026h, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x13c0
        DB 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 026h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x13d0
        DB 0c2h, 0c4h, 05eh, 0f6h, 026h, 089h, 047h, 026h, 0c4h, 05eh, 0f6h, 026h, 0ffh, 077h, 026h, 08bh ; 0x13e0
        DB 046h, 0f6h, 005h, 028h, 000h, 0ffh, 076h, 0f8h, 050h, 00eh, 0e8h, 094h, 0edh, 083h, 0c4h, 006h ; 0x13f0; e8 -> 0x0191 cross-cell
        DB 0c4h, 05eh, 0f6h, 026h, 08bh, 007h, 005h, 002h, 000h, 001h, 046h, 0f2h, 046h, 03bh, 0f7h, 00fh ; 0x1400
        DB 08ch, 0e0h, 0fdh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1410

; DEBT rows:
;   0x0c47 st5 -> IMPORT#2:113
;   0x0c89 st5 -> IMPORT#2:113

SEG26C  ENDS
        END
