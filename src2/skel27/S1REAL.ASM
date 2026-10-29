; S1REAL.ASM - MAIN16.DLL ord-1 cell [0x36d4,0x3cc8) (1,524 B of 24,581).
; DB-verbatim tile of iso_extract/MAIN16.DLL (md5 e37efffc89caeb8ea4f185b397b7acb7) ord-1
; [0x36d4,0x3cc8) 1524 B - seg1-spine-manifest lane 9 "s1-realfmt-thunk", ticket 002, org run 20261023-1902.
;
; LANE 9 s1-realfmt-thunk (manifest fn idx 91 thunk_FUN_1000_0276, the
; __realfmt dispatch thunk; candidate state absent). CONTENT: the 16-B
; code head of four ff 26 xx 4e far-jmp-through-DGROUP thunks
; [0x36d4,0x36e4) + the 1,508-B __realfmt dispatch-table island
; [0x36e4,0x3cc8): fixed-grid far-pointer descriptor cells (self/seg55/
; seg56/DGROUP st3 slots), self fn-pointer st5 slots ahead of the
; embedded thunk bodies (45 55 8b ec ...), 16 9a ff ff 00 00 far calls
; into seg55/seg56 (EH + SharedString), the 4 st2 imm16 table-base
; loads (all 0x36e4) and the 2 KERNEL.113 __AHSHIFT mov cx,imm16
; selector-thunk builds (0x3a1d/0x3b1e, st5 import, span-4 overlap).
;
; FIXUP CENSUS: 36 target records - 24 CONVERTED to real emissions
; (ticket 004-d-class, org run 20261024-0207: the 16 9a-sites via the
; T0000E8 form (probe RECPRB ord2[0] A1: st3 POINTER alg0 add0, img
; ff ff 00 00, no rewrite) + the 8 ff-ff-00-00 slots via the probe D1/D7
; DD forms (cross-seg DD FAR PTR ext / same-seg DD local - D7 renders
; tgt=ownseg:off with the resolved half); image byte-identical, GATED 0,
; 96 masked operand bytes = 24x4). 12 remain parked G2 debts: 4 st2
; imm16 table-base loads (the FOLD law - TASM constant-folds same-seg
; DW OFFSET; probe D6 confirmed no record), 6 st5 R5 pre-bound self
; slots, 2 st5 KERNEL!113 __AHSHIFT imports (PTR32 add=0 img ff ff + 2
; real bytes - NO TASM form renders PTR32 add=0: the mov-imm form
; renders add=1 img 00 00 = drift, probe S1b row).
;
; R5 ASSERT: the 6 st5 pre-bound self slots render byte-verbatim (the
; 6 st3 self-pointing slots were ff-ff-00-00 placeholders, NOT pre-bound
; - all 8 st3 slots CONVERTED 004-d-class via the D7 local-DD form).
;
; LAWS: L8 n/a (no same-seg far-call rows authored); L9 holds for the 12
; parked sites (literal + G2 debt); R2 (table island, DB/DW cell).
; HYGIENE: ASCII-only, ';' rows, 0-prefixed hex, DOS 8.3 name, 10 EXTRNs
; (the A/A-prime + slot mint union; zero PUBLICs - no EXTRN n PUBLIC),
; all lines < 256 ch (multi-debt rows carry standalone ';' marker lines).
; WIRING: WORD SEGDEF (even start; the TLINK pad law - no pad, chain
; arrives even). ATOMIC MINT PRECONDITION: the 6 mint publics referenced
; here (@Op55_03de$qnv @Op55_06d1$qnv @Op55_0778$qnv @Op56_00e8$qnv
; @Op56_0304$qnv @Dg4a00) MUST exist before any link - readout
; .omc/org/20261024-0207/readouts/004-d-class.md WIRING MANIFEST.
; Compile/cp/RSP manifest: readout 002-s1-tables.md.
;
; Gate: obj_gate.py --target iso_extract/MAIN16.DLL --ordinal 1 \
;   --asm S1REAL.ASM=0x36d4-0x3cc8   (expect GATED 0)
; MINTS 092-mintall16 (fn=1, data=0; the 114-name carrier-vacate mint, iso-true):
;   @Op1_3bea$qnv@0x516 (iso-true 0001:3bea)

        .286
