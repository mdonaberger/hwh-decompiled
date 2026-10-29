; U55518AB.ASM - UNLOCK.EXE ord-32 cell [0x1555,0x18ab) (854 B of 6315; seg 32 gid 0x10f8, census (roster)).
; TWIN-ONEPASS-FIXDELTA (re-measured this round, the exe_twin.py law): equal len 6,315; fixup TABLES DIFFER (262/262 records, identical soffset sets; 7 far-call targets shifted per binary: H -> 0x0c3b, 0x6b4e, 0x6b6f, 0x6b6f, 0x6b6f, 0x31ed, 0x501b, U -> 0x0c32, 0x6a5e, 0x6a7f, 0x6a7f, 0x6a7f, 0x315a, 0x4f2b); data differs at 76 B in 25 clusters of the per-binary DGROUP-immediate class (
;         [0x04b6,0x04b8) [0x04c3,0x04c5) [0x06d7,0x06d9) [0x06ec,0x06ee)
;         [0x0701,0x0703) [0x0716,0x0718) [0x072b,0x072d) [0x0740,0x0742)
;         [0x0755,0x0757) [0x076a,0x076c) [0x077f,0x0781) [0x0794,0x0796)
;         [0x07a9,0x07ab) [0x07f2,0x07f8) [0x080a,0x0810) [0x0837,0x083d)
;         [0x0851,0x085f) [0x0870,0x0876) [0x088a,0x0898) [0x08a9,0x08ab)
;         [0x08b6,0x08be) [0x08c9,0x08cb) [0x090a,0x090c) [0x0925,0x092e)
;         [0x1527,0x152d)
; ) - H bodies from HH16 bytes, U bodies from UNLOCK bytes; the EMITTED shifted-target call rows carry the per-binary targets (the fixdelta form: per-side EXTRN demands, the EXT43 union covers H u U).
; Segment census: 68 fns (1E-class) 5,743 B + 30 runs 572 B = 6,315 checksum-true (both binaries, identical span tables); 262 fixups by-tgt 1:74 13:42 19:2 20:6 22:16 23:1 29:2 31:6 32:105 37:3 40:4 5:1; by-stype st2 52 / st3 155 / st5 55; 152 far-call sites.
; zone md5 c75fd2790f95c2d108db5b2d9fe08cdb fixups 102 span 854 B
; DEBT CLASSES: st3 -> (1,*) CRT x74, (13,*) x42, (20,*) x6, (22,*) x16, (23,*) x1, (29,*) x2, (31,*) x3, (37,*) x3, (40,*) x4, (5,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; this round's real publics retire the @Op32_* set); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x55 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING (applied same-round, ticket 001-exe-w7): TASM /ml /t; SEG32C group in both EXE RSPs target-offset order (this chain slots between the S43PB3A pad (SEG31C) and the S43PB3B pad (SEG33C..SEG35C; ticket 001-exe-w7, the S43PB3 split); DEF ordinal 32 by first appearance); BYTE SEGDEF at the 0x1555 start; mints 0 (zero standing scaffolds - zero own publics).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 001-exe-w7, org run 20261024-1000, lane ExeW7. WIRED same-round (RSPs + S43.BAT + STAGE43.SH).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op22_060b$qnv:FAR
        EXTRN   @Op37_0833$qnv:FAR
        EXTRN   @Op19_006b$qnv:FAR
        EXTRN   @Op32_150d$qnv:FAR
        EXTRN   @Op32_094a$qnv:FAR
        EXTRN   @Op32_14dd$qnv:FAR
        EXTRN   @Op32_14ab$qnv:FAR
        EXTRN   @Op32_1481$qnv:FAR
        EXTRN   @Op32_1451$qnv:FAR
        EXTRN   @Op32_141f$qnv:FAR
        EXTRN   @Op32_13ed$qnv:FAR
        EXTRN   @Op32_13bb$qnv:FAR
        EXTRN   @Op32_1389$qnv:FAR
        EXTRN   @Op32_1359$qnv:FAR
        EXTRN   @Op32_1316$qnv:FAR
        EXTRN   @Op32_12d1$qnv:FAR
        EXTRN   @Op32_129d$qnv:FAR
        EXTRN   @Op32_1269$qnv:FAR
        EXTRN   @Op32_123b$qnv:FAR
        EXTRN   @Op32_1207$qnv:FAR
        EXTRN   @Op32_11d6$qnv:FAR
        EXTRN   @Op32_11a8$qnv:FAR
        EXTRN   @Op32_1172$qnv:FAR
        EXTRN   @Op32_113e$qnv:FAR
        EXTRN   @Op32_110a$qnv:FAR
        EXTRN   @Op32_10d6$qnv:FAR
        EXTRN   @Op32_109f$qnv:FAR
        EXTRN   @Op32_1063$qnv:FAR
        EXTRN   @Op32_1031$qnv:FAR
        EXTRN   @Op32_0ff3$qnv:FAR
        EXTRN   @Op32_0fc3$qnv:FAR
        EXTRN   @Op32_0f98$qnv:FAR
        EXTRN   @Op32_0f61$qnv:FAR
        EXTRN   @Op32_0f26$qnv:FAR
        EXTRN   @Op32_0eee$qnv:FAR
        EXTRN   @Op32_0ea6$qnv:FAR
        EXTRN   @Op32_0e6e$qnv:FAR
        EXTRN   @Op32_0e32$qnv:FAR
        EXTRN   @Op32_0df7$qnv:FAR
        EXTRN   @Op32_0dbb$qnv:FAR
        EXTRN   @Op32_0d01$qnv:FAR
        EXTRN   @Op32_0cc7$qnv:FAR
        EXTRN   @Op32_0c7f$qnv:FAR
        EXTRN   @Op32_0c4a$qnv:FAR
        EXTRN   @Op32_0c16$qnv:FAR
        EXTRN   @Op32_0be8$qnv:FAR
        EXTRN   @Op32_0bba$qnv:FAR
        EXTRN   @Op32_0b8a$qnv:FAR
        EXTRN   @Op32_0b64$qnv:FAR
        EXTRN   @Op32_0ad7$qnv:FAR
        EXTRN   @Op32_0a38$qnv:FAR
        EXTRN   @Op32_096e$qnv:FAR

        PUBLIC  @Op32_1555$qnv
        PUBLIC  @Op32_1888$qnv

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

FN1555:
@Op32_1555$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1555
        DB 004h, 000h                                  ; 0x1560
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x000e 9a +st3 -> (1,0x41cb) X2942
        DB 066h, 068h, 0c4h, 000h, 000h, 000h          ; 0x1567
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x156d 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x1572
        DB 047h, 002h                             ; 0x1580
        DB      0ffh, 0ffh              ; 0x002d +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 007h                       ; 0x1584
        DB      0ffh, 0ffh                     ; 0x0032 +st5 -> (32,0x096e) X2942 (XSegRevert-113: was DW SEG @Op32_096e$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 006h  ; 0x1589
        DB      0ffh, 0ffh              ; 0x003b +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 004h                 ; 0x1592
        DB      0ffh, 0ffh                     ; 0x0041 +st5 -> (32,0x0a38) X2942 (XSegRevert-113: was DW SEG @Op32_0a38$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 00ah  ; 0x1598
        DB      0ffh, 0ffh              ; 0x004a +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 008h                 ; 0x15a1
        DB      0ffh, 0ffh                     ; 0x0050 +st5 -> (32,0x0ad7) X2942 (XSegRevert-113: was DW SEG @Op32_0ad7$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 00eh  ; 0x15a7
        DB      0ffh, 0ffh              ; 0x0059 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 00ch                 ; 0x15b0
        DB      0ffh, 0ffh                     ; 0x005f +st5 -> (32,0x0b64) X2942 (XSegRevert-113: was DW SEG @Op32_0b64$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 012h  ; 0x15b6
        DB      0ffh, 0ffh              ; 0x0068 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h                                   ; 0x15bf
        DB 0c7h, 047h, 010h                       ; 0x15c0
        DB      0ffh, 0ffh                     ; 0x006e +st5 -> (32,0x0b8a) X2942 (XSegRevert-113: was DW SEG @Op32_0b8a$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 016h  ; 0x15c5
        DB      0ffh, 0ffh              ; 0x0077 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h                             ; 0x15ce
        DB 047h, 014h                             ; 0x15d0
        DB      0ffh, 0ffh                     ; 0x007d +st5 -> (32,0x0bba) X2942 (XSegRevert-113: was DW SEG @Op32_0bba$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 01ah  ; 0x15d4
        DB      0ffh, 0ffh              ; 0x0086 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h                       ; 0x15dd
        DB 018h                                   ; 0x15e0
        DB      0ffh, 0ffh                     ; 0x008c +st5 -> (32,0x0be8) X2942 (XSegRevert-113: was DW SEG @Op32_0be8$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 01eh  ; 0x15e3
        DB      0ffh, 0ffh              ; 0x0095 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 01ch                 ; 0x15ec
        DB      0ffh, 0ffh                     ; 0x009b +st5 -> (32,0x0c16) X2942 (XSegRevert-113: was DW SEG @Op32_0c16$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 022h  ; 0x15f2
        DB      0ffh, 0ffh              ; 0x00a4 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 020h                 ; 0x15fb
        DB      0ffh, 0ffh                     ; 0x00aa +st5 -> (32,0x0c4a) X2942 (XSegRevert-113: was DW SEG @Op32_0c4a$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 026h  ; 0x1601
        DB      0ffh, 0ffh              ; 0x00b3 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 024h                 ; 0x160a
        DB      0ffh, 0ffh                     ; 0x00b9 +st5 -> (32,0x0c7f) X2942 (XSegRevert-113: was DW SEG @Op32_0c7f$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 02ah  ; 0x1610
        DB      0ffh, 0ffh              ; 0x00c2 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 028h                 ; 0x1619
        DB      0ffh, 0ffh                     ; 0x00c8 +st5 -> (32,0x0cc7) X2942 (XSegRevert-113: was DW SEG @Op32_0cc7$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h                                   ; 0x161f
        DB 05eh, 0fah, 026h, 0c7h, 047h, 02eh     ; 0x1620
        DB      0ffh, 0ffh              ; 0x00d1 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 02ch                 ; 0x1628
        DB      0ffh, 0ffh                     ; 0x00d7 +st5 -> (32,0x0d01) X2942 (XSegRevert-113: was DW SEG @Op32_0d01$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh                             ; 0x162e
        DB 0fah, 026h, 0c7h, 047h, 032h           ; 0x1630
        DB      0ffh, 0ffh              ; 0x00e0 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 030h                 ; 0x1637
        DB      0ffh, 0ffh                     ; 0x00e6 +st5 -> (32,0x0dbb) X2942 (XSegRevert-113: was DW SEG @Op32_0dbb$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah                       ; 0x163d
        DB 026h, 0c7h, 047h, 036h                 ; 0x1640
        DB      0ffh, 0ffh              ; 0x00ef +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 034h                 ; 0x1646
        DB      0ffh, 0ffh                     ; 0x00f5 +st5 -> (32,0x0df7) X2942 (XSegRevert-113: was DW SEG @Op32_0df7$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h                 ; 0x164c
        DB 0c7h, 047h, 04ah                       ; 0x1650
        DB      0ffh, 0ffh              ; 0x00fe +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 048h                 ; 0x1655
        DB      0ffh, 0ffh                     ; 0x0104 +st5 -> (32,0x0e32) X2942 (XSegRevert-113: was DW SEG @Op32_0e32$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h           ; 0x165b
        DB 047h, 04eh                             ; 0x1660
        DB      0ffh, 0ffh              ; 0x010d +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 04ch                 ; 0x1664
        DB      0ffh, 0ffh                     ; 0x0113 +st5 -> (32,0x0e6e) X2942 (XSegRevert-113: was DW SEG @Op32_0e6e$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h     ; 0x166a
        DB 03ah                                   ; 0x1670
        DB      0ffh, 0ffh              ; 0x011c +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 038h                 ; 0x1673
        DB      0ffh, 0ffh                     ; 0x0122 +st5 -> (32,0x0ea6) X2942 (XSegRevert-113: was DW SEG @Op32_0ea6$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 03eh  ; 0x1679
        DB      0ffh, 0ffh              ; 0x012b +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 03ch                 ; 0x1682
        DB      0ffh, 0ffh                     ; 0x0131 +st5 -> (32,0x0eee) X2942 (XSegRevert-113: was DW SEG @Op32_0eee$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 042h  ; 0x1688
        DB      0ffh, 0ffh              ; 0x013a +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 040h                 ; 0x1691
        DB      0ffh, 0ffh                     ; 0x0140 +st5 -> (32,0x0f26) X2942 (XSegRevert-113: was DW SEG @Op32_0f26$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 046h  ; 0x1697
        DB      0ffh, 0ffh              ; 0x0149 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 044h                 ; 0x16a0
        DB      0ffh, 0ffh                     ; 0x014f +st5 -> (32,0x0f61) X2942 (XSegRevert-113: was DW SEG @Op32_0f61$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 052h  ; 0x16a6
        DB      0ffh, 0ffh              ; 0x0158 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h                                   ; 0x16af
        DB 0c7h, 047h, 050h                       ; 0x16b0
        DB      0ffh, 0ffh                     ; 0x015e +st5 -> (32,0x0f98) X2942 (XSegRevert-113: was DW SEG @Op32_0f98$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 056h  ; 0x16b5
        DB      0ffh, 0ffh              ; 0x0167 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h                             ; 0x16be
        DB 047h, 054h                             ; 0x16c0
        DB      0ffh, 0ffh                     ; 0x016d +st5 -> (32,0x0fc3) X2942 (XSegRevert-113: was DW SEG @Op32_0fc3$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 05ah  ; 0x16c4
        DB      0ffh, 0ffh              ; 0x0176 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h                       ; 0x16cd
        DB 058h                                   ; 0x16d0
        DB      0ffh, 0ffh                     ; 0x017c +st5 -> (32,0x0ff3) X2942 (XSegRevert-113: was DW SEG @Op32_0ff3$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 05eh  ; 0x16d3
        DB      0ffh, 0ffh              ; 0x0185 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 05ch                 ; 0x16dc
        DB      0ffh, 0ffh                     ; 0x018b +st5 -> (32,0x1031) X2942 (XSegRevert-113: was DW SEG @Op32_1031$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 062h  ; 0x16e2
        DB      0ffh, 0ffh              ; 0x0194 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 060h                 ; 0x16eb
        DB      0ffh, 0ffh                     ; 0x019a +st5 -> (32,0x1063) X2942 (XSegRevert-113: was DW SEG @Op32_1063$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 066h  ; 0x16f1
        DB      0ffh, 0ffh              ; 0x01a3 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 064h                 ; 0x16fa
        DB      0ffh, 0ffh                     ; 0x01a9 +st5 -> (32,0x109f) X2942 (XSegRevert-113: was DW SEG @Op32_109f$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 06ah  ; 0x1700
        DB      0ffh, 0ffh              ; 0x01b2 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 068h                 ; 0x1709
        DB      0ffh, 0ffh                     ; 0x01b8 +st5 -> (32,0x10d6) X2942 (XSegRevert-113: was DW SEG @Op32_10d6$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h                                   ; 0x170f
        DB 05eh, 0fah, 026h, 0c7h, 047h, 06eh     ; 0x1710
        DB      0ffh, 0ffh              ; 0x01c1 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 06ch                 ; 0x1718
        DB      0ffh, 0ffh                     ; 0x01c7 +st5 -> (32,0x110a) X2942 (XSegRevert-113: was DW SEG @Op32_110a$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh                             ; 0x171e
        DB 0fah, 026h, 0c7h, 047h, 072h           ; 0x1720
        DB      0ffh, 0ffh              ; 0x01d0 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 070h                 ; 0x1727
        DB      0ffh, 0ffh                     ; 0x01d6 +st5 -> (32,0x113e) X2942 (XSegRevert-113: was DW SEG @Op32_113e$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah                       ; 0x172d
        DB 026h, 0c7h, 047h, 076h                 ; 0x1730
        DB      0ffh, 0ffh              ; 0x01df +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 074h                 ; 0x1736
        DB      0ffh, 0ffh                     ; 0x01e5 +st5 -> (32,0x1172) X2942 (XSegRevert-113: was DW SEG @Op32_1172$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h                 ; 0x173c
        DB 0c7h, 047h, 07ah                       ; 0x1740
        DB      0ffh, 0ffh              ; 0x01ee +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 078h                 ; 0x1745
        DB      0ffh, 0ffh                     ; 0x01f4 +st5 -> (32,0x11a8) X2942 (XSegRevert-113: was DW SEG @Op32_11a8$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h           ; 0x174b
        DB 047h, 07eh                             ; 0x1750
        DB      0ffh, 0ffh              ; 0x01fd +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 047h, 07ch                 ; 0x1754
        DB      0ffh, 0ffh                     ; 0x0203 +st5 -> (32,0x11d6) X2942 (XSegRevert-113: was DW SEG @Op32_11d6$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h     ; 0x175a
        DB 082h, 000h                             ; 0x1760
        DB      0ffh, 0ffh              ; 0x020d +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 080h, 000h           ; 0x1764
        DB      0ffh, 0ffh                     ; 0x0214 +st5 -> (32,0x1207) X2942 (XSegRevert-113: was DW SEG @Op32_1207$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h           ; 0x176b
        DB 087h, 086h, 000h                       ; 0x1770
        DB      0ffh, 0ffh              ; 0x021e +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 084h, 000h           ; 0x1775
        DB      0ffh, 0ffh                     ; 0x0225 +st5 -> (32,0x123b) X2942 (XSegRevert-113: was DW SEG @Op32_123b$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h                 ; 0x177c
        DB 0c7h, 087h, 08ah, 000h                 ; 0x1780
        DB      0ffh, 0ffh              ; 0x022f +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 088h, 000h           ; 0x1786
        DB      0ffh, 0ffh                     ; 0x0236 +st5 -> (32,0x1269) X2942 (XSegRevert-113: was DW SEG @Op32_1269$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah                       ; 0x178d
        DB 026h, 0c7h, 087h, 08eh, 000h           ; 0x1790
        DB      0ffh, 0ffh              ; 0x0240 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 08ch, 000h           ; 0x1797
        DB      0ffh, 0ffh                     ; 0x0247 +st5 -> (32,0x129d) X2942 (XSegRevert-113: was DW SEG @Op32_129d$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh                             ; 0x179e
        DB 0fah, 026h, 0c7h, 087h, 092h, 000h     ; 0x17a0
        DB      0ffh, 0ffh              ; 0x0251 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 090h, 000h           ; 0x17a8
        DB      0ffh, 0ffh                     ; 0x0258 +st5 -> (32,0x12d1) X2942 (XSegRevert-113: was DW SEG @Op32_12d1$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h                                   ; 0x17af
        DB 05eh, 0fah, 026h, 0c7h, 087h, 096h, 000h  ; 0x17b0
        DB      0ffh, 0ffh              ; 0x0262 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 094h, 000h           ; 0x17b9
        DB      0ffh, 0ffh                     ; 0x0269 +st5 -> (32,0x1316) X2942 (XSegRevert-113: was DW SEG @Op32_1316$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 09ah, 000h  ; 0x17c0
        DB      0ffh, 0ffh              ; 0x0273 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 098h, 000h           ; 0x17ca
        DB      0ffh, 0ffh                     ; 0x027a +st5 -> (32,0x1359) X2942 (XSegRevert-113: was DW SEG @Op32_1359$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 09eh, 000h  ; 0x17d1
        DB      0ffh, 0ffh              ; 0x0284 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 09ch, 000h           ; 0x17db
        DB      0ffh, 0ffh                     ; 0x028b +st5 -> (32,0x1389) X2942 (XSegRevert-113: was DW SEG @Op32_1389$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0a2h, 000h  ; 0x17e2
        DB      0ffh, 0ffh              ; 0x0295 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 0a0h                 ; 0x17ec
        DB 000h                                   ; 0x17f0
        DB      0ffh, 0ffh                     ; 0x029c +st5 -> (32,0x13bb) X2942 (XSegRevert-113: was DW SEG @Op32_13bb$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0a6h, 000h  ; 0x17f3
        DB      0ffh, 0ffh              ; 0x02a6 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h                       ; 0x17fd
        DB 0a4h, 000h                             ; 0x1800
        DB      0ffh, 0ffh                     ; 0x02ad +st5 -> (32,0x13ed) X2942 (XSegRevert-113: was DW SEG @Op32_13ed$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0aah, 000h  ; 0x1804
        DB      0ffh, 0ffh              ; 0x02b7 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h                             ; 0x180e
        DB 087h, 0a8h, 000h                       ; 0x1810
        DB      0ffh, 0ffh                     ; 0x02be +st5 -> (32,0x141f) X2942 (XSegRevert-113: was DW SEG @Op32_141f$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0aeh, 000h  ; 0x1815
        DB      0ffh, 0ffh              ; 0x02c8 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h                                   ; 0x181f
        DB 0c7h, 087h, 0ach, 000h                 ; 0x1820
        DB      0ffh, 0ffh                     ; 0x02cf +st5 -> (32,0x1451) X2942 (XSegRevert-113: was DW SEG @Op32_1451$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0b2h, 000h  ; 0x1826
        DB      0ffh, 0ffh              ; 0x02d9 +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 0b0h, 000h           ; 0x1830
        DB      0ffh, 0ffh                     ; 0x02e0 +st5 -> (32,0x1481) X2942 (XSegRevert-113: was DW SEG @Op32_1481$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0b6h, 000h  ; 0x1837
        DB      0ffh, 0ffh              ; 0x02ea +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 0b4h, 000h           ; 0x1841
        DB      0ffh, 0ffh                     ; 0x02f1 +st5 -> (32,0x14ab) X2942 (XSegRevert-113: was DW SEG @Op32_14ab$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0bah, 000h  ; 0x1848
        DB      0ffh, 0ffh              ; 0x02fb +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 0b8h, 000h           ; 0x1852
        DB      0ffh, 0ffh                     ; 0x0302 +st5 -> (32,0x14dd) X2942 (XSegRevert-113: was DW SEG @Op32_14dd$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0beh  ; 0x1859
        DB 000h                                   ; 0x1860
        DB      0ffh, 0ffh              ; 0x030c +st2 -> (32,0x094a) X2942 (BandDrift43-117: was DW OFFSET @Op32_094a$qnv; iso placeholder + st2_sites.json loc2 fd50 row)
        DB 026h, 0c7h, 087h, 0bch, 000h           ; 0x1863
        DB      0ffh, 0ffh                     ; 0x0313 +st5 -> (32,0x150d) X2942 (XSegRevert-113: was DW SEG @Op32_150d$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h     ; 0x186a
        DB 0c2h, 000h                             ; 0x1870
        DB      000h, 000h              ; 0x031d +st2 -> (19,0x006b) X2942 (BandDrift43-117: was DW OFFSET @Op19_006b$qnv; iso placeholder + st2_sites.json loc2 fd52 disp0 row)
        DB 026h, 0c7h, 087h, 0c0h, 000h           ; 0x1874
        DB      0ffh, 0ffh                     ; 0x0324 +st5 -> (19,0x006b) X2942 (XSegRevert-113: was DW SEG @Op19_006b$qnv; ff ff placeholder + st5_sites.json loc5 row)
        DB 08bh, 056h, 0fch, 08bh, 046h           ; 0x187b
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1880
FN1888:
@Op32_1888$qnv:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1888
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1890
        CALL    FAR PTR @Op1_41cb$qnv             ; 0x0340 9a +st3 -> (1,0x41cb) X2942
        DB 0ffh, 076h, 008h, 0ffh, 076h, 006h          ; 0x1899
        CALL    FAR PTR @Op37_0833$qnv                 ; 0x189f 9a +st3 -> (37,0x0833) EMITTED
        DB 083h, 0c4h, 004h, 01fh, 05dh, 04dh, 0cbh    ; 0x18a4

; DEBT rows:
;   0x1582 st2 -> (32,0x094a)
;   0x1587 st5 -> (32,0x096e)
;   0x1590 st2 -> (32,0x094a)
;   0x1596 st5 -> (32,0x0a38)
;   0x159f st2 -> (32,0x094a)
;   0x15a5 st5 -> (32,0x0ad7)
;   0x15ae st2 -> (32,0x094a)
;   0x15b4 st5 -> (32,0x0b64)
;   0x15bd st2 -> (32,0x094a)
;   0x15c3 st5 -> (32,0x0b8a)
;   0x15cc st2 -> (32,0x094a)
;   0x15d2 st5 -> (32,0x0bba)
;   0x15db st2 -> (32,0x094a)
;   0x15e1 st5 -> (32,0x0be8)
;   0x15ea st2 -> (32,0x094a)
;   0x15f0 st5 -> (32,0x0c16)
;   0x15f9 st2 -> (32,0x094a)
;   0x15ff st5 -> (32,0x0c4a)
;   0x1608 st2 -> (32,0x094a)
;   0x160e st5 -> (32,0x0c7f)
;   0x1617 st2 -> (32,0x094a)
;   0x161d st5 -> (32,0x0cc7)
;   0x1626 st2 -> (32,0x094a)
;   0x162c st5 -> (32,0x0d01)
;   0x1635 st2 -> (32,0x094a)
;   0x163b st5 -> (32,0x0dbb)
;   0x1644 st2 -> (32,0x094a)
;   0x164a st5 -> (32,0x0df7)
;   0x1653 st2 -> (32,0x094a)
;   0x1659 st5 -> (32,0x0e32)
;   0x1662 st2 -> (32,0x094a)
;   0x1668 st5 -> (32,0x0e6e)
;   0x1671 st2 -> (32,0x094a)
;   0x1677 st5 -> (32,0x0ea6)
;   0x1680 st2 -> (32,0x094a)
;   0x1686 st5 -> (32,0x0eee)
;   0x168f st2 -> (32,0x094a)
;   0x1695 st5 -> (32,0x0f26)
;   0x169e st2 -> (32,0x094a)
;   0x16a4 st5 -> (32,0x0f61)
;   0x16ad st2 -> (32,0x094a)
;   0x16b3 st5 -> (32,0x0f98)
;   0x16bc st2 -> (32,0x094a)
;   0x16c2 st5 -> (32,0x0fc3)
;   0x16cb st2 -> (32,0x094a)
;   0x16d1 st5 -> (32,0x0ff3)
;   0x16da st2 -> (32,0x094a)
;   0x16e0 st5 -> (32,0x1031)
;   0x16e9 st2 -> (32,0x094a)
;   0x16ef st5 -> (32,0x1063)
;   0x16f8 st2 -> (32,0x094a)
;   0x16fe st5 -> (32,0x109f)
;   0x1707 st2 -> (32,0x094a)
;   0x170d st5 -> (32,0x10d6)
;   0x1716 st2 -> (32,0x094a)
;   0x171c st5 -> (32,0x110a)
;   0x1725 st2 -> (32,0x094a)
;   0x172b st5 -> (32,0x113e)
;   0x1734 st2 -> (32,0x094a)
;   0x173a st5 -> (32,0x1172)
;   0x1743 st2 -> (32,0x094a)
;   0x1749 st5 -> (32,0x11a8)
;   0x1752 st2 -> (32,0x094a)
;   0x1758 st5 -> (32,0x11d6)
;   0x1762 st2 -> (32,0x094a)
;   0x1769 st5 -> (32,0x1207)
;   0x1773 st2 -> (32,0x094a)
;   0x177a st5 -> (32,0x123b)
;   0x1784 st2 -> (32,0x094a)
;   0x178b st5 -> (32,0x1269)
;   0x1795 st2 -> (32,0x094a)
;   0x179c st5 -> (32,0x129d)
;   0x17a6 st2 -> (32,0x094a)
;   0x17ad st5 -> (32,0x12d1)
;   0x17b7 st2 -> (32,0x094a)
;   0x17be st5 -> (32,0x1316)
;   0x17c8 st2 -> (32,0x094a)
;   0x17cf st5 -> (32,0x1359)
;   0x17d9 st2 -> (32,0x094a)
;   0x17e0 st5 -> (32,0x1389)
;   0x17ea st2 -> (32,0x094a)
;   0x17f1 st5 -> (32,0x13bb)
;   0x17fb st2 -> (32,0x094a)
;   0x1802 st5 -> (32,0x13ed)
;   0x180c st2 -> (32,0x094a)
;   0x1813 st5 -> (32,0x141f)
;   0x181d st2 -> (32,0x094a)
;   0x1824 st5 -> (32,0x1451)
;   0x182e st2 -> (32,0x094a)
;   0x1835 st5 -> (32,0x1481)
;   0x183f st2 -> (32,0x094a)
;   0x1846 st5 -> (32,0x14ab)
;   0x1850 st2 -> (32,0x094a)
;   0x1857 st5 -> (32,0x14dd)
;   0x1861 st2 -> (32,0x094a)
;   0x1868 st5 -> (32,0x150d)
;   0x1872 st2 -> (19,0x006b)
;   0x1879 st5 -> (19,0x006b)

SEG32C  ENDS
        END
