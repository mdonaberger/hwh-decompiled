; U018748E.ASM - UNLOCK.EXE ord-27 cell [0x0187,0x048e) (775 B of 4610; seg 27 gid 0x10d0, sprite/actor_manager.cpp band).
; TRUE TWIN (measured this session): HH16 ord-27 == UNLOCK ord-27, md5 c57c219e8d119c98a827f0c19f64de55, data AND all 61 fixups byte-identical - ONE authoring pass serves both EXEs (9,220 B per pass).
; Segment census: 27 fns (1E-class far frames) 3,670 B + 9 runs 940 B = 4,610 checksum-true; 61 fixups by-tgt 1:28 22:1 27:11(self) 36:1 37:15 42:5; by-stype st3 56 / st2 5; 56 far-call sites.
; zone md5 2e1cc028a334fd261457b7b060b45d6a fixups 4 span 775 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41cb EXT43 public; the rest mint at wiring); (22*)(36*)(37*)(42*) neighbor-band providers (EXTRN debt names mint at their cells); (27,*) SELF far entries = PUBLIC @Op27_<off>$qnv at wiring (offset-pinned); st2 armed heads -> DGROUP EH cells (G2 rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG27C group in both EXE RSPs in target-offset order (retires the SEG27C cushion row from S43PADH/S43PADU); BYTE SEGDEF, odd-start law.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR

SEG27C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG27C

FN0187:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0187
        DB 0d8h, 0b8h, 02ah, 000h                      ; 0x0190
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0194 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 066h, 0bbh, 006h, 000h, 000h    ; 0x0199
        DB 000h, 066h, 08bh, 046h, 01ah, 066h, 099h, 066h, 0f7h, 0fbh, 066h, 089h, 046h, 01ah, 066h, 08bh ; 0x01a0
        DB 046h, 016h, 066h, 089h, 046h, 0f8h, 08bh, 046h, 01ah, 003h, 0c0h, 001h, 046h, 016h, 066h, 08bh ; 0x01b0
        DB 046h, 016h, 066h, 089h, 046h, 0f4h, 08bh, 046h, 01ah, 003h, 0c0h, 001h, 046h, 016h, 066h, 08bh ; 0x01c0
        DB 046h, 016h, 066h, 089h, 046h, 0f0h, 08bh, 046h, 01ah, 003h, 0c0h, 001h, 046h, 016h, 066h, 08bh ; 0x01d0
        DB 046h, 016h, 066h, 089h, 046h, 0ech, 08bh, 046h, 01ah, 003h, 0c0h, 001h, 046h, 016h, 066h, 08bh ; 0x01e0
        DB 046h, 016h, 066h, 089h, 046h, 0e8h, 08bh, 046h, 01ah, 003h, 0c0h, 001h, 046h, 016h, 066h, 08bh ; 0x01f0; e8 -> 0x4883 cross-cell
        DB 046h, 016h, 066h, 089h, 046h, 0e4h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 00eh, 0e8h, 0f0h, 0fdh ; 0x0200; e8 -> 0x0000 cross-cell
        DB 083h, 0c4h, 004h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 00eh, 0e8h, 0e3h, 0fdh, 083h, 0c4h, 004h ; 0x0210; e8 -> 0x0000 cross-cell
        DB 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h, 00eh, 0e8h, 0d6h, 0fdh, 083h, 0c4h, 004h, 0c7h, 046h, 0deh ; 0x0220; e8 -> 0x0000 cross-cell
        DB 001h, 000h, 0c4h, 05eh, 006h, 026h, 08bh, 037h, 0c4h, 05eh, 00ah, 026h, 08bh, 03fh, 03bh, 0f7h ; 0x0230
        DB 00fh, 085h, 0bah, 000h, 081h, 0feh, 0ffh, 07fh, 075h, 003h, 0e9h, 036h, 002h, 089h, 076h, 0fch ; 0x0240
        DB 066h, 08bh, 046h, 0f8h, 066h, 089h, 046h, 0e0h, 066h, 08bh, 046h, 0ech, 066h, 089h, 046h, 0f8h ; 0x0250
        DB 066h, 08bh, 046h, 0e0h, 066h, 089h, 046h, 0ech, 066h, 08bh, 046h, 0f4h, 066h, 089h, 046h, 0e0h ; 0x0260
        DB 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h, 0f4h, 066h, 08bh, 046h, 0e0h, 066h, 089h, 046h, 0e8h ; 0x0270; e8 -> 0x-7424 cross-cell; e8 -> 0x490d cross-cell
        DB 08bh, 046h, 01ah, 003h, 0c0h, 08bh, 056h, 0f8h, 003h, 0d0h, 0ffh, 076h, 0fah, 052h, 0ffh, 076h ; 0x0280
        DB 0fah, 0ffh, 076h, 0f8h, 08bh, 046h, 006h, 005h, 002h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h ; 0x0290
        DB 0eeh, 0ffh, 076h, 0ech, 00eh, 0e8h, 075h, 0fdh, 083h, 0c4h, 010h, 089h, 056h, 008h, 089h, 046h ; 0x02a0; e8 -> 0x001d cross-cell
        DB 006h, 08bh, 046h, 01ah, 003h, 0c0h, 08bh, 056h, 0f4h, 003h, 0d0h, 0ffh, 076h, 0f6h, 052h, 0ffh ; 0x02b0
        DB 076h, 0f6h, 0ffh, 076h, 0f4h, 08bh, 046h, 00ah, 005h, 002h, 000h, 0ffh, 076h, 00ch, 050h, 0ffh ; 0x02c0
        DB 076h, 0eah, 0ffh, 076h, 0e8h, 00eh, 0e8h, 044h, 0fdh, 083h, 0c4h, 010h, 089h, 056h, 00ch, 089h ; 0x02d0; e8 -> 0x-151b cross-cell; e8 -> 0x001d cross-cell
        DB 046h, 00ah, 066h, 083h, 07eh, 006h, 000h, 074h, 007h, 066h, 083h, 07eh, 00ah, 000h, 075h, 00bh ; 0x02e0
        DB 0b0h, 000h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0e9h, 0b9h, 000h, 03bh, 0f7h ; 0x02f0
        DB 07dh, 057h, 089h, 076h, 0fch, 066h, 08bh, 046h, 0f8h, 066h, 089h, 046h, 0e0h, 066h, 08bh, 046h ; 0x0300
        DB 0ech, 066h, 089h, 046h, 0f8h, 066h, 08bh, 046h, 0e0h, 066h, 089h, 046h, 0ech, 08bh, 046h, 01ah ; 0x0310
        DB 003h, 0c0h, 08bh, 056h, 0f8h, 003h, 0d0h, 0ffh, 076h, 0fah, 052h, 0ffh, 076h, 0fah, 0ffh, 076h ; 0x0320
        DB 0f8h, 08bh, 046h, 006h, 005h, 002h, 000h, 0ffh, 076h, 008h, 050h, 0ffh, 076h, 0eeh, 0ffh, 076h ; 0x0330
        DB 0ech, 00eh, 0e8h, 0d8h, 0fch, 083h, 0c4h, 010h, 089h, 056h, 008h, 089h, 046h, 006h, 066h, 083h ; 0x0340; e8 -> 0x001d cross-cell
        DB 07eh, 006h, 000h, 075h, 002h, 0ebh, 055h, 0ebh, 05eh, 089h, 07eh, 0fch, 066h, 08bh, 046h, 0f4h ; 0x0350
        DB 066h, 089h, 046h, 0e0h, 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h, 0f4h, 066h, 08bh, 046h, 0e0h ; 0x0360; e8 -> 0x-7330 cross-cell
        DB 066h, 089h, 046h, 0e8h, 08bh, 046h, 01ah, 003h, 0c0h, 08bh, 056h, 0f4h, 003h, 0d0h, 0ffh, 076h ; 0x0370; e8 -> 0x4a01 cross-cell
        DB 0f6h, 052h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0f4h, 08bh, 046h, 00ah, 005h, 002h, 000h, 0ffh, 076h ; 0x0380
        DB 00ch, 050h, 0ffh, 076h, 0eah, 0ffh, 076h, 0e8h, 00eh, 0e8h, 081h, 0fch, 083h, 0c4h, 010h, 089h ; 0x0390; e8 -> 0x-1458 cross-cell; e8 -> 0x001d cross-cell
        DB 056h, 00ch, 089h, 046h, 00ah, 066h, 083h, 07eh, 00ah, 000h, 075h, 00bh, 0b0h, 000h, 05fh, 05eh ; 0x03a0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 066h, 08bh, 046h, 0f0h, 066h, 089h, 046h, 0e0h, 066h ; 0x03b0
        DB 08bh, 046h, 0e4h, 066h, 089h, 046h, 0f0h, 066h, 08bh, 046h, 0e0h, 066h, 089h, 046h, 0e4h, 08bh ; 0x03c0
        DB 046h, 0deh, 089h, 046h, 0dch, 0ffh, 076h, 014h, 0ffh, 076h, 012h, 08bh, 046h, 01ah, 003h, 0c0h ; 0x03d0
        DB 08bh, 056h, 0f0h, 003h, 0d0h, 0ffh, 076h, 0f2h, 052h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0f0h, 0ffh ; 0x03e0
        DB 076h, 0f6h, 0ffh, 076h, 0f4h, 0ffh, 076h, 0fah, 0ffh, 076h, 0f8h, 00eh, 0e8h, 0aah, 0fch, 083h ; 0x03f0; e8 -> 0x00a9 cross-cell
        DB 0c4h, 014h, 089h, 046h, 0deh, 08bh, 046h, 0deh, 003h, 046h, 0dch, 048h, 089h, 046h, 0dah, 066h ; 0x0400
        DB 00fh, 0bfh, 046h, 0dah, 066h, 050h, 0ffh, 076h, 0fch, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0410
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x041f 9a +st3 -> (27,0c56) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 00ah, 089h, 056h, 0d8h, 089h, 046h, 0d6h, 066h, 083h, 07eh ; 0x0424
        DB 0d6h, 000h, 074h, 04ch, 068h, 0ffh, 0ffh, 068h, 000h, 000h, 08bh, 046h, 0dah, 003h, 0c0h, 08bh ; 0x0430; st2@0x0435 (42,0x0000) RAW/DEBT
        DB 056h, 0d6h, 003h, 0d0h, 0ffh, 076h, 0d8h, 052h, 0ffh, 076h, 0d8h, 0ffh, 076h, 0d6h, 0ffh, 076h ; 0x0440
        DB 0f2h, 0ffh, 076h, 0f0h, 0ffh, 076h, 0e6h, 0ffh, 076h, 0e4h, 00eh, 0e8h, 04bh, 0fch, 083h, 0c4h ; 0x0450; e8 -> 0x00a9 cross-cell
        DB 014h, 089h, 046h, 0d4h, 08bh, 046h, 0d4h, 003h, 0c0h, 08bh, 056h, 0d6h, 003h, 0d0h, 0ffh, 076h ; 0x0460
        DB 0d8h, 052h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh ; 0x0470
        DB 09ah, 0ffh, 0ffh, 000h, 000h                      ; 0x0478 9a +st3 -> (27,0cc4) SELF-CALL RE-BIND DEBT
                                        ; (007-r3: TLINK same-segment far-call transform class - literal render per the debt convention)
        DB 083h, 0c4h, 008h                            ; 0x047d
        DB 0e9h, 0afh, 0fdh, 0b0h, 001h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0480
; EXTRN demanded: @Op1_41cb$qnv, @Op27_0c56$qnv, @Op27_0cc4$qnv
; DEBT rows:
;   0x0435 st2 -> (42,0x0000)

SEG27C  ENDS

; UA2 PROVIDER STUB (175 Ruling 3, readout 004-exe-ua2): zero-length
; FAR_DATA stub - the IN-MODULE SEGDEF whose index datum the seat row's
; fd50 form binds (the injected fd50 restamp: ua2_fix.py / ua2_sites.json).
; TLINK absorbs a 0-B SEGDEF into its class physical (the C0WH _FARDATA
; precedent: rides ord 42's base, creates no physical, takes no ordinal)
; and renders (2,0,0,42,disp-1) = iso.  No bytes, no publics, no group.
_FARDATA SEGMENT PARA PUBLIC 'FAR_DATA'
_FARDATA ENDS
        END
