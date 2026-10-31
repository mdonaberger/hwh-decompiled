; U051F92C.ASM - UNLOCK.EXE ord-35 cell [0x051f,0x092c) (1037 B of 7218; seg 35 gid 0x1110, relay band; the U-side chain, correspondence by chain index).
; ; RELAY-SIZE TWIN (re-measured this round, the exe_twin.py law + the
;         relay_scope.py exact alignment): len HH16 7,290 / UNLOCK 7,218
;         (delta +72); fn counts 53/53 EQUAL, span tables PER BINARY
;         (correspondence by chain index); fixup tables 250/247 records;
;         the size difference is a per-ord shift staircase of 7 localized
;         step events +1@0x042e -12@0x0444 +25@0x046c +1@0x04a0 +1@0x04aa
;         +7@0x0623 +49@0x06c8; masked non-fixup twin delta 4539 B in
;         [[20, 22], [173, 175], [199, 201], [384, 390], [408, 416], [462,
;         464], [483, 485], [506, 508], [573, 575], [642, 652], [689,
;         691], [707, 721], [731, 749], [786, 804], [820, 830], [846,
;         848], [856, 858], [912, 914], [978, 984], [1018, 1024], [1062,
;         1283], [1293, 1295], [1303, 1544], [1552, 1648], [1656, 1967],
;         [1976, 2007], [2015, 2061], [2069, 2246], [2257, 2324], [2332,
;         2335], [2343, 2361], [2369, 2396], [2406, 2454], [2463, 2468],
;         [2478, 2738], [2746, 2769], [2781, 2814], [2822, 2841], [2857,
;         2886], [2894, 3521], [3529, 3844], [3852, 4043], [4052, 4241],
;         [4249, 5032], [5040, 5056], [5064, 7218]] clusters.
; H bodies from HH16 bytes, U bodies from UNLOCK bytes (per-side cells, DB-verbatim from each binary's own iso window; EMITTED cross-segment rows carry that side's targets - the EXT43 union covers H u U).
; Segment census: fns 53/53 EQUAL count, span tables per binary (H fn 4,404 B + runs 2,886; U fn 4,389 B + runs 2,829; checksum-true both); fixups 250 H / 247 U; by-stype H st2 5 / st3 240 / st5 5; U st2 5 / st3 237 / st5 5. THE RELAY LAW (readout 003-relay-scope): same function set re-laid-out per binary; per-side cells + the per-binary length-equality gate.
; zone md5 1c3b6fd7e61f531f20a94648fd0c61d1 fixups 48 span 1037 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x74, (11,*) x3, (12,*) x11, (17,*) x3, (18,*) x8, (19,*) x1, (20,*) x7, (21,*) x3, (22,*) x7, (25,*) x2, (29,*) x8, (36,*) x1, (37,*) x3, (38,*) x10, (39,*) x1, (4,*) x1, (6,*) x1, (8,*) x6, (IMP,*) x73 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op35_* set (x20)); IMP:x73 -> @OpIMP umbrellas (IMPORT#1/#2/#3 band, 3 modref, landed, no IMPORT.LIB rows); ; 14 self 9a far-calls PARKED RAW (the fold law: TLINK same-seg far-call fold defeats EMITTED, the W-3 ord-10 precedent); st5 x5 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w10a): TASM /ml /t; SEG35C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PB3D pad was - between the SEG34C cells and the SEG36C cells; ticket 001-exe-w10a, the S43PB3D retirement - SEG35C was its only coverage since the W-8 split; DEF ordinal 35 by first appearance); BYTE SEGDEF at the 0x051f start; mints 8 (the relay mint law: every walked fn start of this side; the EXT43 @Op35_* scaffolds RETIRE - real providers land).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w10a, org run 20261024-1600, lane ExeW10a. THE RELAY LAW: per-side chains, per-binary length-equality gate (readout 003-relay-scope). WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   DISPATCHMESSAGE:FAR
        EXTRN   FATALAPPEXIT:FAR
        EXTRN   GETMODULEFILENAME:FAR
        EXTRN   ISDIALOGMESSAGE:FAR
        EXTRN   LOADACCELERATORS:FAR
        EXTRN   SETMESSAGEQUEUE:FAR
        EXTRN   TRANSLATEACCELERATOR:FAR
        EXTRN   TRANSLATEMESSAGE:FAR

        EXTRN   @Op11_19ba$qnv:FAR
        EXTRN   @Op12_0056$qnv:FAR
        EXTRN   @Op18_148b$qnv:FAR
        EXTRN   @Op1_156c$qnv:FAR
        EXTRN   @Op1_1598$qnv:FAR
        EXTRN   @Op1_15dc$qnv:FAR
        EXTRN   @Op1_1600$qnv:FAR
        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op1_4b6f$qnv:FAR
        EXTRN   @Op21_14ec$qnv:FAR
        EXTRN   @Op21_1bd2$qnv:FAR
        EXTRN   @Op21_1ce1$qnv:FAR
        EXTRN   @Op22_0080$qnv:FAR
        EXTRN   @Op22_014e$qnv:FAR
        EXTRN   @Op25_0f32$qnv:FAR
        EXTRN   @Op29_08ae$qnv:FAR
        EXTRN   @Op29_0938$qnv:FAR
        EXTRN   @Op29_0db1$qnv:FAR
        EXTRN   @Op37_0000$qnv:FAR
        EXTRN   @Op37_012f$qnv:FAR
        EXTRN   @Op37_103c$qnv:FAR
        EXTRN   @Op38_07be$qnv:FAR
        EXTRN   @Op38_0f01$qnv:FAR
        EXTRN   @Op4_177a$qnv:FAR
        EXTRN   @Op6_00b9$qnv:FAR
        EXTRN   @OpIMP_0002$qnv:FAR
        EXTRN   @OpIMP_0003$qnv:FAR
        EXTRN   @Op35_0bd1$qnv:FAR
        EXTRN   @Op35_0000$qnv:FAR
        EXTRN   @Op35_04a1$qnv:FAR

        PUBLIC  @Op35_051f$qnv
        PUBLIC  @Op35_05ae$qnv
        PUBLIC  @Op35_072c$qnv
        PUBLIC  @Op35_0741$qnv
        PUBLIC  @Op35_07a5$qnv
        PUBLIC  @Op35_07ce$qnv
        PUBLIC  @Op35_0842$qnv
        PUBLIC  @Op35_089b$qnv

SEG35C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG35C

FN051f:
@Op35_051f$qnv:                          ; = FN051F (the SEG35C wiring public, relay mint law)
        DB 08ch                                        ; 0x051f
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 000h, 001h ; 0x0520
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 0ffh, 076h, 006h, 016h, 08dh, 086h, 0feh, 0feh, 050h, 068h, 000h, 001h ; 0x0531
        CALL    FAR PTR GETMODULEFILENAME         ; 0x0020 9a +st3 -> KERNEL.49 GETMODULEFILENAME
        DB 08bh, 0f0h, 083h, 0eeh, 004h, 01eh, 068h, 03dh, 02eh, 016h, 08dh, 086h, 0feh ; 0x0543
        DB 0feh, 003h, 0c6h, 050h                      ; 0x0550
        CALL    FAR PTR @Op1_1598$qnv             ; 0x0036 9a +st3 -> (1,0x1598) X2942
        DB 083h, 0c4h, 008h, 00bh, 0c0h, 075h, 046h    ; 0x0559
        DB 0c6h, 082h, 0feh, 0feh, 000h, 04eh, 0ebh, 001h, 04eh, 00bh, 0f6h, 07eh, 00eh, 08ah, 082h, 0fdh ; 0x0560
        DB 0feh, 098h, 08bh, 0d8h, 0f6h, 087h, 085h, 042h, 00eh, 075h, 0edh, 016h, 08dh, 086h, 0feh, 0feh ; 0x0570
        DB 003h, 0c6h, 050h                            ; 0x0580
        CALL    FAR PTR @Op1_15dc$qnv             ; 0x0065 9a +st3 -> (1,0x15dc) X2942
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 074h ; 0x0588
        DB 015h, 056h, 016h, 08dh, 086h, 0feh, 0feh, 003h, 0c6h, 050h, 01eh, 068h, 030h, 034h ; 0x0590
        CALL    FAR PTR @Op1_1600$qnv             ; 0x0080 9a +st3 -> (1,0x1600) X2942
        DB 083h, 0c4h, 00ah, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x05a3
FN05ae:
@Op35_05ae$qnv:                          ; = FN05AE (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x05ae
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x05b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x009d 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 057h, 08bh, 07eh, 00eh, 057h, 00eh, 0e8h, 055h, 0ffh, 083h, 0c4h, 002h, 057h, 00eh, 0e8h ; 0x05c0; e8 -> 0x051f intra-cell; e8 -> 0x04d9 cross-cell
        DB 007h, 0ffh, 083h, 0c4h, 002h, 00bh, 0c0h, 074h, 00dh, 033h, 0c0h, 05fh, 05eh, 08dh, 066h, 0feh ; 0x05d0
        DB 01fh, 05dh, 04dh, 0cah, 00ah, 000h, 0c7h, 046h, 0fch, 001h, 000h, 0beh, 040h, 000h, 0ebh, 003h ; 0x05e0
        DB 083h, 0eeh, 008h, 00bh, 0f6h, 07eh, 00ah, 056h ; 0x05f0
        CALL    FAR PTR SETMESSAGEQUEUE           ; 0x00da 9a +st3 -> USER.266 SETMESSAGEQUEUE
        DB 00bh, 0c0h, 074h                            ; 0x05fd
        DB 0efh, 083h, 0feh, 008h, 07dh, 00bh, 06ah, 000h, 01eh, 068h, 042h, 02eh ; 0x0600
        CALL    FAR PTR FATALAPPEXIT              ; 0x00ee 9a +st3 -> KERNEL.137 FATALAPPEXIT
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 01eh, 068h, 036h, 082h ; 0x0611
        CALL    FAR PTR @Op1_156c$qnv             ; 0x00fd 9a +st3 -> (1,0x156c) X2942
        DB 083h, 0c4h, 008h, 068h                 ; 0x0620
        DB      0ffh, 0ffh              ; 0x0105 +st2 -> (35,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op35_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x0626
        DB      0ffh, 0ffh                     ; 0x0108 +st5 -> (35,0x04a1) X2942 (XSegRevert-113: was DW SEG @Op35_04a1$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 06ah, 008h                             ; 0x0629
        CALL    FAR PTR @Op1_4b6f$qnv             ; 0x010d 9a +st3 -> (1,0x4b6f) X2942
        DB 083h, 0c4h, 006h, 083h, 0fah, 0ffh, 075h, 017h, 03dh, 0ffh, 0ffh, 075h, 012h, 06ah, 008h, 01eh ; 0x0630
        DB 068h, 081h, 02eh, 01eh, 068h, 064h, 02eh    ; 0x0640
        CALL    FAR PTR @Op11_19ba$qnv                 ; 0x0647 9a +st3 -> (11,0x19ba) EMITTED
        DB 083h, 0c4h, 00ah, 057h                      ; 0x064c
        DB 01eh, 068h, 089h, 02eh                      ; 0x0650
        CALL    FAR PTR LOADACCELERATORS          ; 0x0136 9a +st3 -> USER.177 LOADACCELERATORS
        DB 0a3h, 034h, 082h, 057h                      ; 0x0659
        CALL    FAR PTR @Op22_0080$qnv            ; 0x013f 9a +st3 -> (22,0x0080) X2942
        DB 083h, 0c4h, 002h, 068h, 000h, 001h, 01eh, 068h, 096h, 02eh, 01eh, 068h, 034h, 081h ; 0x0662
        CALL    FAR PTR @Op1_1600$qnv             ; 0x0152 9a +st3 -> (1,0x1600) X2942
        DB 083h, 0c4h, 00ah, 0c6h, 006h, 033h, 082h, 000h, 00eh, 0e8h, 0e1h ; 0x0675; e8 -> 0x0362 cross-cell
        DB 0fch, 00ah, 0c0h, 00fh, 084h, 097h, 000h, 00eh, 0e8h, 090h, 0fdh, 00ah, 0c0h, 00fh, 084h, 08dh ; 0x0680; e8 -> 0x041b cross-cell
        DB 000h, 089h, 03eh, 004h, 02dh, 01eh, 068h, 034h, 081h, 057h ; 0x0690
        CALL    FAR PTR @Op22_014e$qnv            ; 0x017c 9a +st3 -> (22,0x014e) X2942
        DB 083h                                        ; 0x069f
        DB 0c4h, 006h                                  ; 0x06a0
        CALL    FAR PTR @Op37_0000$qnv            ; 0x0184 9a +st3 -> (37,0x0000) X2942
        DB 00ah, 0c0h, 074h, 073h                      ; 0x06a7
        CALL    FAR PTR @Op21_14ec$qnv            ; 0x018d 9a +st3 -> (21,0x14ec) X2942
        DB 03dh, 0ffh, 0ffh, 075h, 022h, 066h, 06ah, 000h, 01eh, 068h, 0bdh, 02eh, 0ffh, 036h, 04ah, 063h ; 0x06b0
        DB 0ffh, 036h, 048h, 063h, 01eh, 068h, 09dh, 02eh, 01eh, 068h, 034h, 081h, 00eh, 0e8h, 030h, 0f9h ; 0x06c0; e8 -> 0x0000 cross-cell
        DB 083h, 0c4h, 014h, 0ebh, 03fh, 0ebh, 03dh    ; 0x06d0
        CALL    FAR PTR @Op29_08ae$qnv            ; 0x01b9 9a +st3 -> (29,0x08ae) X2942
        DB 00bh, 0c0h, 075h, 01ah                      ; 0x06dc
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 06ah, 000h, 01eh, 068h, 0f6h, 02eh, 01eh, 068h, 034h ; 0x06e0
        DB 081h, 00eh, 0e8h, 00bh, 0f9h, 083h, 0c4h, 014h, 0ebh, 01ah, 068h  ; 0x06f0
        DB      0ffh, 0ffh              ; 0x01dc +st2 -> (35,0x0000) X2942 (BandDrift43-117: was DW OFFSET @Op35_0000$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 068h                                   ; 0x06fd
        DB      0ffh, 0ffh                     ; 0x01df +st5 -> (35,0x0bd1) X2942 (XSegRevert-113: was DW SEG @Op35_0bd1$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0ffh, 076h, 00ch, 057h                      ; 0x0700
        CALL    FAR PTR @Op38_07be$qnv                 ; 0x0704 9a +st3 -> (38,0x07be) EMITTED
        DB 083h, 0c4h, 008h                            ; 0x0709
        CALL    FAR PTR @Op25_0f32$qnv            ; 0x01ee 9a +st3 -> (25,0x0f32) X2942
        DB 089h, 046h, 0fch, 06ah, 001h, 090h, 00eh, 0e8h, 026h, 000h, 083h, 0c4h, 002h, 08bh, 046h ; 0x0711; e8 -> 0x0741 intra-cell
        DB 0fch, 05fh, 05eh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cah, 00ah, 000h ; 0x0720
FN072c:
@Op35_072c$qnv:                          ; = FN072C (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h                      ; 0x072c
        DB 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0730
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x021a 9a +st3 -> (1,0x41cb) X2942
        DB 01fh, 05dh, 04dh                            ; 0x073d
        DB 0cbh                                        ; 0x0740
FN0741:
@Op35_0741$qnv:                          ; = FN0741 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0741
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x022f 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 090h, 00eh, 0e8h, 0fbh, 00bh, 083h, 0c4h, 002h, 066h, 06ah, 000h ; 0x0752; e8 -> 0x1354 cross-cell
        CALL    FAR PTR @Op29_0db1$qnv            ; 0x0241 9a +st3 -> (29,0x0db1) X2942
        DB 083h, 0c4h, 004h                            ; 0x0764
        CALL    FAR PTR @Op29_0938$qnv            ; 0x0249 9a +st3 -> (29,0x0938) X2942
        CALL    FAR PTR @Op21_1ce1$qnv            ; 0x024e 9a +st3 -> (21,0x1ce1) X2942
        CALL    FAR PTR @Op4_177a$qnv             ; 0x0253 9a +st3 -> (4,0x177a) X2942
        DB 06ah, 000h, 066h, 06ah, 000h, 00eh, 0e8h, 0adh, 0ffh, 083h ; 0x0776; e8 -> 0x072c intra-cell
        DB 0c4h, 006h, 06ah, 000h, 01eh, 068h, 039h, 02fh, 00eh, 0e8h, 0a0h, 0ffh, 083h, 0c4h, 006h ; 0x0780; e8 -> 0x072c intra-cell
        CALL    FAR PTR @Op37_012f$qnv            ; 0x0271 9a +st3 -> (37,0x012f) X2942
        DB 06ah, 000h, 01eh, 068h, 060h, 02fh, 00eh, 0e8h, 08eh, 0ffh, 083h, 0c4h ; 0x0794; e8 -> 0x072c intra-cell
        DB 006h, 01fh, 05dh, 04dh, 0cbh                ; 0x07a0
FN07a5:
@Op35_07a5$qnv:                          ; = FN07A5 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h ; 0x07a5
        DB 0c0h                                        ; 0x07b0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0293 9a +st3 -> (1,0x41cb) X2942
        DB 06ah, 000h, 00eh, 0e8h, 085h, 0ffh, 083h, 0c4h, 002h, 06ah ; 0x07b6; e8 -> 0x0741 intra-cell
        DB 000h, 01eh, 068h, 086h, 02fh                ; 0x07c0
        CALL    FAR PTR FATALAPPEXIT              ; 0x02a7 9a +st3 -> KERNEL.137 FATALAPPEXIT
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x07ca
FN07ce:
@Op35_07ce$qnv:                          ; = FN07CE (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h                                  ; 0x07ce
        DB 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 004h, 001h ; 0x07d0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x02bd 9a +st3 -> (1,0x41cb) X2942
        DB 068h, 081h, 000h                            ; 0x07e0
        CALL    FAR PTR @Op21_1bd2$qnv            ; 0x02c5 9a +st3 -> (21,0x1bd2) X2942
        DB 083h, 0c4h, 002h, 089h, 056h, 0fch, 089h, 046h ; 0x07e8
        DB 0fah, 0c4h, 05eh, 0fah, 026h, 0c4h, 01fh, 026h, 08ah, 007h, 0b4h, 000h, 040h, 066h, 098h, 066h ; 0x07f0
        DB 050h, 016h, 08dh, 086h, 0fah, 0feh, 050h, 0c4h, 05eh, 0fah, 026h, 0ffh, 077h, 002h, 026h, 0ffh ; 0x0800
        DB 037h                                        ; 0x0810
        CALL    FAR PTR @Op37_103c$qnv                 ; 0x0811 9a +st3 -> (37,0x103c) EMITTED
        DB 083h, 0c4h, 00ch, 0ffh, 036h, 0b8h, 059h, 0ffh, 036h, 0b6h ; 0x0816
        DB 059h                                        ; 0x0820
        CALL    FAR PTR @Op18_148b$qnv            ; 0x0303 9a +st3 -> (18,0x148b) X2942
        DB 083h, 0c4h, 004h, 06ah, 000h, 06ah, 000h, 016h, 08dh, 086h ; 0x0826
        DB 0fah, 0feh, 050h                            ; 0x0830
        CALL    FAR PTR @Op12_0056$qnv            ; 0x0315 9a +st3 -> (12,0x0056) X2942
        DB 083h, 0c4h, 008h, 08dh, 066h, 0feh, 01fh, 05dh ; 0x0838
        DB 04dh, 0cbh                                  ; 0x0840
FN0842:
@Op35_0842$qnv:                          ; = FN0842 (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h ; 0x0842
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0330 9a +st3 -> (1,0x41cb) X2942
        DB 056h, 083h, 03eh, 034h, 082h, 000h, 074h, 039h, 066h, 083h, 03eh, 0b6h, 059h ; 0x0853
        DB 000h, 074h, 031h, 0ffh, 036h, 0b8h, 059h, 0ffh, 036h, 0b6h, 059h ; 0x0860
        CALL    FAR PTR @Op38_0f01$qnv                 ; 0x086b 9a +st3 -> (38,0x0f01) EMITTED
        DB 083h, 0c4h, 004h, 08bh, 0f0h, 00bh, 0f6h, 074h, 01bh, 056h, 0ffh, 036h, 034h, 082h, 0ffh, 076h ; 0x0870
        DB 008h, 0ffh, 076h, 006h                      ; 0x0880
        CALL    FAR PTR TRANSLATEACCELERATOR      ; 0x0366 9a +st3 -> USER.178 TRANSLATEACCELERATOR
        DB 00bh, 0c0h, 074h, 007h, 0b0h, 001h, 05eh    ; 0x0889
        DB 01fh, 05dh, 04dh, 0cbh, 0b0h, 000h, 05eh, 01fh, 05dh, 04dh, 0cbh ; 0x0890
FN089b:
@Op35_089b$qnv:                          ; = FN089B (the SEG35C wiring public, relay mint law)
        DB 08ch, 0d0h, 090h, 045h, 055h                ; 0x089b
        DB 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x08a0
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0389 9a +st3 -> (1,0x41cb) X2942
        DB 083h, 03eh, 0eeh, 02bh                      ; 0x08ac
        DB 000h, 074h, 02bh, 0ffh, 036h, 0eeh, 02bh, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x08b0
        CALL    FAR PTR ISDIALOGMESSAGE           ; 0x039f 9a +st3 -> USER.90 ISDIALOGMESSAGE
        DB 00bh, 0c0h, 075h, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x08c2
        CALL    FAR PTR TRANSLATEMESSAGE          ; 0x03ae 9a +st3 -> USER.113 TRANSLATEMESSAGE
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x08d1
        CALL    FAR PTR DISPATCHMESSAGE           ; 0x03b9 9a +st3 -> USER.114 DISPATCHMESSAGE
        DB 0ebh, 04ah, 0c4h, 05eh                      ; 0x08dc
        DB 006h, 026h, 083h, 07fh, 002h, 012h, 075h, 007h, 0c6h, 006h, 006h, 02dh, 001h, 0ebh, 039h, 0ffh ; 0x08e0
        DB 076h, 008h, 0ffh, 076h, 006h                ; 0x08f0
        CALL    FAR PTR @Op6_00b9$qnv             ; 0x03d7 9a +st3 -> (6,0x00b9) X2942
        DB 083h, 0c4h, 004h, 00ah, 0c0h, 075h          ; 0x08fa
        DB 027h, 0ffh, 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 037h, 0ffh, 083h, 0c4h, 004h, 00ah, 0c0h ; 0x0900; e8 -> 0x0842 intra-cell
        DB 075h, 016h, 0ffh, 076h, 008h, 0ffh, 076h, 006h ; 0x0910
        CALL    FAR PTR TRANSLATEMESSAGE          ; 0x03fa 9a +st3 -> USER.113 TRANSLATEMESSAGE
        DB 0ffh, 076h, 008h                            ; 0x091d
        DB 0ffh, 076h, 006h                            ; 0x0920
        CALL    FAR PTR DISPATCHMESSAGE           ; 0x0405 9a +st3 -> USER.114 DISPATCHMESSAGE
        DB 01fh, 05dh, 04dh, 0cbh                      ; 0x0928

; DEBT rows:
;   0x0624 st2 -> (35,0x0000)
;   0x0627 st5 -> (35,0x04a1)
;   0x06fb st2 -> (35,0x0000)
;   0x06fe st5 -> (35,0x0bd1)

SEG35C  ENDS
        END
