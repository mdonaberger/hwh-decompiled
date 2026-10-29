; UH002.ASM - UNLOCK.EXE ord-1 _TEXT head cell [0x025a,0x027e) (36 B of
;         21366; head plane [0x01a4,0x09f7) = 9 vendor fns after the
;         420-B C0W head; the U-side chain; window 2 of 9,
;         sizes 182/36/425/5/795/8/121/6/553 = 2,131).
; ; HEAD TWIN (readout 105, the exe_twin-style law): spans equal 9/9;
;         the 73 fixup rows record-identical H==U; 18 data bytes differ
;         in 9 DGROUP words, every delta H = U + 0x7EE (the per-binary
;         DGROUP class) - per-side stems, bytes from this side's own EXE.
; FP sites in this cell: 0; the rows ride the FP
;         MACRO carrier (TASM 4.1 has no FP mnemonic - measured); the
;         sidecar FIXUPPs inject host-side (fp_sidecar.py, manifest
;         fp_sites.json; mpo = soff - 0x025a).
; SEGMENT BYTE from the start (odd window starts 0x0427/0x0747/0x074f;
;         the band boundary 0x09f7 is odd too - no pad anywhere).
; Mints: @Op1_025a$qnv (the head mint law). The WINMAIN alias is
;         load-bearing: C0WG.ASM:30 extrn WINMAIN:DIST re-homes here the
;         moment DGMAIN.OBJ leaves the link (readout 105 sec 3).
; SESSION-19/20 LAW: DB-verbatim + FP carriers only; gated by
;         obj_gate.py --asm (TASM-truth). Ticket 109-headwave106,
;         org run 20261028, lane HeadWave106. NO wiring, NO BOOT here
;         (the CEO applies the RSP graft + the STAGE43/S43.BAT rows).


        .286

        PUBLIC  @Op1_025a$qnv

_TEXT  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

FN025a:
@Op1_025a$qnv:                           ; = FN025A (the ord-1 head wiring public, the head mint law)
        DB 055h, 08bh, 0ech, 0b0h, 05fh, 022h, 0c2h, 03ch, 047h, 075h, 00eh, 026h, 080h, 07fh, 0ffh, 030h ; 0x025a
        DB 075h, 007h, 04bh, 03bh, 0d9h, 077h, 0f4h, 0ebh, 007h, 026h, 038h, 077h, 0ffh, 075h, 001h, 04bh ; 0x026a
        DB 0ebh, 000h, 05dh, 0c3h                                                                         ; 0x027a

_TEXT  ENDS
        END
