; S1EXITC.ASM - MAIN16.DLL ord-1 (CRT spine _TEXT) seg1-spine cell [0x4ae8,0x5058) (1392 B of 24,581).
; Manifest: src2/target/seg1-spine-manifest.json lane s1-exit-signal/s1-time (lane 11), ticket 003-s1-exit-time, org run 20261023-1902.
; Target pinned iso_extract/MAIN16.DLL md5 e37efffc89caeb8ea4f185b397b7acb7.
; DB-verbatim from the target image (house pattern: S1CTYPE.ASM rows,
; T00E8A2D 0FFh literal form). ASCII-only. SINGLE-BINARY (MAIN16.DLL only).
; WORD SEGDEF (0x4ae8 even; the TLINK pad law - chain arrives even, no pad).
;
; FN SEAMS:
;   lane 11 FUN_1000_4be6 signal index lookup [0x4be6,0x4c64)
;   lane 11 FUN_1000_4c64 x87 exception print+abort (18-B near-offset table island 0x4cdc-0x4cee inside, pure bytes) [0x4c64,0x4cee)
;   lane 11 FUN_1000_4cee signal dispatch table walk [0x4cee,0x4d6d)
;   lane 11 FUN_1000_4d6d raise (signal dispatch) [0x4d6d,0x4e48)
;   lane 11 FUN_1000_4e48 date-stamp sprintf (mm-dd-yy) [0x4e48,0x4eaa)
;   lane 11 FUN_1000_4eaa error log append [0x4eaa,0x4f60)
;   lane 11 FUN_1000_4f60 task window owner lookup / WIN87EM hook [0x4f60,0x4f97)
;   PUBLIC __errorBox = FUN_1000_4f97 runtime error (MessageBox/log); retires the EXT27AM mint [0x4f97,0x5030)
;   lane 11 FUN_1000_5030 fatal error print + exit [0x5030,0x5052)
;   lane 11 FUN_1000_5052 exit no-op return [0x5052,0x5058)
;
; FIXUPS (in-band target records):
;   REAL rows (st3 import POINTER; 9a/ea opcode key, law L8 - the linker
;   writes the operand = target image ff ff 00 00):
;     @0x4f6f -> CALL FAR PTR GETCURRENTTASK (KERNEL!36=GETCURRENTTASK; 9a at 0x4f6e)
;     @0x4fef -> CALL FAR PTR __FPMATH (WIN87EM!1=__FPMATH; 9a at 0x4fee)
;   DEBT literals (law L9: image parity outranks record parity; records
;     file on the G2 ledger, src2/target/fixpar-2026-10-23.md class):
;     @0x4f75 st2 (1,0x4e48) G2 -- push imm16, img ff ff
;     @0x4f78 st5-add (1,0x4f49) G2 -- span-4 quirk on push imm16, img ff ff + next insn
;     @0x4f80 st3 (WIN87EM,0x00e1 import ord225) G2 -- no name in IMPORT.LIB (21,075 COMENT walk), image-verbatim
; LAWS: L8 (0e e8 near-call rows are the SHIPPED image's own resolved
;   rewrites; verbatim, rel16 self-resolves at the final layout); L9 (only
;   st3 POINTER conversions image-safe; non-st3 sites image-verbatim);
;   R5 n/a. DGROUP displacement literals are link-resolved bytes of the
;   CLOSED ord-57 corridor - verbatim, no records.
;
; Gate: obj_gate ASM-mode GATED 0 vs iso_extract/MAIN16.DLL ord-1
;   [0x4ae8,0x5058).  Compile: TASM /ml /t (S27CUT.BAT lane line).
; WIRING (CEO applies): lane-11 chain position per readout
;   003-s1-exit-time.md; members butt unpadded (h_ldiv 0x3283-odd law).

        .286

        EXTRN   GETCURRENTTASK:FAR
        EXTRN   __FPMATH:FAR
        PUBLIC  __errorBox
        PUBLIC  __errorExitBox
        PUBLIC  @Op1_4ae8$qnv
        PUBLIC  @Op1_4bc0$qnv
_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

