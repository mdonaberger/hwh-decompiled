; H9C.ASM (was H0BCE12D2.ASM - 8.3 rename at wiring, ticket 003-task-wire9-exe) - HH16.EXE ord-9 cell [0x0bce,0x12d2) (1796 B of 11903; seg 9 gid 0x1040, actor_manager band (atlas 3 files)).
; NEAR TWIN (measured this session): fixup tables identical (228/228); data differs at ONE cluster [0x0634,0x0639) (6 B, inside the 28-B fn @0x0622) - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census: 51 fns (1E-class) 11,077 B + 13 runs 826 B = 11,903 checksum-true; 228 fixups by-tgt 1:59 10:2 22:10 25:2 37:49 8:41 9:50(self) IMP:15 (DDEML modref-2 ord 113 x15); 125 far-call sites (masked 500).
; zone md5 a9a83cdf28c70c77882b4ca50550ffa4 fixups 8 span 1796 B
; DEBT CLASSES: st3 -> (1,*)x59 CRT scaffold; (37,*)x49 (8,*)x41 (22,*)x10 (25,*)(10,*) neighbor providers; IMP -> @OpIMP_0002$qnv umbrella (DDEML ord 113 x15; per-ord public mints from IMPORT.LIB at wiring); (9,*)x50 SELF = PUBLIC @Op9_<off>$qnv; st2/st5 -> DGROUP rebinds.
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG09C group in both EXE RSPs target-offset order (retires the SEG09C cushion row); WORD SEGDEF.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op37_0e33$qnv:FAR

        PUBLIC  @Op9_0bce$qnv
        PUBLIC  @Op9_1057$qnv
        PUBLIC  @Op9_114e$qnv
        PUBLIC  @Op9_11ae$qnv
        PUBLIC  @Op9_1241$qnv
SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG09C

