; O48_025C.ASM - MAIN16.DLL ord-48 cell [0x025c,0x0308) (172 B of 7666; seg 48 gid 0x1178, fn3 ctor TRUE 172 B (new(0x2f) + Ord12Pair + vt set + FP field-clear continuation; 3 alg3 sites; BCC cutover target O48F3N)).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 8: alg3 WIN87EM park x3, st2 x1, st2+add x1, st3 x3; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x025c even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h, 09ah, 0ffh ; 0x025c | st3@ (1,0x4106) park @0x0269; st2@ (57,0x2cc8) park @0x025d
        DB 0ffh, 000h, 000h, 056h, 057h, 08bh, 076h, 00eh, 08bh, 07eh, 010h, 066h, 083h, 07eh ; 0x026a
        DB 006h, 000h, 075h, 014h, 06ah, 02fh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 002h ; 0x0278 | st3@ (1,0x402a) park @0x027f
        DB 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 066h, 057h, 056h, 0ffh, 076h ; 0x0286
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh, 000h ; 0x0294 | st3@ (12,0x1c58) park @0x029f
        DB 000h, 083h, 0c4h, 00ch, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h ; 0x02a2 | st2@ (48,0x09c2) park @0x02ad
        DB 0c7h, 007h, 0cah, 009h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 013h, 000h, 000h ; 0x02b0
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 017h, 000h, 000h, 0c4h, 05eh, 006h ; 0x02be
        DB 026h, 089h, 077h, 01dh, 0c4h, 05eh, 006h, 026h, 089h, 07fh, 01bh, 0c4h, 05eh, 006h ; 0x02cc
        DB 09bh, 0d9h, 0eeh, 09bh, 026h, 0ddh, 05fh, 023h, 090h, 09bh, 0c4h, 05eh, 006h, 026h ; 0x02da | alg3 t1=6 WIN87EM-park @0x02e2; alg3 t1=4 WIN87EM-park @0x02dd; alg3 t1=5 WIN87EM-park @0x02da
        DB 0c7h, 047h, 02bh, 014h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 02dh, 000h, 000h ; 0x02e8
        DB 066h, 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 05fh, 05eh ; 0x02f6
        DB 01fh, 05dh, 04dh, 0cbh                          ; 0x0304

SEG48C  ENDS
        END
