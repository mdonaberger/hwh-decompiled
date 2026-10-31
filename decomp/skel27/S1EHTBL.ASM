; S1EHTBL.ASM - MAIN16.DLL ord-1 cell [0x5058,0x53ea) (914 B of 24,581).
; DB-verbatim tile of iso_extract/MAIN16.DLL (md5 e37efffc89caeb8ea4f185b397b7acb7) ord-1
; [0x5058,0x53ea) 914 B - seg1-spine-manifest lane 12 "s1-eh-tables", ticket 002, org run 20261023-1902.
;
; LANE 12 s1-eh-tables (manifest fn idx 139 FUN_1000_5058, the return-
; zero stub; candidate state absent). CONTENT: the boot-proven 0x5058
; lock anchor 56 57 33 c0 5f 5e cb + its 00-padded 56 57 5f 5e cb twin,
; then the 901-B C++ EH dispatch-thunk park [0x5065,0x53ea): the 12
; self st3 far-pointer slots (THE R5 pre-bound table entries), the 7
; self st5 fn-pointer slots, 14 seg55-bound 9a dispatch cells (the
; 0x3cb6/0x0778 pairs), 22 seg56-bound st3 slots, zero imports.
;
; FIXUP CENSUS: 55 target records - 48 CONVERTED to real emissions
; (ticket 004-d-class, org run 20261024-0207: the 14 9a-sites via the
; T0000E8 form (probe RECPRB ord2[0] A1: st3 POINTER alg0 add0, img
; ff ff 00 00, no rewrite), the 22 seg56-bound ff-ff-00-00 slots via the
; probe D1 cross-seg DD form, and the 12 self slots via the probe D7
; same-seg local-DD form (D7 renders tgt=ownseg:off; these slots carried
; ff ff 00 00 placeholders, NOT pre-bound bytes - the "R5 pre-bound
; table entries" label in the 1902 readout was a misnomer for them));
; image byte-identical, GATED 0, 192 masked operand bytes = 48x4.
; 7 remain parked G2 debts: the st5 pre-bound self fn-pointer slots
; (PTR32 add=0 img ff ff + 2 real bytes - NO TASM form renders PTR32
; add=0: the mov-imm form renders add=1 img 00 00 = drift, probe S1b
; row; R5 byte-verbatim holds).
;
; R5 ASSERT: the 7 st5 pre-bound self slots render byte-verbatim; no
; same-seg far-call conversion exists or is attempted in this cell.
;
; LAWS: L8 n/a (no same-seg far-call rows authored); L9 holds for the 7
; parked sites (literal + G2 debt); R2 (table island, DB/DW cell).
; HYGIENE: ASCII-only, ';' rows, 0-prefixed hex, DOS 8.3 name, 14 EXTRNs
; (the A-prime mint union; zero PUBLICs - no EXTRN n PUBLIC), all lines
; < 256 ch (multi-debt rows carry standalone ';' marker lines).
; WIRING: WORD SEGDEF (even start; the TLINK pad law - no pad, chain
; arrives even). ATOMIC MINT PRECONDITION: of the 14 EXTDEFs referenced
; here, 13 are mints that MUST exist before any link (@Op55_06d1$qnv
; @Op55_0778$qnv @Op56_006d @Op56_00e8$qnv @Op56_01b0 @Op56_01c7
; @Op56_0215 @Op56_0ae8 @Op56_0b36 @Op56_0b78 @Op56_0bb0
; @Op56_0bea); @Op55_3cb6$qnv exists. Readout
; .omc/org/20261024-0207/readouts/004-d-class.md WIRING MANIFEST.
; Compile/cp/RSP manifest: readout 002-s1-tables.md.
;
; Gate: obj_gate.py --target iso_extract/MAIN16.DLL --ordinal 1 \
;   --asm S1EHTBL.ASM=0x5058-0x53ea   (expect GATED 0)

        .286
; 004-d-class conversions: EXTDEF union (the 15 mint publics
; MUST land atomically with this cell - readout
; .omc/org/20261024-0207/readouts/004-d-class.md WIRING).
        EXTRN   @Op55_3cb6$qnv:FAR
        EXTRN   @Op55_0778$qnv:FAR
        EXTRN   @Op55_06d1$qnv:FAR
        EXTRN   @Op56_006d:FAR
        EXTRN   @Op56_00e8$qnv:FAR
        EXTRN   @Op56_01b0:FAR
        EXTRN   @Op56_01c7:FAR
        EXTRN   @Op56_0215:FAR
        EXTRN   @Op56_0ae8:FAR
        EXTRN   @Op56_0b36:FAR
        EXTRN   @Op56_0b78:FAR
        EXTRN   @Op56_0bb0:FAR
        EXTRN   @Op56_0bea:FAR

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT

; 0x5065 [st3 EMITTED (DD FAR PTR @Op56_006d; the probe-D1/D7 form)]
        DB 056h,057h,033h,0c0h,05fh,05eh,0cbh,000h,056h,057h,05fh,05eh,0cbh  ; 0x5058
L5065:
        DD      FAR PTR @Op56_006d               ; 0x5065 DD +st3 EMITTED (@Op56_006d)
; 0x506d [st3 EMITTED (DD L5065; the probe-D1/D7 form)]
        DB 000h,000h,000h,000h  ; 0x5069
        DD      L5065                      ; 0x506d DD +st3 EMITTED (local L5065)
        DB 0e2h,0ffh,045h,055h,08bh,0ech,056h  ; 0x5071
; 0x5082 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 057h,08bh,046h,006h,00bh,046h,008h,074h,03ah  ; 0x5078
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x5081 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h  ; 0x5086
        DB 08eh,0c2h,026h,083h,02fh,001h,026h,083h,05fh,002h,000h,06ah,000h,0ffh,076h,008h  ; 0x5088
; 0x509c [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 0ffh,076h,006h  ; 0x5098
        call    FAR PTR @Op55_0778$qnv                    ; 0x509b 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h,0c4h,006h,0f6h,046h,00ah,001h,074h  ; 0x50a0
        DB 010h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,0d6h,0eeh,083h,0c4h,004h,0ebh  ; 0x50a8
; 0x50c7 [st3 EMITTED (DD FAR PTR @Op56_0215; the probe-D1/D7 form)]
        DB 004h,0ebh,002h,033h,0c0h,05fh,05eh,05dh,04dh,0cbh,056h,057h,05fh,05eh,0cbh  ; 0x50b8
L50C7:
        DD      FAR PTR @Op56_0215               ; 0x50c7 DD +st3 EMITTED (@Op56_0215)
; 0x50cb [st3 EMITTED (DD FAR PTR @Op56_01c7; the probe-D1/D7 form)]
; 0x50d3 [st3 EMITTED (DD FAR PTR @Op56_01b0; the probe-D1/D7 form)]
        DD      FAR PTR @Op56_01c7               ; 0x50cb DD +st3 EMITTED (@Op56_01c7)
        DB 000h,000h,000h,000h  ; 0x50cf
        DD      FAR PTR @Op56_01b0               ; 0x50d3 DD +st3 EMITTED (@Op56_01b0)
        DB 087h  ; 0x50d7
; 0x50e1 [st3 EMITTED (DD L50C7; the probe-D1/D7 form)]
        DB 020h,0fch,0ffh,000h,000h,000h,000h,000h,000h  ; 0x50d8
        DD      L50C7                      ; 0x50e1 DD +st3 EMITTED (local L50C7)
        DB 0deh,0ffh,000h  ; 0x50e5
; 0x50f5 [DEBT st5 (1,0x50d3) G2; R5 pre-bound self slot, byte-verbatim]
        DB 000h,005h,000h,000h,000h,0ffh,0ffh,006h,000h,005h,000h,000h,000h,0ffh,0ffh,045h  ; 0x50e8
; 0x5106 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 055h,08bh,0ech,056h,057h,08bh,046h,006h,00bh,046h,008h,074h,03ah  ; 0x50f8
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x5105 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,02fh,001h,026h,083h,05fh,002h,000h,06ah  ; 0x510a
; 0x5120 [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 000h,0ffh,076h,008h,0ffh,076h,006h  ; 0x5118
        call    FAR PTR @Op55_0778$qnv                    ; 0x511f 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h,0c4h,006h,0f6h  ; 0x5124
        DB 046h,00ah,001h,074h,010h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,052h,0eeh  ; 0x5128
        DB 083h,0c4h,004h,0ebh,004h,0ebh,002h,033h,0c0h,05fh,05eh,05dh,04dh,0cbh,045h,055h  ; 0x5138
; 0x5155 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 08bh,0ech,056h,057h,08bh,046h,006h,00bh,046h,008h,074h,03ah  ; 0x5148
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x5154 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,02fh,001h,026h,083h,05fh,002h,000h,06ah,000h  ; 0x5159
; 0x516f [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 0ffh,076h,008h,0ffh,076h,006h  ; 0x5168
        call    FAR PTR @Op55_0778$qnv                    ; 0x516e 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h,0c4h,006h,0f6h,046h  ; 0x5173
        DB 00ah,001h,074h,010h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,003h,0eeh,083h  ; 0x5178
        DB 0c4h,004h,0ebh,004h,0ebh,002h,033h,0c0h,05fh,05eh,05dh,04dh,0cbh,000h,056h,057h  ; 0x5188
; 0x519f [st3 EMITTED (DD L519B; the probe-D1/D7 form)]
; 0x51a5 [st3 EMITTED (DD FAR PTR @Op56_0bea; the probe-D1/D7 form)]
        DB 05fh,05eh,0cbh  ; 0x5198
L519B:
        DB 000h,000h,000h,000h  ; 0x519b
        DD      L519B                      ; 0x519f DD +st3 EMITTED (local L519B)
        DB 0e2h,0ffh  ; 0x51a3
L51A5:
        DD      FAR PTR @Op56_0bea               ; 0x51a5 DD +st3 EMITTED (@Op56_0bea)
; 0x51ad [st3 EMITTED (DD FAR PTR @Op56_0bb0; the probe-D1/D7 form)]
; 0x51b7 [st3 EMITTED (DD FAR PTR @Op56_0bea; the probe-D1/D7 form)]
        DB 000h,000h,000h,000h  ; 0x51a9
        DD      FAR PTR @Op56_0bb0               ; 0x51ad DD +st3 EMITTED (@Op56_0bb0)
        DB 004h,000h,0fch,0ffh,000h,000h  ; 0x51b1
        DD      FAR PTR @Op56_0bea               ; 0x51b7 DD +st3 EMITTED (@Op56_0bea)
; 0x51c5 [st3 EMITTED (DD FAR PTR @Op56_0b78; the probe-D1/D7 form)]
        DB 004h,000h,0f8h,0ffh,000h,000h,000h,000h,000h,000h  ; 0x51bb
        DD      FAR PTR @Op56_0b78               ; 0x51c5 DD +st3 EMITTED (@Op56_0b78)
; 0x51d3 [st3 EMITTED (DD L51A5; the probe-D1/D7 form)]
        DB 000h,001h,001h,000h,000h,000h,000h,000h,000h,000h  ; 0x51c9
        DD      L51A5                      ; 0x51d3 DD +st3 EMITTED (local L51A5)
        DB 0dah  ; 0x51d7
; 0x51df [DEBT st5 (1,0x51ad) G2; R5 pre-bound self slot, byte-verbatim]
; 0x51e7 [DEBT st5 (1,0x51c5) G2; R5 pre-bound self slot, byte-verbatim]
        DB 0ffh,000h,000h,005h,000h,000h,000h,0ffh,0ffh,006h,000h,005h,000h,001h,000h,0ffh  ; 0x51d8
; 0x51e9 [st3 EMITTED (DD FAR PTR @Op56_0bea; the probe-D1/D7 form)]
; 0x51f1 [st3 EMITTED (DD FAR PTR @Op56_0bb0; the probe-D1/D7 form)]
        DB 0ffh  ; 0x51e8
L51E9:
        DD      FAR PTR @Op56_0bea               ; 0x51e9 DD +st3 EMITTED (@Op56_0bea)
        DB 000h,000h,000h,000h  ; 0x51ed
        DD      FAR PTR @Op56_0bb0               ; 0x51f1 DD +st3 EMITTED (@Op56_0bb0)
        DB 004h,000h,0fch  ; 0x51f5
; 0x51fb [st3 EMITTED (DD FAR PTR @Op56_0bea; the probe-D1/D7 form)]
        DB 0ffh,000h,000h  ; 0x51f8
        DD      FAR PTR @Op56_0bea               ; 0x51fb DD +st3 EMITTED (@Op56_0bea)
        DB 004h,000h,0f8h,0ffh,000h,000h,000h,000h,000h  ; 0x51ff
; 0x5209 [st3 EMITTED (DD FAR PTR @Op56_0b78; the probe-D1/D7 form)]
; 0x5217 [st3 EMITTED (DD L51E9; the probe-D1/D7 form)]
        DB 000h  ; 0x5208
        DD      FAR PTR @Op56_0b78               ; 0x5209 DD +st3 EMITTED (@Op56_0b78)
        DB 000h,001h,001h,000h,000h,000h,000h,000h,000h,000h  ; 0x520d
        DD      L51E9                      ; 0x5217 DD +st3 EMITTED (local L51E9)
; 0x5223 [DEBT st5 (1,0x51f1) G2; R5 pre-bound self slot, byte-verbatim]
        DB 0dah,0ffh,000h,000h,005h,000h,000h,000h,0ffh,0ffh,006h,000h,005h  ; 0x521b
; 0x522b [DEBT st5 (1,0x5209) G2; R5 pre-bound self slot, byte-verbatim]
; 0x522d [st3 EMITTED (DD FAR PTR @Op56_0bea; the probe-D1/D7 form)]
; 0x5235 [st3 EMITTED (DD FAR PTR @Op56_0bb0; the probe-D1/D7 form)]
        DB 000h,001h,000h,0ffh,0ffh  ; 0x5228
L522D:
        DD      FAR PTR @Op56_0bea               ; 0x522d DD +st3 EMITTED (@Op56_0bea)
        DB 000h,000h,000h,000h  ; 0x5231
        DD      FAR PTR @Op56_0bb0               ; 0x5235 DD +st3 EMITTED (@Op56_0bb0)
; 0x523f [st3 EMITTED (DD FAR PTR @Op56_0bea; the probe-D1/D7 form)]
        DB 004h,000h,0fch,0ffh,000h,000h  ; 0x5239
        DD      FAR PTR @Op56_0bea               ; 0x523f DD +st3 EMITTED (@Op56_0bea)
        DB 004h,000h,0f8h,0ffh,000h  ; 0x5243
; 0x524d [st3 EMITTED (DD FAR PTR @Op56_0b78; the probe-D1/D7 form)]
        DB 000h,000h,000h,000h,000h  ; 0x5248
        DD      FAR PTR @Op56_0b78               ; 0x524d DD +st3 EMITTED (@Op56_0b78)
        DB 000h,001h,001h,000h,000h,000h,000h  ; 0x5251
; 0x525b [st3 EMITTED (DD L522D; the probe-D1/D7 form)]
; 0x5267 [DEBT st5 (1,0x5235) G2; R5 pre-bound self slot, byte-verbatim]
        DB 000h,000h,000h  ; 0x5258
        DD      L522D                      ; 0x525b DD +st3 EMITTED (local L522D)
        DB 0dah,0ffh,000h,000h,005h,000h,000h,000h,0ffh  ; 0x525f
; 0x526f [DEBT st5 (1,0x524d) G2; R5 pre-bound self slot, byte-verbatim]
; 0x5275 [st3 EMITTED (DD L5271; the probe-D1/D7 form)]
        DB 0ffh,006h,000h,005h,000h,001h,000h,0ffh,0ffh  ; 0x5268
L5271:
        DB 000h,000h,000h,000h  ; 0x5271
        DD      L5271                      ; 0x5275 DD +st3 EMITTED (local L5271)
; 0x527b [st3 EMITTED (DD FAR PTR @Op56_0b36; the probe-D1/D7 form)]
; 0x527f [st3 EMITTED (DD FAR PTR @Op56_0bea; the probe-D1/D7 form)]
; 0x5287 [st3 EMITTED (DD L527B; the probe-D1/D7 form)]
        DB 0e2h,0ffh  ; 0x5279
L527B:
        DD      FAR PTR @Op56_0b36               ; 0x527b DD +st3 EMITTED (@Op56_0b36)
        DD      FAR PTR @Op56_0bea               ; 0x527f DD +st3 EMITTED (@Op56_0bea)
        DB 000h,000h,000h,000h  ; 0x5283
        DD      L527B                      ; 0x5287 DD +st3 EMITTED (local L527B)
; 0x5291 [st3 EMITTED (DD L528D; the probe-D1/D7 form)]
; 0x5297 [st3 EMITTED (DD FAR PTR @Op56_0b36; the probe-D1/D7 form)]
        DB 0e2h,0ffh  ; 0x528b
L528D:
        DB 000h,000h,000h,000h  ; 0x528d
        DD      L528D                      ; 0x5291 DD +st3 EMITTED (local L528D)
        DB 0e2h,0ffh  ; 0x5295
L5297:
        DD      FAR PTR @Op56_0b36               ; 0x5297 DD +st3 EMITTED (@Op56_0b36)
; 0x529b [st3 EMITTED (DD FAR PTR @Op56_0ae8; the probe-D1/D7 form)]
; 0x52a3 [st3 EMITTED (DD L5297; the probe-D1/D7 form)]
        DD      FAR PTR @Op56_0ae8               ; 0x529b DD +st3 EMITTED (@Op56_0ae8)
        DB 000h,000h,000h,000h  ; 0x529f
        DD      L5297                      ; 0x52a3 DD +st3 EMITTED (local L5297)
        DB 0e2h  ; 0x52a7
; 0x52ad [st3 EMITTED (DD L52A9; the probe-D1/D7 form)]
; 0x52b3 [st3 EMITTED (DD FAR PTR @Op56_0b36; the probe-D1/D7 form)]
; 0x52b7 [st3 EMITTED (DD FAR PTR @Op56_0ae8; the probe-D1/D7 form)]
        DB 0ffh  ; 0x52a8
L52A9:
        DB 000h,000h,000h,000h  ; 0x52a9
        DD      L52A9                      ; 0x52ad DD +st3 EMITTED (local L52A9)
        DB 0e2h,0ffh  ; 0x52b1
L52B3:
        DD      FAR PTR @Op56_0b36               ; 0x52b3 DD +st3 EMITTED (@Op56_0b36)
        DD      FAR PTR @Op56_0ae8               ; 0x52b7 DD +st3 EMITTED (@Op56_0ae8)
; 0x52bf [st3 EMITTED (DD L52B3; the probe-D1/D7 form)]
        DB 000h,000h,000h,000h  ; 0x52bb
        DD      L52B3                      ; 0x52bf DD +st3 EMITTED (local L52B3)
        DB 0e2h,0ffh,045h,055h,08bh  ; 0x52c3
        DB 0ech,056h,057h,0ffh,076h,00ch,0ffh,076h,00ah,0ffh,076h,008h,0ffh,076h,006h  ; 0x52c8
        call    FAR PTR @Op55_06d1$qnv                    ; 0x52d7 9a +st3 EMITTED (@Op55_06d1$qnv)
; 0x52d8 [st3 EMITTED (call FAR PTR @Op55_06d1$qnv; the T0000E8/probe-A1 form)]
; 0x52e0 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 083h,0c4h,008h  ; 0x52dc
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x52df 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h  ; 0x52e4
        DB 026h,083h,007h,001h,026h,083h,057h,002h,000h,08bh,056h,008h,08bh,046h,006h,05fh  ; 0x52e8
        DB 05eh,05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,08bh,046h,006h,00bh,046h,008h  ; 0x52f8
; 0x530b [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 074h,03ah  ; 0x5308
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x530a 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,02fh,001h,026h  ; 0x530f
; 0x5325 [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 083h,05fh,002h,000h,06ah,000h,0ffh,076h,008h,0ffh,076h,006h  ; 0x5318
        call    FAR PTR @Op55_0778$qnv                    ; 0x5324 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h,0c4h,006h,0f6h,046h,00ah,001h,074h,010h,0ffh,076h,008h,0ffh,076h,006h  ; 0x5329
        DB 090h,00eh,0e8h,04dh,0ech,083h,0c4h,004h,0ebh,004h,0ebh,002h,033h,0c0h,05fh,05eh  ; 0x5338
        DB 05dh,04dh,0cbh,045h,055h,08bh,0ech,056h,057h,08bh,046h,006h,00bh,046h,008h,074h  ; 0x5348
; 0x535a [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 03ah  ; 0x5358
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x5359 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,02fh,001h,026h,083h  ; 0x535e
; 0x5374 [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 05fh,002h,000h,06ah,000h,0ffh,076h,008h,0ffh,076h,006h  ; 0x5368
        call    FAR PTR @Op55_0778$qnv                    ; 0x5373 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h,0c4h,006h,0f6h,046h,00ah,001h,074h,010h,0ffh,076h,008h,0ffh,076h,006h,090h  ; 0x5378
        DB 00eh,0e8h,0feh,0ebh,083h,0c4h,004h,0ebh,004h,0ebh,002h,033h,0c0h,05fh,05eh,05dh  ; 0x5388
        DB 04dh,0cbh,045h,055h,08bh,0ech,056h,057h,08bh,046h,006h,00bh,046h,008h,074h,03ah  ; 0x5398
; 0x53a9 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x53a8 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,02fh,001h,026h,083h,05fh  ; 0x53ad
; 0x53c3 [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 002h,000h,06ah,000h,0ffh,076h,008h,0ffh,076h,006h  ; 0x53b8
        call    FAR PTR @Op55_0778$qnv                    ; 0x53c2 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h  ; 0x53c7
        DB 0c4h,006h,0f6h,046h,00ah,001h,074h,010h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh  ; 0x53c8
        DB 0e8h,0afh,0ebh,083h,0c4h,004h,0ebh,004h,0ebh,002h,033h,0c0h,05fh,05eh,05dh,04dh  ; 0x53d8
        DB 0cbh,000h  ; 0x53e8

_TEXT   ENDS
        END