; 004-d-class conversions: EXTDEF union (the 15 mint publics
; MUST land atomically with this cell - readout
; .omc/org/20261024-0207/readouts/004-d-class.md WIRING).
        EXTRN   @Op55_3cdd$qnv:FAR
        EXTRN   @Op55_3cb6$qnv:FAR
        EXTRN   @Op55_18c9$qnv:FAR
        EXTRN   @Op55_3d4e$qnv:FAR
        EXTRN   @Op55_03de$qnv:FAR
        EXTRN   @Op55_06d1$qnv:FAR
        EXTRN   @Op55_0778$qnv:FAR
        EXTRN   @Op56_00e8$qnv:FAR
        EXTRN   @Op56_0304$qnv:FAR
        EXTRN   @Dg4a00:FAR

        PUBLIC  @Op1_376c$qnv
        PUBLIC  @Op1_37ea$qnv
        PUBLIC  @Op1_3843$qnv
_TEXT   SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:_TEXT
        PUBLIC  @Op1_3bea$qnv

        DB 0ffh,026h,0a2h,04eh,0ffh,026h,0a6h,04eh,0ffh,026h,0a8h,04eh,0ffh,026h,0aah,04eh  ; 0x36d4
; 0x36e4 [st3 EMITTED (DD L38A2; the probe-D1/D7 form)]
        DD      L38A2                      ; 0x36e4 DD +st3 EMITTED (local L38A2)
        DB 004h,000h,0fah,0ffh,000h,000h,000h,000h,000h,000h,000h,000h  ; 0x36e8
; 0x36fe [DEBT st5 (1,0x36e4) G2; R5 pre-bound self slot, byte-verbatim]
        DB 000h,000h,0dch,0ffh,000h,000h,005h,000h,000h,000h,0ffh,0ffh,045h,055h,08bh,0ech  ; 0x36f4
; 0x370a [DEBT st2 (1,0x36e4) G2; imm16 table-base load]
; 0x370d [DEBT st5 (1,0x36f2) G2; R5 pre-bound self slot, byte-verbatim]
; 0x3710 [st3 EMITTED (call FAR PTR @Op55_3cdd$qnv; the T0000E8/probe-A1 form)]
        DB 083h,0ech,024h,056h,057h,0b8h,0ffh,0ffh,0bbh,0ffh,0ffh  ; 0x3704
        call    FAR PTR @Op55_3cdd$qnv                    ; 0x370f 9a +st3 EMITTED (@Op55_3cdd$qnv)
; 0x371f [DEBT st2 (1,0x36e4) G2; imm16 table-base load]
; 0x3722 [DEBT st5 (1,0x377f) G2; R5 pre-bound self slot, byte-verbatim]
        DB 06ah,000h,06ah,000h,06ah,000h,06ah,000h,06ah,005h,068h,0ffh,0ffh,068h,0ffh,0ffh  ; 0x3714
        DB 06ah,000h,06ah,000h,0c7h,046h,0e8h,006h,000h,01eh,068h,000h,04ah,016h,08dh,046h  ; 0x3724
; 0x3737 [st3 EMITTED (call FAR PTR @Op55_06d1$qnv; the T0000E8/probe-A1 form)]
        DB 0fah,050h  ; 0x3734
        call    FAR PTR @Op55_06d1$qnv                    ; 0x3736 9a +st3 EMITTED (@Op55_06d1$qnv)
        DB 083h,0c4h,008h,0a1h,004h,04ah,089h,046h,0feh  ; 0x373b
