; S1EXITB.ASM - MAIN16.DLL ord-1 (CRT spine _TEXT) seg1-spine cell [0x49d0,0x4ae8) (280 B of 24,581).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-exit-signal/s1-time (lane 11), ticket 003-s1-exit-time, org run 20261023-1902.
; Target pinned iso_extract/MAIN16.DLL md5 e37efffc89caeb8ea4f185b397b7acb7.
; DB-verbatim from the target image (house pattern: S1CTYPE.ASM rows,
; T00E8A2D 0FFh literal form). ASCII-only. SINGLE-BINARY (MAIN16.DLL only).
; WORD SEGDEF (0x49d0 even; the TLINK pad law - chain arrives even, no pad).
;
; FN SEAMS:
;   the CWL getenv.cas member span, DB (member EXTDEF __environ is undefined in-build; wiring would force a setenvrn.c lib pull or a new undefined - lane-7/8 rule) [0x49d0,0x4a40)
;   getenv fn continuation (the GETMODULEFILENAME arm) [0x4a40,0x4a9a)
;   the CWL setenv.c member span, DB (member _DATA 6B + _INIT_ 6B join DGROUP in OBJ order - ord-57 corridor re-cut; lane-7/8 rule) [0x4a9a,0x4ae8)
;
; FIXUPS (in-band target records):
;   REAL rows (st3 import POINTER; 9a/ea opcode key, law L8 - the linker
;   writes the operand = target image ff ff 00 00):
;     @0x4a74 -> CALL FAR PTR GETMODULEFILENAME (KERNEL!49=GETMODULEFILENAME; 9a at 0x4a73)
;     @0x4aa4 -> CALL FAR PTR GETDOSENVIRONMENT (KERNEL!131=GETDOSENVIRONMENT; 9a at 0x4aa3)
; LAWS: L8 (0e e8 near-call rows are the SHIPPED image's own resolved
;   rewrites; verbatim, rel16 self-resolves at the final layout); L9 (only
;   st3 POINTER conversions image-safe; non-st3 sites image-verbatim);
;   R5 n/a. DGROUP displacement literals are link-resolved bytes of the
;   CLOSED ord-57 corridor - verbatim, no records.
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
;   [0x49d0,0x4ae8).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): lane-11 chain position per readout
;   003-s1-exit-time.md; members butt unpadded (h_ldiv 0x3283-odd law).

        .286

        EXTRN   GETDOSENVIRONMENT:FAR
        EXTRN   GETMODULEFILENAME:FAR
        PUBLIC  @Op1_4a40$qnv
        PUBLIC  @Op1_4a7b$qnv
        PUBLIC  @Op1_4a9a$qnv
_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

        DB 045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,0c4h,07eh,006h,08ch,0c0h,00bh,0c7h ; 0x49d0
        DB 074h,020h,0b0h,000h,026h,08ah,025h,0b9h,0ffh,0ffh,0fch,0f2h,0aeh,0f7h,0d1h,049h ; 0x49e0
        DB 074h,010h,0c4h,03eh,0c2h,04ah,08ch,046h,0feh,08ch,0c3h,00bh,0dfh,089h,07eh,0fch ; 0x49f0
        DB 075h,00dh,033h,0d2h,033h,0c0h,0ebh,033h,083h,046h,0fch,004h,0c4h,07eh,0fch,026h ; 0x4a00
        DB 0c4h,03dh,08ch,0c3h,00bh,0dfh,074h,0eah,026h,08ah,005h,00ah,0c0h,074h,0e3h,03ah ; 0x4a10
        DB 0e0h,075h,0e5h,08bh,0d9h,01eh,0c5h,076h,006h,0f3h,0a6h,01fh,087h,0cbh,075h,0d8h ; 0x4a20
        DB 026h,080h,03dh,03dh,075h,0d2h,047h,08bh,0c7h,08ch,0c2h,05fh,05eh,0c9h,04dh,0cbh ; 0x4a30
@Op1_4a40$qnv:
        DB      056h, 057h, 06Ah, 051h, 090h, 00Eh, 0E8h, 009h, 0FBh, 059h, 089h, 016h, 09Eh, 04Ah, 0A3h, 09Ch  ; 0x4a40 | 0x4a40
        DB 04ah,00bh,006h,09eh,04ah,075h,00eh,06ah,003h,01eh,068h,0a0h,04ah,090h,00eh,0e8h ; 0x4a50
        DB 0ceh,005h,083h,0c4h,006h,0ffh,036h,03bh,000h,0ffh,036h,09eh,04ah,0ffh,036h,09ch ; 0x4a60
        DB 04ah,06ah,050h ; 0x4a70
        CALL    FAR PTR GETMODULEFILENAME
; 0x4a74 9a +st3 import KERNEL!49=GETMODULEFILENAME EMITTED (9a at 0x4a73; IMPORT.LIB; linker operand = target image)
        DB      05Fh, 05Eh, 0CBh  ; 0x4a78 | 0x4a78
@Op1_4a7b$qnv:
        DB      056h, 057h, 0A1h, 09Ch, 04Ah, 00Bh, 006h, 09Eh, 04Ah, 074h, 010h, 0FFh, 036h  ; 0x4a7b
        DB 09eh,04ah,0ffh,036h,09ch,04ah,090h,00eh,0e8h,01eh,0fbh,083h,0c4h,004h,05fh,05eh ; 0x4a88
        DB 0cbh,000h ; 0x4a98
F4A9A_SETENVSPAN:
@Op1_4a9a$qnv:
        DB      045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 004h, 056h, 057h  ; 0x4a9a | 0x4a9a
        CALL    FAR PTR GETDOSENVIRONMENT
; 0x4aa4 9a +st3 import KERNEL!131=GETDOSENVIRONMENT EMITTED (9a at 0x4aa3; IMPORT.LIB; linker operand = target image)
        DB 089h,056h,0feh,089h,046h,0fch,033h,0c9h,0ffh,006h,0c0h,04ah,08bh,0c1h,041h,0c4h ; 0x4aa8
        DB 05eh,0fch,003h,0d8h,026h,080h,03fh,000h,075h,0f2h,08bh,05eh,0fch,003h,0d9h,026h ; 0x4ab8
        DB 080h,03fh,000h,075h,0e3h,0b8h,004h,000h,0f7h,02eh,0c0h,04ah,0a3h,0c0h,04ah,08bh ; 0x4ac8
        DB 0c1h,040h,0a3h,0beh,04ah,08bh,046h,0feh,0a3h,0bch,04ah,05fh,05eh,0c9h,04dh,0cbh ; 0x4ad8

_TEXT   ENDS
        END
