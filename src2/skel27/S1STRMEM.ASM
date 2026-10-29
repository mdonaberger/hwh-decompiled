; S1STRMEM.ASM - MAIN16.DLL ord-1 (CRT spine _TEXT) spine-lane cell [0x0d14,0x1052) (830 B of 24,581).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-string-mem (session 24, accepted); target pinned
; iso_extract/MAIN16.DLL md5 e37efffc89caeb8ea4f185b397b7acb7. House pattern: src2/skel27/T7BAB9B.ASM.
; SINGLE-BINARY (MAIN16.DLL only). WORD SEGDEF (0xd14 even; the TLINK pad law - chain arrives even, no pad).
; TILE: DB-verbatim, ZERO fixup sites, ZERO EXTRN, ZERO PUBLIC (manifest lane fixups 0). Pure bytes.
; FN SEAMS (offsets only, no labels - CEO adds @Op1_%04x$qnv PUBLICs at wiring if callers need them):
;   lane 4 fns: movmem 0x0d14, fstrrchr 0x0d88, _fmemcpy 0x0e00, _fmemset 0x0e26,
;   setmem 0x0e4e, _fmemcmp 0x0e74, fmemcmp 0x0ecd, fstrcmp 0x0ef4, fstrcpy 0x0f26,
;   fstrlen 0x0f52, fstrncmp 0x0f76, fstrncpy 0x0fb0; lane ends 0x1052 (12 fns, 830 B).
; GATE: obj_gate.py --target iso_extract/MAIN16.DLL --ordinal 1 --asm src2/skel27/S1STRMEM.ASM=0xd14-0x1052
; MINTS 004-st3-mint (fn=0, data=1, record-demand asserted):
;   @Op1_0fb0$qnv@0x0fb0
; MINTS 004-recw3b (fn=0, data=1, record-demand asserted):
;   @Op1_0f76$qnv@0x0f76
; MINTS 085-mint16 (fn=1, EXT27AV carrier row retired atomic):
;   @Op1_0f26$qnv@0x0f26 (fstrcpy seam; the seg-2 thunk demands re-home)
; MINTS 092-mintall16 (fn=6, data=2; the 114-name carrier-vacate mint, iso-true):
;   @Op1_0dd6$qnv@0xc2 (iso-true 0001:0dd6)
;   @Op1_0e00$qnv@0xec (iso-true 0001:0e00)
;   @Op1_0e4e$qnv@0x13a (iso-true 0001:0e4e)
;   @Op1_0ecd$qnv@0x1b9 (iso-true 0001:0ecd)
;   @Fstrcmp$qnct1@0x1e0 (iso-true 0001:0ef4)
;   @Op1_0ef4$qnv@0x1e0 (iso-true 0001:0ef4)
;   @Op1_0f52$qnv@0x23e (iso-true 0001:0f52)
;   @strlen1$qnuc@0x23e (iso-true 0001:0f52)



        .286

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

        PUBLIC  @Op1_0fb0$qnv
        PUBLIC  @Op1_0f76$qnv
        PUBLIC  @Op1_0f26$qnv
        PUBLIC  @Op1_0dd6$qnv
        PUBLIC  @Op1_0e00$qnv
        PUBLIC  @Op1_0e4e$qnv
        PUBLIC  @Op1_0ecd$qnv
        PUBLIC  @Fstrcmp$qnct1
        PUBLIC  @Op1_0ef4$qnv
        PUBLIC  @Op1_0f52$qnv
        PUBLIC  @strlen1$qnuc

        DB 045h,055h,08bh,0ech,056h,057h,08ch,0dah,0c4h,07eh,006h,0c5h,076h,00ah,08bh,04eh          ; 0x0d14
        DB 00eh,0d1h,0e9h,0fch,0f3h,0a5h,073h,001h,0a4h,08eh,0dah,08bh,056h,008h,08bh,046h          ; 0x0d24
        DB 006h,05fh,05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0c4h,07eh,006h,08bh          ; 0x0d34
        DB 04eh,00ah,08ah,046h,00ch,08ah,0e0h,0fch,0f7h,0c7h,001h,000h,074h,004h,0e3h,009h          ; 0x0d44
        DB 0aah,049h,0d1h,0e9h,0f3h,0abh,073h,001h,0aah,05fh,05eh,05dh,04dh,0cbh,045h,055h          ; 0x0d54
        DB 08bh,0ech,056h,057h,08ah,046h,00ah,050h,0ffh,076h,00ch,0ffh,076h,008h,0ffh,076h          ; 0x0d64
        DB 006h,00eh,0e8h,0c1h,0ffh,083h,0c4h,008h,08bh,056h,008h,08bh,046h,006h,05fh,05eh          ; 0x0d74
        DB 05dh,04dh,0cbh,000h,045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,0ffh,076h,008h          ; 0x0d84
        DB 0ffh,076h,006h,090h,00eh,0e8h,0b6h,001h,083h,0c4h,004h,040h,08bh,0c8h,08bh,056h          ; 0x0d94
        DB 008h,08bh,046h,006h,003h,0c1h,089h,056h,0feh,089h,046h,0fch,0ebh,017h,0ffh,04eh          ; 0x0da4
        DB 0fch,0c4h,05eh,0fch,026h,08ah,007h,03ah,046h,00ah,075h,008h,08bh,056h,0feh,08bh          ; 0x0db4
        DB 046h,0fch,0ebh,009h,049h,00bh,0c9h,075h,0e5h,033h,0d2h,033h,0c0h,05fh,05eh,0c9h          ; 0x0dc4
        DB 04dh,0cbh