; 0x3745 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x3744 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,007h,001h,026h,083h,057h  ; 0x3749
; 0x3760 [st3 EMITTED (call FAR PTR @Op55_18c9$qnv; the T0000E8/probe-A1 form)]
        DB 002h,000h,08dh,046h,0fah,016h,050h,00eh,068h,0a2h,038h  ; 0x3754
        call    FAR PTR @Op55_18c9$qnv                    ; 0x375f 9a +st3 EMITTED (@Op55_18c9$qnv)
; 0x376f [DEBT st2 (1,0x36e4) G2; imm16 table-base load]
; 0x3772 [DEBT st5 (1,0x3700) G2; R5 pre-bound self slot, byte-verbatim]
        DB      083h, 0C4h, 01Ah, 05Fh, 05Eh, 0C9h, 04Dh, 0CBh  ; 0x3764 | 0x3764
@Op1_376c$qnv:
        DB      056h, 057h, 068h, 0FFh, 0FFh, 068h, 0FFh, 0FFh  ; 0x376c
        DB 090h,00eh,0e8h,045h,008h,083h,0c4h,004h,05fh,05eh,0cbh,045h,055h,08bh,0ech,056h  ; 0x3774
; 0x3792 [st3 EMITTED (call FAR PTR @Op55_06d1$qnv; the T0000E8/probe-A1 form)]
        DB 057h,0ffh,076h,00ch,0ffh,076h,00ah,0ffh,076h,008h,0ffh,076h,006h  ; 0x3784
        call    FAR PTR @Op55_06d1$qnv                    ; 0x3791 9a +st3 EMITTED (@Op55_06d1$qnv)
        DB 083h,0c4h,008h,0c4h,05eh,00ah,026h,08bh,047h,004h,0c4h,05eh,006h,026h  ; 0x3796
; 0x37a8 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 089h,047h,004h  ; 0x37a4
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x37a7 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,007h,001h  ; 0x37ac
        DB 026h,083h,057h,002h,000h,08bh,056h,008h,08bh,046h,006h,05fh,05eh,05dh,04dh,0cbh  ; 0x37b4
; 0x37c4 [st3 EMITTED (DD L38A2; the probe-D1/D7 form)]
; 0x37ca [st3 EMITTED (DD FAR PTR @Dg4a00; the probe-D1/D7 form)]
; 0x37ce [st3 EMITTED (DD L3868; the probe-D1/D7 form)]
        DD      L38A2                      ; 0x37c4 DD +st3 EMITTED (local L38A2)
        DB 000h,000h  ; 0x37c8
        DD      FAR PTR @Dg4a00               ; 0x37ca DD +st3 EMITTED (@Dg4a00)
        DD      L3868                      ; 0x37ce DD +st3 EMITTED (local L3868)
        DB 004h,000h  ; 0x37d2
        DB 0fch,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0deh,0ffh,000h,000h  ; 0x37d4
; 0x37e8 [DEBT st5 (1,0x37c4) G2; R5 pre-bound self slot, byte-verbatim]
        DB      005h, 000h, 000h, 000h, 0FFh, 0FFh  ; 0x37e4 | 0x37e4
@Op1_37ea$qnv:
        DB      045h, 055h, 08Bh, 0ECh, 083h, 0ECh, 022h, 056h, 057h, 0B8h  ; 0x37ea
; 0x37f4 [DEBT st2 (1,0x36e4) G2; imm16 table-base load]
; 0x37f7 [DEBT st5 (1,0x37dc) G2; R5 pre-bound self slot, byte-verbatim]
; 0x37fa [st3 EMITTED (call FAR PTR @Op55_3cdd$qnv; the T0000E8/probe-A1 form)]
        DB 0ffh,0ffh,0bbh,0ffh,0ffh  ; 0x37f4
        call    FAR PTR @Op55_3cdd$qnv                    ; 0x37f9 9a +st3 EMITTED (@Op55_3cdd$qnv)
        DB 0c7h,046h,0eah,006h,000h,06ah  ; 0x37fe
