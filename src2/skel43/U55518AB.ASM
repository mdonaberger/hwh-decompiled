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

SEG32C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG32C

FN1555:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h ; 0x1555
        DB 004h, 000h                                  ; 0x1560
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1562 9a +st3 -> (1,0x41cb) EMITTED
        DB 066h, 068h, 0c4h, 000h, 000h, 000h          ; 0x1567
        CALL    FAR PTR @Op22_060b$qnv                 ; 0x156d 9a +st3 -> (22,0x060b) EMITTED
        DB 083h, 0c4h, 004h, 089h, 056h, 0fch, 089h, 046h, 0fah, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x1572
        DB 047h, 002h, 0ffh, 0ffh, 026h, 0c7h, 007h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 006h ; 0x1580; st2@0x1582 (32,0x094a) RAW/DEBT; st5@0x1587 (32,0x096e) RAW/DEBT
        DB 0ffh, 0ffh, 026h, 0c7h, 047h, 004h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 00ah, 0ffh ; 0x1590; st2@0x1590 (32,0x094a) RAW/DEBT; st5@0x1596 (32,0x0a38) RAW/DEBT; st2@0x159f (32,0x094a) RAW/DEBT
        DB 0ffh, 026h, 0c7h, 047h, 008h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 00eh, 0ffh, 0ffh ; 0x15a0; st5@0x15a5 (32,0x0ad7) RAW/DEBT; st2@0x15ae (32,0x094a) RAW/DEBT
        DB 026h, 0c7h, 047h, 00ch, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 012h, 0ffh, 0ffh, 026h ; 0x15b0; st5@0x15b4 (32,0x0b64) RAW/DEBT; st2@0x15bd (32,0x094a) RAW/DEBT
        DB 0c7h, 047h, 010h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 016h, 0ffh, 0ffh, 026h, 0c7h ; 0x15c0; st5@0x15c3 (32,0x0b8a) RAW/DEBT; st2@0x15cc (32,0x094a) RAW/DEBT
        DB 047h, 014h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 01ah, 0ffh, 0ffh, 026h, 0c7h, 047h ; 0x15d0; st5@0x15d2 (32,0x0bba) RAW/DEBT; st2@0x15db (32,0x094a) RAW/DEBT
        DB 018h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 01eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 01ch ; 0x15e0; st5@0x15e1 (32,0x0be8) RAW/DEBT; st2@0x15ea (32,0x094a) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 022h, 0ffh, 0ffh, 026h, 0c7h, 047h, 020h, 0ffh ; 0x15f0; st5@0x15f0 (32,0x0c16) RAW/DEBT; st2@0x15f9 (32,0x094a) RAW/DEBT; st5@0x15ff (32,0x0c4a) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 026h, 0ffh, 0ffh, 026h, 0c7h, 047h, 024h, 0ffh, 0ffh ; 0x1600; st2@0x1608 (32,0x094a) RAW/DEBT; st5@0x160e (32,0x0c7f) RAW/DEBT
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 02ah, 0ffh, 0ffh, 026h, 0c7h, 047h, 028h, 0ffh, 0ffh, 0c4h ; 0x1610; st2@0x1617 (32,0x094a) RAW/DEBT; st5@0x161d (32,0x0cc7) RAW/DEBT
        DB 05eh, 0fah, 026h, 0c7h, 047h, 02eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 02ch, 0ffh, 0ffh, 0c4h, 05eh ; 0x1620; st2@0x1626 (32,0x094a) RAW/DEBT; st5@0x162c (32,0x0d01) RAW/DEBT
        DB 0fah, 026h, 0c7h, 047h, 032h, 0ffh, 0ffh, 026h, 0c7h, 047h, 030h, 0ffh, 0ffh, 0c4h, 05eh, 0fah ; 0x1630; st2@0x1635 (32,0x094a) RAW/DEBT; st5@0x163b (32,0x0dbb) RAW/DEBT
        DB 026h, 0c7h, 047h, 036h, 0ffh, 0ffh, 026h, 0c7h, 047h, 034h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h ; 0x1640; st2@0x1644 (32,0x094a) RAW/DEBT; st5@0x164a (32,0x0df7) RAW/DEBT
        DB 0c7h, 047h, 04ah, 0ffh, 0ffh, 026h, 0c7h, 047h, 048h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x1650; st2@0x1653 (32,0x094a) RAW/DEBT; st5@0x1659 (32,0x0e32) RAW/DEBT
        DB 047h, 04eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 04ch, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h ; 0x1660; st2@0x1662 (32,0x094a) RAW/DEBT; st5@0x1668 (32,0x0e6e) RAW/DEBT
        DB 03ah, 0ffh, 0ffh, 026h, 0c7h, 047h, 038h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 03eh ; 0x1670; st2@0x1671 (32,0x094a) RAW/DEBT; st5@0x1677 (32,0x0ea6) RAW/DEBT
        DB 0ffh, 0ffh, 026h, 0c7h, 047h, 03ch, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 042h, 0ffh ; 0x1680; st2@0x1680 (32,0x094a) RAW/DEBT; st5@0x1686 (32,0x0eee) RAW/DEBT; st2@0x168f (32,0x094a) RAW/DEBT
        DB 0ffh, 026h, 0c7h, 047h, 040h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 046h, 0ffh, 0ffh ; 0x1690; st5@0x1695 (32,0x0f26) RAW/DEBT; st2@0x169e (32,0x094a) RAW/DEBT
        DB 026h, 0c7h, 047h, 044h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 052h, 0ffh, 0ffh, 026h ; 0x16a0; st5@0x16a4 (32,0x0f61) RAW/DEBT; st2@0x16ad (32,0x094a) RAW/DEBT
        DB 0c7h, 047h, 050h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 056h, 0ffh, 0ffh, 026h, 0c7h ; 0x16b0; st5@0x16b3 (32,0x0f98) RAW/DEBT; st2@0x16bc (32,0x094a) RAW/DEBT
        DB 047h, 054h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 05ah, 0ffh, 0ffh, 026h, 0c7h, 047h ; 0x16c0; st5@0x16c2 (32,0x0fc3) RAW/DEBT; st2@0x16cb (32,0x094a) RAW/DEBT
        DB 058h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 05eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 05ch ; 0x16d0; st5@0x16d1 (32,0x0ff3) RAW/DEBT; st2@0x16da (32,0x094a) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 062h, 0ffh, 0ffh, 026h, 0c7h, 047h, 060h, 0ffh ; 0x16e0; st5@0x16e0 (32,0x1031) RAW/DEBT; st2@0x16e9 (32,0x094a) RAW/DEBT; st5@0x16ef (32,0x1063) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 066h, 0ffh, 0ffh, 026h, 0c7h, 047h, 064h, 0ffh, 0ffh ; 0x16f0; st2@0x16f8 (32,0x094a) RAW/DEBT; st5@0x16fe (32,0x109f) RAW/DEBT
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 047h, 06ah, 0ffh, 0ffh, 026h, 0c7h, 047h, 068h, 0ffh, 0ffh, 0c4h ; 0x1700; st2@0x1707 (32,0x094a) RAW/DEBT; st5@0x170d (32,0x10d6) RAW/DEBT
        DB 05eh, 0fah, 026h, 0c7h, 047h, 06eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 06ch, 0ffh, 0ffh, 0c4h, 05eh ; 0x1710; st2@0x1716 (32,0x094a) RAW/DEBT; st5@0x171c (32,0x110a) RAW/DEBT
        DB 0fah, 026h, 0c7h, 047h, 072h, 0ffh, 0ffh, 026h, 0c7h, 047h, 070h, 0ffh, 0ffh, 0c4h, 05eh, 0fah ; 0x1720; st2@0x1725 (32,0x094a) RAW/DEBT; st5@0x172b (32,0x113e) RAW/DEBT
        DB 026h, 0c7h, 047h, 076h, 0ffh, 0ffh, 026h, 0c7h, 047h, 074h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h ; 0x1730; st2@0x1734 (32,0x094a) RAW/DEBT; st5@0x173a (32,0x1172) RAW/DEBT
        DB 0c7h, 047h, 07ah, 0ffh, 0ffh, 026h, 0c7h, 047h, 078h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x1740; st2@0x1743 (32,0x094a) RAW/DEBT; st5@0x1749 (32,0x11a8) RAW/DEBT
        DB 047h, 07eh, 0ffh, 0ffh, 026h, 0c7h, 047h, 07ch, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h ; 0x1750; st2@0x1752 (32,0x094a) RAW/DEBT; st5@0x1758 (32,0x11d6) RAW/DEBT
        DB 082h, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 080h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h ; 0x1760; st2@0x1762 (32,0x094a) RAW/DEBT; st5@0x1769 (32,0x1207) RAW/DEBT
        DB 087h, 086h, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 084h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h ; 0x1770; st2@0x1773 (32,0x094a) RAW/DEBT; st5@0x177a (32,0x123b) RAW/DEBT
        DB 0c7h, 087h, 08ah, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 088h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah ; 0x1780; st2@0x1784 (32,0x094a) RAW/DEBT; st5@0x178b (32,0x1269) RAW/DEBT
        DB 026h, 0c7h, 087h, 08eh, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 08ch, 000h, 0ffh, 0ffh, 0c4h, 05eh ; 0x1790; st2@0x1795 (32,0x094a) RAW/DEBT; st5@0x179c (32,0x129d) RAW/DEBT
        DB 0fah, 026h, 0c7h, 087h, 092h, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 090h, 000h, 0ffh, 0ffh, 0c4h ; 0x17a0; st2@0x17a6 (32,0x094a) RAW/DEBT; st5@0x17ad (32,0x12d1) RAW/DEBT
        DB 05eh, 0fah, 026h, 0c7h, 087h, 096h, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 094h, 000h, 0ffh, 0ffh ; 0x17b0; st2@0x17b7 (32,0x094a) RAW/DEBT; st5@0x17be (32,0x1316) RAW/DEBT
        DB 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 09ah, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 098h, 000h, 0ffh ; 0x17c0; st2@0x17c8 (32,0x094a) RAW/DEBT; st5@0x17cf (32,0x1359) RAW/DEBT
        DB 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 09eh, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 09ch, 000h ; 0x17d0; st2@0x17d9 (32,0x094a) RAW/DEBT
        DB 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0a2h, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0a0h ; 0x17e0; st5@0x17e0 (32,0x1389) RAW/DEBT; st2@0x17ea (32,0x094a) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0a6h, 000h, 0ffh, 0ffh, 026h, 0c7h, 087h ; 0x17f0; st5@0x17f1 (32,0x13bb) RAW/DEBT; st2@0x17fb (32,0x094a) RAW/DEBT
        DB 0a4h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0aah, 000h, 0ffh, 0ffh, 026h, 0c7h ; 0x1800; st5@0x1802 (32,0x13ed) RAW/DEBT; st2@0x180c (32,0x094a) RAW/DEBT
        DB 087h, 0a8h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0aeh, 000h, 0ffh, 0ffh, 026h ; 0x1810; st5@0x1813 (32,0x141f) RAW/DEBT; st2@0x181d (32,0x094a) RAW/DEBT
        DB 0c7h, 087h, 0ach, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0b2h, 000h, 0ffh, 0ffh ; 0x1820; st5@0x1824 (32,0x1451) RAW/DEBT; st2@0x182e (32,0x094a) RAW/DEBT
        DB 026h, 0c7h, 087h, 0b0h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0b6h, 000h, 0ffh ; 0x1830; st5@0x1835 (32,0x1481) RAW/DEBT; st2@0x183f (32,0x094a) RAW/DEBT
        DB 0ffh, 026h, 0c7h, 087h, 0b4h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0bah, 000h ; 0x1840; st5@0x1846 (32,0x14ab) RAW/DEBT
        DB 0ffh, 0ffh, 026h, 0c7h, 087h, 0b8h, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h, 0beh ; 0x1850; st2@0x1850 (32,0x094a) RAW/DEBT; st5@0x1857 (32,0x14dd) RAW/DEBT
        DB 000h, 0ffh, 0ffh, 026h, 0c7h, 087h, 0bch, 000h, 0ffh, 0ffh, 0c4h, 05eh, 0fah, 026h, 0c7h, 087h ; 0x1860; st2@0x1861 (32,0x094a) RAW/DEBT; st5@0x1868 (32,0x150d) RAW/DEBT
        DB 0c2h, 000h, 000h, 000h, 026h, 0c7h, 087h, 0c0h, 000h, 0ffh, 0ffh, 08bh, 056h, 0fch, 08bh, 046h ; 0x1870; st2@0x1872 (19,0x006b) RAW/DEBT; st5@0x1879 (19,0x006b) RAW/DEBT
        DB 0fah, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x1880
FN1888:
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh ; 0x1888
        DB 08eh, 0d8h, 033h, 0c0h                      ; 0x1890
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x1894 9a +st3 -> (1,0x41cb) EMITTED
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