@Op1_4ae8$qnv:
        DB      045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 008h, 056h, 057h, 0A1h, 03Dh, 000h, 089h, 046h, 0F8h, 081h  ; 0x4ae8 | 0x4ae8
        DB 00eh,03dh,000h,000h,020h,0ffh,036h,0beh,04ah,090h,00eh,0e8h,04ch,0fah,059h,089h ; 0x4af8
        DB 056h,0fch,089h,046h,0fah,089h,016h,048h,051h,0a3h,046h,051h,00bh,0c2h,075h,005h ; 0x4b08
        DB 090h,00eh,0e8h,089h,0fdh,0ffh,036h,0beh,04ah,0ffh,076h,0fah,0ffh,076h,0fch,06ah ; 0x4b18
        DB 000h,0ffh,036h,0bch,04ah,090h,00eh,0e8h,050h,0fdh,083h,0c4h,00ah,0a1h,0c0h,04ah ; 0x4b28
        DB 0c1h,0e8h,002h,005h,004h,000h,0c1h,0e0h,002h,089h,046h,0feh,050h,090h,00eh,0e8h ; 0x4b38
        DB 008h,0fah,059h,089h,016h,0c4h,04ah,0a3h,0c2h,04ah,00bh,0c2h,075h,005h,090h,00eh ; 0x4b48
        DB 0e8h,04bh,0fdh,0ffh,076h,0feh,06ah,000h,0ffh,036h,0c4h,04ah,0ffh,036h,0c2h,04ah ; 0x4b58
        DB 090h,00eh,0e8h,0e1h,0c2h,083h,0c4h,008h,0c7h,046h,0feh,000h,000h,0ebh,02ah,08bh ; 0x4b68
        DB 046h,0feh,0c1h,0e0h,002h,0c4h,01eh,0c2h,04ah,003h,0d8h,08bh,056h,0fch,08bh,046h ; 0x4b78
        DB 0fah,026h,089h,057h,002h,026h,089h,007h,0ffh,046h,0feh,052h,050h,090h,00eh,0e8h ; 0x4b88
        DB 0b8h,0c3h,083h,0c4h,004h,040h,001h,046h,0fah,0a1h,0c0h,04ah,0c1h,0e8h,002h,03bh ; 0x4b98
        DB 046h,0feh,077h,0cbh,0a1h,0c0h,04ah,005h,010h,000h,0a3h,0c0h,04ah,08bh,046h,0f8h ; 0x4ba8
        DB      0A3h, 03Dh, 000h, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh  ; 0x4bb8 | 0x4bb8
@Op1_4bc0$qnv:
        DB      056h, 057h, 0FFh, 036h, 048h, 051h, 0FFh, 036h  ; 0x4bc0
        DB 046h,051h,090h,00eh,0e8h,0e2h,0f9h,083h,0c4h,004h,0ffh,036h,0c4h,04ah,0ffh,036h ; 0x4bc8
        DB 0c2h,04ah,090h,00eh,0e8h,0d2h,0f9h,083h,0c4h,004h,05fh,05eh,0cbh,000h ; 0x4bd8
F4BE6_SIGLOOKUP:
        DB 045h,055h,08bh,0ech,056h,057h,033h,0d2h,08bh,0dah,08ah,087h,0deh,04ah,0b4h,000h ; 0x4be6
        DB 03bh,046h,006h,075h,004h,08bh,0c2h,0ebh,009h,042h,083h,0fah,006h,07ch,0e9h,0b8h ; 0x4bf6
        DB 0ffh,0ffh,05fh,05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,083h,0ech,004h,056h,057h ; 0x4c06
        DB 0ffh,076h,006h,00eh,0e8h,0c9h,0ffh,059h,08bh,0c8h,03dh,0ffh,0ffh,075h,00eh,0c7h ; 0x4c16
        DB 006h,030h,000h,013h,000h,0bah,0ffh,0ffh,0b8h,0ffh,0ffh,0ebh,02ch,08bh,0d9h,0c1h ; 0x4c26
        DB 0e3h,002h,08bh,097h,0c8h,04ah,08bh,087h,0c6h,04ah,089h,056h,0feh,089h,046h,0fch ; 0x4c36
        DB 08bh,0d9h,0c1h,0e3h,002h,08bh,056h,00ah,08bh,046h,008h,089h,097h,0c8h,04ah,089h ; 0x4c46
        DB 087h,0c6h,04ah,08bh,056h,0feh,08bh,046h,0fch,05fh,05eh,0c9h,04dh,0cbh ; 0x4c56
