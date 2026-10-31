; U057CBD7.ASM - UNLOCK.EXE ord-10 cell [0x057c,0x0bd7) (1627 B of 7836; seg 10 gid 0x1048, census band).
; NEAR TWIN (measured this session): fixup tables identical (185/185); data differs at EIGHT per-binary immediate sites (16 B in 8 clusters of 2 B: [0x1535,0x1537) H=32 12 U=26 0b; [0x157a,0x157c) same pair; [0x1dcf,0x1dd1) H=1c 34 U=04 2d; [0x1dd3,0x1dd5) H=38 12 U=2c 0b; [0x1dea,0x1dec) same pair; [0x1dee,0x1df0) H=45 12 U=39 0b; [0x1e40,0x1e42) H=36 12 U=2a 0b; [0x1e65,0x1e67) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 64 fns (1E-class) 7,017 B + 17 runs 819 B = 7,836 checksum-true (both binaries, identical span tables); 185 fixups by-tgt 1:70 12:1 14:6 24:1 25:19 28:5 8:5 9:6 IMP:8 a:64; by-stype st2 7 / st3 170 / st5 8; 118 far-call sites.; 8 of the st5/st3 rows are IMPORT-band imm/call sites (@OpIMP_0003 umbrella; parked RAW where not 9a)
; zone md5 355d45e23813c571b1ec47daf79d4a57 fixups 19 span 1627 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold (@Op1_41b4 class, landed); (18,12f7)(20,0e39)(20,10bd)(20,19ce)(20,1e01)(37,0269)(37,0284)(37,147c)(8,0352)(8,0b95)(8,0c2a)(8,0d9a) neighbor providers (NEW EXT43 scaffold mints); (9,*)(40,*)(36,0de0)(37,0ddd)(37,103c) real providers (landed); IMP:8 -> @OpIMP_0003 umbrella (landed, no IMPORT.LIB rows); st2 (10,*) self base slots -> DGROUP EH rebind; st5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG10C group in both EXE RSPs target-offset order (the S43PA4 split: SEG11C..SEG13C cushions S43PA4A slot between the SEG10C/SEG14C bands); WORD SEGDEF at the 0x057c start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-exe-w2, org run 20261024-0252, lane ExeW2. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op37_0269$qnv:FAR
        EXTRN   @Op37_0284$qnv:FAR

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG10C

FN057c:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x057c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0580
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0589 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah                                  ; 0x058e
        DB 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x0590
        DB 026h, 0ffh, 01fh, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah ; 0x05a0
        DB 000h, 074h, 015h, 06ah, 000h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x05b0
        DB 01fh, 026h, 0ffh, 05fh, 03ch, 083h, 0c4h, 006h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x05c0
FN05cf:
        DB 08ch                                        ; 0x05cf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x05d0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x05dc 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00ah, 00bh, 0f6h, 075h, 01fh, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x05e1
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 02ch, 083h, 0c4h, 004h, 0c4h, 05eh, 006h, 026h ; 0x05f0
        DB 0c7h, 047h, 011h, 000h, 000h, 0e9h, 0a9h, 000h, 016h, 08dh, 046h, 0fah, 050h, 056h, 0ffh, 076h ; 0x0600
        DB 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 00ah ; 0x0610
        DB 089h, 056h, 0f8h, 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 00fh, 084h, 082h, 000h, 0ffh ; 0x0620
        DB 076h, 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h ; 0x0630
        DB 0c4h, 004h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 066h, 083h, 07eh, 0fah, 000h, 074h, 01bh, 0ffh ; 0x0640
        DB 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h ; 0x0650
        DB 01fh, 026h, 0ffh, 05fh, 050h, 083h, 0c4h, 008h, 0ebh, 01ah, 0c4h, 05eh, 006h, 066h, 026h, 08bh ; 0x0660
        DB 047h, 008h, 066h, 03bh, 046h, 0f6h, 075h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f2h, 066h ; 0x0670
        DB 026h, 089h, 047h, 008h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 03bh, 046h, 0f6h ; 0x0680
        DB 075h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0f2h, 066h, 026h, 089h, 047h, 004h, 0ffh, 076h ; 0x0690
        DB 0f8h, 0ffh, 076h, 0f6h, 0c4h, 05eh, 0f6h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 004h, 083h, 0c4h ; 0x06a0
        DB 004h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06b0
FN06b9:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech    ; 0x06b9
        DB 01eh, 08eh, 0d8h, 033h, 0c0h                ; 0x06c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x06c5 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ebh, 030h, 0c4h, 05eh, 006h, 026h          ; 0x06ca
        DB 0ffh, 077h, 00ah, 026h, 0ffh, 077h, 008h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 008h, 026h, 0c4h ; 0x06d0
        DB 01fh, 026h, 0ffh, 05fh, 048h, 083h, 0c4h, 004h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; 0x06e0
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 028h, 083h, 0c4h, 006h, 0c4h, 05eh, 006h, 066h ; 0x06f0
        DB 026h, 083h, 07fh, 008h, 000h, 075h, 0c5h, 01fh, 05dh, 04dh, 0cbh ; 0x0700
FN070b:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x070b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0710
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0717 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h                      ; 0x071c
        DB 026h, 083h, 07fh, 004h, 000h, 074h, 020h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh ; 0x0720
        DB 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 048h ; 0x0730
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 01fh, 05dh, 04dh, 0cbh ; 0x0740
FN074e:
        DB 08ch, 0d0h                                  ; 0x074e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0750
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x075b 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; 0x0760
        DB 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h ; 0x0770
        DB 07eh, 0fah, 000h, 074h, 00ch, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 0fah, 066h, 026h, 089h, 047h ; 0x0780
        DB 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0790
FN0798:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x0798
        DB 08eh, 0d8h, 0b8h, 004h, 000h                ; 0x07a0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07a5 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 00ah          ; 0x07aa
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h ; 0x07b0
        DB 0c4h, 00ah, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 01ah, 0ffh ; 0x07c0
        DB 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 040h, 083h ; 0x07d0
        DB 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x07e0
        DB 04dh, 0cbh                                  ; 0x07f0
FN07f2:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x07f2
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x07ff 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0804
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 01fh, 083h, 0c4h, 00ah, 089h, 056h, 0fch, 089h ; 0x0810
        DB 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 074h, 016h, 0ffh, 076h, 00ch, 0ffh, 076h, 0fch, 0ffh ; 0x0820
        DB 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 044h, 083h, 0c4h, 006h, 0c4h ; 0x0830
        DB 05eh, 006h, 026h, 0c7h, 047h, 011h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0840
FN084f:
        DB 08ch                                        ; 0x084f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0850
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x085c 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0861
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0870
        DB 078h, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h, 00bh, 046h, 0f8h ; 0x0880
        DB 074h, 01ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh ; 0x0890
        DB 05fh, 048h, 083h, 0c4h, 004h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 0b8h, 0ffh, 0ffh, 08dh ; 0x08a0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x08b0
FN08b6:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x08b6
        DB 033h, 0c0h                                  ; 0x08c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08c2 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh ; 0x08c7
        DB 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 064h ; 0x08d0
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x08e0
FN08e7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x08e7
        DB 0d8h, 033h, 0c0h                            ; 0x08f0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x08f3 9a +st3 -> (1,0x41cb) EMITTED
        DB 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x08f8
        DB 00ah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h ; 0x0900
        DB 0c4h, 05fh, 004h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 068h, 083h, 0c4h, 00ah, 01fh, 05dh, 04dh ; 0x0910
        DB 0cbh                                        ; 0x0920
FN0921:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0921
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x092e 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 033h, 0f6h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h ; 0x0933
        DB 046h, 0fah, 0ebh, 032h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh ; 0x0940
        DB 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 008h, 003h, 0f0h, 0ffh, 076h, 0fch ; 0x0950
        DB 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 054h, 083h, 0c4h, 004h ; 0x0960
        DB 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h, 0c7h, 08bh, 0c6h, 05eh ; 0x0970
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0980
FN0987:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x0987
        DB 0d8h, 033h, 0c0h                            ; 0x0990
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0993 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 0ffh, 076h, 00ah, 0c4h, 05eh, 006h, 026h ; 0x0998
        DB 0ffh, 077h, 006h, 026h, 0ffh, 077h, 004h, 0c4h, 05eh, 006h, 026h, 0c4h, 05fh, 004h, 026h, 0c4h ; 0x09a0
        DB 01fh, 026h, 0ffh, 05fh, 070h, 083h, 0c4h, 008h, 01fh, 05dh, 04dh, 0cbh ; 0x09b0
FN09bc:
        DB 08ch, 0d0h, 090h, 045h                      ; 0x09bc
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 00ch, 000h ; 0x09c0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x09c9 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh                                  ; 0x09ce
        DB 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah ; 0x09d0
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 078h ; 0x09e0
        DB 083h, 0c4h, 012h, 089h, 056h, 0f4h, 089h, 046h, 0f2h, 08bh, 046h, 0f2h, 00bh, 046h, 0f4h, 074h ; 0x09f0
        DB 04ah, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah ; 0x0a00
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 08ch, 000h, 083h, 0c4h, 008h, 0c4h, 05eh, 012h, 026h, 089h ; 0x0a10
        DB 057h, 002h, 026h, 089h, 007h, 0ffh, 076h, 018h, 0ffh, 076h, 016h, 0ffh, 076h, 010h, 0ffh, 076h ; 0x0a20
        DB 00eh, 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah ; 0x0a30
        DB 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 088h, 000h, 083h, 0c4h, 010h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0a40
        DB 04dh, 0cbh                                  ; 0x0a50
FN0a52:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0a52
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0a5f 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h ; 0x0a64
        DB 00ch, 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh ; 0x0a70
        DB 026h, 0ffh, 05fh, 078h, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h ; 0x0a80
        DB 00bh, 046h, 0f8h, 074h, 021h, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0a90
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 090h, 000h, 083h, 0c4h, 008h, 08dh ; 0x0aa0
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0ab0
FN0abf:
        DB 08ch                                        ; 0x0abf
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; 0x0ac0
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0acc 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 06ah, 000h, 016h, 08dh, 046h, 0fah, 050h, 06ah, 001h, 0ffh, 076h, 00ch, 0ffh, 076h ; 0x0ad1
        DB 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0ae0
        DB 078h, 083h, 0c4h, 012h, 089h, 056h, 0f8h, 089h, 046h, 0f6h, 08bh, 046h, 0f6h, 00bh, 046h, 0f8h ; 0x0af0
        DB 074h, 01dh, 0ffh, 076h, 00eh, 0ffh, 076h, 0f8h, 0ffh, 076h, 0f6h, 0ffh, 076h, 0fch, 0ffh, 076h ; 0x0b00
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 094h, 000h, 083h, 0c4h, 00ah, 08dh ; 0x0b10
        DB 066h, 0feh, 01fh, 05dh, 04dh, 0cbh          ; 0x0b20
FN0b26:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0b26
        DB 0b8h, 008h, 000h                            ; 0x0b30
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x0b33 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 08bh, 076h, 00eh, 06ah, 000h          ; 0x0b38
        CALL    FAR PTR @Op37_0269$qnv                 ; 0x0b3e 9a +st3 -> (37,0x0269) EMITTED
        DB 083h, 0c4h, 002h, 0c4h, 05eh, 006h, 066h, 026h, 08bh, 047h, 004h, 066h, 089h ; 0x0b43
        DB 046h, 0fah, 0ebh, 056h, 056h, 066h, 0ffh, 076h, 00ah, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h ; 0x0b50
        DB 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 09fh, 0c0h, 000h, 083h, 0c4h, 00ah, 089h, 056h, 0f8h ; 0x0b60
        DB 089h, 046h, 0f6h, 066h, 083h, 07eh, 0f6h, 000h, 074h, 017h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h ; 0x0b70
        DB 011h, 000h, 000h, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; 0x0b80
        DB 0cbh, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; 0x0b90
        DB 054h, 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 066h, 083h, 07eh, 0fah, 000h, 075h ; 0x0ba0
        DB 0a3h                                        ; 0x0bb0
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0bb1 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 007h                      ; 0x0bb6
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0bba 9a +st3 -> (37,0x0284) EMITTED
        DB 0ebh                                        ; 0x0bbf
        DB 003h, 0b8h, 040h, 0ffh, 0c4h, 05eh, 006h, 026h, 089h, 047h, 011h, 033h, 0d2h, 033h, 0c0h, 05eh ; 0x0bc0
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; 0x0bd0

SEG10C  ENDS
        END