FN0bce:
@Op9_0bce$qnv:
        DB 08ch, 0d0h                                  ; ; 0xbce
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 042h, 000h ; ; 0xbd0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0xbdb 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 060h, 004h, 066h ; ; 0xbe0
        DB 0c7h, 046h, 0e8h, 000h, 000h, 000h, 000h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; ; 0xbf0; e8 -> 0x0bf5 intra-cell
        DB 001h, 066h, 026h, 08bh, 047h, 004h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h ; ; 0xc00
        DB 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 004h, 066h, 0c1h, 0fah ; ; 0xc10
        DB 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h ; ; 0xc20
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 004h, 066h, 0c1h, 0fah, 010h ; ; 0xc30
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; ; 0xc40
        DB 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 004h, 066h, 0c1h, 0fah, 018h, 066h ; ; 0xc50
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0xc60
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 06ah ; ; 0xc70
        DB 01ch, 016h, 08dh, 046h, 0bch, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; ; 0xc80
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 038h, 083h, 0c4h, 00ch, 066h, 083h, 046h, 0e8h, 01ch, 066h, 08bh ; ; 0xc90; e8 -> 0x72bb cross-cell
        DB 046h, 0e8h, 066h, 089h, 046h, 0e4h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh ; ; 0xca0; e8 -> 0x-69f6 cross-cell
        DB 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 0fah, 026h ; ; 0xcb0
        DB 08bh, 007h, 089h, 046h, 0f8h, 066h, 06ah, 002h, 016h, 08dh, 046h, 0f8h, 050h, 0ffh, 076h, 008h ; ; 0xcc0
        DB 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 038h, 083h, 0c4h, 00ch ; ; 0xcd0
        DB 066h, 083h, 046h, 0e8h, 002h, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h ; ; 0xce0; e8 -> 0x-2f18 cross-cell
        DB 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h ; ; 0xcf0
        DB 040h, 066h, 00fh, 0b7h, 0c0h, 066h, 0c1h, 0e0h, 003h, 066h, 001h, 046h, 0e8h, 033h, 0f6h, 08bh ; ; 0xd00; e8 -> 0x0342 cross-cell
        DB 046h, 0fch, 08bh, 056h, 0fah, 083h, 0c2h, 002h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 0e9h, 08ah ; ; 0xd10
        DB 000h, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; ; 0xd20
        DB 0f4h, 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 066h ; ; 0xd30
        DB 00fh, 0b7h, 0c0h, 066h, 06bh, 0c0h, 00ch, 066h, 089h, 046h, 0d8h, 0c4h, 05eh, 0f4h, 066h, 026h ; ; 0xd40
        DB 08bh, 007h, 066h, 089h, 046h, 0ech, 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 004h, 089h, 046h, 0f0h ; ; 0xd50
        DB 066h, 08bh, 046h, 0e8h, 066h, 02bh, 046h, 0e4h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 066h, 08bh ; ; 0xd60; e8 -> 0x38cc cross-cell
        DB 056h, 0e8h, 066h, 02bh, 056h, 0e4h, 066h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h ; ; 0xd70; e8 -> 0x38da cross-cell
        DB 089h, 046h, 0f2h, 066h, 06ah, 008h, 016h, 08dh, 046h, 0ech, 050h, 0ffh, 076h, 008h, 0ffh, 076h ; ; 0xd80
        DB 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 038h, 083h, 0c4h, 00ch, 066h, 08bh ; ; 0xd90
        DB 046h, 0d8h, 066h, 001h, 046h, 0e8h, 046h, 083h, 046h, 0f4h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh ; ; 0xda0; e8 -> 0x-6f12 cross-cell
        DB 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h ; ; 0xdb0
        DB 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 00fh, 087h, 054h, 0ffh, 033h, 0f6h, 08bh ; ; 0xdc0
        DB 046h, 0fch, 08bh, 056h, 0fah, 083h, 0c2h, 002h, 089h, 046h, 0f6h, 089h, 056h, 0f4h, 0ebh, 051h ; ; 0xdd0
        DB 0c4h, 05eh, 0f4h, 026h, 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f4h ; ; 0xde0
        DB 026h, 08bh, 057h, 004h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 066h, 00fh ; ; 0xdf0
        DB 0b7h, 0c0h, 066h, 06bh, 0c0h, 00ch, 066h, 089h, 046h, 0d8h, 066h, 0ffh, 076h, 0d8h, 0c4h, 05eh ; ; 0xe00
        DB 0f4h, 026h, 0ffh, 077h, 00ch, 026h, 0ffh, 077h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; ; 0xe10
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 038h, 083h, 0c4h, 00ch, 046h, 083h, 046h, 0f4h ; ; 0xe20
        DB 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah ; ; 0xe30
        DB 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 077h ; ; 0xe40
        DB 08fh, 066h, 08bh, 046h, 0e8h, 066h, 089h, 046h, 0e0h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; ; 0xe50; e8 -> 0x-6843 cross-cell
        DB 001h, 026h, 0ffh, 077h, 022h, 026h, 0ffh, 077h, 020h ; ; 0xe60
        CALL    FAR PTR @Op37_0e33$qnv                 ; ; 0xe69 9a +st3 -> (37,0x0e33) EMITTED
        DB 066h, 0c1h                                  ; ; 0xe6e
        DB 0e0h, 010h, 066h, 00fh, 0ach, 0d0h, 010h, 083h, 0c4h, 004h, 066h, 089h, 046h, 0dch, 066h, 0ffh ; ; 0xe70
        DB 076h, 0dch, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 0ffh, 077h, 026h, 026h, 0ffh ; ; 0xe80
        DB 077h, 024h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh ; ; 0xe90
        DB 05fh, 038h, 083h, 0c4h, 00ch, 066h, 08bh, 046h, 0dch, 066h, 001h, 046h, 0e8h, 066h, 08bh, 046h ; ; 0xea0; e8 -> 0x-65eb cross-cell
        DB 0e8h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 066h, 08bh, 056h, 0e8h, 066h ; ; 0xeb0; e8 -> 0x3419 cross-cell; e8 -> 0x-2fd9 cross-cell
        DB 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh ; ; 0xec0
        DB 0c2h, 066h, 08bh, 056h, 0e8h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h ; ; 0xed0; e8 -> 0x-2fc3 cross-cell
        DB 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 066h, 08bh, 056h, 0e8h, 066h, 0c1h, 0fah, 018h, 066h ; ; 0xee0; e8 -> 0x-2fad cross-cell
        DB 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; ; 0xef0
        DB 001h, 066h, 026h, 089h, 047h, 00ch, 08dh, 046h, 0bch, 016h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh ; ; 0xf00
        DB 0b7h, 00eh, 001h, 026h, 0ffh, 0b7h, 00ch, 001h, 0b9h, 010h, 000h ; ; 0xf10
        CALL    FAR PTR @Op1_480f$qnv                  ; ; 0xf1b 9a +st3 -> (1,0x480f) EMITTED
        DB 066h, 0c7h, 046h, 0cch, 000h, 000h, 000h, 000h, 0c7h, 046h, 0d0h, 0ffh, 0ffh, 0c4h, 05eh, 006h ; ; 0xf20
        DB 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 016h, 089h, 046h, 0d2h, 066h, 08bh, 046h, 0e4h ; ; 0xf30
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 066h, 08bh, 056h, 0e4h, 066h, 0c1h, 0fah, 008h, 081h, 0e2h ; ; 0xf40
        DB 0ffh, 000h, 00bh, 0c2h, 089h, 046h, 0d4h, 066h, 08bh, 046h, 0e0h, 025h, 0ffh, 000h, 0c1h, 0e0h ; ; 0xf50
        DB 008h, 066h, 08bh, 056h, 0e0h, 066h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 089h ; ; 0xf60
        DB 046h, 0d6h, 06ah, 001h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 066h, 026h, 08bh, 047h ; ; 0xf70
        DB 004h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 006h, 026h, 0c4h ; ; 0xf80
        DB 09fh, 00ch, 001h, 066h, 026h, 08bh, 057h, 004h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh ; ; 0xf90
        DB 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh ; ; 0xfa0
        DB 00ch, 001h, 066h, 026h, 08bh, 057h, 004h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h ; ; 0xfb0
        DB 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; ; 0xfc0
        DB 001h, 066h, 026h, 08bh, 057h, 004h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; ; 0xfd0
        DB 000h, 066h, 00bh, 0c2h, 066h, 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; ; 0xfe0
        DB 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 06ah, 01ch, 016h, 08dh, 046h, 0bch ; ; 0xff0
        DB 050h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh ; ; 0x1000
        DB 038h, 083h, 0c4h, 00ch, 06ah, 001h, 066h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h ; ; 0x1010
        DB 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 024h, 083h, 0c4h, 00ah, 066h, 06ah, 010h, 0c4h ; ; 0x1020
        DB 05eh, 006h, 026h, 0ffh, 0b7h, 00eh, 001h, 026h, 0ffh, 0b7h, 00ch, 001h, 0ffh, 076h, 008h, 0ffh ; ; 0x1030
        DB 076h, 006h, 0c4h, 05eh, 006h, 026h, 0c4h, 01fh, 026h, 0ffh, 05fh, 038h, 083h, 0c4h, 00ch, 05eh ; ; 0x1040
        DB 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh    ; ; 0x1050