; 0x380f [st3 EMITTED (call FAR PTR @Op56_00e8$qnv; the T0000E8/probe-A1 form)]
        DB 000h,01eh,068h,006h,04ah,016h,08dh,046h,0fch,050h  ; 0x3804
        call    FAR PTR @Op56_00e8$qnv                    ; 0x380e 9a +st3 EMITTED (@Op56_00e8$qnv)
        DB 083h  ; 0x3813
; 0x3820 [st3 EMITTED (call FAR PTR @Op55_03de$qnv; the T0000E8/probe-A1 form)]
        DB 0c4h,008h,08dh,046h,0fch,016h,050h,01eh,068h,000h,04ah  ; 0x3814
        call    FAR PTR @Op55_03de$qnv                    ; 0x381f 9a +st3 EMITTED (@Op55_03de$qnv)
; 0x382f [st3 EMITTED (call FAR PTR @Op56_0304$qnv; the T0000E8/probe-A1 form)]
        DB 083h,0c4h,00ah,06ah,002h,016h,08dh,046h,0fch,050h  ; 0x3824
        call    FAR PTR @Op56_0304$qnv                    ; 0x382e 9a +st3 EMITTED (@Op56_0304$qnv)
        DB 083h  ; 0x3833
; 0x383a [st3 EMITTED (call FAR PTR @Op55_3d4e$qnv; the T0000E8/probe-A1 form)]
        DB 0c4h,006h,0ffh,076h,0deh  ; 0x3834
        call    FAR PTR @Op55_3d4e$qnv                    ; 0x3839 9a +st3 EMITTED (@Op55_3d4e$qnv)
        DB      05Fh, 05Eh, 0C9h, 04Dh, 0CBh  ; 0x383e | 0x383e
@Op1_3843$qnv:
        DB      056h  ; 0x3843
