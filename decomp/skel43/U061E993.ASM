; U061E993.ASM - UNLOCK.EXE ord-30 cell [0x061e,0x0993) (885 B of 2451; seg 30 gid 0x10e8, census).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 2,451; fixup TABLES DIFFER (85/85 records, identical soffset sets; 2 far-call targets shifted per binary: H -> 0x6111, 0x6056, U -> 0x6021, 0x5f66); data differs at 82 B in 23 clusters of the per-binary DGROUP-immediate class (
;         [0x0069,0x006b) [0x00a1,0x00a7) [0x0166,0x016c) [0x01e9,0x01eb)
;         [0x0219,0x021f) [0x024c,0x0252) [0x0284,0x028a) [0x02b4,0x02ba)
;         [0x030b,0x0311) [0x03e3,0x03e9) [0x04d4,0x04da) [0x0565,0x0567)
;         [0x0595,0x0597) [0x0641,0x0647) [0x0690,0x0696) [0x0703,0x0709)
;         [0x0781,0x0787) [0x07b7,0x07bd) [0x07c7,0x07c9) [0x07e6,0x07ec)
;         [0x0816,0x081c) [0x0928,0x092e) [0x0956,0x095c)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 17 fns (1E-class) 2,344 B + 3 runs 107 B = 2,451 checksum-true (both binaries, identical span tables); 85 fixups by-tgt 1:23 11:13 21:6 22:4 25:3 31:2 37:10 38:4 4:3 IMP:17; by-stype st3 68 / st5 17; 68 far-call sites.; 17 of the rows are IMPORT-band imm/call sites (@OpIMP umbrella; parked RAW where not 9a)
; zone md5 ed18d19ee26f58529b56978a78b0e799 fixups 29 span 885 B
; DEBT CLASSES: st3 -> (1,*) CRT x23, (11,*) x13, (21,*) x6, (22,*) x4, (25,*) x3, (31,*) x2, (37,*) x10, (38,*) x4, (4,*) x3 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; zero standing @Op scaffolds - no own publics this round); IMP:x17 -> @OpIMP umbrellas (IMPORT#2/#3 band, 2 modref, landed, no IMPORT.LIB rows); ; ZERO self 9a far-calls (no fold sites); st5 x17 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG30C group in both EXE RSPs target-offset order (this chain slots between the SEG29C cells and the S43PB3A pad (SEG31C); DEF ordinal 30 by first appearance); WORD SEGDEF at the 0x061e start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_480f$qnv:FAR
        EXTRN   @Op31_5f66$qnv:FAR
        EXTRN   @Op31_6021$qnv:FAR
        EXTRN   @Op37_0284$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op37_0ddd$qnv:FAR

        PUBLIC  @Op30_07d3$qnv
        PUBLIC  @Op30_0942$qnv
        PUBLIC  @Op30_0904$qnv
        PUBLIC  @Op30_08a7$qnv
        PUBLIC  @Op30_061e$qnv
        PUBLIC  @Op30_06d3$qnv
        PUBLIC  @Op30_0715$qnv
        PUBLIC  @Op30_0865$qnv
        PUBLIC  @Op30_0886$qnv
SEG30C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG30C

FN061e:
@Op30_061e$qnv:
        DB 08ch, 0d0h                                  ; 0x061e
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0620
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 006h, 066h, 083h, 07eh, 008h, 000h, 075h, 013h, 0ffh, 076h, 008h, 01eh ; 0x0630
        DB 068h, 08fh, 023h, 01eh, 068h, 07dh, 023h    ; 0x0640
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0647 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 033h                      ; 0x064c
        DB 0f6h, 08bh, 046h, 00ah, 08bh, 056h, 008h, 083h, 0c2h, 002h, 089h, 046h, 0fch, 089h, 056h, 0fah ; 0x0650
        DB 0ebh, 023h, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 039h, 03fh, 075h, 013h, 0c4h, 05eh, 0fah ; 0x0660
        DB 026h, 08bh, 057h, 002h, 026h, 08bh, 007h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0670
        DB 046h, 083h, 046h, 0fah, 004h, 0c4h, 05eh, 008h, 026h, 039h, 037h, 07fh, 0d5h, 057h, 01eh, 068h ; 0x0680
        DB 0b3h, 023h, 01eh, 068h, 099h, 023h          ; 0x0690
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0696 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 033h, 0d2h                ; 0x069b
        DB 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x06a0
FN06ab:
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x06ab
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x06b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x009a 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 046h, 006h, 0c1h                      ; 0x06bc
        DB 0e0h, 002h, 0c4h, 05eh, 008h, 003h, 0d8h, 026h, 08bh, 057h, 004h, 026h, 08bh, 047h, 002h, 01fh ; 0x06c0
        DB 05dh, 04dh, 0cbh                            ; 0x06d0
FN06d3:
@Op30_06d3$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x06d3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x00c2 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x06e4
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x06ea 9a +st3 -> (37,0x0833) EMITTED
        DB 083h                                        ; 0x06ef
        DB 0c4h, 004h                                  ; 0x06f0
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x06f2 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 016h                      ; 0x06f7
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x06fb 9a +st3 -> (37,0x0284) EMITTED
        DB 050h, 01eh, 068h, 0cbh, 023h, 01eh, 068h, 0bdh, 023h ; 0x0700
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0709 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h                                  ; 0x070e
        DB 00ah, 01fh, 05dh, 04dh, 0cbh                ; 0x0710
FN0715:
@Op30_0715$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x0715
        DB 004h, 000h                                  ; 0x0720
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0105 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 033h, 0f6h, 0ebh, 064h, 08bh, 0c6h, 0c1h, 0e0h ; 0x0727
        DB 002h, 0c4h, 05eh, 006h, 003h, 0d8h, 026h, 08bh, 047h, 004h, 026h, 08bh, 057h, 002h, 089h, 046h ; 0x0730
        DB 0fch, 089h, 056h, 0fah, 0c4h, 05eh, 0fah, 066h, 026h, 083h, 07fh, 002h, 000h, 074h, 013h, 0c4h ; 0x0740
        DB 05eh, 0fah, 026h, 0ffh, 077h, 004h, 026h, 0ffh, 077h, 002h ; 0x0750
        CALL    FAR PTR @Op37_0ddd$qnv                 ; 0x075a 9a +st3 -> (37,0x0ddd) EMITTED
        DB 083h                                        ; 0x075f
        DB 0c4h, 004h, 0ffh, 076h, 0fch, 0ffh, 076h, 0fah ; 0x0760
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x0768 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x076d
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0770 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 016h                      ; 0x0775
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x0779 9a +st3 -> (37,0x0284) EMITTED
        DB 050h, 01eh                                  ; 0x077e
        DB 068h, 0f2h, 023h, 01eh, 068h, 0e4h, 023h    ; 0x0780
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0787 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 046h                      ; 0x078c
        DB 0c4h, 05eh, 006h, 026h, 039h, 037h, 07fh, 094h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0790
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x079e 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h                            ; 0x07a3
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x07a6 9a +st3 -> (37,0x0284) EMITTED
        DB 00bh, 0c0h, 074h, 016h                      ; 0x07ab
        CALL    FAR PTR @Op37_0284$qnv                 ; 0x07af 9a +st3 -> (37,0x0284) EMITTED
        DB 050h, 01eh, 068h, 012h, 024h, 01eh, 068h, 004h, 024h ; 0x07b4
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x07bd 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 0c7h, 006h, 006h, 05ah, 000h, 000h, 05eh, 08dh, 066h, 0feh, 01fh ; 0x07c2
        DB 05dh, 04dh, 0cbh                            ; 0x07d0
@Op30_07d3$qnv:                         ; = the XL1628-requested provider mint (seg 30 offset 0x07d3)
FN07d3:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x07d3
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01c2 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 006h, 00eh ; 0x07e4
        DB 0e8h, 02bh, 0feh, 083h, 0c4h, 006h, 08bh, 0d8h, 08eh, 0c2h, 026h, 08ah, 047h, 014h, 01fh, 05dh ; 0x07f0; e8 -> 0x061e intra-cell
        DB 04dh, 0cbh                                  ; 0x0800
FN0802:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0802
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x01f2 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 006h, 00eh ; 0x0814
        DB 0e8h, 0fbh, 0fdh, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h ; 0x0820; e8 -> 0x061e intra-cell
        DB 083h, 07fh, 00ah, 000h, 074h, 028h, 080h, 07eh, 008h, 000h, 074h, 019h, 0c4h, 05eh, 0fah, 026h ; 0x0830
        DB 0ffh, 077h, 00ah                            ; 0x0840
        CALL    FAR PTR @Op31_6021$qnv                 ; 0x0843 9a +st3 -> (31,0x6021) EMITTED
        DB 083h, 0c4h, 002h, 052h, 050h                ; 0x0848
        CALL    FAR PTR @Op31_5f66$qnv                 ; 0x084d 9a +st3 -> (31,0x5f66) EMITTED
        DB 083h, 0c4h, 004h, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 00ah, 000h, 000h, 08dh, 066h ; 0x0852
        DB 0feh, 01fh, 05dh, 04dh, 0cbh                ; 0x0860
FN0865:
@Op30_0865$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x0865
        DB 0c0h                                        ; 0x0870
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0254 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 0ffh, 076h, 006h, 00eh, 0e8h, 083h, 0ffh, 083h ; 0x0876; e8 -> 0x0802 intra-cell
        DB 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh          ; 0x0880
FN0886:
@Op30_0886$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h ; 0x0886
        DB 033h, 0c0h                                  ; 0x0890
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0275 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 001h, 0ffh, 076h, 006h, 00eh, 0e8h, 062h, 0ffh ; 0x0897; e8 -> 0x0802 intra-cell
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x08a0
@Op30_08a7$qnv:                         ; = the XL1628-requested provider mint (seg 30 offset 0x08a7)
FN08a7:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh ; 0x08a7
        DB 0d8h, 0b8h, 004h, 000h                      ; 0x08b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0297 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0ffh, 076h, 006h, 00eh, 0e8h, 012h    ; 0x08b9; e8 -> 0x01d3 cross-cell
        DB 0f9h, 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h, 0fah, 033h, 0f6h, 0ebh, 019h, 08bh, 0c6h ; 0x08c0
        DB 0c1h, 0e0h, 002h, 0c4h, 05eh, 0fah, 003h, 0d8h, 026h, 0c4h, 05fh, 002h, 026h, 0ffh, 037h, 00eh ; 0x08d0
        DB 0e8h, 0a3h, 0ffh, 083h, 0c4h, 002h, 046h, 0c4h, 05eh, 0fah, 026h, 039h, 037h, 07fh, 0dfh, 0ffh ; 0x08e0; e8 -> 0x0886 intra-cell
        DB 076h, 0fch, 0ffh, 076h, 0fah, 00eh, 0e8h, 0dah, 0fdh, 083h, 0c4h, 004h, 05eh, 08dh, 066h, 0feh ; 0x08f0; e8 -> 0x06d3 intra-cell
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0900
@Op30_0904$qnv:                         ; = the XL1628-requested provider mint (seg 30 offset 0x0904)
FN0904:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 006h ; 0x0904
        DB 000h                                        ; 0x0910
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02f4 9a +st3 -> (1,0x41cb) X2942
        DB 08bh, 046h, 006h, 089h, 046h, 0fah, 08bh, 046h, 008h, 089h ; 0x0916
        DB 046h, 0f8h, 066h, 0ffh, 076h, 0f8h, 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 00eh, 0e8h ; 0x0920; e8 -> 0x04b6 cross-cell
        DB 084h, 0fbh, 083h, 0c4h, 008h, 089h, 046h, 0fch, 08bh, 046h, 0fch, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0930
        DB 04dh, 0cbh                                  ; 0x0940
@Op30_0942$qnv:                         ; = the XL1628-requested provider mint (seg 30 offset 0x0942)
FN0942:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 000h ; 0x0942
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0332 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 036h, 004h, 05ah, 0ffh, 036h, 002h, 05ah, 0ffh, 076h, 006h, 00eh ; 0x0954
        DB 0e8h, 0bbh, 0fch, 083h, 0c4h, 006h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0ffh, 076h, 00ah, 0ffh ; 0x0960; e8 -> 0x061e intra-cell
        DB 076h, 008h, 0c4h, 05eh, 0fah, 026h, 0c4h, 05fh, 002h, 026h, 08bh, 007h, 005h, 002h, 000h, 026h ; 0x0970
        DB 0ffh, 077h, 002h, 050h, 0b9h, 008h, 000h    ; 0x0980
        CALL    FAR PTR @Op1_480f$qnv             ; 0x036a 9a +st3 -> (1,0x480f) X2942
        DB 08dh, 066h, 0feh, 01fh                      ; 0x098c
        DB 05dh, 04dh, 0cbh                            ; 0x0990

SEG30C  ENDS
        END
