; S1EXIT.ASM - MAIN16.DLL ord-1 (CRT spine _TEXT) seg1-spine cell [0x48ef,0x49d0) (225 B of 24,581).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-exit-signal/s1-time (lane 11), ticket 003-s1-exit-time, org run 20261023-1902.
; Target pinned iso_extract/MAIN16.DLL md5 e37efffc89caeb8ea4f185b397b7acb7.
; DB-verbatim from the target image (house pattern: S1CTYPE.ASM rows,
; T00E8A2D 0FFh literal form). ASCII-only. SINGLE-BINARY (MAIN16.DLL only).
; BYTE SEGDEF (0x48ef odd; the TLINK pad law - BYTE never aligns up).
;
; FN SEAMS:
;   lane 11 FUN_1000_48ef exit core (module teardown) [0x48ef,0x4985)
;   lane 11 FUN_1000_4985 exit without teardown (abort path) [0x4985,0x499a)
;   lane 11 FUN_1000_499a exit with teardown (WEP path) [0x499a,0x49b6)
;   lane 11 FUN_1000_49b6 abort ("Abnormal program termination") [0x49b6,0x49d0)
;
; FIXUPS (in-band target records):
;   REAL rows (st3 import POINTER; 9a/ea opcode key, law L8 - the linker
;   writes the operand = target image ff ff 00 00):
;     @0x490c -> CALL FAR PTR GETMODULEUSAGE (KERNEL!48=GETMODULEUSAGE; 9a at 0x490b)
;
; 001-ord1-parity (org 20261023-2028): PUBLIC __cexit at F499A. The C0D
;   startup call at seg1 0x00f0 (rewritten-lcall rel16) resolves to
;   0x499a in the target (rel 0x48a8 from 0x0f2; the 14-B wrapper
;   ___exit(0,1,0) - the arg pushes 6a 00 6a 01 6a 00 are the _cexit
;   flavor). EXIT.OBJ's own __cexit definition retires (rtlvar/EXIT.C
;   override) - duplicate-public fatal otherwise - and the call
;   re-binds here at the final layout, healing the 0x00f0 operand.
; LAWS: L8 (0e e8 near-call rows are the SHIPPED image's own resolved
;   rewrites; verbatim, rel16 self-resolves at the final layout); L9 (only
;   st3 POINTER conversions image-safe; non-st3 sites image-verbatim);
;   R5 n/a. DGROUP displacement literals are link-resolved bytes of the
;   CLOSED ord-57 corridor - verbatim, no records.
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
;   [0x48ef,0x49d0).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): lane-11 chain position per readout
;   003-s1-exit-time.md; members butt unpadded (h_ldiv 0x3283-odd law).

        .286

        EXTRN   GETMODULEUSAGE:FAR
PUBLIC  __cexit
_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

F48EF_EXITCORE:
        DB 055h,08bh,0ech,056h,057h,090h,00eh,0e8h,059h,007h,083h,07eh,008h,000h,075h,044h ; 0x48ef
        DB 08ch,0d8h,08ch,0d2h,03bh,0c2h,074h,015h,0ffh,036h,03bh,000h ; 0x48ff
        CALL    FAR PTR GETMODULEUSAGE
; 0x490c 9a +st3 import KERNEL!48=GETMODULEUSAGE EMITTED (9a at 0x490b; IMPORT.LIB; linker operand = target image)
        DB 03dh,001h,000h,07fh,02eh,083h,03eh,07ah,04ah,000h,075h,027h,0c7h,006h,07ah,04ah ; 0x4910
        DB 001h,000h,0ebh,00fh,0ffh,00eh,06ch,04ah,08bh,01eh,06ch,04ah,0c1h,0e3h,002h,0ffh ; 0x4920
        DB 09fh,0c6h,050h,083h,03eh,06ch,04ah,000h,075h,0eah,090h,00eh,0e8h,074h,0b7h,0ffh ; 0x4930
        DB 01eh,06eh,04ah,090h,00eh,0e8h,07eh,0b7h,090h,00eh,0e8h,078h,0b7h,083h,07eh,006h ; 0x4940
        DB 000h,075h,017h,083h,07eh,008h,000h,075h,008h,0ffh,01eh,072h,04ah,0ffh,01eh,076h ; 0x4950
        DB 04ah,0ffh,076h,004h,090h,00eh,0e8h,05eh,0b7h,059h,05fh,05eh,05dh,0c2h,006h,000h ; 0x4960
        DB 045h,055h,08bh,0ech,056h,057h,06ah,000h,06ah,000h,0ffh,076h,006h,0e8h,06fh,0ffh ; 0x4970
        DB 05fh,05eh,05dh,04dh,0cbh ; 0x4980
F4985_EXITNOTEARDOWN:
        DB 045h,055h,08bh,0ech,056h,057h,06ah,001h,06ah,000h,0ffh,076h,006h,0e8h,05ah,0ffh ; 0x4985
        DB 05fh,05eh,05dh,04dh,0cbh ; 0x4995
F499A_EXITWEP:
__cexit:
        DB 056h,057h,06ah,000h,06ah,001h,06ah,000h,0e8h,04ah,0ffh,05fh,05eh,0cbh,056h,057h ; 0x499a
        DB 06ah,001h,06ah,001h,06ah,000h,0e8h,03ch,0ffh,05fh,05eh,0cbh ; 0x49aa
F49B6_ABORT:
        DB 056h,057h,01eh,068h,07ch,04ah,090h,00eh,0e8h,067h,0feh,083h,0c4h,004h,06ah,003h ; 0x49b6
        DB 090h,00eh,0e8h,0bah,0ffh,059h,05fh,05eh,0cbh,000h ; 0x49c6

_TEXT   ENDS
        END