FN1057:
@Op9_1057$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; ; 0x1057
        DB 0d8h, 0b8h, 00ch, 000h                      ; ; 0x1060
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x1064 9a +st3 -> (1,0x41cb) EMITTED
        DB 056h, 057h, 0c4h, 05eh, 006h, 066h, 026h    ; ; 0x1069
        DB 083h, 0bfh, 00ch, 001h, 000h, 00fh, 084h, 0cch, 000h, 0c4h, 05eh, 006h, 026h, 0c4h, 09fh, 00ch ; ; 0x1070
        DB 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch, 089h, 056h, 0fah, 033h ; ; 0x1080
        DB 0ffh, 08bh, 046h, 0fch, 08bh, 056h, 0fah, 083h, 0c2h, 002h, 089h, 046h, 0f8h, 089h, 056h, 0f6h ; ; 0x1090
        DB 0e9h, 080h, 000h, 033h, 0f6h, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 047h, 00ah, 066h, 089h, 046h ; ; 0x10a0
        DB 0f2h, 0ebh, 049h, 0c4h, 05eh, 0f2h, 066h, 026h, 0c7h, 047h, 008h, 000h, 000h, 000h, 000h, 0c4h ; ; 0x10b0
        DB 05eh, 0f2h, 026h, 0f6h, 047h, 004h, 004h, 074h, 021h, 0c4h, 05eh, 0f6h, 066h, 026h, 0ffh, 037h ; ; 0x10c0
        DB 0ffh, 076h, 0f4h, 0ffh, 076h, 0f2h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 0c4h, 05eh, 006h, 026h ; ; 0x10d0
        DB 0c4h, 01fh, 026h, 0ffh, 09fh, 0a8h, 000h, 083h, 0c4h, 00ch, 046h, 033h, 0c0h, 0b9h, 0ffh, 0ffh ; ; 0x10e0; st5@0x10ee IMPORT#2:113 RAW/DEBT
        DB 083h, 046h, 0f2h, 00ch, 015h, 000h, 000h, 0d3h, 0e0h, 001h, 046h, 0f4h, 0c4h, 05eh, 0f6h, 026h ; ; 0x10f0
        DB 08bh, 047h, 004h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f6h, 026h, 08bh, 057h, 004h ; ; 0x1100
        DB 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c6h, 077h, 095h, 047h, 083h ; ; 0x1110
        DB 046h, 0f6h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h ; ; 0x1120
        DB 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh ; ; 0x1130
        DB 0c7h, 00fh, 087h, 05eh, 0ffh, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x1140
