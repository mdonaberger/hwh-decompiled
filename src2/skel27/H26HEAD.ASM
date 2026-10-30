; H26HEAD.ASM - the ord-26 TD-head cluster cell: [0x10c0,0x1138) = 120 B
; of MAIN16.DLL seg 26 (gid 0x10c8), authored as period TASM (ticket
; 003-task-ord26-ladder, org run 20261022-1030, session 12). G2-side:
; ord-26 has no positional correctness yet (cand SEG26C is parked
; content at offset 0); this cell stages for the post-G1 window.
;
; STRUCTURE (bytes = the zone hex, capstone + record walk 2026-10-22):
;   [0x10c0,0x10dc)  28 B  head 1: seven dword slots (6 armed: -> seg26
;                          fns 0x1012/0x0349/0x03ca/0x0432/0x05c4 + seg7:
;                          0x03ae; slot 0x10c4 inert zeros). Registrants:
;                          TU-1 fns at 0x2a9/0x372 (ladder-batch2 §0).
;   [0x10dc,0x1124)  72 B  head 2: the GA48T-class module head (three
;                          14-B TD cells -> seg4:0x2908/0x294a/0x294a,
;                          12-B tail D0FF form, chains 0x1112/0x111a +
;                          the 2-B chain3 runout 0x1122). THE head the
;                          0x1137-zone TU registers (its registrant fn
;                          starts 0x1124, INSIDE this zone's tail).
;   [0x1124,0x1138)  20 B  the 0x1137-zone TU fn's registering prologue
;                          head (mov ax,DGROUP; frame 0x2e; chkstk; the
;                          b8 of `mov ax, SEG head2` at 0x1136 + the
;                          imm16 low half at 0x1137). The imm16 HIGH half
;                          (0x1138) is the seam: the TU-(d) cell owns it
;                          (ZUM27 seam-stub law).
;
; FIXUP AUTHORING (target zone = 15 records, site-for-site):
;   EMITTED (2 records):
;     st2 DGROUP x1   `mov ax, DGROUP` @0x1125 (the C0DG form; TLINK
;                     writes its own DGROUP value over the target's
;                     FF FF - the known 1-cell loader residual, the
;                     GA48T 3-cell class at 0x49/0x11b/0x1da).
;                     [001-r1: row RESTORED to literal b8 ff ff - image
;                     law L9; the record re-filed to the G2 ledger]
;     st3 CRT    x1   `call FAR PTR F_CHKSTK@` @0x1132 (1,0x4106 - the
;                     M4 real body, H_CHKSTK.OBJ).
;   DEFER-RAW (9 records, verbatim FF FF 00 00 = target image bytes):
;     head 1's 6 far-pointer slots (no band publics exist - TU-1 fns
;     0x1012/0x349/0x3ca/0x432/0x5c4 + seg7:0x3ae unauthored) + head 2's
;     3 TD-pool cells (seg4:0x2908/0x294a x2 - TDPSTUB parked, the
;     GA48T DEFER law; convert to `DD FAR PTR @$xt$...` at full link).
;   ST5-DEBT (3 records, chains 0x1112/0x111a/0x1122 - the M3 law: no
;     TASM directive emits st5; raw FF FF placeholders, target file
;     bytes are the placeholder values).
;   SEAM-DEBT (1 record, 0x1137 st2 SELF -> head2): the record's 2-B
;     patch [0x1137,0x1139) straddles the zone end; no split module can
;     own both halves. Raw B8 FF (the b8 + imm16 low half); when TU-(d)
;     lands, its first byte (0x1138 = the imm16 high half) completes the
;     instruction and the record rides that module. Record-debt ledger.
;
; PUBLICS: none (head tables are data; head 2's registrant lives in the
; next TU; the H26BLK label stays module-local - any SEG26C label fixes
; to the segment base, the GA48T anchor law).
;
; SEGMENT: SEG26C WORD PUBLIC 'CODE' - merges with EC1354.OBJ's -zCSEG26C
; physical (the SEG26PAD slot group, S27CUT-A/B.RSP line 4). 120 B even
; -> no parity pad. TASM cell: /ml /t (the DT27 line form).
        .286

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @Op26_1012$qnv:FAR   ; fixpar2 demand
        EXTRN   T349:FAR   ; fixpar2 demand
        EXTRN   T3CA:FAR   ; fixpar2 demand
        EXTRN   T432:FAR   ; fixpar2 demand
        EXTRN   T5C4:FAR   ; fixpar2 demand

; zero-length DGROUP member + group def = the exact form every BCC TU
; contributes (GA48T/GC0CDAT precedent); `mov ax, DGROUP` needs the
; group symbol in-module.
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG26C