@Op1_0dd6$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,01eh,08bh,046h,00eh,08bh,0c8h,0e3h,014h
        DB 0c5h,076h,006h,0c4h,07eh,00ah,0fch,0f3h,0a6h,08ah,044h,0ffh,032h,0e4h,026h,08ah          ; 0x0de4
        DB 04dh,0ffh,032h,0edh,01fh,02bh,0c1h,05fh,05eh,05dh,04dh,0cbh
@Op1_0e00$qnv:
        DB 045h,055h,08bh,0ech
        DB 056h,057h,08ch,0dah,0c4h,07eh,006h,0c5h,076h,00ah,08bh,04eh,00eh,0d1h,0e9h,0fch          ; 0x0e04
        DB 0f3h,0a5h,073h,001h,0a4h,08eh,0dah,08bh,056h,008h,08bh,046h,006h,05fh,05eh,05dh          ; 0x0e14
        DB 04dh,0cbh,045h,055h,08bh,0ech,056h,057h,0c4h,07eh,006h,08bh,04eh,00ah,08ah,046h          ; 0x0e24
        DB 00ch,08ah,0e0h,0fch,0f7h,0c7h,001h,000h,074h,004h,0e3h,009h,0aah,049h,0d1h,0e9h          ; 0x0e34
        DB 0f3h,0abh,073h,001h,0aah,05fh,05eh,05dh,04dh,0cbh
@Op1_0e4e$qnv:
        DB 045h,055h,08bh,0ech,056h,057h
        DB 08ah,046h,00ah,050h,0ffh,076h,00ch,0ffh,076h,008h,0ffh,076h,006h,00eh,0e8h,0c1h          ; 0x0e54
        DB 0ffh,083h,0c4h,008h,08bh,056h,008h,08bh,046h,006h,05fh,05eh,05dh,04dh,0cbh,000h          ; 0x0e64
        DB 045h,055h,08bh,0ech,056h,057h,01eh,08bh,04eh,00ch,08bh,05eh,00ah,08bh,056h,008h          ; 0x0e74
        DB 08bh,046h,006h,03bh,0d1h,077h,00ch,072h,004h,03bh,0c3h,073h,006h,0fdh,0b8h,001h          ; 0x0e84
        DB 000h,0ebh,003h,0fch,033h,0c0h,0c5h,076h,006h,0c4h,07eh,00ah,08bh,04eh,00eh,00bh          ; 0x0e94
        DB 0c0h,074h,006h,003h,0f1h,04eh,003h,0f9h,04fh,0f7h,0c7h,001h,000h,074h,004h,0e3h          ; 0x0ea4
        DB 011h,0a4h,049h,02bh,0f0h,02bh,0f8h,0d1h,0e9h,0f3h,0a5h,073h,005h,003h,0f0h,003h          ; 0x0eb4
        DB 0f8h,0a4h,0fch,01fh,05fh,05eh,05dh,04dh,0cbh
@Op1_0ecd$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,0ffh
        DB 076h,00eh,0ffh,076h,008h,0ffh,076h,006h,0ffh,076h,00ch,0ffh,076h,00ah,00eh,0e8h          ; 0x0ed4
        DB 08eh,0ffh,083h,0c4h,00ah,08bh,056h,008h,08bh,046h,006h,05fh,05eh,05dh,04dh,0cbh          ; 0x0ee4
