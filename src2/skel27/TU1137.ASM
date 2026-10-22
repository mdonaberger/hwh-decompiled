; TU1137.ASM - the ord-26 "0x1137-zone" TU ladder cell: the fn@0x1124
; continuation from the seam byte 0x1138 through its per-fn block,
; [0x1138,0x11f6) = 190 B of MAIN16.DLL seg 26 (gid 0x10c8), authored as
; period TASM (ticket 003-task-ord26-tus, org run 20261022-1217, session
; 13). G2-side: parks beside H26HEAD/CASTTU, UNWIRED.
;
; THE SEAM (ZUM27 seam-stub law, H26HEAD's documentation): the fn's
; `mov ax, SEG <head2>` straddles the H26HEAD cell's zone end - its
; opcode byte 0xB8 + imm16 low half are H26HEAD's last two bytes
; (0x1136/0x1137), and the imm16 HIGH half (0x1138) is THIS cell's
; first byte. H26HEAD renders 0x1136-0x1137 as raw B8 FF; this cell
; opens with the completing DB 0FFh. The st2 SELF record whose 2-B
; patch [0x1137,0x1139) straddles the seam RIDES THE DEBT LEDGER (no
; split module can own both halves; H26HEAD header + record-debt map).
;
; STRUCTURE (bytes = the zone hex, capstone + record walk 2026-10-22):
;   [0x1138,0x1139)   1 B  the seam imm16 high half (raw)
;   [0x1139,0x11ba)  129 B the body after the registering trio: the
;                          armed `mov bx` (st5 -> (26,0x1106) = head 2's
;                          tail anchor, M3 debt), ___InitExceptBlocks,
;                          the EntryInit10/EntryQuery/EntryInit10/
;                          EntryRelease ladder with states
;                          {6,0xe,0x16,0xe} (the GA0048-twin body,
;                          frame 0x2e prologue owned by H26HEAD),
;                          tally += 4, park, pop ax/dx, retf
;   [0x11ba,0x11f6)   60 B the per-fn block (the GA01D9-block shape):
;                          cells 0x11ba -> seg4:0x2908 (flags 4,
;                          delta -18), 0x11c4 -> seg4:0x294a (0x94,+6),
;                          0x11d2 -> seg4:0x294a (0xb4,+6); 4-B tail,
;                          d0ff form; chains 0x11ec (st5 -> 0x11ba) +
;                          0x11f4 (st5 -> 0x11d2, the 2-B runout cut
;                          at the zone end - the GA48T chain law)
;
; FIXUP AUTHORING (target zone = 11 records):
;   EMITTED (5): st3 x5 - ___InitExceptBlocks (55,0)@0x113d,
;     @EntryInit10$qnvt1 x2 (34,0xfa8)@0x1152/0x117a, @EntryQuery$
;     qnvt1 (34,0x1486)@0x116a, @EntryRelease$qnvus (34,0xf3c)@0x1196.
;   DEBT (6 in-span + 1 seam rider): ST5-IMM x1 (the `mov bx` imm16
;     @0x113a -> (26,0x1106), M3 law - the instruction renders
;     bb ff ff); DEFER-RAW x3 (block TDs -> seg4:0x2908/0x294a x2,
;     TDPSTUB parked, GA48T law); ST5-RAW x2 (chains 0x11ec/0x11f4,
;     M3 law, DB); SEAM x1 (the straddling st2 SELF @0x1137 ->
;     (26,0x10dc) sits in H26HEAD's span and rides ITS seam-debt line
;     + the record ledger).
;
; PUBLICS: none - no far consumer targets (26,0x1124) anywhere in the
; binary (record scan 2026-10-22); the fn's public waits on its draft
; (the CASTTU fnB/fnC/fnD law).
;
; SEGMENT: SEG26C WORD PUBLIC 'CODE'. 190 B even -> no parity pad.
; TASM cell: /ml /t.
        .286

        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR

; zero-length DGROUP member + group def (the BCC-TU form; the DGROUP
; load itself rides H26HEAD's half of the prologue).
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG26C

; ===== [0x1138,0x11ba) the fn@0x1124 continuation (130 B) =====
        DB      0FFh                   ; 0x1138 the seam imm16 HIGH
                                        ; half (completes H26HEAD's
                                        ; `mov ax, SEG <head2>`)
        mov     bx, 0FFFFh             ; 0x1139 bb ff ff (st5 ->
                                        ; (26,0x1106) head-2 tail anchor;
                                        ; M3 debt, target bytes)
        call    FAR PTR ___InitExceptBlocks ; 0x113c 9a +st3@0x113d
        mov     word ptr [bp-24h], 6   ; 0x1141 c7 46 dc 06 00 (state 6)
        push    word ptr [bp+0Ch]      ; 0x1146 ff 76 0c
        push    word ptr [bp+0Ah]      ; 0x1149 ff 76 0a
        push    ss                     ; 0x114c 16
        lea     ax, [bp-12h]           ; 0x114d 8d 46 ee (&obj)
        push    ax                     ; 0x1150 50
        call    FAR PTR @EntryInit10$qnvt1 ; 0x1151 9a +st3@0x1152
        add     sp, 8                  ; 0x1156 83 c4 08
        mov     word ptr [bp-24h], 0Eh ; 0x1159 c7 46 dc 0e 00 (state e)
        push    word ptr [bp+10h]      ; 0x115e ff 76 10 (key.hi)
        push    word ptr [bp+0Eh]      ; 0x1161 ff 76 0e (key.lo)
        push    ss                     ; 0x1164 16
        lea     ax, [bp-12h]           ; 0x1165 8d 46 ee
        push    ax                     ; 0x1168 50
        call    FAR PTR @EntryQuery$qnvt1 ; 0x1169 9a +st3@0x116a
        add     sp, 8                  ; 0x116e 83 c4 08
        push    dx                     ; 0x1171 52 (r.hi)
        push    ax                     ; 0x1172 50 (r.lo)
        push    word ptr [bp+8]        ; 0x1173 ff 76 08 (node.hi)
        push    word ptr [bp+6]        ; 0x1176 ff 76 06 (node.lo)
        call    FAR PTR @EntryInit10$qnvt1 ; 0x1179 9a +st3@0x117a
        add     sp, 8                  ; 0x117e 83 c4 08
        mov     dx, word ptr [bp+8]    ; 0x1181 8b 56 08 (r = node.hi)
        mov     ax, word ptr [bp+6]    ; 0x1184 8b 46 06 (r = node.lo)
        mov     word ptr [bp-24h], 16h ; 0x1187 c7 46 dc 16 00 (state
                                        ; 0x16)
        push    dx                     ; 0x118c 52
        push    ax                     ; 0x118d 50
        push    2                      ; 0x118e 6a 02 (flag 2)
        push    ss                     ; 0x1190 16
        lea     ax, [bp-12h]           ; 0x1191 8d 46 ee
        push    ax                     ; 0x1194 50
        call    FAR PTR @EntryRelease$qnvus ; 0x1195 9a +st3@0x1196
        add     sp, 6                  ; 0x119a 83 c4 06
        mov     word ptr [bp-24h], 0Eh ; 0x119d c7 46 dc 0e 00 (state e)
        add     word ptr [bp-16h], 4   ; 0x11a2 83 46 ea 04 (tally += 4)
        adc     word ptr [bp-14h], 0   ; 0x11a6 83 56 ec 00
        mov     ax, word ptr [bp-30h]  ; 0x11aa 8b 46 d0 (the park value)
        mov     word ptr ss:[0014h], ax ; 0x11ad 36 a3 14 00 (park)
        pop     ax                     ; 0x11b1 58
        pop     dx                     ; 0x11b2 5a
        lea     sp, [bp-2]             ; 0x11b3 8d 66 fe
        pop     ds                     ; 0x11b6 1f
        pop     bp                     ; 0x11b7 5d
        dec     bp                     ; 0x11b8 4d
        retf                           ; 0x11b9 cb

; ===== [0x11ba,0x11f6) the per-fn block (60 B, all raw) =====
TUD1138BLK LABEL WORD                  ; s26:0x11ba
; -- cell 1 [0x11ba,0x11c4) 10 B
        DB 0FFh,0FFh,000h,000h         ; 0x11ba TD ptr -> seg4:0x2908
                                        ; (st3 DEFER - the class TD)
        DB 004h,000h                   ; 0x11be flags
        DB 0EEh,0FFh                   ; 0x11c0 dtor delta -18
        DB 000h,000h                   ; 0x11c2
; -- cell 2 [0x11c4,0x11d2) 14 B
        DB 0FFh,0FFh,000h,000h         ; 0x11c4 TD ptr -> seg4:0x294a
                                        ; (st3 DEFER - the PTR-TD)
        DB 094h,000h                   ; 0x11c8
        DB 006h,000h                   ; 0x11ca
        DB 6 dup(000h)                 ; 0x11cc
; -- cell 3 [0x11d2,0x11e0) 14 B
        DB 0FFh,0FFh,000h,000h         ; 0x11d2 TD ptr -> seg4:0x294a
                                        ; (st3 DEFER - the PTR-TD)
        DB 0B4h,000h                   ; 0x11d6
        DB 006h,000h                   ; 0x11d8
        DB 6 dup(000h)                 ; 0x11da
; -- tail [0x11e0,0x11ec)
        DB 4 dup(000h)                 ; 0x11e0 tail
        DB 0D0h,0FFh                   ; 0x11e4 -48
        DB 000h,000h                   ; 0x11e6
        DB 005h,000h                   ; 0x11e8
        DB 000h,000h                   ; 0x11ea
; -- chain 1 [0x11ec,0x11f4) (st5 -> 0x11ba; M3 debt, raw)
        DB 0FFh,0FFh                   ; 0x11ec offset half (-> 0x11ba)
        DB 006h,000h                   ; 0x11ee
        DB 005h,000h                   ; 0x11f0
        DB 004h,000h                   ; 0x11f2
; -- chain 2 runout [0x11f4,0x11f6) (st5 -> 0x11d2; the record's 4-B
;    span is cut at the zone end exactly like GA48T's chain 2 at 0x0118)
        DB 0FFh,0FFh                   ; 0x11f4 offset half (-> 0x11d2)

SEG26C  ENDS
        END
