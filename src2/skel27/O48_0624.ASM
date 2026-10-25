; O48_0624.ASM - MAIN16.DLL ord-48 cell [0x0624,0x080e) (490 B of 7666; seg 48 gid 0x1178, fn9 THE TWEEN fpu14 490 B (17 alg3 sites; sqrt/F_FTOL@/seg12-ptr/self-fixups; BCC cutover target O48TW9N)).
; SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 24: alg3 WIN87EM park x17, st2 x1, st2+add x1, st3 x4, st5 x1; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; alg3 WIN87EM sites ride shape-true 9b / 90 9b bytes; they become REAL records only
; via the BCC -f cutover kit (O48F3N.C / O48TW9N.C, hints only from BCC - the
; emission law; probe 20261023-1136 + the live 123-record chain).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG48C group slot in
; S27CUT-A/B.RSP between the ord-39 block (T7907AC) and T50TRIO; SEG27B.ASM's
; SEG48C stub byte retires (empty SEGDEF retained). WORD SEGDEF (start 0x0624 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-ord48, org run 20261023-1902, lane Ord48.

        .286

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG48C

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 022h, 000h, 09ah ; 0x0624 | st2@ (57,0x2cc8) park @0x0625
        DB 0ffh, 0ffh, 000h, 000h, 056h, 057h, 0c4h, 05eh, 006h, 08bh, 046h, 014h, 026h, 089h ; 0x0632 | st3@ (1,0x4106) park @0x0632
        DB 047h, 00fh, 0c4h, 05eh, 006h, 08ah, 046h, 016h, 026h, 088h, 047h, 012h, 0c4h, 05eh ; 0x0640
        DB 006h, 006h, 0c4h, 076h, 00ch, 066h, 026h, 08bh, 004h, 007h, 066h, 026h, 089h, 047h ; 0x064e
        DB 01bh, 0c4h, 05eh, 006h, 006h, 0c4h, 076h, 010h, 066h, 026h, 08bh, 004h, 007h, 066h ; 0x065c
        DB 026h, 089h, 047h, 01fh, 0c4h, 05eh, 006h, 08bh, 046h, 00ah, 026h, 089h, 047h, 019h ; 0x066a
        DB 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 013h, 000h, 000h, 000h, 000h, 0c4h, 05eh ; 0x0678
        DB 010h, 026h, 08bh, 047h, 002h, 0c4h, 05eh, 00ch, 026h, 02bh, 047h, 002h, 089h, 046h ; 0x0686
        DB 0f4h, 09bh, 0dfh, 046h, 0f4h, 09bh, 0ddh, 05eh, 0f6h, 090h, 09bh, 0c4h, 05eh, 010h ; 0x0694 | alg3 t1=6 WIN87EM-park @0x069d; alg3 t1=5 WIN87EM-park @0x0699; alg3 t1=5 WIN87EM-park @0x0695
        DB 026h, 08bh, 007h, 0c4h, 05eh, 00ch, 026h, 02bh, 007h, 089h, 046h, 0f4h, 09bh, 0dfh ; 0x06a2 | alg3 t1=5 WIN87EM-park @0x06ae
        DB 046h, 0f4h, 09bh, 0ddh, 05eh, 0ech, 09bh, 0ddh, 046h, 0f6h, 09bh, 0dch, 04eh, 0f6h ; 0x06b0 | alg3 t1=5 WIN87EM-park @0x06ba; alg3 t1=5 WIN87EM-park @0x06b6; alg3 t1=5 WIN87EM-park @0x06b2
        DB 09bh, 0ddh, 046h, 0ech, 09bh, 0dch, 04eh, 0ech, 09bh, 0deh, 0c1h, 083h, 0ech, 008h ; 0x06be | alg3 t1=5 WIN87EM-park @0x06c6; alg3 t1=5 WIN87EM-park @0x06c2; alg3 t1=5 WIN87EM-park @0x06be
        DB 09bh, 0ddh, 05eh, 0d0h, 090h, 09bh, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 008h ; 0x06cc | st3@ (1,0x0bd8) park @0x06d3; alg3 t1=6 WIN87EM-park @0x06d0; alg3 t1=5 WIN87EM-park @0x06cc
        DB 0c4h, 05eh, 006h, 09bh, 026h, 0ddh, 05fh, 023h, 090h, 09bh, 0c4h, 05eh, 006h, 09bh ; 0x06da | alg3 t1=4 WIN87EM-park @0x06e7; alg3 t1=6 WIN87EM-park @0x06e2; alg3 t1=4 WIN87EM-park @0x06dd
        DB 026h, 0ddh, 047h, 023h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 02bh, 089h, 046h, 0f4h ; 0x06e8
        DB 09bh, 0dfh, 046h, 0f4h, 09bh, 0deh, 0f9h, 09ah, 0ffh, 0ffh, 000h, 000h, 0c4h, 05eh ; 0x06f6 | st3@ (1,0x0ce7) park @0x06fe; alg3 t1=5 WIN87EM-park @0x06fa; alg3 t1=5 WIN87EM-park @0x06f6
        DB 006h, 026h, 089h, 047h, 02dh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 09ah, 0ffh, 0ffh ; 0x0704 | st3@ (48,0x080e) park @0x0710
        DB 000h, 000h, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01bh, 089h, 046h ; 0x0712
        DB 0eah, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01dh, 089h, 046h, 0e8h, 0c4h, 05eh, 006h ; 0x0720
        DB 026h, 080h, 07fh, 012h, 000h, 074h, 009h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 019h ; 0x072e
        DB 0ebh, 003h, 0b8h, 001h, 000h, 089h, 046h, 0e6h, 0ffh, 076h, 0eah, 0ffh, 076h, 0e8h ; 0x073c
        DB 0ffh, 076h, 0e6h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h ; 0x074a
        DB 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh, 05fh, 014h, 083h, 0c4h, 00ah, 0c4h, 05eh, 006h ; 0x0758
        DB 026h, 0c6h, 047h, 00eh, 000h, 0beh, 001h, 000h, 0ebh, 06eh, 0c4h, 05eh, 006h, 026h ; 0x0766
        DB 08bh, 047h, 021h, 0c4h, 05eh, 006h, 026h, 02bh, 047h, 01dh, 0f7h, 0eeh, 0c4h, 05eh ; 0x0774
        DB 006h, 099h, 026h, 0f7h, 07fh, 02dh, 0c4h, 05eh, 006h, 026h, 003h, 047h, 01dh, 066h ; 0x0782
        DB 098h, 066h, 089h, 046h, 0e2h, 0c4h, 05eh, 006h, 026h, 08bh, 047h, 01fh, 0c4h, 05eh ; 0x0790
        DB 006h, 026h, 02bh, 047h, 01bh, 0f7h, 0eeh, 0c4h, 05eh, 006h, 099h, 026h, 0f7h, 07fh ; 0x079e
        DB 02dh, 0c4h, 05eh, 006h, 026h, 003h, 047h, 01bh, 066h, 098h, 066h, 089h, 046h, 0deh ; 0x07ac
        DB 08bh, 07eh, 0deh, 08bh, 046h, 0e2h, 089h, 046h, 0dch, 057h, 0ffh, 076h, 0dch, 0c4h ; 0x07ba
        DB 05eh, 006h, 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh ; 0x07c8
        DB 026h, 0ffh, 05fh, 01ch, 083h, 0c4h, 008h, 046h, 0c4h, 05eh, 006h, 026h, 039h, 077h ; 0x07d6
        DB 02dh, 07dh, 089h, 06ah, 0ffh, 068h, 000h, 000h, 068h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; 0x07e4 | st5@ (12,0x1dab) park @0x07ed; st2@ (12,0x1dab) park @0x07ea
        DB 026h, 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 01eh, 00ch, 04fh, 026h, 0ffh ; 0x07f2
        DB 05fh, 02ch, 083h, 0c4h, 00ah, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0800

SEG48C  ENDS
        END