@Op1_0ef4$qnv:
@Fstrcmp$qnct1:
        DB 045h,055h,08bh,0ech,056h,057h,08ch,0dah,0fch,033h,0c0h,08bh,0d8h,0c4h,07eh,00ah          ; 0x0ef4
        DB 08bh,0f7h,032h,0c0h,0b9h,0ffh,0ffh,0f2h,0aeh,0f7h,0d1h,08bh,0feh,0c5h,076h,006h          ; 0x0f04
        DB 0f3h,0a6h,08ah,044h,0ffh,026h,08ah,05dh,0ffh,02bh,0c3h,08eh,0dah,05fh,05eh,05dh          ; 0x0f14
        DB 04dh,0cbh                                                                            ; 0x0f24
@Op1_0f26$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,0fch,0c4h,07eh,00ah,08bh,0f7h,032h,0c0h                ; 0x0f26
        DB 0b9h,0ffh,0ffh,0f2h,0aeh,0f7h,0d1h,01eh,08ch,0c0h,08eh,0d8h,0c4h,07eh,006h,0f3h          ; 0x0f34
        DB 0a4h,01fh,08bh,056h,008h,08bh,046h,006h,05fh,05eh,05dh,04dh,0cbh,000h
@Op1_0f52$qnv:
@strlen1$qnuc:
        DB 045h,055h
        DB 08bh,0ech,056h,057h,0c4h,07eh,006h,033h,0c0h,03bh,046h,008h,075h,004h,03bh,0c7h          ; 0x0f54
        DB 074h,00ah,0fch,0b9h,0ffh,0ffh,0f2h,0aeh,091h,0f7h,0d0h,048h,05fh,05eh,05dh,04dh          ; 0x0f64
        DB 0cbh,000h                                                                               ; 0x0f74
@Op1_0f76$qnv:
        DB 045h,055h,08bh,0ech,056h,057h,08ch,0dah,0fch,0c4h,07eh,00ah,08bh,0f7h                   ; 0x0f76
        DB 08bh,046h,00eh,08bh,0c8h,0e3h,01eh,08bh,0d8h,032h,0c0h,0f2h,0aeh,02bh,0d9h,08bh          ; 0x0f84
        DB 0cbh,08bh,0feh,0c5h,076h,006h,0f3h,0a6h,08ah,044h,0ffh,026h,08ah,05dh,0ffh,032h          ; 0x0f94
        DB 0e4h,08ah,0fch,02bh,0c3h,08eh,0dah,05fh,05eh,05dh,04dh,0cbh                             ; 0x0fa4
@Op1_0fb0$qnv:
        DB 045h,055h,08bh,0ech                                                                     ; 0x0fb0
        DB 056h,057h,0fch,0c4h,07eh,00ah,08bh,0f7h,032h,0c0h,08bh,05eh,00eh,08bh,0cbh,0f2h          ; 0x0fb4
        DB 0aeh,02bh,0d9h,01eh,08ch,0c7h,08eh,0dfh,0c4h,07eh,006h,087h,0cbh,0f3h,0a4h,08bh          ; 0x0fc4
        DB 0cbh,0f3h,0aah,01fh,08bh,056h,008h,08bh,046h,006h,05fh,05eh,05dh,04dh,0cbh,000h          ; 0x0fd4
        DB 045h,055h,08bh,0ech,056h,057h,0c4h,05eh,00ah,026h,080h,03fh,000h,075h,008h,08bh          ; 0x0fe4
        DB 056h,008h,08bh,046h,006h,0ebh,052h,01eh,0fch,0c4h,07eh,006h,006h,08bh,0dfh,033h          ; 0x0ff4
        DB 0c0h,0b9h,0ffh,0ffh,0f2h,0aeh,0f7h,0d1h,087h,0cah,0c4h,07eh,00ah,006h,08bh,0efh          ; 0x1004
        DB 033h,0c0h,0b9h,0ffh,0ffh,0f2h,0aeh,041h,0f7h,0d1h,01fh,007h,08bh,0f5h,0ach,087h          ; 0x1014
        DB 0fbh,087h,0cah,0f2h,0aeh,08bh,0dfh,075h,004h,03bh,0cah,073h,009h,033h,0dbh,08eh          ; 0x1024
        DB 0c3h,0bbh,001h,000h,0ebh,00dh,087h,0cah,0e3h,009h,08bh,0c1h,049h,0f3h,0a6h,08bh          ; 0x1034
        DB 0c8h,075h,0d9h,01fh,08bh,0c3h,048h,08ch,0c2h,05fh,05eh,05dh,04dh,0cbh                    ; 0x1044

_TEXT   ENDS
        END