F4C64_X87PRINT:
        DB 045h,055h,08bh,0ech,056h,057h,08bh,05eh,006h,081h,0ebh,081h,000h,083h,0fbh,00bh ; 0x4c64
        DB 077h,04dh,003h,0dbh,02eh,0ffh,0a7h,0d6h,04ch,01eh,068h,019h,04bh,0ebh,034h,01eh ; 0x4c74
        DB 068h,021h,04bh,0ebh,02eh,01eh,068h,02ah,04bh,0ebh,028h,01eh,068h,039h,04bh,0ebh ; 0x4c84
        DB 022h,01eh,068h,042h,04bh,0ebh,01ch,01eh,068h,04ch,04bh,0ebh,016h,01eh,068h,054h ; 0x4c94
        DB 04bh,0ebh,010h,01eh,068h,05fh,04bh,0ebh,00ah,01eh,068h,06eh,04bh,0ebh,004h,01eh ; 0x4ca4
        DB 068h,07eh,04bh,01eh,068h,0fah,04ah,090h,00eh,0e8h,066h,0c2h,083h,0c4h,008h,06ah ; 0x4cb4
        DB 003h,01eh,068h,0eah,04ah,090h,00eh,0e8h,062h,003h,083h,0c4h,006h,05fh,05eh,05dh ; 0x4cc4
        DB 04dh,0cbh,07dh,04ch,083h,04ch,089h,04ch ; 0x4cd4
F4CDCOffsetTable:
        DB 08fh,04ch,095h,04ch,09bh,04ch,0a1h,04ch,0c3h,04ch,0c3h,04ch,0a7h,04ch,0adh,04ch ; 0x4cdc
        DB 0b3h,04ch ; 0x4cec
F4CEE_SIGDISPATCH:
        DB 045h,055h,08bh,0ech,083h,0ech,002h,056h,057h,08bh,046h,006h,089h,046h,0feh,0b9h ; 0x4cee
        DB 006h,000h,0bbh,055h,04dh,02eh,08bh,007h,03bh,046h,0feh,074h,007h,083h,0c3h,002h ; 0x4cfe
        DB 0e2h,0f3h,0ebh,030h,02eh,0ffh,067h,00ch,06ah,003h,01eh,068h,08fh,04bh,0ebh,02ah ; 0x4d0e
        DB 0cdh,023h,0ebh,02eh,06ah,001h,01eh,068h,09fh,04bh,0ebh,01eh,06ah,001h,01eh,068h ; 0x4d1e
        DB 0b3h,04bh,0ebh,016h,06ah,001h,01eh,068h,0c5h,04bh,0ebh,00eh,06ah,001h,01eh,068h ; 0x4d2e
        DB 0d9h,04bh,0ebh,006h,06ah,001h,01eh,068h,0ech,04bh,090h,00eh,0e8h,0e3h,002h,083h ; 0x4d3e
        DB 0c4h,006h,05fh,05eh,0c9h,04dh,0cbh,002h,000h,004h,000h,008h,000h,00bh,000h,00fh ; 0x4d4e
        DB 000h,016h,000h,01eh,04dh,022h,04dh,032h,04dh,02ah,04dh,03ah,04dh,016h,04dh ; 0x4d5e
F4D6D_RAISE:
        DB 045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,0ffh,076h,006h,00eh,0e8h,069h,0feh ; 0x4d6d
        DB 059h,08bh,0c8h,03dh,0ffh,0ffh,075h,005h,0b8h,001h,000h,0ebh,062h,08bh,0d9h,0c1h ; 0x4d7d
        DB 0e3h,002h,08bh,097h,0c8h,04ah,08bh,087h,0c6h,04ah,089h,056h,0feh,089h,046h,0fch ; 0x4d8d
        DB 00bh,0d2h,075h,005h,03dh,001h,000h,074h,044h,08bh,046h,0fch,00bh,046h,0feh,075h ; 0x4d9d
        DB 019h,083h,07eh,006h,008h,075h,009h,068h,08ch,000h,00eh,0e8h,0a9h,0feh,0ebh,007h ; 0x4dad
        DB 0ffh,076h,006h,00eh,0e8h,02ah,0ffh,059h,0ebh,023h,08bh,0d9h,0c1h,0e3h,002h,0c7h ; 0x4dbd
        DB 087h,0c8h,04ah,000h,000h,0c7h,087h,0c6h,04ah,000h,000h,08bh,0d9h,08ah,087h,0e4h ; 0x4dcd
        DB 04ah,0b4h,000h,050h,0ffh,076h,006h,0ffh,05eh,0fch,083h,0c4h,004h,033h,0c0h,05fh ; 0x4ddd
        DB 05eh,0c9h,04dh,0cbh,045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,08bh,016h,0d0h ; 0x4ded
        DB 04ah,0a1h,0ceh,04ah,089h,056h,0feh,089h,046h,0fch,00bh,0d2h,075h,005h,03dh,001h ; 0x4dfd
        DB 000h,074h,033h,08bh,046h,0fch,00bh,046h,0feh,074h,00ch,083h,07eh,0feh,0ffh,075h ; 0x4e0d
        DB 00eh,083h,07eh,0fch,0ffh,075h,008h,0ffh,076h,006h,00eh,0e8h,039h,0feh,059h,0c7h ; 0x4e1d
        DB 006h,0d0h,04ah,000h,000h,0c7h,006h,0ceh,04ah,000h,000h,0ffh,076h,006h,06ah,008h ; 0x4e2d
        DB 0ffh,05eh,0fch,083h,0c4h,004h,05fh,05eh,0c9h,04dh,0cbh ; 0x4e3d
