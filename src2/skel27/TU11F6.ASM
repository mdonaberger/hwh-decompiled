; TU11F6.ASM - the ord-26 0x1209/0x12c8 sel-site ladder cell: MAIN16.DLL
; seg 26 (gid 0x10c8) [0x11f6,0x1354) = 350 B, authored as period TASM
; (ticket 002-task-ord26-gaps, org run 20261022-1431, session 15). G2-
; side: ord-26 has no positional correctness yet; parks beside TRIO26/
; TUEB26/H26HEAD/TU1137/CASTTU/T349A64, UNWIRED.
;
; CONTENT (the 0x1209/0x12c8 sel-site TUs; census + capstone walk
; 2026-10-22; the near-call edges 0x123a/0x12f9 -> 0x1124 bind BOTH fns
; to TU1137's fn@0x1124 - the landed TU1137 cell's TU - but the errata's
; per-BCC-TU cells keep them in their own target spans; the module file
; split is the link-order problem, not this file's):
;   [0x11f6,0x1279) 131 B  fn@0x11f6: armed trio (bx = 0x11e0 - TU1137's
;                          block anchor, in the LANDED TU1137 span), the
;                          GA0048-twin ladder {TextListInit, near call,
;                          EntryRelease}, tally += 4, park.
;   [0x1279,0x12b5)  60 B  fn@0x11f6's per-fn block (the TU1137 60-B
;                          block twin: cell TDs -> seg4:0x294a x2, tail
;                          d0ff, chains, the last 2-B runout cut at
;                          0x12b3 INTO the next fn's `b8` operand half)
;   [0x12b5,0x1338) 131 B  fn@0x12b5: armed trio (bx = 0x129f - its own
;                          block anchor), the 2-arg TextListInit form,
;                          near call, EntryRelease, tally += 4, park.
;   [0x1338,0x1354)  28 B  fn@0x12b5's block (the T349A64 block-A twin
;                          with the 1400 tail; 2-B runout cut at 0x1352
;                          = EC1354's first byte)
;
; FIXUP AUTHORING (target zone = 21 records; census walk 2026-10-22):
;   EMITTED (12):
;     st2 DGROUP x2  `mov ax, DGROUP` @0x11f7/@0x12b6.
;                    [001-r1: both rows RESTORED to literal b8 ff ff -
;                    image law L9; records re-filed to the G2 ledger].
;     st2 SELF   x2  `mov ax, SEG T11F6BLK` @0x1209/@0x12c8 -> target
;                    (26,0x10dc) = H26HEAD's head 2: the emitted record
;                    parks T11F6BLK's offset; the datum delta rides the
;                    G2 record-debt ledger (the CASTTU st2-SELF law).
;     st3        x8  F_CHKSTK@ x2 (1,0x4106), ___InitExceptBlocks x2
;                    (55,0), @TextListInit$qnvt1 x2 (34,0xe42),
;                    @EntryRelease$qnvus x2 (34,0xf3c).
;   NOT EMITTED (9):
;     DEFER-RAW  x5  the block TD cells -> (4,0x294a) x2 (@0x1283/
;                    0x1291, the 60-B block) + (4,0x2908) x2 (the 0x1338
;                    block TD @0x1338 + its 0x1283-class twin wherever
;                    the census places it) + (4,0x294a) per the walk -
;                    TDPSTUB parked, `DD FAR PTR` at full link.
;     ST5-RAW    x4  the trio `mov bx, 0FFFFh` anchors @0x120c (->
;                    (26,0x11e0), TU1137's span) + @0x12cc (-> 0x129f)
;                    + the chain runouts @0x12ab/0x12b3/0x1352 - M3 law,
;                    raw FF FF = the target's own bytes.
;   (the predictor's census line is the authority; the header classes
;   above are the authoring intent and match it - see the readout.)
;
; ENCODING LAWS (.386 module, the TUEB26 class): USE16 explicit. THE TWO
; `push cs; call 0x1124` EDGES ARE RAW DB FORMS (`DB 0E8h,0E7h,0FEh` /
; `DB 0E8h,028h,0FEh`): the target rel16 points into TU1137's span - a
; parked module cannot express the cross-module distance (the TUEB26
; 0x0f1a open-thread law). At the G2 cutover EITHER the cells merge
; (the DB becomes a resolved `call NEAR PTR`) OR the link resolves it
; across two OBJs (+1 self-relative fixup record vs target = a G2
; record-debt line either way).
;
; PUBLICS: none - no far consumer targets (26,0x11f6)/(26,0x12b5) from
; any segment (record scan 2026-10-22), no draft for PUBDEF spellings
; (the CASTTU fnB/fnC/fnD law).
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE'. 350 B even -> no parity pad.
; TASM cell: /ml /t.
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR

; zero-length DGROUP member + group def (the BCC-TU form).
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG26C  SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:SEG26C

; ===== [0x11f6,0x1279) fn@0x11f6 (131 B) =====
T11F6:                                  ; s26:0x11f6
        DB      0B8h,0FFh,0FFh                          ; 0x11f6 armed-mov imm-literal debt (57,0x1dde) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                     ; 0x11f9 45
        push    bp                     ; 0x11fa 55
        mov     bp, sp                 ; 0x11fb 8b ec
        push    ds                     ; 0x11fd 1e
        mov     ds, ax                 ; 0x11fe 8e d8
        mov     ax, 2Eh                ; 0x1200 b8 2e 00 (frame 0x2e)
        call    FAR PTR F_CHKSTK@      ; 0x1203 9a +st3@0x1204
        mov     ax, SEG T11F6BLK       ; 0x1208 b8 +st2 SELF@0x1209 (target
                                        ; (26,0x10dc) = H26HEAD's head 2)
        mov     bx, 0FFFFh             ; 0x120b bb ff ff (st5 -> 0x11e0,
                                        ; TU1137's block anchor)
        call    FAR PTR ___InitExceptBlocks ; 0x120e 9a +st3@0x120f
        mov     word ptr [bp-24h], 6   ; 0x1213 state 6
        push    word ptr [bp+10h]      ; 0x1218 key.hi
        push    word ptr [bp+0Eh]      ; 0x121b key.lo
        push    word ptr [bp+0Ch]      ; 0x121e list.hi
        push    word ptr [bp+0Ah]      ; 0x1221 list.lo
        push    ss                     ; 0x1224
        lea     ax, [bp-12h]           ; 0x1225 &obj
        push    ax                     ; 0x1228
        call    FAR PTR @TextListInit$qnvt1 ; 0x1229 9a +st3@0x122a
        add     sp, 8                  ; 0x122e
        push    dx                     ; 0x1231 r.hi
        push    ax                     ; 0x1232 r.lo
        push    word ptr [bp+8]        ; 0x1233 node.hi
        push    word ptr [bp+6]        ; 0x1236 node.lo
        push    cs                     ; 0x1239 0e (the TU1137 near
                                        ; call form)
        DB 0E8h,0E7h,0FEh              ; 0x123a e8 e7 fe -> 0x1124
                                        ; (TARGET-layout rel16: TU1137's
                                        ; fn@0x1124 - raw per the header)
        add     sp, 0Ch                ; 0x123d
        mov     dx, [bp+8]             ; 0x1240
        mov     ax, [bp+6]             ; 0x1243
        mov     word ptr [bp-24h], 0Eh ; 0x1246 state 0xe
        push    dx                     ; 0x124b
        push    ax                     ; 0x124c
        push    2                      ; 0x124d 6a 02
        push    ss                     ; 0x124f
        lea     ax, [bp-12h]           ; 0x1250
        push    ax                     ; 0x1253
        call    FAR PTR @EntryRelease$qnvus ; 0x1254 9a +st3@0x1255
        add     sp, 6                  ; 0x1259
        mov     word ptr [bp-24h], 6   ; 0x125c state 6
        add     word ptr [bp-16h], 4   ; 0x1261 tally += 4
        adc     word ptr [bp-14h], 0   ; 0x1265
        mov     ax, [bp-30h]           ; 0x1269
        mov     word ptr ss:[0014h], ax ; 0x126c park
        pop     ax                     ; 0x1270
        pop     dx                     ; 0x1271
        lea     sp, [bp-2]             ; 0x1272
        pop     ds                     ; 0x1275
        pop     bp                     ; 0x1276
        dec     bp                     ; 0x1277
        retf                           ; 0x1278 cb

; ===== [0x1279,0x12b5) fn@0x11f6's block (60 B, all raw; the TU1137
; ===== 60-B block twin; TDs DEFER, chains ST5, bytes verbatim)
T11F6BLK LABEL WORD                    ; s26:0x1279
        DB 0FFh,0FFh,000h,000h         ; 0x1279 cell 1 TD-ptr half
        DB 004h,000h,0EEh,0FFh         ; 0x127d
        DB 000h,000h                   ; 0x1281
        DB 0FFh,0FFh,000h,000h         ; 0x1283 cell 2 TD -> seg4:0x294a
        DB 094h,000h,006h,000h         ; 0x1287
        DB 6 dup(000h)                 ; 0x128b
        DB 0FFh,0FFh,000h,000h         ; 0x1291 cell 3 TD -> seg4:0x294a
        DB 0B4h,000h,006h,000h         ; 0x1295
        DB 10 dup(000h)                ; 0x1299
        DB 0D0h,0FFh                   ; 0x12a3 -48
        DB 000h,000h                   ; 0x12a5
        DB 005h,000h                   ; 0x12a7
        DB 000h,000h                   ; 0x12a9
        DB 0FFh,0FFh                   ; 0x12ab chain (st5 -> 0x1279;
                                        ; record @0x12ab spans 4 B)
        DB 006h,000h,005h,000h,004h,000h ; 0x12ad
        DB 0FFh,0FFh                   ; 0x12b3 chain runout (st5 ->
                                        ; 0x1291; cut into the fn's b8)

; ===== [0x12b5,0x1338) fn@0x12b5 (131 B) =====
; (the block's last chain record PTR32 @0x12b3 spans [0x12b3,0x12b7) and
; CUTS INTO this fn's `b8` operand half - the chain-3 overlap law)
T12B5:                                  ; s26:0x12b5
        DB      0B8h,0FFh,0FFh                          ; 0x12b5 armed-mov imm-literal debt (57,0x1dde) RESTORED 001-r1 (image law; record re-filed to the G2 ledger)
        inc     bp                     ; 0x12b8 45
        push    bp                     ; 0x12b9 55
        mov     bp, sp                 ; 0x12ba 8b ec
        push    ds                     ; 0x12bc 1e
        mov     ds, ax                 ; 0x12bd 8e d8
        mov     ax, 2Eh                ; 0x12bf b8 2e 00 (frame 0x2e)
        call    FAR PTR F_CHKSTK@      ; 0x12c2 9a +st3@0x12c3
        mov     ax, SEG T11F6BLK       ; 0x12c7 b8 +st2 SELF@0x12c8 (target
                                        ; (26,0x10dc))
        mov     bx, 0FFFFh             ; 0x12ca bb ff ff (st5 -> 0x129f)
        call    FAR PTR ___InitExceptBlocks ; 0x12cd 9a +st3@0x12ce
        mov     word ptr [bp-24h], 6   ; 0x12d2 state 6
        push    word ptr [bp+10h]      ; 0x12d7 key.hi
        push    word ptr [bp+0Eh]      ; 0x12da key.lo
        push    ss                     ; 0x12dd
        lea     ax, [bp-12h]           ; 0x12de
        push    ax                     ; 0x12e1
        call    FAR PTR @TextListInit$qnvt1 ; 0x12e2 9a +st3@0x12e3
        add     sp, 8                  ; 0x12e7
        push    dx                     ; 0x12ea
        push    ax                     ; 0x12eb
        push    word ptr [bp+0Ch]      ; 0x12ec
        push    word ptr [bp+0Ah]      ; 0x12ef
        push    word ptr [bp+8]        ; 0x12f2
        push    word ptr [bp+6]        ; 0x12f5
        push    cs                     ; 0x12f8
        DB 0E8h,028h,0FEh              ; 0x12f9 e8 28 fe -> 0x1124
                                        ; (TARGET-layout rel16, raw)
        add     sp, 0Ch                ; 0x12fc
        mov     dx, [bp+8]             ; 0x12ff
        mov     ax, [bp+6]             ; 0x1302
        mov     word ptr [bp-24h], 0Eh ; 0x1305 state 0xe
        push    dx                     ; 0x130a
        push    ax                     ; 0x130b
        push    2                      ; 0x130c 6a 02
        push    ss                     ; 0x130e
        lea     ax, [bp-12h]           ; 0x130f
        push    ax                     ; 0x1312
        call    FAR PTR @EntryRelease$qnvus ; 0x1313 9a +st3@0x1314
        add     sp, 6                  ; 0x1318
        mov     word ptr [bp-24h], 6   ; 0x131b state 6
        add     word ptr [bp-16h], 4   ; 0x1320 tally += 4
        adc     word ptr [bp-14h], 0   ; 0x1324
        mov     ax, [bp-30h]           ; 0x1328
        mov     word ptr ss:[0014h], ax ; 0x132b park
        pop     ax                     ; 0x132f
        pop     dx                     ; 0x1330
        lea     sp, [bp-2]             ; 0x1331
        pop     ds                     ; 0x1334
        pop     bp                     ; 0x1335
        dec     bp                     ; 0x1336
        retf                           ; 0x1337 cb

; ===== [0x1338,0x1354) fn@0x12b5's block (28 B, all raw; the T349A64
; ===== block-A twin with the 1400 tail; runout cut at EC1354's start)
T1338BLK LABEL WORD                    ; s26:0x1338
        DB 0FFh,0FFh,000h,000h         ; 0x1338 TD -> seg4:0x2908 DEFER
        DB 004h,000h,0EEh,0FFh         ; 0x133c flags, dtor -18
        DB 10 dup(000h)                ; 0x1340 (cell 2)
        DB 0D0h,0FFh,000h,000h         ; 0x134a -48
        DB 005h,000h,014h,000h         ; 0x134e (the 1400 tail)
        DB 0FFh,0FFh                   ; 0x1352 chain runout (st5 ->
                                        ; 0x1338; cut at 0x1354)

SEG26C  ENDS
        END
