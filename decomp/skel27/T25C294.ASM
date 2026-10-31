; T25C294.ASM - the MAIN16 ord-39 first cell: the fn @0x025c (the
; engine-API dispatch member), [0x025c,0x0294) = 56 B of MAIN16.DLL
; seg 39 (gid 0x1130, 1,964 B), authored as period TASM (ticket
; 003-task-g2-queue-census, org run 20261022-1753, session 19). G2-side:
; WIRED 20261022 (ticket 006-task-megawire; the wiring plan below is
; APPLIED).
;
; THE PICK (why this segment opened G2, measured 2026-10-22): ord 39 is
; the SMALLEST open P1 row in the queue (1,964 B; the "2 authored C++
; defs - prove the app-code byte-reproduction rate" row; atlas 7:
; auth/unlock_launcher.cpp + util/module_utility.cpp). Single-binary:
; HH16 ord 39 is a genuine 2,879-B variant (83.08%), no share - census
; from scratch, this session's. DGROUP dependency: 11 ord-57 records
; (the armed-mov class) + raw DS literals ([0x4f58]/[0x4f0c] API-table
; les's, [0x5088] flag, the push 0x2944 wall-2 literal) - the dg57
; block-38 BSS-tail + block-6 wall-2 surfaces.
;
; STRUCTURE (bytes = zone hex, capstone + record walk 2026-10-22):
;   [0x025c,0x0294)  56 B fn @0x025c - the -Vf armed-entry form:
;       `b8 ff ff` (mov ax, 0ffffh; the armed DGROUP load, st2 site
;       @0x025d) + 1E member frame (45 55 8b ec 1e 8e d8), then the
;       @Op1_4106 call, the 5-word push train, the API-table les's
;       ([0x4f58], [0x4f0c] - block-38 raw DS), the es:[bx+400h] far
;       dispatch, the [0x5088] flag clear, pop ds / -V bracket / retf.
;   Segment shape (census): 11 fns, fnB 1,661 + head data run 72 B
;   ([0x0000,0x0048): seg-4 TD-pool POINTERs x7 + self PTR32 vtable
;   class) + inter-fn runs 231 B (3-B armed-mov seams at the e8-called
;   entries 0x0048/0x025c/0x05a8/0x0703) = 1,964 exactly. 99 records:
;   by-t1 {1:13, 4:11, 7:11, 29:1, 34:14, 38:8, 39:25, 42:1, 55:4,
;   57:11}. Six e8 edges (closure spans fns 2/3/8/9/10/11).
;
; FIXUP AUTHORING (target zone = 2 records):
;   EMITTED (1): st3 @0x0269 -> (1,0x4106) - `call FAR PTR @Op1_4106`.
;   IMM-LITERAL (1): st2 OFFSET -> (57,0x2944) @0x025d - the armed
;       `mov ax` (b8 ff ff rendered raw; re-binds at G2 cutover).
;   RAW LITERALS (no records, target-exact): push 02944h @0x026e (the
;       wall-2 DGROUP literal), les [004F58h] @0x0273, les [004F0Ch]
;       @0x027f, mov byte [005088h],0 @0x028b - the raw-DS class, no
;       SS prefix (this fn LOADS ds at entry - the 1E law; the 2E-class
;       fns use 36 ss: overrides instead, cf. T3C2FD64).
;
; PUBLICS at wiring (parked convention - the line lands at the wiring
; window, NOT in this file): FN025C (far entries from other segments;
; the 25 t1=39 records across the binary name the real consumers at
; the reverse scan). Near caller: 0x04a6 e8 -> 0x025c (fn 8's cell).
;
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; RSP slot
; in the ord-39 group in target-offset order (this is the segment's
; 4th contribution: [0x0000..0x0048) head-data cell + fns 1-3 cells,
; then this, then fns 5-11). Providers demanded: @Op1_4106$qnv (EXT1
; scaffold; pushed-arg shape at the site: 0 words).
; 56 B even -> no parity pad. TASM cell: /ml /t.
;
; === SESSION-20 ADDENDUM (ticket 003-task-ord39, 2026-10-22) ===
; The segment CLOSED this session: the remaining 1,908 B landed as 15
; sibling DB-verbatim cells (T000048/T0480DE/T0DE11A/T11A19D/T19D1D9/
; T1D925C/T294307/T307360/T360454/T454576/T5765A8/T5A86CD/T6CD703/
; T703790/T7907AC - span-pair names, e.g. T25C294 = [0x025c,0x0294)).
; Under the session-19 TASM-truth law (cells gate ONLY by obj_gate.py;
; emulator-only gating is dead) THIS file's body is now DB-verbatim -
; identical bytes/labels/EXTRN, the session-19 mnemonic rendering
; retired. Documentation above stands; bytes unchanged (obj_gate ASM
; mode gated 0 vs [0x025c,0x0294), quoted in the lane readout + doc).
        .286

        EXTRN   @Op1_4106$qnv:FAR

; wiring 20261022 (ticket 006-task-megawire): the proven far-consumer
; entry (the doc §4.3 wiring PUBLIC; the binary's (39,*) reverse scan
; proves 0x025c; near caller 0x04a6 is in-segment); zero bytes
        PUBLIC  FN025C

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN025C:
        DB 0B8h, 0FFh, 0FFh                     ; 0x025c mov ax, 0ffffh
                                                ; (armed; st2@0x025d
                                                ; imm-literal debt
                                                ; (57,0x2944), G2 rebind)
        DB 045h                                 ; 0x025f inc bp
        DB 055h                                 ; 0x0260 push bp
        DB 08Bh, 0ECh                           ; 0x0261 mov bp, sp
        DB 01Eh                                 ; 0x0263 push ds
        DB 08Eh, 0D8h                           ; 0x0264 mov ds, ax
        DB 033h, 0C0h                           ; 0x0266 xor ax, ax
        CALL    FAR PTR @Op1_4106$qnv           ; 0x0268 9a +st3@0x0269
                                                ; -> (1,0x4106) EMITTED
        DB 01Eh                                 ; 0x026d push ds
        DB 068h, 044h, 029h                     ; 0x026e push 02944h
                                                ; (wall-2 raw literal)
        DB 06Ah, 003h                           ; 0x0271 push 3
        DB 0C4h, 01Eh, 058h, 04Fh               ; 0x0273 les bx, [004F58h]
                                                ; (block-38 raw DS)
        DB 026h, 0FFh, 077h, 014h               ; 0x0277 push es:[bx+14h]
        DB 026h, 0FFh, 077h, 012h               ; 0x027b push es:[bx+12h]
        DB 0C4h, 01Eh, 00Ch, 04Fh               ; 0x027f les bx, [004F0Ch]
        DB 026h, 0FFh, 09Fh, 000h, 004h         ; 0x0283 lcall es:[bx+400h]
                                                ; (the far dispatch slot)
        DB 083h, 0C4h, 00Ah                     ; 0x0288 add sp, 0Ah
        DB 0C6h, 006h, 088h, 050h, 000h         ; 0x028b mov byte
                                                ; [005088h], 0 (flag clear,
                                                ; raw DS)
        DB 01Fh                                 ; 0x0290 pop ds
        DB 05Dh                                 ; 0x0291 pop bp
        DB 04Dh                                 ; 0x0292 dec bp (-V tail)
        DB 0CBh                                 ; 0x0293 retf

SEG39C  ENDS
        END