F4E48_DATESTAMP:
        DB 045h,055h,08bh,0ech,083h,0ech,008h,056h,057h,016h,08dh,046h,0f8h,050h,090h,00eh ; 0x4e48
        DB 0e8h,08fh,005h,083h,0c4h,004h,016h,08dh,046h,0fch,050h,090h,00eh,0e8h,09bh,005h ; 0x4e58
        DB 083h,0c4h,004h,08ah,046h,0feh,0b4h,000h,050h,08ah,046h,0ffh,0b4h,000h,050h,08ah ; 0x4e68
        DB 046h,0fch,0b4h,000h,050h,08ah,046h,0fdh,0b4h,000h,050h,0ffh,076h,0f8h,08ah,046h ; 0x4e78
        DB 0fah,098h,050h,08ah,046h,0fbh,098h,050h,01eh,068h,00eh,04ch,01eh,068h,04ah,051h ; 0x4e88
        DB 090h,00eh,0e8h,042h,0ddh,083h,0c4h,016h,08ch,0dah,0b8h,04ah,051h,05fh,05eh,0c9h ; 0x4e98
        DB 04dh,0cbh ; 0x4ea8
F4EAA_ERRLOG:
        DB 045h,055h,08bh,0ech,083h,0ech,006h,056h,057h,068h,080h,001h,068h,044h,049h,0ffh ; 0x4eaa
        DB 076h,008h,0ffh,076h,006h,090h,00eh,0e8h,02fh,0e0h,083h,0c4h,008h,089h,046h,0feh ; 0x4eba
        DB 03dh,0ffh,0ffh,074h,075h,00eh,0e8h,075h,0ffh,089h,056h,0fch,089h,046h,0fah,06ah ; 0x4eca
        DB 002h,06ah,000h,06ah,000h,0ffh,076h,0feh,090h,00eh,0e8h,023h,0c9h,083h,0c4h,008h ; 0x4eda
        DB 0ffh,076h,0fch,0ffh,076h,0fah,090h,00eh,0e8h,05dh,0c0h,083h,0c4h,004h,050h,0ffh ; 0x4eea
        DB 076h,0fch,0ffh,076h,0fah,0ffh,076h,0feh,090h,00eh,0e8h,0e9h,0e1h,083h,0c4h,008h ; 0x4efa
        DB 0ffh,076h,00ch,0ffh,076h,00ah,090h,00eh,0e8h,03dh,0c0h,083h,0c4h,004h,050h,0ffh ; 0x4f0a
        DB 076h,00ch,0ffh,076h,00ah,0ffh,076h,0feh,090h,00eh,0e8h,0c9h,0e1h,083h,0c4h,008h ; 0x4f1a
        DB 06ah,001h,01eh,068h,031h,04ch,0ffh,076h,0feh,090h,00eh,0e8h,0b8h,0e1h,083h,0c4h ; 0x4f2a
        DB 008h,0ffh,076h,0feh,090h,00eh,0e8h,043h,0dfh,059h,05fh,05eh,0c9h,04dh,0cbh,045h ; 0x4f3a
        DB 055h,08bh,0ech,056h,057h,0c4h,05eh,006h,026h,0c7h,007h,001h,000h,033h,0c0h,05fh ; 0x4f4a
        DB 05eh,05dh,04dh,0cah,006h,000h ; 0x4f5a
