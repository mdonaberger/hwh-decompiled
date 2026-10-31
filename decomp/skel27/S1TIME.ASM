; S1TIME.ASM - MAIN16.DLL ord-1 (CRT spine _TEXT) seg1-spine cell [0x541c,0x54be) (162 B of 24,581).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-exit-signal/s1-time (lane 13), ticket 003-s1-exit-time, org run 20261023-1902.
; Target pinned iso_extract/MAIN16.DLL md5 e37efffc89caeb8ea4f185b397b7acb7.
; DB-verbatim from the target image (house pattern: S1CTYPE.ASM rows,
; T00E8A2D 0FFh literal form). ASCII-only. SINGLE-BINARY (MAIN16.DLL only).
; WORD SEGDEF (0x541c even; the TLINK pad law - chain arrives even, no pad).
;
; FN SEAMS:
;   _dostime fn tail (GETDATE.OBJ owns _gettime head [0x5403,0x541c)) [0x541c,0x5462)
;   lane 13 FUN_1000_5462 today (date+time fetch) head [0x5462,0x54be)
;
; FIXUPS (in-band target records):
;   none (pure tile).
; LAWS: L8 (0e e8 near-call rows are the SHIPPED image's own resolved
;   rewrites; verbatim, rel16 self-resolves at the final layout); L9 (only
;   st3 POINTER conversions image-safe; non-st3 sites image-verbatim);
;   R5 n/a. DGROUP displacement literals are link-resolved bytes of the
;   CLOSED ord-57 corridor - verbatim, no records.
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
;   [0x541c,0x54be).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): lane-13 chain position per readout
;   003-s1-exit-time.md; members butt unpadded (h_ldiv 0x3283-odd law).

        .286

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

F541C_DOSTIMETAIL:
        DB 045h,055h,08bh,0ech,083h,0ech,008h,056h,057h,016h,08dh,046h,0f8h,050h,016h,08dh ; 0x541c
        DB 046h,0fch,050h,0c4h,05eh,006h,026h,0ffh,077h,002h,026h,0ffh,037h,090h,00eh,0e8h ; 0x542c
        DB 0abh,005h,083h,0c4h,00ch,016h,08dh,046h,0fch,050h,090h,00eh,0e8h,073h,000h,083h ; 0x543c
        DB 0c4h,004h,016h,08dh,046h,0f8h,050h,090h,00eh,0e8h,07fh,000h,083h,0c4h,004h,033h ; 0x544c
        DB 0c0h,05fh,05eh,0c9h,04dh,0cbh ; 0x545c
F5462_TODAY:
        DB 045h,055h,08bh,0ech,083h,0ech,00ch,056h,057h,016h,08dh,046h,0fch,050h,090h,00eh ; 0x5462
        DB 0e8h,075h,0ffh,083h,0c4h,004h,016h,08dh,046h,0f8h,050h,090h,00eh,0e8h,081h,0ffh ; 0x5472
        DB 083h,0c4h,004h,016h,08dh,046h,0f8h,050h,016h,08dh,046h,0fch,050h,090h,00eh,0e8h ; 0x5482
        DB 036h,005h,083h,0c4h,008h,089h,056h,0f6h,089h,046h,0f4h,08bh,046h,006h,00bh,046h ; 0x5492
        DB 008h,074h,00dh,0c4h,05eh,006h,08bh,046h,0f4h,026h,089h,057h,002h,026h,089h,007h ; 0x54a2
        DB 08bh,056h,0f6h,08bh,046h,0f4h,05fh,05eh,0c9h,04dh,0cbh,000h ; 0x54b2

_TEXT   ENDS
        END
