; DGU3DC8.ASM - skel43 ord-43 (DGROUP) block 43 zone, [0x3dc8,0x3f6a) = 418 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -2030 vs the HH16 layout (measured sync; byte-verified shared).
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3dc8
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3dd0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3de0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3df0
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3e00
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x3e10
        DB 000h, 000h, 000h, 040h, 0ffh, 0ffh, 000h, 000h, 000h, 013h, 002h, 002h, 004h, 005h, 006h, 008h ; 0x3e20
        DB 008h, 008h, 014h, 015h, 005h, 013h, 00eh, 005h, 005h, 011h, 002h, 01eh, 029h, 02ch, 028h, 028h ; 0x3e30
        DB 028h, 028h, 028h, 029h, 02ch, 028h, 028h, 028h, 005h, 005h, 029h, 017h, 017h, 00eh, 00eh, 00eh ; 0x3e40
        DB 00eh, 00eh, 00eh, 00eh, 00eh, 00eh, 00eh, 00eh, 00eh, 00eh, 00fh, 02ch, 023h, 002h, 02ch, 00fh ; 0x3e50
        DB 02ah, 028h, 028h, 028h, 013h, 01bh, 01ch, 002h, 002h, 005h, 00fh, 002h, 017h, 028h, 02ah, 013h ; 0x3e60
        DB 02ah, 00eh, 00eh, 00eh, 00eh, 00eh, 00eh, 00eh, 023h, 00eh, 01ch, 028h, 017h, 023h, 025h, 013h ; 0x3e70
        DB 028h, 000h, 000h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 001h, 001h, 001h, 001h, 001h ; 0x3e80
        DB 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h, 002h ; 0x3e90
        DB 002h, 002h, 001h, 002h, 002h, 002h, 002h, 003h, 002h, 002h, 002h, 002h, 004h, 002h, 002h, 002h ; 0x3ea0
        DB 002h, 002h, 005h, 005h, 005h, 005h, 005h, 005h, 005h, 005h, 005h, 005h, 002h, 002h, 002h, 002h ; 0x3eb0
        DB 002h, 002h, 002h, 002h, 002h, 002h, 007h, 00ah, 015h, 00ah, 00ch, 009h, 002h, 002h, 00bh, 002h ; 0x3ec0
        DB 014h, 00eh, 002h, 002h, 002h, 002h, 002h, 008h, 002h, 002h, 012h, 002h, 002h, 010h, 002h, 010h ; 0x3ed0
        DB 002h, 002h, 002h, 002h, 002h, 006h, 007h, 00ah, 00ah, 00ah, 00ch, 009h, 002h, 002h, 00dh, 002h ; 0x3ee0
        DB 011h, 00eh, 013h, 002h, 002h, 00fh, 002h, 008h, 002h, 002h, 012h, 002h, 002h, 002h, 002h, 002h ; 0x3ef0
        DB 002h, 002h, 028h, 06eh, 075h, 06ch, 06ch, 029h, 000h, 000h, 014h, 014h, 001h, 014h, 015h, 014h ; 0x3f00
        DB 014h, 014h, 014h, 002h, 000h, 014h, 003h, 004h, 014h, 009h, 005h, 005h, 005h, 005h, 005h, 005h ; 0x3f10
        DB 005h, 005h, 005h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 00fh, 017h ; 0x3f20
        DB 00fh, 008h, 014h, 014h, 014h, 007h, 014h, 016h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h ; 0x3f30
        DB 014h, 00dh, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 010h, 00ah, 00fh, 00fh ; 0x3f40
        DB 00fh, 008h, 00ah, 014h, 014h, 006h, 014h, 012h, 00bh, 00eh, 014h, 014h, 011h, 014h, 00ch, 014h ; 0x3f50
        DB 014h, 00dh, 014h, 014h, 014h, 014h, 014h, 014h, 014h, 000h ; 0x3f60
_DATA   ENDS
DGROUP  GROUP _DATA
        END
