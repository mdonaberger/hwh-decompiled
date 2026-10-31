; U0000B3.ASM - UNLOCK.EXE ord-2 cell [0x0000,0x00b3) (179 B of 179; seg 2 gid 0x1008, variant band; the U-side chain, per-binary content).
; ; VARIANT BAND (re-measured this round, the exe_twin.py law): len HH16
;         6,085 / UNLOCK 179; fn walks 48/3 (the variant class - fn counts
;         EXPECTED to differ, NO relay correspondence); per-binary
;         DB-verbatim chains, each gated against its OWN binary (obj_gate
;         0-drift + chain-length equality).
; ord-2 SPEC NOTE (readout 003-bespoke-scope sec 2, re-measured): HH16 seg 2 = 6,085-B live exported code (entry-table law T ENTRY 1 = (2,0x0289) WINNETSETUPDIALOGPROC; the seg carries 63 cb and 45 family-prologue occurrences); UNLOCK seg 2 = the 179-B stub trio: 3 retf-terminated blocks, each opening with the 10-B family prologue 8c d0 90 45 55 8b ec 1e 8e d8, 4 fixdelta rows (3 x (1,0x41cb) CRT + 1 x (4,0x717)); NO H==U byte correspondence - H bodies from HH16 bytes, U bodies from UNLOCK bytes.
; Segment census (per binary): fns 48 H (4,220 B in fns) / 3 U (179 B in fns); fixups 182 H / 4 U; by-stype H st2 2 / st3 178 / st5 2; U st3 4. THE VARIANT LAW (readout 003-bespoke-scope sec 2): per-binary content, per-side cells, per-side gates (chain length + obj_gate 0-drift); the H chain mints EXACTLY the entry-table public @Op2_0289$qnv; the U trio mints none.
; zone md5 274c70e228bec38dd0f93ebbfb6f5660 fixups 4 span 179 B
; DEBT CLASSES (UNL side): st3 -> (1,*) CRT x3, (4,*) x1 (landed CRT band via EXT43 @Op1_* scaffolds; neighbor providers = EXT43 scaffolds; the trio mints none (UNLOCK seg 2 has no export)); IMP: none; ; ZERO self 9a far-calls (no fold sites); st5 x0 imm-lits (target-true, EXE DGROUP cutover rebind).
; WIRING HANDOFF (NOT applied this round - ticket 006-exe-f4-2; wiring is the CEO round): TASM /ml /t; SEG02C group in the S43UNL.RSP target-offset order (this chain slots exactly where the S43PA2A pad sits - the first OBJ after EXT43.OBJ in both RSPs, S43H16.RSP line 4 / S43UNL.RSP line 3; the S43PA2AH/S43PA2AU pads RETIRE in that round; DEF entry-table row for the HH16 side: WINNETSETUPDIALOGPROC @1 = (2,0x0289), served by this chain's public @Op2_0289$qnv; UNLOCK.DEF carries NO seg-2 export - entry table 3 movable, none in seg 2; ticket 006-exe-f4-2, wiring is the CEO round); WORD SEGDEF at the 0x0000 start; mints 1 (the @Op2_0000 offset-0 FP base, 052 Â§3.3 / readout 054; UNLOCK seg 2 has no entry-table export).
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 006-exe-f4-2, org run 20261027-1100, lane ExeF4. THE VARIANT LAW: per-binary chains (HH16 live exported code vs UNLOCK stub trio), per-side obj_gate 0-drift + chain-length equality; wired by the CEO round (RSPs + S43.BAT + STAGE43.SH + DEF rows).

        .286

        EXTRN   @Op1_41cb$qnv:FAR
        EXTRN   @Op4_0717$qnv:FAR

        PUBLIC  @Op2_0000$qnv

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG02C

FN0000:
@Op2_0000$qnv:                          ; = FN0000 (the SEG02C offset-0 FP base, 052 Â§3.3 / readout 054)
; FISRQQ re-homed to the frame-0 ABSOLUTE public 00632h (readout 091):
; the segment-relative (2,0) form overflowed TLINK's fixup x438 (boot 8);
; fp_sidecar.py synthesizes the S1FPINI2-shape absolute PUBDEF at window.
        DB 08ch, 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 002h, 000h ; 0x0000
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x000d 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c6h, 046h, 0fdh, 000h, 08ah, 046h, 0fdh, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x0012
FN0020:
@Op2_0020$qnv LABEL BYTE
        PUBLIC @Op2_0020$qnv
        DB 08ch    ; 0x0020 (mint @Op2_0020$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h    ; 0x0021
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x002c 9a +st3 -> (1,0x41cb) EMITTED
        DB 0c4h, 05eh, 006h, 026h, 0c7h, 007h, 002h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h ; 0x0031
        DB 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 004h, 000h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h ; 0x0040
        DB 047h, 006h, 000h, 0c4h, 05eh, 006h, 026h, 0c6h, 047h, 007h, 000h, 01fh, 05dh, 04dh, 0cbh ; 0x0050
FN005f:
@Op2_005f$qnv LABEL BYTE
        PUBLIC @Op2_005f$qnv
        DB 08ch    ; 0x005f (mint @Op2_005f$qnv)
        DB 0d0h, 090h, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 0b8h, 044h, 000h ; 0x0060
        CALL    FAR PTR @Op1_41cb$qnv                  ; 0x006c 9a +st3 -> (1,0x41cb) EMITTED
        DB 016h, 08dh, 046h, 0bah, 050h, 00eh, 0e8h, 0a6h, 0ffh, 083h, 0c4h, 004h, 0c7h, 046h, 0bch ; 0x0071; e8 -> 0x0020 intra-cell
        DB 001h, 000h, 0c7h, 046h, 0beh, 00fh, 027h, 08ah, 046h, 012h, 088h, 046h, 0c0h, 016h, 08dh, 046h ; 0x0080
        DB 0bah, 050h, 0ffh, 076h, 010h, 0ffh, 076h, 00eh, 0ffh, 076h, 00ch, 0ffh, 076h, 00ah, 0ffh, 076h ; 0x0090
        DB 008h, 0ffh, 076h, 006h                      ; 0x00a0
        CALL    FAR PTR @Op4_0717$qnv                  ; 0x00a4 9a +st3 -> (4,0x0717) EMITTED
        DB 083h, 0c4h, 010h, 08dh, 066h, 0feh, 01fh    ; 0x00a9
        DB 05dh, 04dh, 0cbh                            ; 0x00b0

SEG02C  ENDS
        END
