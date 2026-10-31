; O48_080E.ASM - MAIN16.DLL ord-48 cell [0x080e,0x09c2) (436 B of 7666; seg 48 gid 0x1178, fns 10-11: draw + hide pair (fn10 = the 0x710 self-call target) [RE-TIRED 20261024, ticket 001-converge32: the TRUE span t[0x80e,0x9c2) is restored (the compose31 mis-fit re-cut t[0x7fc,0x9c2) reverted). LINK LAW: valid only when the linked O48TW9N' renders 490 B; with the staged 470-B TU the tail shifts -18 - land the BCC convergence before booting]).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 6: st2 x2, st3 x4; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x080e even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C
        PUBLIC  @Op48_09c2$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h, 09ah ; 0x080e | st2@ (57,0x2cc8) park @0x080f
        DB 0ffh, 0ffh, 000h, 000h, 056h, 06ah, 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah ; 0x081c | st3@ (1,0x4106) park @0x081c
        DB 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 020h, 083h, 0c4h ; 0x082a
        DB 006h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 012h, 000h, 00fh, 084h, 0c2h, 000h, 0c4h ; 0x0838
        DB 05eh, 006h, 066h, 026h, 083h, 07fh, 013h, 000h, 074h, 07ch, 033h, 0f6h, 0ebh, 069h ; 0x0846
        DB 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 013h, 005h ; 0x0854
        DB 020h, 000h, 026h, 0ffh, 077h, 015h, 050h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h ; 0x0862 | st3@ (15,0x1f1a) park @0x086a
        DB 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 083h, 07fh, 004h ; 0x0870
        DB 000h, 075h, 03bh, 06ah, 000h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 006h, 0c4h, 01eh ; 0x087e
        DB 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h ; 0x088c
        DB 0ffh, 077h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f0h, 000h, 083h, 0c4h ; 0x089a
        DB 002h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x08a8
        DB 09fh, 0f4h, 000h, 083h, 0c4h, 002h, 046h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 013h ; 0x08b6
        DB 026h, 039h, 077h, 01eh, 07fh, 08ah, 0ebh, 03bh, 06ah, 000h, 0c4h, 05eh, 006h, 026h ; 0x08c4
        DB 0ffh, 077h, 019h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h ; 0x08d2
        DB 004h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 019h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x08e0
        DB 09fh, 0f0h, 000h, 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 019h, 0c4h ; 0x08ee
        DB 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0f4h, 000h, 083h, 0c4h, 002h, 05eh, 08dh, 066h ; 0x08fc
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x090a | st2@ (57,0x2cc8) park @0x0910
        DB 0d8h, 0b8h, 004h, 000h, 09ah, 0ffh, 0ffh, 000h, 000h, 056h, 06ah, 000h, 0c4h, 05eh ; 0x0918 | st3@ (1,0x4106) park @0x091d
        DB 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h ; 0x0926
        DB 0ffh, 05fh, 020h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 026h, 080h, 07fh, 012h, 000h ; 0x0934
        DB 074h, 076h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 07fh, 013h, 000h, 074h, 056h, 033h ; 0x0942
        DB 0f6h, 0ebh, 043h, 066h, 00fh, 0bfh, 0c6h, 066h, 050h, 0c4h, 05eh, 006h, 026h, 08bh ; 0x0950
        DB 047h, 013h, 005h, 020h, 000h, 026h, 0ffh, 077h, 015h, 050h, 09ah, 0ffh, 0ffh, 000h ; 0x095e | st3@ (15,0x1f1a) park @0x0969
        DB 000h, 083h, 0c4h, 008h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h ; 0x096c
        DB 083h, 07fh, 004h, 000h, 075h, 015h, 06ah, 001h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h ; 0x097a
        DB 006h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h, 046h ; 0x0988
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 013h, 026h, 039h, 077h, 01eh, 07fh, 0b0h, 0ebh ; 0x0996
        DB 015h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 019h, 0c4h, 01eh ; 0x09a4 (T6 mint-split lower @ @Op48_09c2$qnv)
@Op48_09c2$qnv:
        DB 00ch, 04fh ; 0x09b0
        DB 026h, 0ffh, 09fh, 0fch, 000h, 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh ; 0x09b2
        DB 04dh, 0cbh                                      ; 0x09c0

SEG48C  ENDS
        END
