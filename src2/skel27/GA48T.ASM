; GA48T.ASM - the TASM ladder proof module: GA0048's whole ord-27 zone,
; [0x0000,0x025c) = 604 B of MAIN16.DLL seg 27 (gid 0x10d0), authored as
; period TASM (ticket 001-slow-ga0048-ladder, 2026-10-22). Replaces the
; BCC -Vf GA0048.OBJ (550 B) at its S27CUT slot; band 7,586 -> 7,640.
;
; THE LADDER LAW (g1-chain 2026-10-22 M1): the aggregated EH form is
; emitted by NEITHER cached front end (4.52 -Vf/-Vs, BC5.02 -Vs all
; FAIL the 5 checks) - the production path is period TASM. This module
; is the proof: the whole zone, blocks-first, ONE module (no TU split).
;
; STRUCTURE (GA0048.CPP = the derivation record; bytes = the zone hex):
;   [0x0000,0x0048)  72 B  unit-1 MODULE block: three 14-B TD cells
;                          (POINTER -> seg4:0x2908/0x294a x2) + 12-B
;                          tail + three selector chains (PTR32 SELF)
;   [0x0048,0x00de) 150 B  GA0048  MenuEntryInit1
;   [0x00de,0x011a)  60 B  GA011A block (10+14+14+12 cells + 2 chains)
;   [0x011a,0x019d) 131 B  GA011A  MenuEntryInitList1
;   [0x019d,0x01d9)  60 B  GA01D9 block (same 60-B shape)
;   [0x01d9,0x025c) 131 B  GA01D9  MenuEntryInitKey1
;
; FIXUP AUTHORING (the three record classes, per the NE spec table:
; st2=BASE writes the target's SELECTOR, st3=PTR writes offset+selector,
; st5=OFFS writes the target's OFFSET - see the prediction doc):
;   EMITTED (20 records, TASM-directive sites):
;     st2 DGROUP x3   `mov ax, DGROUP`         (the C0DG __GetDGROUP
;                     form; realized precedent: cand ord-1 0x0114 =
;                     st2 t1=DGROUP t2=0 img 0000)
;                     [001-r1: all 3 rows RESTORED to literal b8 ff ff
;                     - image law L9; records re-filed to the G2 ledger]
;     st2 SELF    x3  `mov ax, SEG GA48BLK`    (base fixup -> SEGDEF
;                     SEG27; matches target t1=27 t2=0000 site-class)
;     st3 CRT     x14 `call FAR PTR <ext>`     (F_CHKSTK@ x3 = the M4
;                     real body t2=0x0bc1; ___InitExceptBlocks x3 = the
;                     EXT27A scaffold today, seg55 at the T3 cutover -
;                     the trio lcall role; the seg34 Z-surface x8 =
;                     EntryInit10 x2, EntryQuery x1, EntryRelease x3,
;                     TextListInit x2, stub-farm CRT class until the
;                     app segments land)
;   NOT EMITTABLE (10 records, st5 OFFS = a BCC-codegen-only OMF loc
;     class; NO TASM directive produces it - the ladder limit, doc S4):
;     the 3 chain cells in the module block + 2+2 in the per-fn blocks
;     (0x0036/0x003e/0x0046, 0x0110/0x0118, 0x01cf/0x01d7) and the 3
;     trio `mov bx` cells (0x005e/0x0130/0x01ef). Authored as raw
;     FF FF placeholder bytes = the target's own image bytes; the
;     target's records carry values a loader patch would write over
;     identical file bytes (functionally inert for self offsets).
;   DEFERRED (9 records, st3 -> seg4 TD pool; DT27's cross-seg law):
;     the block TD cells 0x0000/0x000e/0x001c + 0x00de/0x00e8/0x00f6 +
;     0x019d/0x01a7/0x01b5 -> seg4:0x2908/0x294a. No band public exists
;     (ord 4 absent; TDPSTUB parked); verbatim FF FF 00 00 placeholders,
;     convert to `DD FAR PTR @$xt$...` at the full-link cutover.
;
; PUBLICS: the -Vf OBJ's spellings verbatim (work/SKEL27/OBJ/GA0048.OBJ
; PUBDEFs): @MenuEntryInit1$qnvt1t1 / ...List1... / ...Key1... - the
; @-forms stay as spelled (the mangled-name shadows law). EXTRNs: the
; same OBJ's EXTDEF surface verbatim, minus what the aggregated form
; retires (@MenuEntry@0$bctr/$bdtr, @__RefDestructorCount$qv,
; ___ExitExceptBlocks - the blocks ARE the machinery; no ctor/dtor/
; RefCount/Exit-helper calls remain in the zone bytes).
;
; SEGMENT: SEG27 WORD PUBLIC 'CODE' - the -zCSEG27 name the band RSPs
; merge on (ZUM27/DT27 precedent). 604 B even -> no parity pad (the
; 33-pad set unchanged). TASM cell: /ml /t (the DT27 line form).
        .286

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR

; zero-length DGROUP member + group def = the exact form every BCC TU
; contributes (MEI1380B.OBJ segs: _DATA/_BSS len 0); no bytes, no new
; physical, and `mov ax, DGROUP` needs the group symbol in-module.
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD PUBLIC 'CODE'
; MINTS TQ1 (readout 026): @Op27_0000$qnv (cell-start fold base; zero image bytes)
        PUBLIC  @Op27_0000$qnv
@Op27_0000$qnv  LABEL   BYTE
        PUBLIC  @MenuEntryInit1$qnvt1t1
        PUBLIC  @MenuEntryInitList1$qnvt1t1
        PUBLIC  @MenuEntryInitKey1$qnvt1t1
        ASSUME  cs:SEG27

; ===== [0x0000,0x0048) the unit-1 MODULE block (72 B) =====
GA48BLK LABEL WORD                     ; s27:0x0000 (the st2-SELF anchor
                                        ; label - any SEG27 label fixes
                                        ; to the segment base)
; -- cell 1 [0x0000,0x000e): MenuEntryInit1's registration cell
        DB 0FFh,0FFh,000h,000h         ; 0x0000 TD ptr -> seg4:0x2908
                                        ; (st3 DEFER - the class TD)
        DB 004h,000h                   ; 0x0004 flags
        DB 0EEh,0FFh                   ; 0x0006 dtor delta -12
        DB 000h,000h                   ; 0x0008
        DB 000h,000h                   ; 0x000a
        DB 000h,000h                   ; 0x000c
; -- cell 2 [0x000e,0x001c): MenuEntryInitList1's cell
        DB 0FFh,0FFh,000h,000h         ; 0x000e TD ptr -> seg4:0x294a
                                        ; (st3 DEFER - the PTR-TD)
        DB 094h,000h                   ; 0x0012
        DB 006h,000h                   ; 0x0014
        DB 000h,000h                   ; 0x0016
        DB 000h,000h                   ; 0x0018
        DB 000h,000h                   ; 0x001a
; -- cell 3 [0x001c,0x002a): MenuEntryInitKey1's cell
        DB 0FFh,0FFh,000h,000h         ; 0x001c TD ptr -> seg4:0x294a
                                        ; (st3 DEFER - the PTR-TD)
        DB 0B4h,000h                   ; 0x0020
        DB 006h,000h                   ; 0x0022
        DB 000h,000h                   ; 0x0024
        DB 000h,000h                   ; 0x0026
        DB 000h,000h                   ; 0x0028
; -- tail [0x002a,0x0036): the armed-entry anchor target (bx = 0x002a)
        DB 000h,000h                   ; 0x002a
        DB 000h,000h                   ; 0x002c
        DB 0D0h,0FFh                   ; 0x002e -30
        DB 000h,000h                   ; 0x0030
        DB 005h,000h                   ; 0x0032
        DB 000h,000h                   ; 0x0034
; -- chain 1 [0x0036,0x003e): PTR32 SELF -> 0x0000 (st5, not emittable)
        DB 0FFh,0FFh                   ; 0x0036 offset half (-> 0x0000)
        DB 006h,000h                   ; 0x0038
        DB 005h,000h                   ; 0x003a
        DB 004h,000h                   ; 0x003c
; -- chain 2 [0x003e,0x0046): PTR32 SELF -> 0x000e (st5, not emittable)
        DB 0FFh,0FFh                   ; 0x003e offset half (-> 0x000e)
        DB 00Eh,000h                   ; 0x0040
        DB 005h,000h                   ; 0x0042
        DB 004h,000h                   ; 0x0044
; -- chain 3 [0x0046,0x0048): PTR32 SELF -> 0x001c (st5; the record's
;    4-B span runs into the fn's first opcode in the target - a
;    compiler-artifact overlap no directive can reproduce)
        DB 0FFh,0FFh                   ; 0x0046 offset half (-> 0x001c)

; ===== [0x0048,0x00de) GA0048 MenuEntryInit1 (150 B) =====
@MenuEntryInit1$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x0048 armed-mov imm-literal debt (57,0x1e5c) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                     ; 0x004b 45 (the -ml far frame)
        push    bp                     ; 0x004c 55
        mov     bp, sp                 ; 0x004d 8b ec
        push    ds                     ; 0x004f 1e
        mov     ds, ax                 ; 0x0050 8e d8
        mov     ax, 2Eh                ; 0x0052 b8 2e 00 (frame 0x2e)
        call    FAR PTR F_CHKSTK@      ; 0x0055 9a +st3@0x0056
        mov     ax, SEG GA48BLK        ; 0x005a b8 +st2(SELF)@0x005b
        mov     bx, 0FFFFh             ; 0x005d bb ff ff (st5 ->0x002a
                                        ; not emittable; target bytes)
        call    FAR PTR ___InitExceptBlocks ; 0x0060 9a +st3@0x0061
        mov     word ptr [bp-24h], 6   ; 0x0065 state 6
        push    word ptr [bp+0Ch]      ; 0x006a src.hi
        push    word ptr [bp+0Ah]      ; 0x006d src.lo
        push    ss                     ; 0x0070
        lea     ax, [bp-12h]           ; 0x0071 &obj
        push    ax                     ; 0x0074
        call    FAR PTR @EntryInit10$qnvt1 ; 0x0075 9a +st3@0x0076
        add     sp, 8                  ; 0x007a
        mov     word ptr [bp-24h], 0Eh ; 0x007d state 0xe
        push    word ptr [bp+10h]      ; 0x0082 key.hi
        push    word ptr [bp+0Eh]      ; 0x0085 key.lo
        push    ss                     ; 0x0088
        lea     ax, [bp-12h]           ; 0x0089 &obj
        push    ax                     ; 0x008c
        call    FAR PTR @EntryQuery$qnvt1 ; 0x008d 9a +st3@0x008e
        add     sp, 8                  ; 0x0092
        push    dx                     ; 0x0095 r.hi (query result)
        push    ax                     ; 0x0096 r.lo
        push    word ptr [bp+8]        ; 0x0097 node.hi
        push    word ptr [bp+6]        ; 0x009a node.lo
        call    FAR PTR @EntryInit10$qnvt1 ; 0x009d 9a +st3@0x009e
        add     sp, 8                  ; 0x00a2
        mov     dx, word ptr [bp+8]    ; 0x00a5 r = node.hi
        mov     ax, word ptr [bp+6]    ; 0x00a8 r = node.lo
        mov     word ptr [bp-24h], 16h ; 0x00ab state 0x16
        push    dx                     ; 0x00b0 (r preserved)
        push    ax                     ; 0x00b1
        push    2                      ; 0x00b2 6a 02 (flag 2)
        push    ss                     ; 0x00b4
        lea     ax, [bp-12h]           ; 0x00b5 &obj
        push    ax                     ; 0x00b8
        call    FAR PTR @EntryRelease$qnvus ; 0x00b9 9a +st3@0x00ba
        add     sp, 6                  ; 0x00be (3 of 5 words; node
                                        ; pair stays for the return)
        mov     word ptr [bp-24h], 0Eh ; 0x00c1 state 0xe
        add     word ptr [bp-16h], 4   ; 0x00c6 tally += 4 (word pair)
        adc     word ptr [bp-14h], 0   ; 0x00ca
        mov     ax, word ptr [bp-30h]  ; 0x00ce the park value
        mov     word ptr ss:[0014h], ax ; 0x00d1 the inline park (the
                                        ; aggregated form's exit law -
                                        ; NO ___ExitExceptBlocks call)
        pop     ax                     ; 0x00d5
        pop     dx                     ; 0x00d6
        lea     sp, [bp-2]             ; 0x00d7
        pop     ds                     ; 0x00da
        pop     bp                     ; 0x00db
        dec     bp                     ; 0x00dc
        retf                          ; 0x00dd cb

; ===== [0x00de,0x011a) the GA011A block (60 B) =====
GA11ABLK LABEL WORD                   ; s27:0x00de
        DB 0FFh,0FFh,000h,000h         ; 0x00de TD ptr -> seg4:0x2908
        DB 004h,000h,0EEh,0FFh         ; 0x00e2
        DB 000h,000h                   ; 0x00e6
        DB 0FFh,0FFh,000h,000h         ; 0x00e8 TD ptr -> seg4:0x294a
        DB 094h,000h                   ; 0x00ec
        DB 006h,000h                   ; 0x00ee
        DB 6 dup(000h)                 ; 0x00f0
        DB 0FFh,0FFh,000h,000h         ; 0x00f6 TD ptr -> seg4:0x294a
        DB 0B4h,000h                   ; 0x00fa
        DB 006h,000h                   ; 0x00fc
        DB 6 dup(000h)                 ; 0x00fe
        DB 4 dup(000h)                 ; 0x0104 tail
        DB 0D0h,0FFh                   ; 0x0108 -30
        DB 000h,000h                   ; 0x010a
        DB 005h,000h                   ; 0x010c
        DB 000h,000h                   ; 0x010e
        DB 0FFh,0FFh                   ; 0x0110 chain1 (st5 ->0x00de)
        DB 006h,000h                   ; 0x0112
        DB 005h,000h                   ; 0x0114
        DB 004h,000h                   ; 0x0116
        DB 0FFh,0FFh                   ; 0x0118 chain2 (st5 ->0x00f6;
                                        ; record spans into the fn)

; ===== [0x011a,0x019d) GA011A MenuEntryInitList1 (131 B) =====
@MenuEntryInitList1$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x011a armed-mov imm-literal debt (57,0x1e5c) RESTORED 001-r1 (image law; record re-filed to the G2 ledger)
        inc     bp                     ; 0x011d
        push    bp                     ; 0x011e
        mov     bp, sp                 ; 0x011f
        push    ds                     ; 0x0121
        mov     ds, ax                 ; 0x0122
        mov     ax, 2Eh                ; 0x0124
        call    FAR PTR F_CHKSTK@      ; 0x0127 9a +st3@0x0128
        mov     ax, SEG GA48BLK        ; 0x012c b8 +st2@0x012d
        mov     bx, 0FFFFh             ; 0x012f bb ff ff (st5 ->0x0104)
        call    FAR PTR ___InitExceptBlocks ; 0x0132 9a +st3@0x0133
        mov     word ptr [bp-24h], 6   ; 0x0137 state 6
        push    word ptr [bp+10h]      ; 0x013c key.hi (HOISTED pair -
                                        ; stays on the stack below
                                        ; TextListInit's cleanup)
        push    word ptr [bp+0Eh]      ; 0x013f key.lo
        push    word ptr [bp+0Ch]      ; 0x0142 list.hi
        push    word ptr [bp+0Ah]      ; 0x0145 list.lo
        push    ss                     ; 0x0148
        lea     ax, [bp-12h]           ; 0x0149 &obj
        push    ax                     ; 0x014c
        call    FAR PTR @TextListInit$qnvt1 ; 0x014d 9a +st3@0x014e
        add     sp, 8                  ; 0x0152 (4 real words only)
        push    dx                     ; 0x0155 r.hi
        push    ax                     ; 0x0156 r.lo
        push    word ptr [bp+8]        ; 0x0157 node.hi
        push    word ptr [bp+6]        ; 0x015a node.lo
        push    cs                     ; 0x015d 0e (the intra-TU near
                                        ; call form: cs pushed, GA0048
                                        ; pops it with dec bp/retf)
        call    NEAR PTR @MenuEntryInit1$qnvt1t1 ; 0x015e e8 e7 fe
        add     sp, 0Ch                ; 0x0161 (6 words: node + r +
                                        ; the hoisted key pair)
        mov     dx, word ptr [bp+8]    ; 0x0164 r = node.hi
        mov     ax, word ptr [bp+6]    ; 0x0167 r = node.lo
        mov     word ptr [bp-24h], 0Eh ; 0x016a state 0xe
        push    dx                     ; 0x016f
        push    ax                     ; 0x0170
        push    2                      ; 0x0171
        push    ss                     ; 0x0173
        lea     ax, [bp-12h]           ; 0x0174
        push    ax                     ; 0x0177
        call    FAR PTR @EntryRelease$qnvus ; 0x0178 9a +st3@0x0179
        add     sp, 6                  ; 0x017d
        mov     word ptr [bp-24h], 6   ; 0x0180 state 6
        add     word ptr [bp-16h], 4   ; 0x0185 tally += 4
        adc     word ptr [bp-14h], 0   ; 0x0189
        mov     ax, word ptr [bp-30h]  ; 0x018d
        mov     word ptr ss:[0014h], ax ; 0x0190 park
        pop     ax                     ; 0x0194
        pop     dx                     ; 0x0195
        lea     sp, [bp-2]             ; 0x0196
        pop     ds                     ; 0x0199
        pop     bp                     ; 0x019a
        dec     bp                     ; 0x019b
        retf                          ; 0x019c

; ===== [0x019d,0x01d9) the GA01D9 block (60 B) =====
GA1D9BLK LABEL WORD                   ; s27:0x019d
        DB 0FFh,0FFh,000h,000h         ; 0x019d TD ptr -> seg4:0x2908
        DB 004h,000h,0EEh,0FFh         ; 0x01a1
        DB 000h,000h                   ; 0x01a5
        DB 0FFh,0FFh,000h,000h         ; 0x01a7 TD ptr -> seg4:0x294a
        DB 094h,000h                   ; 0x01ab
        DB 006h,000h                   ; 0x01ad
        DB 6 dup(000h)                 ; 0x01af
        DB 0FFh,0FFh,000h,000h         ; 0x01b5 TD ptr -> seg4:0x294a
        DB 0B4h,000h                   ; 0x01b9
        DB 006h,000h                   ; 0x01bb
        DB 6 dup(000h)                 ; 0x01bd
        DB 4 dup(000h)                 ; 0x01c3 tail
        DB 0D0h,0FFh                   ; 0x01c7 -30
        DB 000h,000h                   ; 0x01c9
        DB 005h,000h                   ; 0x01cb
        DB 000h,000h                   ; 0x01cd
        DB 0FFh,0FFh                   ; 0x01cf chain1 (st5 ->0x019d)
        DB 006h,000h                   ; 0x01d1
        DB 005h,000h                   ; 0x01d3
        DB 004h,000h                   ; 0x01d5
        DB 0FFh,0FFh                   ; 0x01d7 chain2 (st5 ->0x01b5)

; ===== [0x01d9,0x025c) GA01D9 MenuEntryInitKey1 (131 B) =====
@MenuEntryInitKey1$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x01d9 armed-mov imm-literal debt (57,0x1e5c) RESTORED 001-r1 (image law; record re-filed to the G2 ledger)
        inc     bp                     ; 0x01dc
        push    bp                     ; 0x01dd
        mov     bp, sp                 ; 0x01de
        push    ds                     ; 0x01e0
        mov     ds, ax                 ; 0x01e1
        mov     ax, 2Eh                ; 0x01e3
        call    FAR PTR F_CHKSTK@      ; 0x01e6 9a +st3@0x01e7
        mov     ax, SEG GA48BLK        ; 0x01eb b8 +st2@0x01ec
        mov     bx, 0FFFFh             ; 0x01ee bb ff ff (st5 ->0x01c3)
        call    FAR PTR ___InitExceptBlocks ; 0x01f1 9a +st3@0x01f2
        mov     word ptr [bp-24h], 6   ; 0x01f6 state 6
        push    word ptr [bp+10h]      ; 0x01fb key.hi (the SAME value
                                        ; as the middle slot - the
                                        ; key-alias variant)
        push    word ptr [bp+0Eh]      ; 0x01fe key.lo
        push    ss                     ; 0x0201
        lea     ax, [bp-12h]           ; 0x0202 &obj
        push    ax                     ; 0x0205
        call    FAR PTR @TextListInit$qnvt1 ; 0x0206 9a +st3@0x0207
        add     sp, 8                  ; 0x020b (all 4 words cleaned)
        push    dx                     ; 0x020e r.hi
        push    ax                     ; 0x020f r.lo
        push    word ptr [bp+0Ch]      ; 0x0210 arg2.hi (the dead
                                        ; middle slot pushed verbatim
                                        ; as MenuEntryInit1's key pair)
        push    word ptr [bp+0Ah]      ; 0x0213 arg2.lo
        push    word ptr [bp+8]        ; 0x0216 node.hi
        push    word ptr [bp+6]        ; 0x0219 node.lo
        push    cs                     ; 0x021c
        call    NEAR PTR @MenuEntryInit1$qnvt1t1 ; 0x021d e8 28 fe
        add     sp, 0Ch                ; 0x0220
        mov     dx, word ptr [bp+8]    ; 0x0223 r = node.hi
        mov     ax, word ptr [bp+6]    ; 0x0226 r = node.lo
        mov     word ptr [bp-24h], 0Eh ; 0x0229 state 0xe
        push    dx                     ; 0x022e
        push    ax                     ; 0x022f
        push    2                      ; 0x0230
        push    ss                     ; 0x0232
        lea     ax, [bp-12h]           ; 0x0233
        push    ax                     ; 0x0236
        call    FAR PTR @EntryRelease$qnvus ; 0x0237 9a +st3@0x0238
        add     sp, 6                  ; 0x023c
        mov     word ptr [bp-24h], 6   ; 0x023f state 6
        add     word ptr [bp-16h], 4   ; 0x0244 tally += 4
        adc     word ptr [bp-14h], 0   ; 0x0248
        mov     ax, word ptr [bp-30h]  ; 0x024c
        mov     word ptr ss:[0014h], ax ; 0x024f park
        pop     ax                     ; 0x0253
        pop     dx                     ; 0x0254
        lea     sp, [bp-2]             ; 0x0255
        pop     ds                     ; 0x0258
        pop     bp                     ; 0x0259
        dec     bp                     ; 0x025a
        retf                          ; 0x025b cb - the zone ends
                                        ; at 0x025c (GA025C's slot)

SEG27   ENDS
        END