; ===== [0x10c0,0x10dc) head 1: seven dword slots (28 B) =====
H26HD1  LABEL WORD                     ; s26:0x10c0 (anchor label)
; MINTS TQ2Ledger16 (readout 027): @Op26_10c0$qnv - additive home at
; the standing row start (zero image bytes).
        PUBLIC  @Op26_10c0$qnv
@Op26_10c0$qnv:
        DD      FAR PTR @Op26_1012$qnv                  ; 0x10c0 -> (26,0x1012) st3 EMITTED (fixpar2)
        DB 4 dup(000h)                 ; 0x10c4 inert slot (no record)
        DD      FAR PTR T349                            ; 0x10c8 -> (26,0x0349) EMITTED (fixpar2)
        DD      FAR PTR T3CA                            ; 0x10cc -> (26,0x03ca) EMITTED (fixpar2)
        DD      FAR PTR T432                            ; 0x10d0 -> (26,0x0432) EMITTED (fixpar2)
        DB 0FFh,0FFh,000h,000h         ; 0x10d4 -> (7,0x03ae)  DEFER
        DD      FAR PTR T5C4                            ; 0x10d8 -> (26,0x05c4) EMITTED (fixpar2)

; ===== [0x10dc,0x1124) head 2: the GA48T-class module head (72 B) =====
H26BLK  LABEL WORD                     ; s26:0x10dc
; -- cell 1 [0x10dc,0x10ea)
        DB 0FFh,0FFh,000h,000h         ; 0x10dc TD -> seg4:0x2908 DEFER
        DB 004h,000h                   ; 0x10e0 flags
        DB 0EEh,0FFh                   ; 0x10e2 dtor delta -18
        DB 6 dup(000h)                 ; 0x10e4
; -- cell 2 [0x10ea,0x10f8)
        DB 0FFh,0FFh,000h,000h         ; 0x10ea TD -> seg4:0x294a DEFER
        DB 094h,000h                   ; 0x10ee
        DB 006h,000h                   ; 0x10f0
        DB 6 dup(000h)                 ; 0x10f2
; -- cell 3 [0x10f8,0x1106)
        DB 0FFh,0FFh,000h,000h         ; 0x10f8 TD -> seg4:0x294a DEFER
        DB 0B4h,000h                   ; 0x10fc
        DB 006h,000h                   ; 0x10fe
        DB 6 dup(000h)                 ; 0x1100
; -- tail [0x1106,0x1112)
        DB 4 dup(000h)                 ; 0x1106
        DB 0D0h,0FFh                   ; 0x110a -48
        DB 000h,000h                   ; 0x110c
        DB 005h,000h                   ; 0x110e
        DB 000h,000h                   ; 0x1110
; -- chain 1 [0x1112,0x111a) (st5 -> head2; M3 debt, raw)
        DB 0FFh,0FFh                   ; 0x1112
        DB 006h,000h                   ; 0x1114
        DB 005h,000h                   ; 0x1116
        DB 004h,000h                   ; 0x1118
; -- chain 2 [0x111a,0x1122) (st5 -> cell 2; M3 debt, raw)
        DB 0FFh,0FFh                   ; 0x111a
        DB 00Eh,000h                   ; 0x111c
        DB 005h,000h                   ; 0x111e
        DB 004h,000h                   ; 0x1120
; -- chain 3 runout [0x1122,0x1124) (st5 -> cell 3; the record's slot is
;    cut at the zone boundary exactly like GA48T's chain 3 at 0x0046)
        DB 0FFh,0FFh                   ; 0x1122

; ===== [0x1124,0x1138) the 0x1137-zone TU fn's registering head (20 B)
; ===== (prologue instructions; the fn's body continues in TU-(d)'s cell)
        DB      0B8h,0FFh,0FFh                          ; 0x1124 armed-mov imm-literal debt (57,0x1dde) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                     ; 0x1127 45 (the -ml far frame)
        push    bp                     ; 0x1128 55
        mov     bp, sp                 ; 0x1129 8b ec
        push    ds                     ; 0x112b 1e
        mov     ds, ax                 ; 0x112c 8e d8
        mov     ax, 2Eh                ; 0x112e b8 2e 00 (frame 0x2e)
        call    FAR PTR F_CHKSTK@      ; 0x1131 9a +st3@0x1132 (1,0x4106)
        DB      0B8h                   ; 0x1136 `mov ax, SEG H26BLK`'s
                                        ; opcode half - the st2 SELF
                                        ; record @0x1137 straddles the
                                        ; seam [0x1137,0x1139): raw
                                        ; bytes, record to TU-(d)/debt
        DB      0FFh                   ; 0x1137 the imm16 low half (the
                                        ; high half = 0x1138, TU-(d)'s
                                        ; first byte)

SEG26C  ENDS
        END