F4F60_WIN87HOOK:
        DB 045h,055h,08bh,0ech,083h,0ech,002h,056h,057h,0c7h,046h,0feh,000h,000h ; 0x4f60
        CALL    FAR PTR GETCURRENTTASK
; 0x4f6f 9a +st3 import KERNEL!36=GETCURRENTTASK EMITTED (9a at 0x4f6e; IMPORT.LIB; linker operand = target image)
        DB 050h,068h ; 0x4f73
        DB 0ffh,0ffh ; 0x4f75  [DEBT st2 (1,0x4e48) G2 -- push imm16, img ff ff]
        DB 068h ; 0x4f77
        DB 0ffh,0ffh,08dh,046h ; 0x4f78  [DEBT st5-add (1,0x4f49) G2 -- span-4 quirk on push imm16, img ff ff + next insn]
        DB 0feh,016h,050h,09ah ; 0x4f7c
        DB 0ffh,0ffh,000h,000h ; 0x4f80  [DEBT st3 (WIN87EM,0x00e1 import ord225) G2 -- no name in IMPORT.LIB (21,075 COMENT walk), image-verbatim]
        DB 083h,07eh,0feh,000h,074h,005h,0b8h,000h,020h,0ebh,003h,0b8h,000h,010h,05fh,05eh ; 0x4f84
        DB 0c9h,04dh,0cbh ; 0x4f94
__errorBox:
; PUBLIC __errorBox - the real body (lane 11); retires the EXT27AM mint
; (EXT27AM.ASM lines: PUBLIC __errorBox / __errorBox: / DB 0CBh - delete at wiring).
        DB 045h,055h,08bh,0ech,083h,0ech,004h,056h,057h,06ah,05ch,0ffh,036h,09eh,04ah,0ffh ; 0x4f97
        DB 036h,09ch,04ah,090h,00eh,0e8h,0d9h,0bdh,083h,0c4h,006h,089h,056h,0feh,089h,046h ; 0x4fa7
        DB 0fch,00bh,046h,0feh,075h,00fh,08bh,016h,09eh,04ah,0a1h,09ch,04ah,089h,056h,0feh ; 0x4fb7
        DB 089h,046h,0fch,0ebh,003h,0ffh,046h,0fch,0a1h,00ah,04ch,00bh,006h,00ch,04ch,075h ; 0x4fc7
        DB 01dh,06ah,000h,0ffh,076h,008h,0ffh,076h,006h,0ffh,076h,0feh,0ffh,076h,0fch,00eh ; 0x4fd7
        DB 0e8h,076h,0ffh,00dh,010h,000h,050h ; 0x4fe7
        CALL    FAR PTR __FPMATH
; 0x4fef 9a +st3 import WIN87EM!1=__FPMATH EMITTED (9a at 0x4fee; IMPORT.LIB; linker operand = target image)
        DB 0ebh,036h,083h,03eh,00ch,04ch,0ffh,075h,007h,083h,03eh,00ah,04ch,0ffh,074h,028h ; 0x4ff3
        DB 0a1h,00ah,04ch,00bh,006h,00ch,04ch,074h,01fh,0c4h,01eh,00ah,04ch,026h,080h,03fh ; 0x5003
        DB 000h,074h,015h,0ffh,076h,008h,0ffh,076h,006h,0ffh,036h,00ch,04ch,0ffh,036h,00ah ; 0x5013
        DB 04ch,00eh,0e8h,082h,0feh,083h,0c4h,008h,05fh,05eh,0c9h,04dh,0cbh ; 0x5023
F5030_FATALPRINT:
__errorExitBox:
; 085-mint16: __errorExitBox = FUN_1000_5030 (decomp: __errorBox + exit;
; the H_CHKSTK "Runtime Error: Stack Overflow" call target). Zero image
; bytes; the EXT27AM carrier row (retf mint, errexit pull root) is
; retired atomic (duplicate-public law).
        DB 045h,055h,08bh,0ech,056h,057h,0ffh,076h,008h,0ffh,076h,006h,00eh,0e8h,057h,0ffh ; 0x5030
        DB 083h,0c4h,004h,0ffh,076h,00ah,090h,00eh,0e8h,03ah,0f9h,059h,05fh,05eh,05dh,04dh ; 0x5040
        DB 0cbh,000h ; 0x5050
F5052_EXITNOP:
        DB 056h,057h,05fh,05eh,0cbh,000h ; 0x5052

_TEXT   ENDS
        END