; 0x3846 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 057h  ; 0x3844
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x3845 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,02fh,001h,026h,083h  ; 0x384a
; 0x385e [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 05fh,002h,000h,06ah,000h,01eh,068h,000h,04ah  ; 0x3854
        call    FAR PTR @Op55_0778$qnv                    ; 0x385d 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h,0c4h  ; 0x3862
        DB 006h,05fh,05eh,0cbh  ; 0x3864
L3868:
        DB 004h,000h,003h,000h,026h,000h,0ffh,0ffh,003h,000h,02eh,000h  ; 0x3868
        DB 032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h  ; 0x3874
; 0x3886 [st3 EMITTED (DD FAR PTR @Op56_0304$qnv; the probe-D1/D7 form)]
        DB 001h,000h  ; 0x3884
        DD      FAR PTR @Op56_0304$qnv               ; 0x3886 DD +st3 EMITTED (@Op56_0304$qnv)
        DB 005h,000h,036h,000h,073h,074h,072h,069h,06eh,067h  ; 0x388a
        DB 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h  ; 0x3894
L38A2:
        DB 006h,000h  ; 0x38a2
        DB 003h,000h,026h,000h,0ffh,0ffh,007h,000h,02eh,000h,03ah,000h,000h,000h,000h,000h  ; 0x38a4
; 0x38c0 [st3 EMITTED (DD L38E4; the probe-D1/D7 form)]
        DB 000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,002h,000h  ; 0x38b4
        DD      L38E4                      ; 0x38c0 DD +st3 EMITTED (local L38E4)
; 0x38d0 [st3 EMITTED (DD L3933; the probe-D1/D7 form)]
        DB 005h,000h,03eh,000h,078h,061h,06ch,06ch,06fh,063h,000h,000h  ; 0x38c4
        DD      L3933                      ; 0x38d0 DD +st3 EMITTED (local L3933)
        DB 000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h  ; 0x38d4
; 0x38f3 [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
L38E4:
        DB 045h,055h,08bh,0ech,056h,057h,08bh,046h,006h,00bh,046h,008h,074h,03ah  ; 0x38e4
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x38f2 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h,026h,083h,02fh,001h,026h,083h,05fh,002h,000h  ; 0x38f7
; 0x390d [st3 EMITTED (call FAR PTR @Op55_0778$qnv; the T0000E8/probe-A1 form)]
        DB 06ah,000h,0ffh,076h,008h,0ffh,076h,006h  ; 0x3904
        call    FAR PTR @Op55_0778$qnv                    ; 0x390c 9a +st3 EMITTED (@Op55_0778$qnv)
        DB 083h,0c4h,006h  ; 0x3911
        DB 0f6h,046h,00ah,001h,074h,010h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,065h  ; 0x3914
        DB 006h,083h,0c4h,004h,0ebh,004h,0ebh,002h,033h,0c0h,05fh,05eh,05dh,04dh,0cbh  ; 0x3924
L3933:
        DB 004h  ; 0x3933
        DB 000h,003h,000h,026h,000h,0ffh,0ffh,003h,000h,02ch,000h,030h,000h,000h,000h,000h  ; 0x3934
; 0x3951 [st3 EMITTED (DD FAR PTR @Op55_0778$qnv; the probe-D1/D7 form)]
        DB 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,001h,000h  ; 0x3944
        DD      FAR PTR @Op55_0778$qnv               ; 0x3951 DD +st3 EMITTED (@Op55_0778$qnv)
        DB 005h,000h,034h,000h,078h,06dh,073h,067h,000h,000h,000h,000h,000h,000h,000h  ; 0x3955
        DB 000h,000h,000h,000h,000h,000h,000h,000h,045h,055h,08bh,0ech,083h,0ech,018h,056h  ; 0x3964
        DB 057h,0c7h,046h,0f4h,001h,000h,0c7h,046h,0f0h,000h,000h,08bh,046h,006h,00bh,046h  ; 0x3974
        DB 008h,075h,003h,0e9h,016h,002h,08dh,046h,012h,08ch,056h,0feh,089h,046h,0fch,0f6h  ; 0x3984
        DB 046h,010h,001h,074h,01ch,083h,046h,0fch,004h,0c4h,05eh,0fch,026h,08bh,057h,0feh  ; 0x3994
        DB 026h,08bh,047h,0fch,089h,056h,0f8h,089h,046h,0f6h,00bh,046h,0f8h,075h,01bh,0ebh  ; 0x39a4
        DB 014h,083h,046h,0fch,002h,0c4h,05eh,0fch,026h,08bh,047h,0feh,089h,046h,0fah,083h  ; 0x39b4
        DB 07eh,0fah,000h,075h,005h,0c7h,046h,0f4h,000h,000h,0f6h,046h,010h,010h,074h,011h  ; 0x39c4
        DB 0c4h,05eh,006h,026h,08bh,057h,0feh,026h,08bh,047h,0fch,089h,056h,00eh,089h,046h  ; 0x39d4
        DB 00ch,083h,07eh,0f4h,000h,075h,003h,0e9h,055h,001h,08bh,046h,010h,025h,0a7h,001h  ; 0x39e4
        DB 089h,046h,0ech,0f6h,046h,0ech,080h,074h,005h,081h,066h,0ech,0ffh,0feh,08bh,05eh  ; 0x39f4
        DB 00ah,033h,0c9h,08bh,056h,00eh,08bh,046h,00ch,02dh,001h,000h,083h,0dah,000h,0e8h  ; 0x3a04
; 0x3a1d [DEBT st5 imp KERNEL!113=__AHSHIFT G2; mov cx,imm16 thunk build]
        DB 01bh,0f9h,003h,046h,006h,083h,0d2h,000h,0b9h,0ffh,0ffh,0d3h,0e2h,003h,056h,008h  ; 0x3a14
        DB 089h,056h,0eah,089h,046h,0e8h,0e9h,0f8h,000h,08bh,046h,0ech,089h,046h,0eeh,0b9h  ; 0x3a24
        DB 010h,000h,0bbh,0a9h,03bh,02eh,08bh,007h,03bh,046h,0eeh,074h,008h,083h,0c3h,002h  ; 0x3a34
        DB 0e2h,0f3h,0e9h,0c4h,000h,02eh,0ffh,067h,020h,06ah,002h,0ffh,076h,0eah,0ffh,076h  ; 0x3a44
        DB 0e8h,0ffh,056h,0fah,0ebh,00bh,06ah,002h,0ffh,076h,0eah,0ffh,076h,0e8h,0ffh,05eh  ; 0x3a54
        DB 0f6h,083h,0c4h,006h,0e9h,0a7h,000h,0ffh,076h,0eah,0ffh,076h,0e8h,06ah,002h,0ebh  ; 0x3a64
        DB 008h,06ah,002h,0ffh,076h,0eah,0ffh,076h,0e8h,0ffh,056h,0fah,0ebh,015h,0ffh,076h  ; 0x3a74
        DB 0eah,0ffh,076h,0e8h,06ah,002h,0ebh,008h,06ah,002h,0ffh,076h,0eah,0ffh,076h,0e8h  ; 0x3a84
        DB 0ffh,05eh,0f6h,0ebh,079h,0ffh,076h,0eah,0ffh,076h,0e8h,0b8h,002h,000h,0ffh,056h  ; 0x3a94
        DB 0fah,0ebh,00ch,0ffh,076h,0eah,0ffh,076h,0e8h,0b8h,002h,000h,0ffh,05eh,0f6h,0ebh  ; 0x3aa4
        DB 05dh,01eh,056h,0c5h,076h,0e8h,06ah,002h,0ffh,056h,0fah,059h,05eh,01fh,0ebh,04eh  ; 0x3ab4
        DB 01eh,056h,0c5h,076h,0e8h,06ah,002h,0ffh,05eh,0f6h,059h,05eh,01fh,0ebh,03fh,01eh  ; 0x3ac4
        DB 056h,0c5h,076h,0e8h,06ah,002h,0ffh,056h,0fah,05eh,01fh,0ebh,031h,01eh,056h,0c5h  ; 0x3ad4
        DB 076h,0e8h,06ah,002h,0ffh,05eh,0f6h,05eh,01fh,0ebh,023h,01eh,056h,0c5h,076h,0e8h  ; 0x3ae4
        DB 0b8h,002h,000h,0ffh,056h,0fah,05eh,01fh,0ebh,014h,01eh,056h,0c5h,076h,0e8h,0b8h  ; 0x3af4
        DB 002h,000h,0ffh,05eh,0f6h,05eh,01fh,0ebh,005h,090h,00eh,0e8h,094h,00dh,08bh,046h  ; 0x3b04
; 0x3b1e [DEBT st5 imp KERNEL!113=__AHSHIFT G2; mov cx,imm16 thunk build]
        DB 00ah,033h,0d2h,029h,046h,0e8h,083h,0dah,000h,0b9h,0ffh,0ffh,0d3h,0e2h,001h,056h  ; 0x3b14
        DB 0eah,08bh,046h,00eh,08bh,056h,00ch,083h,06eh,00ch,001h,083h,05eh,00eh,000h,00bh  ; 0x3b24
        DB 0c0h,076h,003h,0e9h,0f3h,0feh,075h,007h,00bh,0d2h,076h,003h,0e9h,0eah,0feh,0f6h  ; 0x3b34
        DB 046h,010h,010h,074h,005h,0c7h,046h,0f0h,004h,000h,0f6h,046h,010h,040h,074h,01fh  ; 0x3b44
        DB 083h,046h,0f0h,002h,0c4h,05eh,006h,02bh,05eh,0f0h,026h,08ah,007h,098h,089h,046h  ; 0x3b54
        DB 0f2h,08bh,046h,008h,08bh,056h,0f2h,089h,046h,008h,089h,056h,006h,0ebh,00fh,08bh  ; 0x3b64
        DB 056h,008h,08bh,046h,006h,02bh,046h,0f0h,089h,056h,008h,089h,046h,006h,0f6h,046h  ; 0x3b74
        DB 010h,008h,074h,010h,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,011h,004h,083h  ; 0x3b84
        DB 0c4h,004h,0ebh,008h,08bh,056h,008h,08bh,046h,006h,0ebh,004h,033h,0d2h,033h,0c0h  ; 0x3b94
        DB 05fh,05eh,0c9h,04dh,0cbh,004h,000h,005h,000h,006h,000h,007h,000h,024h,000h,025h  ; 0x3ba4
        DB 000h,084h,000h,085h,000h,086h,000h,087h,000h,0a4h,000h,0a5h,000h,006h,001h,007h  ; 0x3bb4
        DB 001h,024h,001h,025h,001h,04dh,03ah,05ah,03ah,06bh,03ah,082h,03ah,099h,03ah,0a7h  ; 0x3bc4
        DB 03ah,0b5h,03ah,0c4h,03ah,0d3h,03ah,0e1h,03ah,0efh,03ah,0feh,03ah,075h,03ah,08ch  ; 0x3bd4
        DB 03ah,099h,03ah,0a7h,03ah,000h
@Op1_3bea$qnv:
        DB 045h,055h,08bh,0ech,083h,0ech,00eh,056h,057h,08bh
        DB 046h,006h,00bh,046h,008h,075h,007h,033h,0d2h,033h,0c0h,0e9h,0c0h,000h,08dh,046h  ; 0x3bf4
        DB 014h,08ch,056h,0feh,089h,046h,0fch,0f6h,046h,012h,001h,074h,017h,083h,046h,0fch  ; 0x3c04
        DB 004h,0c4h,05eh,0fch,026h,08bh,057h,0feh,026h,08bh,047h,0fch,089h,056h,0f8h,089h  ; 0x3c14
        DB 046h,0f6h,0ebh,00eh,083h,046h,0fch,002h,0c4h,05eh,0fch,026h,08bh,047h,0feh,089h  ; 0x3c24
        DB 046h,0fah,0f6h,046h,012h,010h,074h,013h,0c4h,05eh,006h,026h,08bh,057h,0feh,026h  ; 0x3c34
        DB 08bh,047h,0fch,089h,056h,0f4h,089h,046h,0f2h,0ebh,00ch,08bh,056h,010h,08bh,046h  ; 0x3c44
        DB 00eh,089h,056h,0f4h,089h,046h,0f2h,08bh,05eh,00ah,033h,0c9h,08bh,056h,0f4h,08bh  ; 0x3c54
; 0x3c6c [st3 EMITTED (call FAR PTR @Op55_3cb6$qnv; the T0000E8/probe-A1 form)]
        DB 046h,0f2h,0e8h,0c8h,0f6h,050h,052h  ; 0x3c64
        call    FAR PTR @Op55_3cb6$qnv                    ; 0x3c6b 9a +st3 EMITTED (@Op55_3cb6$qnv)
        DB 08bh,0d8h,08eh,0c2h  ; 0x3c70
        DB 058h,05ah,026h,001h,017h,026h,011h,047h,002h,0f6h,046h,012h,001h,074h,022h,0ffh  ; 0x3c74
        DB 076h,0f8h,0ffh,076h,0f6h,0ffh,076h,012h,0ffh,076h,010h,0ffh,076h,00eh,0ffh,076h  ; 0x3c84
        DB 00ch,0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,0cch,0fch,083h,0c4h,010h,0ebh  ; 0x3c94
        DB 01dh,0ffh,076h,0fah,0ffh,076h,012h,0ffh,076h,010h,0ffh,076h,00eh,0ffh,076h,00ch  ; 0x3ca4
        DB 0ffh,076h,008h,0ffh,076h,006h,090h,00eh,0e8h,0adh,0fch,083h,0c4h,00eh,05fh,05eh  ; 0x3cb4
        DB 0c9h,04dh,0cbh,000h  ; 0x3cc4

_TEXT   ENDS
        END