FN114e:
@Op9_114e$qnv:
        DB 08ch, 0d0h                                  ; ; 0x114e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; ; 0x1150
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x115b 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 039h, 0c4h, 05eh, 006h, 026h ; ; 0x1160
        DB 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h, 046h, 0fch, 089h ; ; 0x1170
        DB 056h, 0fah, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh ; ; 0x1180
        DB 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 08dh, 066h ; ; 0x1190
        DB 0feh, 01fh, 05dh, 04dh, 0cbh, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; ; 0x11a0
FN11ae:
@Op9_11ae$qnv:
        DB 08ch, 0d0h                                  ; ; 0x11ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; ; 0x11b0
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x11bb 9a +st3 -> (1,0x41cb) EMITTED
        DB 08bh, 04eh, 00eh, 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 060h, 0c4h ; ; 0x11c0
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h ; ; 0x11d0
        DB 046h, 0fch, 089h, 056h, 0fah, 083h, 0f9h, 001h, 07ch, 038h, 0c4h, 05eh, 0fah, 026h, 08bh, 007h ; ; 0x11e0
        DB 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h ; ; 0x11f0
        DB 0e2h, 0ffh, 000h, 00bh, 0c2h, 040h, 03bh, 0c1h, 072h, 018h, 08bh, 0c1h, 06bh, 0c0h, 00eh, 0c4h ; ; 0x1200
        DB 05eh, 0fah, 003h, 0d8h, 066h, 026h, 08bh, 047h, 0f4h, 0c4h, 05eh, 00ah, 066h, 026h, 089h, 007h ; ; 0x1210
        DB 0ebh, 00bh, 0c4h, 05eh, 00ah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 0ebh, 00bh, 0c4h ; ; 0x1220
        DB 05eh, 00ah, 066h, 026h, 0c7h, 007h, 000h, 000h, 000h, 000h, 08dh, 066h, 0feh, 01fh, 05dh, 04dh ; ; 0x1230
        DB 0cbh                                        ; ; 0x1240
FN1241:
@Op9_1241$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 008h, 000h ; ; 0x1241
        CALL    FAR PTR @Op1_41cb$qnv                  ; ; 0x124e 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 066h, 026h, 083h, 0bfh, 00ch, 001h, 000h, 074h, 068h, 0c4h ; ; 0x1253
        DB 05eh, 006h, 026h, 0c4h, 09fh, 00ch, 001h, 026h, 08bh, 047h, 01eh, 026h, 08bh, 057h, 01ch, 089h ; ; 0x1260
        DB 046h, 0fch, 089h, 056h, 0fah, 033h, 0c9h, 08bh, 046h, 0fch, 08bh, 056h, 0fah, 083h, 0c2h, 002h ; ; 0x1270
        DB 089h, 046h, 0f8h, 089h, 056h, 0f6h, 0ebh, 01fh, 0c4h, 05eh, 0f6h, 066h, 026h, 08bh, 007h, 066h ; ; 0x1280
        DB 03bh, 046h, 00ah, 075h, 00dh, 08bh, 056h, 0f8h, 08bh, 046h, 0f6h, 08dh, 066h, 0feh, 01fh, 05dh ; ; 0x1290
        DB 04dh, 0cbh, 041h, 083h, 046h, 0f6h, 00eh, 0c4h, 05eh, 0fah, 026h, 08bh, 007h, 025h, 0ffh, 000h ; ; 0x12a0
        DB 0c1h, 0e0h, 008h, 0c4h, 05eh, 0fah, 026h, 08bh, 017h, 0c1h, 0eah, 008h, 081h, 0e2h, 0ffh, 000h ; ; 0x12b0
        DB 00bh, 0c2h, 040h, 03bh, 0c1h, 077h, 0c1h, 033h, 0d2h, 033h, 0c0h, 08dh, 066h, 0feh, 01fh, 05dh ; ; 0x12c0
        DB 04dh, 0cbh                                  ; ; 0x12d0
; EXTRN demanded: @Op1_41cb$qnv, @Op1_480f$qnv, @Op37_0e33$qnv
; DEBT rows:
;   0x10ee st5 -> IMPORT#2:113

SEG09C  ENDS
        END
