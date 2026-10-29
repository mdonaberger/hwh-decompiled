; T337CT.ASM - MAIN16.DLL ord-53 T3-wave CARVE stem: the 13C0 cell's
; tail data run [0x1654,0x1732) (222 B) as TASM DB-verbatim. Companion
; to TU O53T337C, whose fn [0x1449,0x1654) (523 B) stays BCC C.
; Org run 20261027-1100, readout 070: the 060 file-scope asm{} block
; CRASHED BCC at compile (CEO boot 2026-10-27: dosbox exit, 0-byte
; OBJ - the modeled proof spliced an old OBJ, never compiled the
; source). Proven species = the T33GRG carve (readout 061: 0-drift,
; 17 pubs; the 057/333G law d': odd-seat far-data windows go asm or
; die - here every tail object's true seat is ODD, 060 sec.1).
;
; FORM: the cell twin src2/skel27/O53_13C0.ASM rows [0x1654,0x1732)
; verbatim (obj_gate 0-drift iso-anchored byte truth). 28 DD FAR PTR
; st3 rows (loc3/span4) + 3 DW OFFSET st5 slot rows (loc5/span2, the
; 336B/337C dw-sym closure; TASM OFFSET-of-in-segment-label spelling,
; the eval_asm allowlist form) + 1 literal NULL vt entry (db quads,
; no fixup) + the P2 fold park (db literal, the 047 sec.6 class; iso
; row target-only, masked). BYTE align = packed db/dw/dd, zero
; padding - the anti-pad law (060 sec.1: BCC 2-aligns C far objects,
; TASM db rows never pad). WORD SEGDEF (start 0x1654 even, the
; O53_13C0 twin law; contribution joins inside the combined SEG53C
    ; are unaligned - the T33GRG BYTE/BYTE-neighbor precedent).
;
; PUBLICS: the 18 C-spelled seats of the retired C-block tail (the
; 060 model's pub surface, name set IDENTICAL, seats delta-0): the
; wave consumers bind unchanged (TU 6B's DD row -> _Op53_1654; the
; 334F/335A st2+add rows -> _O53_1676; the T1 pair-target mints
; _O53_16ea_rec/_O53_1714_rec at their exact iso seats). The three
; twin mangled labels ride as zero-byte aliases for the in-block
; self-refs, T33GRG form; no PUBLIC. BASM/057 order law retained:
; publics FOLLOW labels at the block tail.
;
; WAVE ORDER: T337CT links IMMEDIATELY after O53T337C (iso 337C ->
; T337CT -> 32A; the stem fn ends 0x1653, the carve head is 0x1654).
; RETIRED: the O53T337C.C file-scope asm block + the 26 tail-only
; externs (readout 070). CMPW8_7C.RSP / S27T37C.RSP tuples UNCHANGED
; (the stem still compiles O53T337C.C; the carve adds a TASM row).
; GATE: python3 obj_gate.py --target ../../iso_extract/MAIN16.DLL
;       --ordinal 53 --segname SEG53C --asm T337CT.ASM=0x1654-0x1732
;       (and the ladder gate's tasm row, same math, host-side).

        .286

        EXTRN   _O53_08f7:FAR
        EXTRN   _O8_1fdf:FAR
        EXTRN   _Op53_0cb2:FAR
        EXTRN   _O2_1d86:FAR
        EXTRN   _O51_1e72:FAR
        EXTRN   _O2_17d2:FAR
        EXTRN   _O2_1793:FAR
        EXTRN   _O2_17f2:FAR
        EXTRN   _O2_18d8:FAR
        EXTRN   _O2_18ed:FAR
        EXTRN   _O2_1902:FAR
        EXTRN   _O2_1919:FAR
        EXTRN   _O2_1954:FAR
        EXTRN   _Op53_0d52:FAR
        EXTRN   _O2_1b92:FAR
        EXTRN   _O21_19ce:FAR
        EXTRN   _Op53_129f:FAR
        EXTRN   _Op53_13c0:FAR
        EXTRN   _O51_1821:FAR
        EXTRN   _O51_1849:FAR
        EXTRN   _O51_1871:FAR
        EXTRN   _O9_0c1a:FAR
        EXTRN   _Op53_110b:FAR
        EXTRN   _Op53_0eb8:FAR
        EXTRN   _O4_2908:FAR
        EXTRN   _O4_294a:FAR

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C

; ---- tail run [0x1654,0x1732) - the cell-twin rows verbatim ----
_Op53_1654:
@Op53_1654$qnv:
        DB      004h, 000h, 090h, 020h, 00ah, 000h    ; 0x1654 the head[6]
_O53T37C_08f7:                                        ; 0x165a
        DD      FAR PTR _O53_08f7                     ; 0x165a st3@ (53,0x8f7)
_O53T37C_str:                                         ; 0x165e
        DB 054h, 06fh, 06bh, 065h, 06eh, 050h, 061h, 075h, 073h, 065h, 049h, 06eh, 073h, 074h ; 0x165e
        DB      072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 020h, 02Ah, 000h ; 0x166c "TokenPauseInstruction *\0"
_O53_1676:                                            ; 0x1676 - the vt head
@Op53_1676$qnv:
        DD      FAR PTR _O8_1fdf                      ; 0x1676 st3@ (8,0x1fdf) entry 0
        DB      000h, 000h, 000h, 000h                ; 0x167a entry 1: literal NULL, no fixup
        DD      FAR PTR _Op53_0cb2                    ; 0x167e st3@ (53,0xcb2)
        DD      FAR PTR _O2_1d86                      ; 0x1682 st3@ (2,0x1d86)
        DD      FAR PTR _O51_1e72                     ; 0x1686 st3@ (51,0x1e72)
        DD      FAR PTR _O2_17d2                      ; 0x168a st3@ (2,0x17d2)
        DD      FAR PTR _O2_1793                      ; 0x168e st3@ (2,0x1793)
        DD      FAR PTR _O2_17f2                      ; 0x1692 st3@ (2,0x17f2)
        DD      FAR PTR _O2_18d8                      ; 0x1696 st3@ (2,0x18d8)
        DD      FAR PTR _O2_18ed                      ; 0x169a st3@ (2,0x18ed)
        DD      FAR PTR _O2_1902                      ; 0x169e st3@ (2,0x1902)
        DD      FAR PTR _O2_1919                      ; 0x16a2 st3@ (2,0x1919)
        DD      FAR PTR _O2_1954                      ; 0x16a6 st3@ (2,0x1954)
        DD      FAR PTR _Op53_0d52                    ; 0x16aa st3@ (53,0xd52)
        DD      FAR PTR _O2_1b92                      ; 0x16ae st3@ (2,0x1b92)
        DD      FAR PTR _O21_19ce                     ; 0x16b2 st3@ (21,0x19ce) standing mint
        DD      FAR PTR _Op53_129f                    ; 0x16b6 st3@ (53,0x129f)
        DD      FAR PTR _Op53_13c0                    ; 0x16ba st3@ (53,0x13c0)
        DD      FAR PTR _O51_1821                     ; 0x16be st3@ (51,0x1821)
        DD      FAR PTR _O51_1849                     ; 0x16c2 st3@ (51,0x1849)
        DD      FAR PTR _O51_1871                     ; 0x16c6 st3@ (51,0x1871)
        DD      FAR PTR _O9_0c1a                      ; 0x16ca st3@ (9,0xc1a)
        DD      FAR PTR _Op53_110b                    ; 0x16ce st3@ (53,0x110b)
        DD      FAR PTR _Op53_0eb8                    ; 0x16d2 st3@ (53,0xeb8)
_O53T37C_w6d6:                                        ; 0x16d6
        DB      018h, 000h, 05ch, 000h                ; 0x16d6 the word pair
_O53T37C_p6de:                                        ; 0x16da
        DD      FAR PTR _Op53_16de                    ; 0x16da st3@ (53,0x16de) in-block forward
_Op53_16de:                                           ; 0x16de - the stub bytes
@Op53_16de$qnv:
        DB      08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h, 0eah ; 0x16de
_O53T37C_p2:                                          ; 0x16e6 - P2 fold park: literal (047 sec.6)
        db 0ffh, 0ffh, 000h, 000h                     ; 0x16e6 no fixup, iso row target-only
_O53_16ea_rec:                                        ; 0x16ea - record 1
        DD      FAR PTR _O4_2908                      ; 0x16ea st3@ (4,0x2908)
        DB      004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h, 000h, 000h ; 0x16ee
_O53T37C_f8:                                          ; 0x16f8 - record 2
        DD      FAR PTR _O4_294a                      ; 0x16f8 st3@ (4,0x294a)
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x16fc
_O53T37C_06:                                          ; 0x1706 - record 3
        DD      FAR PTR _O4_294a                      ; 0x1706 st3@ (4,0x294a)
        DB      0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x170a
_O53_1714_rec:                                        ; 0x1714 - the T1 split label
        DB      000h, 000h                            ; 0x1714
_O53T37C_t5:                                          ; 0x1716
        DB      000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h ; 0x1716
_O53T37C_s20:                                         ; 0x1720 park: iso byte = 0ffff, no fixup (twin law 066/047 sec.6)
        DB      0ffh, 0ffh                            ; 0x1720
_O53T37C_t6:                                          ; 0x1722
        DB      006h, 000h, 005h, 000h, 004h, 000h    ; 0x1722
_O53T37C_s28:                                         ; 0x1728 park: iso byte = 0ffff, no fixup
        DB      0ffh, 0ffh                            ; 0x1728
_O53T37C_t7:                                          ; 0x172a
        DB      00eh, 000h, 005h, 000h, 004h, 000h    ; 0x172a
_O53T37C_s30:                                         ; 0x1730 park: iso byte = 0ffff, no fixup
        DB      0ffh, 0ffh                            ; 0x1730

        PUBLIC  _Op53_1654, _O53T37C_08f7, _O53T37C_str, _O53_1676
        PUBLIC  _O53T37C_w6d6, _O53T37C_p6de, _Op53_16de, _O53T37C_p2
        PUBLIC  _O53_16ea_rec, _O53T37C_f8, _O53T37C_06, _O53_1714_rec
        PUBLIC  _O53T37C_t5, _O53T37C_s20, _O53T37C_t6, _O53T37C_s28
        PUBLIC  _O53T37C_t7, _O53T37C_s30

SEG53C  ENDS
        END
