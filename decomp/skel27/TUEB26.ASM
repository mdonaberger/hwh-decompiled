; TUEB26.ASM - the ord-26 TU-EB ladder cell: fn@0x25c + fn09's block
; cluster + fn09 = MAIN16.DLL seg 26 (gid 0x10c8) spans [0x025c,0x0349)
; and [0x0a64,0x0fd3), authored as period TASM (ticket 003-task-ord26-tus,
; org run 20261022-1217, session 13). G2-side: ord-26 has no positional
; correctness yet (cand SEG26C is parked content at offset 0); this cell
; parks beside H26HEAD/CASTTU, UNWIRED (lane 002 owns the wiring window).
;
; TU-EB = {fn@0x25c, fn09} by the near-call closure (ladder-batch2 §6
; errata): 0x0f1a `push cs; call 0x025c` (fn09 -> fn03/ThingRefNew4) is
; the same-TU near-call edge. The two spans are DISJOINT in the target
; (the fns at 0x349/0x3ca/0x432/0x5c4/0x6c5 + the unarmed run between
; are NOT in the closure) - this ONE module authors both spans
; back-to-back; the cutover interleave is the link-order problem, not
; this file's. NOTE for the next TU-1 window: the fn at 0x349 registers
; head 1 (sel site 0x372 -> (26,0x10c0), flags 0x0402) like fn@0x25c;
; whether it joins TU-EB or stands alone is UNPROVEN (no near-call
; edge) - left out per the errata, flagged in the readout.
;
; STRUCTURE (bytes = the zone hex, capstone + record walk 2026-10-22;
; draft = src2/skel27/probe/EB0B10V3.CPP + src2/app/EB0B10.CPP):
;   [0x025c,0x0349) 237 B  fn03 (the draft's ThingRefNew4 - the creator
;                          fn09's DynRefArray arm calls near): frame 8,
;                          FarAlloc(0x36), PoseInit7 head-1 vt stamp,
;                          2x TextListInit + 2x EntryAdopt, tally inc.
;                          Registers head 1 (0x10c0) via the vt-sel
;                          RECORD @0x2a9 - see DEBT-LITERAL below.
;   [0x0a64,0x0b10) 172 B  fn09's SEVEN-cell block cluster (the draft's
;                          "EH ladder 6 of the draft header + 1"): cells
;                          0xa64(10B)/0xa6e/0xa7c/0xa8a -> seg4:0x2908,
;                          0xa98 -> (26,0xfd3), 0xaa6 -> (26,0xff6) (the
;                          unarmed-gap class TDs, IN-SEG), 0xab4 ->
;                          seg4:0x298c; 4-B anchor 0xac2; tail; NINE
;                          chain slots (6 armed -> cells 1/3/4/5/6/7 +
;                          3 inert 0x1e/0x2e/0x3e deltas) with the 9th
;                          armed chain CUT to its 2-B offset half at
;                          0xb0e (the GA48T chain-3 law).
;   [0x0b10,0x0fd3) 1219 B fn09 @CacheLoad (the segment's biggest fn):
;                          armed trio (head = THIS module's block, bx =
;                          0xac2), EH ladder 6 {6,0xe,0x16,0x26,0x36,
;                          0x46,0x2e,0x1e,0x3e}, the resource-reader
;                          loop, the two new-expression arms (fn03 near
;                          + GA025C far), the gCache tail
;                          ([0x4f58]/[0x4f5a] DGROUP literals).
;
; FIXUP AUTHORING (target zone = 56 records: EB-a 9 + cluster 13 + fn09
; 34; batch2 §1 rows re-walked 2026-10-22):
;   EMITTED (41):
;     st2 DGROUP x2  `mov ax, DGROUP` @0x25d/@0xb11 (the C0DG
;                    loader-residual class, GA48T law).
;     st2 SELF   x1  `mov ax, SEG EB0BLK` @0xb25 -> target (26,0x0000).
;                    THE TARGET DATUM SAYS OFFSET 0 = the unit-1 head,
;                    NOT this cluster: fn09's trio registers the module
;                    head at s26:0x0000 (the trio TU's head) while its
;                    block cluster lives at 0xa64 - head registration
;                    crosses module files by class (batch2 §0). The
;                    emitted record parks EB0BLK's offset; the datum
;                    delta rides the G2 record-debt ledger (the CASTTU
;                    st2-SELF law).
;     st3 CRT   x38  fn09's far surface + EB-a's: F_CHKSTK@ x2
;                    (1,0x4106), ___InitExceptBlocks x1 (55,0), seg34
;                    x16: @TextListInit$qnvt1 x6 (0xe42), @EntryAdopt$
;                    qnvt1 x2 (0x10a6), @EntryQuery$qnvt1 x2 (0x1486),
;                    @EntryRelease$qnvus x4 (0xf3c), @EntryAddCh$qnvt1us
;                    x2 (0x11fd - NEW binding name, no prior render);
;                    seg1 x8 (beyond F_CHKSTK@ x2 above):
;                    @FarAlloc$qus x3 (0x402a), @FarAllocW$qus x2
;                    (0x4080 - NEW), @FarFree$qnvt1 x2 (0x3f8a),
;                    @RecCtor$qnvt1ululult1 x1 (0x47eb - NEW, the
;                    EB0B10V1 free-fn spelling); seg2: @RecSeek$
;                    qnvt1t1usus (0xec1), @RecRead$qnusust1ululululul
;                    (0xbde), @RecFind$qnususululul (0x1165) - NEW (the
;                    resource-file reader family); seg7:
;                    @PoseInit7$qnvt1ususus (0x25c - LIVE EXT27 public),
;                    @CachePut$qnvt1 (0x35c - NEW); seg29: @Warn29$qnvt1
;                    (0x1963 - LIVE EXT27 public; the EB0B10 draft's
;                    MsgSend29 is the same target, the GD10A4 spelling
;                    stands); seg51: @RecIsEmpty$qnvt1 (0x442 - NEW);
;                    seg27: @PoseCreate$qnvt1usus (0x25c - LIVE band
;                    public, GA025C.OBJ); seg55: @ObjDrop$qnvus (0x30b -
;                    the CASTTU spelling, stub rides the wiring window);
;                    seg26 in-seg: @ThingRefAdd$qnvt1 (0x19ee) +
;                    @ThingStrCopy$qnvt1t1ul (0x1a0e) - CASTTU's fnB/fnC
;                    stubs; THEIR PUBLICS must be added to CASTTU.ASM at
;                    the wiring window (L19EE/L1A0E labels go PUBLIC
;                    under these spellings) - documented wiring step 0b,
;                    readout.
;   DEBT (15):
;     DEFER-RAW x7  cluster TDs: 4x seg4:0x2908 + seg4:0x298c (TDPSTUB
;                   parked, GA48T law) + 2x (26,0xfd3)/(26,0xff6) in-seg
;                   TD data living in the UNAUTHORED unarmed gap - the
;                   same `DD FAR PTR @$xt$...` cutover class, verbatim
;                   FF FF 00 00.
;     ST5-RAW   x6  cluster chains 0xace/0xad6/0xade/0xaee/0xafe/0xb0e
;                   (M3 law: no TASM directive emits st5; raw DB, target
;                   file bytes are the placeholder values).
;     ST5-IMM   x1  the trio `mov bx, 0AC2h`... rendered as the raw
;                   imm16 form `DB 0BBh,0FFh,0FFh` @0xb27 -> (26,0xac2)
;                   (the GA48T 0x5d law: the record site is the
;                   instruction's immediate half; the bytes are the
;                   target's own).
;     LITERAL   x1  EB-a's vt-sel half @0x2a9 -> (26,0x10c0) flags
;                   0x0402 (additive): the `mov word ptr es:[bx+2], 0`
;                   instruction renders the exact bytes, the record
;                   retires at the G2 cutover (the GC0CDAT vt-selector
;                   law). The offset half is the literal 0x10c8 @0x2ab.
;
; ENCODING LAWS (.386 module, the CASTTU/GC0CDAT class): USE16 explicit;
; 66-prefix forms + 0f-8x long jcc render exactly; cbw (98) vs cwde
; (66 98) spelled per byte; push imm16 real (68 iw) only where BCC used
; it (0x1dec/0xd2/0xd1 - all >7Fh, TASM-native); the near call
; `push cs; call NEAR PTR EB25C` = the intra-TU law.
;
; PUBLICS: @CacheLoad$qnvt1ul (fn09 - ord 29's far consumer at 14a8
; binds it; the draft-derived PUBDEF spelling, no prior render exists,
; G2 binding name). fn@0x25c/trio/TUd fns: no far consumers anywhere in
; the binary (record scan 2026-10-22) - their publics wait on their
; drafts (the CASTTU fnB/fnC/fnD law).
;
; SEGMENT: SEG26C WORD USE16 PUBLIC 'CODE' (merges with EC1354's
; -zCSEG26C physical, head-first, beside H26HEAD/CASTTU). 237 + 1219 =
; 1456 B even -> no parity pad. TASM cell: /ml /t.
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarAllocW$qus:FAR
        EXTRN   @FarFree$qnvt1:FAR
        EXTRN   @PoseInit7$qnvt1ususus:FAR
        EXTRN   @PoseCreate$qnvt1usus:FAR
        EXTRN   @TextListInit$qnvt1:FAR
        EXTRN   @EntryAdopt$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @EntryAddCh$qnvt1us:FAR
        EXTRN   @RecSeek$qnvt1t1usus:FAR
        EXTRN   @RecRead$qnusust1ululululul:FAR
        EXTRN   @RecFind$qnususululul:FAR
        EXTRN   @RecCtor$qnvt1ululult1:FAR
        EXTRN   @RecIsEmpty$qnvt1:FAR
        EXTRN   @CachePut$qnvt1:FAR
        EXTRN   @Warn29$qnvt1:FAR
        EXTRN   @ObjDrop$qnvus:FAR
        EXTRN   @ThingRefAdd$qnvt1:FAR
        EXTRN   @ThingStrCopy$qnvt1t1ul:FAR

; zero-length DGROUP member + group def (the BCC-TU form).
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG26C  SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @CacheLoad$qnvt1ul
        ASSUME  cs:SEG26C

; ===== [0x025c,0x0349) fn03 - the draft's ThingRefNew4 (237 B) =====
EB25C:                                  ; s26:0x25c
        mov     ax, DGROUP             ; 0x025c b8 +st2(DGROUP)@0x025d
        inc     bp                     ; 0x025f 45 (the -ml far frame)
        push    bp                     ; 0x0260 55
        mov     bp, sp                 ; 0x0261 8b ec
        push    ds                     ; 0x0263 1e
        mov     ds, ax                 ; 0x0264 8e d8
        mov     ax, 8                  ; 0x0266 b8 08 00 (frame 8)
        call    FAR PTR F_CHKSTK@      ; 0x0269 9a +st3@0x026a
        cmp     dword ptr [bp+6], 0    ; 0x026e 66 83 7e 06 00
        jne     EB28B                  ; 0x0273 75 16
        push    36h                    ; 0x0275 6a 36
        call    FAR PTR @FarAlloc$qus  ; 0x0277 9a +st3@0x0278
        add     sp, 2                  ; 0x027c 83 c4 02
        mov     [bp+8], dx             ; 0x027f 89 56 08
        mov     [bp+6], ax             ; 0x0282 89 46 06
        or      ax, dx                 ; 0x0285 0b c2
        je      EB336                  ; 0x0287 0f 84 ab 00 (long je)
EB28B:
        push    -1                     ; 0x028b 6a ff
        push    2                      ; 0x028d 6a 02
        push    1                      ; 0x028f 6a 01
        push    word ptr [bp+0Ah]      ; 0x0291 ff 76 0a
        push    word ptr [bp+8]        ; 0x0294 ff 76 08
        push    word ptr [bp+6]        ; 0x0297 ff 76 06
        call    FAR PTR @PoseInit7$qnvt1ususus ; 0x029a 9a +st3@0x029b
        add     sp, 0Ch                ; 0x029f 83 c4 0c
        les     bx, [bp+6]             ; 0x02a2 c4 5e 06
        mov     word ptr es:[bx+2], 0  ; 0x02a5 26 c7 47 02 00 00 (sel
                                        ; half - the (26,0x10c0) head-1
                                        ; RECORD @0x02a9: DEBT-LITERAL,
                                        ; GC0CDAT law)
        mov     word ptr es:[bx], 10C8h ; 0x02ab 26 c7 07 c8 10 (the
                                        ; offset half, plain literal)
        push    dword ptr 0            ; 0x02b0 66 6a 00
        mov     ax, [bp+6]             ; 0x02b3 8b 46 06
        add     ax, 16h                ; 0x02b6 05 16 00
        push    word ptr [bp+8]        ; 0x02b9 ff 76 08
        push    ax                     ; 0x02bc 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x02bd 9a +st3@0x02be
        add     sp, 8                  ; 0x02c2 83 c4 08
        push    dword ptr 0            ; 0x02c5 66 6a 00
        mov     ax, [bp+6]             ; 0x02c8 8b 46 06
        add     ax, 26h                ; 0x02cb 05 26 00
        push    word ptr [bp+8]        ; 0x02ce ff 76 08
        push    ax                     ; 0x02d1 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x02d2 9a +st3@0x02d3
        add     sp, 8                  ; 0x02d7 83 c4 08
        les     bx, [bp+6]             ; 0x02da c4 5e 06
        mov     word ptr es:[bx+6], 0Eh ; 0x02dd 26 c7 47 06 0e 00
        les     bx, [bp+6]             ; 0x02e3 c4 5e 06
        mov     word ptr es:[bx+8], 0Dh ; 0x02e6 26 c7 47 08 0d 00
        mov     eax, dword ptr [bp+0Ch] ; 0x02ec 66 8b 46 0c
        mov     dword ptr [bp-6], eax  ; 0x02f0 66 89 46 fa
        les     bx, [bp-6]             ; 0x02f4 c4 5e fa
        push    word ptr es:[bx+0Ah]   ; 0x02f7 26 ff 77 0a
        push    word ptr es:[bx+8]     ; 0x02fb 26 ff 77 08
        mov     ax, [bp+6]             ; 0x02ff 8b 46 06
        add     ax, 16h                ; 0x0302 05 16 00
        push    word ptr [bp+8]        ; 0x0305 ff 76 08
        push    ax                     ; 0x0308 50
        call    FAR PTR @EntryAdopt$qnvt1 ; 0x0309 9a +st3@0x030a
        add     sp, 8                  ; 0x030e 83 c4 08
        mov     eax, dword ptr [bp+10h] ; 0x0311 66 8b 46 10
        mov     dword ptr [bp-0Ah], eax ; 0x0315 66 89 46 f6
        les     bx, [bp-0Ah]           ; 0x0319 c4 5e f6
        push    word ptr es:[bx+0Ah]   ; 0x031c 26 ff 77 0a
        push    word ptr es:[bx+8]     ; 0x0320 26 ff 77 08
        mov     ax, [bp+6]             ; 0x0324 8b 46 06
        add     ax, 26h                ; 0x0327 05 26 00
        push    word ptr [bp+8]        ; 0x032a ff 76 08
        push    ax                     ; 0x032d 50
        call    FAR PTR @EntryAdopt$qnvt1 ; 0x032e 9a +st3@0x032f
        add     sp, 8                  ; 0x0333 83 c4 08
EB336:
        inc     dword ptr ss:[0010h]   ; 0x0336 66 36 ff 06 10 00 (the
                                        ; gInstCount tally anchor)
        mov     dx, [bp+8]             ; 0x033c 8b 56 08
        mov     ax, [bp+6]             ; 0x033f 8b 46 06
        lea     sp, [bp-2]             ; 0x0342 8d 66 fe
        pop     ds                     ; 0x0345 1f
        pop     bp                     ; 0x0346 5d
        dec     bp                     ; 0x0347 4d
        retf                           ; 0x0348 cb

; ===== [0x0a64,0x0b10) fn09's seven-cell block cluster (172 B, all raw)
; ===== (cell records DEFER-RAW; chains ST5-RAW; byte-verbatim)
EB0BLK  LABEL WORD                     ; s26:0xa64 (the st2-SELF anchor
                                        ; label - the TARGET's trio datum
                                        ; is (26,0x0000); see header)
; -- cell 1 [0x0a64,0x0a6e) 10 B
        DB 0FFh,0FFh,000h,000h         ; 0x0a64 TD -> seg4:0x2908 DEFER
        DB 004h,000h                   ; 0x0a68 flags
        DB 0EEh,0FFh                   ; 0x0a6a dtor delta -18
        DB 000h,000h                   ; 0x0a6c
; -- cell 2 [0x0a6e,0x0a7c) 14 B
        DB 0FFh,0FFh,000h,000h         ; 0x0a6e TD -> seg4:0x2908 DEFER
        DB 004h,000h                   ; 0x0a72
        DB 0DEh,0FFh                   ; 0x0a74 -34
        DB 6 dup(000h)                 ; 0x0a76
; -- cell 3 [0x0a7c,0x0a8a) 14 B
        DB 0FFh,0FFh,000h,000h         ; 0x0a7c TD -> seg4:0x2908 DEFER
        DB 004h,000h                   ; 0x0a80
        DB 0CEh,0FFh                   ; 0x0a82 -50
        DB 6 dup(000h)                 ; 0x0a84
; -- cell 4 [0x0a8a,0x0a98) 14 B
        DB 0FFh,0FFh,000h,000h         ; 0x0a8a TD -> seg4:0x2908 DEFER
        DB 004h,000h                   ; 0x0a8e
        DB 0BEh,0FFh                   ; 0x0a90 -66
        DB 6 dup(000h)                 ; 0x0a94
; -- cell 5 [0x0a98,0x0aa6) 14 B (TD = the unarmed-gap class TD)
        DB 0FFh,0FFh,000h,000h         ; 0x0a98 TD -> (26,0x0fd3) DEFER
        DB 087h,020h                   ; 0x0a9c flags 0x2087
        DB 0BAh,0FFh                   ; 0x0a9e -70
        DB 6 dup(000h)                 ; 0x0aa0
; -- cell 6 [0x0aa6,0x0ab4) 14 B
        DB 0FFh,0FFh,000h,000h         ; 0x0aa6 TD -> (26,0x0ff6) DEFER
        DB 087h,020h                   ; 0x0aaa flags 0x2087
        DB 0B6h,0FFh                   ; 0x0aac -74
        DB 6 dup(000h)                 ; 0x0aae
; -- cell 7 [0x0ab4,0x0ac2) 14 B
        DB 0FFh,0FFh,000h,000h         ; 0x0ab4 TD -> seg4:0x298c DEFER
        DB 08Fh,040h                   ; 0x0ab8 flags 0x408f
        DB 0B2h,0FFh                   ; 0x0aba -78
        DB 6 dup(000h)                 ; 0x0abc
; -- anchor [0x0ac2,0x0ac6) + tail [0x0ac6,0x0ace)
        DB 4 dup(000h)                 ; 0x0ac2 the anchor (the trio's bx)
        DB 094h,0FFh                   ; 0x0ac6 -108
        DB 000h,000h                   ; 0x0ac8
        DB 005h,000h                   ; 0x0aca
        DB 000h,000h                   ; 0x0acc
; -- chain 1 [0x0ace,0x0ad6) (st5 -> cell 1; M3 debt, raw)
        DB 0FFh,0FFh,006h,000h,005h,000h,008h,000h
; -- chain 2 [0x0ad6,0x0ade) (st5 -> cell 3; raw)
        DB 0FFh,0FFh,006h,000h,005h,000h,008h,000h
; -- chain 3 [0x0ade,0x0ae6) (st5 -> cell 4; raw; 4th word 00 00)
        DB 0FFh,0FFh,006h,000h,005h,000h,000h,000h
; -- inert slot [0x0ae6,0x0aee) (delta 0x1e, no record)
        DB 0FFh,0FFh,01Eh,000h,005h,000h,008h,000h
; -- chain 4 [0x0aee,0x0af6) (st5 -> cell 5; raw; 4th word 00 00)
        DB 0FFh,0FFh,006h,000h,005h,000h,000h,000h
; -- inert slot [0x0af6,0x0afe) (delta 0x2e, no record)
        DB 0FFh,0FFh,02Eh,000h,005h,000h,008h,000h
; -- chain 5 [0x0afe,0x0b06) (st5 -> cell 6; raw; 4th word 00 00)
        DB 0FFh,0FFh,006h,000h,005h,000h,000h,000h
; -- inert slot [0x0b06,0x0b0e) (delta 0x3e, no record)
        DB 0FFh,0FFh,03Eh,000h,005h,000h,008h,000h
; -- chain 6 runout [0x0b0e,0x0b10) (st5 -> cell 7; the record slot is
;    cut at the cluster end exactly like GA48T's chain 3 at 0x0046)
        DB 0FFh,0FFh

; ===== [0x0b10,0x0fd3) fn09 @CacheLoad (1219 B) =====
@CacheLoad$qnvt1ul:
        mov     ax, DGROUP             ; 0x0b10 b8 +st2(DGROUP)@0x0b11
        inc     bp                     ; 0x0b13 45
        push    bp                     ; 0x0b14 55
        mov     bp, sp                 ; 0x0b15 8b ec
        push    ds                     ; 0x0b17 1e
        mov     ds, ax                 ; 0x0b18 8e d8
        mov     ax, 0D4h               ; 0x0b1a b8 d4 00 (frame 0xd4)
        call    FAR PTR F_CHKSTK@      ; 0x0b1d 9a +st3@0x0b1e
        push    si                     ; 0x0b22 56
        push    di                     ; 0x0b23 57
        mov     ax, SEG EB0BLK         ; 0x0b24 b8 +st2(SELF)@0x0b25
        DB      0BBh,0FFh,0FFh         ; 0x0b27 mov bx, imm16 - st5 ->
                                        ; (26,0x0ac2); M3 debt, raw
        call    FAR PTR ___InitExceptBlocks ; 0x0b2a 9a +st3@0x0b2b
        mov     word ptr [bp-60h], 6   ; 0x0b2f c7 46 a0 06 00 (state 6)
        push    dword ptr 0            ; 0x0b34 66 6a 00
        push    ss                     ; 0x0b37 16
        lea     ax, [bp-12h]           ; 0x0b38 8d 46 ee (&l1)
        push    ax                     ; 0x0b3b 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x0b3c 9a +st3@0x0b3d
        add     sp, 8                  ; 0x0b41 83 c4 08
        push    dword ptr 0            ; 0x0b44 66 6a 00
        push    ss                     ; 0x0b47 16
        lea     ax, [bp-22h]           ; 0x0b48 8d 46 de (&l2)
        push    ax                     ; 0x0b4b 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x0b4c 9a +st3@0x0b4d
        add     sp, 8                  ; 0x0b51 83 c4 08
        mov     byte ptr [bp-6Dh], 0   ; 0x0b54 c6 46 93 00 (wrapped=0)
        mov     dword ptr [bp-72h], 0  ; 0x0b58 66 c7 46 8e 00000000
        les     bx, ds:[04F50h]        ; 0x0b60 c4 1e 50 4f (SceneRec,
                                        ; the DGROUP-literal law, no
                                        ; fixup - the raw-literal class)
        mov     eax, dword ptr es:[bx+66h] ; 0x0b64 66 26 8b 47 66
        mov     dword ptr [bp-82h], eax ; 0x0b69 66 89 86 7e ff (handle)
        mov     dword ptr [bp-86h], 0  ; 0x0b6e 66 c7 86 7a ff 00000000
                                        ; (flags = 0)
        push    ss                     ; 0x0b77 16
        lea     ax, [bp-7Ah]           ; 0x0b78 8d 86 7a ff (&hi)
        push    ax                     ; 0x0b7b 50
        push    ss                     ; 0x0b7c 16
        lea     ax, [bp-76h]           ; 0x0b7d 8d 46 8a (&pos)
        push    ax                     ; 0x0b80 50
        push    word ptr [bp-80h]      ; 0x0b81 ff 76 80 (handle.lo)
        push    word ptr [bp-82h]      ; 0x0b84 ff b6 7e ff (handle.hi)
        call    FAR PTR @RecSeek$qnvt1t1usus ; 0x0b88 9a +st3@0x0b89
        add     sp, 0Ch                ; 0x0b8d 83 c4 0c
        mov     eax, dword ptr [bp-76h] ; 0x0b90 66 8b 46 8a
        cmp     eax, dword ptr [bp-7Ah] ; 0x0b94 66 3b 46 86
        jne     EBBA0                  ; 0x0b98 75 06
        or      dword ptr [bp-86h], 2  ; 0x0b9a 66 83 8e 7a ff 02
EBBA0:
        mov     eax, dword ptr [bp-76h] ; 0x0ba0 66 8b 46 8a
        add     eax, 1Eh               ; 0x0ba4 66 83 c0 1e
        cmp     eax, dword ptr [bp-7Ah] ; 0x0ba8 66 3b 46 86
        jg      EBBC4                  ; 0x0bac 7f 16
        mov     byte ptr [bp-6Dh], 1   ; 0x0bae c6 46 93 01 (wrapped=1)
        or      dword ptr [bp-86h], 1  ; 0x0bb2 66 83 8e 7a ff 01
        mov     eax, dword ptr [bp-76h] ; 0x0bb8 66 8b 46 8a
        add     eax, 1Dh               ; 0x0bbc 66 83 c0 1d
        mov     dword ptr [bp-7Ah], eax ; 0x0bc0 66 89 46 86
EBBC4:
        push    dword ptr 0            ; 0x0bc4 66 6a 00
        push    dword ptr 0            ; 0x0bc7 66 6a 00
        push    dword ptr 0            ; 0x0bca 66 6a 00
        push    dword ptr [bp-7Ah]     ; 0x0bcd 66 ff 76 86 (hi)
        push    dword ptr [bp-76h]     ; 0x0bd1 66 ff 76 8a (pos)
        push    ss                     ; 0x0bd5 16
        lea     ax, [bp-0B4h]          ; 0x0bd6 8d 86 4c ff (&rec)
        push    ax                     ; 0x0bda 50
        push    word ptr [bp-80h]      ; 0x0bdb ff 76 80
        push    word ptr [bp-82h]      ; 0x0bde ff b6 7e ff
        call    FAR PTR @RecRead$qnusust1ululululul ; 0x0be1 9a
                                        ; +st3@0x0be2
        add     sp, 1Ch                ; 0x0be7 83 c4 1c
        xor     si, si                 ; 0x0bea 33 f6
        mov     byte ptr [bp-6Eh], 0   ; 0x0bec c6 46 92 00 (done=0)
        jmp     EBE5C                  ; 0x0bf0 e9 69 02 (near, the loop
                                        ; head)
EBBF3:
        mov     al, byte ptr [bp+si-0B4h] ; 0x0bf3 8a 82 4c ff
        cbw                            ; 0x0bf7 98 (al -> ax)
        cmp     ax, 0FFFAh             ; 0x0bf8 3d fa ff
        jne     EBE37                  ; 0x0bfb 0f 85 38 02 (long jne)
        push    dword ptr 0            ; 0x0bff 66 6a 00
        push    dword ptr -1           ; 0x0c02 66 6a ff
        movsx   eax, si                ; 0x0c05 66 0f bf c6
        add     eax, dword ptr [bp-76h] ; 0x0c09 66 03 46 8a
        push    eax                    ; 0x0c0d 66 50
        push    word ptr [bp-80h]      ; 0x0c0f ff 76 80
        push    word ptr [bp-82h]      ; 0x0c12 ff b6 7e ff
        call    FAR PTR @RecFind$qnususululul ; 0x0c16 9a +st3@0x0c17
        add     sp, 10h                ; 0x0c1b 83 c4 10
        mov     [bp-70h], dx           ; 0x0c1e 89 56 90 (found.hi)
        mov     [bp-72h], ax           ; 0x0c21 89 46 8e (found.lo)
        cmp     dword ptr [bp-72h], 0  ; 0x0c24 66 83 7e 8e 00
        je      EBE29                  ; 0x0c29 0f 84 fc 01 (long je)
        les     bx, [bp-72h]           ; 0x0c2d c4 5e 8e
        cmp     dword ptr es:[bx+4], 11h ; 0x0c30 66 26 83 7f 04 11
        jne     EBE1D                  ; 0x0c36 0f 85 e3 01 (long jne)
        push    word ptr [bp-70h]      ; 0x0c3a ff 76 90
        push    word ptr [bp-72h]      ; 0x0c3d ff 76 8e
        les     bx, [bp-72h]           ; 0x0c40 c4 5e 8e
        les     bx, es:[bx]            ; 0x0c43 26 c4 1f
        call    dword ptr es:[bx+10h]  ; 0x0c46 26 ff 5f 10 (size vcall)
        add     sp, 4                  ; 0x0c4a 83 c4 04
        mov     di, ax                 ; 0x0c4d 8b f8
        lea     ax, [di+1]             ; 0x0c4f 8d 45 01
        push    ax                     ; 0x0c52 50
        call    FAR PTR @FarAllocW$qus ; 0x0c53 9a +st3@0x0c54
        add     sp, 2                  ; 0x0c58 83 c4 02
        mov     [bp-7Ch], dx           ; 0x0c5b 89 56 84 (buf.hi)
        mov     [bp-7Eh], ax           ; 0x0c5e 89 46 82 (buf.lo)
        cmp     dword ptr [bp-7Eh], 0  ; 0x0c61 66 83 7e 82 00
        je      EBD4F                  ; 0x0c66 0f 84 e5 00 (long je)
        mov     word ptr [bp-0D6h], 0  ; 0x0c6a c7 86 2a ff 00 00
        mov     word ptr [bp-0D4h], 0  ; 0x0c70 c7 86 2c ff 00 00
        mov     word ptr [bp-0D2h], 0  ; 0x0c76 c7 86 2e ff 00 00
        mov     word ptr [bp-0D0h], 0FFFFh ; 0x0c7c c7 86 30 ff
        mov     word ptr [bp-0CEh], 0FFFFh ; 0x0c82 c7 86 32 ff
        mov     word ptr [bp-0CCh], 0FFFFh ; 0x0c88 c7 86 34 ff
        mov     word ptr [bp-0CAh], 0  ; 0x0c8e c7 86 36 ff 00 00
        mov     word ptr [bp-0C8h], 9  ; 0x0c94 c7 86 38 ff 09 00
        mov     word ptr [bp-0C6h], 0  ; 0x0c9a c7 86 3a ff 00 00
        mov     word ptr [bp-0C4h], 0  ; 0x0ca0 c7 86 3c ff 00 00
        mov     word ptr [bp-0C2h], 0  ; 0x0ca6 c7 86 3e ff 00 00
        mov     word ptr [bp-0C0h], 0  ; 0x0cac c7 86 40 ff 00 00
        mov     word ptr [bp-0BAh], 0FFFFh ; 0x0cb2 c7 86 46 ff
        mov     word ptr [bp-0B6h], 1  ; 0x0cb8 c7 86 4a ff 01 00
        mov     word ptr [bp-0BCh], 0FFFFh ; 0x0cbe c7 86 44 ff
        mov     word ptr [bp-0B8h], 1  ; 0x0cc4 c7 86 48 ff 01 00
        mov     word ptr [bp-0BEh], 0  ; 0x0cca c7 86 42 ff 00 00
        push    dword ptr 0            ; 0x0cd0 66 6a 00
        push    dword ptr 0            ; 0x0cd3 66 6a 00
        push    dword ptr 0            ; 0x0cd6 66 6a 00
        push    word ptr [bp-7Ch]      ; 0x0cd9 ff 76 84 (buf.hi)
        push    word ptr [bp-7Eh]      ; 0x0cdc ff 76 82 (buf.lo)
        lea     ax, [bp-0D6h]          ; 0x0cdf 8d 86 2a ff (&r34 -
                                        ; register cells, the draft's
                                        ; dx:ax + cx=0x22 staging)
        mov     dx, ss                 ; 0x0ce3 8c d2
        mov     cx, 22h                ; 0x0ce5 b9 22 00
        call    FAR PTR @RecCtor$qnvt1ululult1 ; 0x0ce8 9a +st3@0x0ce9
        push    word ptr [bp-70h]      ; 0x0ced ff 76 90 (the assign
        push    word ptr [bp-72h]      ; 0x0cf0 ff 76 8e  vcall's args)
        les     bx, [bp-72h]           ; 0x0cf3 c4 5e 8e
        les     bx, es:[bx]            ; 0x0cf6 26 c4 1f
        call    dword ptr es:[bx+14h]  ; 0x0cf9 26 ff 5f 14 (assign
        add     sp, 36h                ; 0x0cfd 83 c4 36  vcall; BOTH
                                        ; calls' cleanup combined)
        mov     eax, dword ptr [bp-7Eh] ; 0x0d00 66 8b 46 82
        mov     dword ptr [bp-92h], eax ; 0x0d04 66 89 86 6e ff
        mov     word ptr [bp-60h], 0Eh ; 0x0d09 c7 46 a0 0e 00 (state e)
        push    word ptr [bp-90h]      ; 0x0d0e ff 76 70 (a1.hi)
        push    word ptr [bp-92h]      ; 0x0d12 ff b6 6e ff (a1.lo)
        push    ss                     ; 0x0d16 16
        lea     ax, [bp-32h]           ; 0x0d17 8d 46 ce (&tmp32)
        push    ax                     ; 0x0d1a 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x0d1b 9a +st3@0x0d1c
        add     sp, 8                  ; 0x0d20 83 c4 08
        mov     [bp-94h], dx           ; 0x0d23 89 96 6c ff (q1.hi)
        mov     [bp-96h], ax           ; 0x0d27 89 86 6a ff (q1.lo)
        push    word ptr [bp-94h]      ; 0x0d2b ff b6 6c ff
        push    word ptr [bp-96h]      ; 0x0d2f ff b6 6a ff
        push    ss                     ; 0x0d33 16
        lea     ax, [bp-12h]           ; 0x0d34 8d 46 ee (&l1)
        push    ax                     ; 0x0d37 50
        call    FAR PTR @EntryQuery$qnvt1 ; 0x0d38 9a +st3@0x0d39
        add     sp, 8                  ; 0x0d3d 83 c4 08
        push    2                      ; 0x0d40 6a 02
        push    ss                     ; 0x0d42 16
        lea     ax, [bp-32h]           ; 0x0d43 8d 46 ce
        push    ax                     ; 0x0d46 50
        call    FAR PTR @EntryRelease$qnvus ; 0x0d47 9a +st3@0x0d48
        add     sp, 6                  ; 0x0d4c 83 c4 06
EBD4F:
        cmp     dword ptr [bp-7Eh], 0  ; 0x0d4f 66 83 7e 82 00
        je      EBD6C                  ; 0x0d54 74 16
        push    word ptr [bp-7Ch]      ; 0x0d56 ff 76 84
        push    word ptr [bp-7Eh]      ; 0x0d59 ff 76 82
        call    FAR PTR @FarFree$qnvt1 ; 0x0d5c 9a +st3@0x0d5d
        add     sp, 4                  ; 0x0d61 83 c4 04
        mov     dword ptr [bp-7Eh], 0  ; 0x0d64 66 c7 46 82 00000000
EBD6C:
        push    word ptr [bp-70h]      ; 0x0d6c ff 76 90
        push    word ptr [bp-72h]      ; 0x0d6f ff 76 8e
        call    FAR PTR @ThingRefAdd$qnvt1 ; 0x0d71 9a +st3@0x0d72
                                        ; (the in-seg fn20/0x19ee far)
        add     sp, 4                  ; 0x0d77 83 c4 04
        mov     di, ax                 ; 0x0d7a 8b f8
        lea     ax, [di+1]             ; 0x0d7c 8d 45 01
        push    ax                     ; 0x0d7f 50
        call    FAR PTR @FarAllocW$qus ; 0x0d80 9a +st3@0x0d81
        add     sp, 2                  ; 0x0d85 83 c4 02
        mov     [bp-7Ch], dx           ; 0x0d88 89 56 84
        mov     [bp-7Eh], ax           ; 0x0d8b 89 46 82
        cmp     dword ptr [bp-7Eh], 0  ; 0x0d8e 66 83 7e 82 00
        je      EBDFE                  ; 0x0d93 74 69
        movsx   eax, di                ; 0x0d95 66 0f bf c7
        push    eax                    ; 0x0d99 66 50
        push    word ptr [bp-7Ch]      ; 0x0d9b ff 76 84
        push    word ptr [bp-7Eh]      ; 0x0d9e ff 76 82
        push    word ptr [bp-70h]      ; 0x0da1 ff 76 90
        push    word ptr [bp-72h]      ; 0x0da4 ff 76 8e
        call    FAR PTR @ThingStrCopy$qnvt1t1ul ; 0x0da7 9a
                                        ; +st3@0x0da8 (in-seg fn21)
        add     sp, 0Ch                ; 0x0dac 83 c4 0c
        mov     eax, dword ptr [bp-7Eh] ; 0x0daf 66 8b 46 82
        mov     dword ptr [bp-8Ah], eax ; 0x0db3 66 89 86 76 ff
        mov     word ptr [bp-60h], 16h ; 0x0db8 c7 46 a0 16 00 (state
                                        ; 0x16)
        push    word ptr [bp-88h]      ; 0x0dbd ff b6 78 ff (a2.hi)
        push    word ptr [bp-8Ah]      ; 0x0dc1 ff b6 76 ff (a2.lo)
        push    ss                     ; 0x0dc5 16
        lea     ax, [bp-42h]           ; 0x0dc6 8d 46 be (&tmp42)
        push    ax                     ; 0x0dc9 50
        call    FAR PTR @TextListInit$qnvt1 ; 0x0dca 9a +st3@0x0dcb
        add     sp, 8                  ; 0x0dcf 83 c4 08
        mov     [bp-8Ch], dx           ; 0x0dd2 89 96 74 ff (q2.hi)
        mov     [bp-8Eh], ax           ; 0x0dd6 89 86 72 ff (q2.lo)
        push    word ptr [bp-8Ch]      ; 0x0dda ff b6 74 ff
        push    word ptr [bp-8Eh]      ; 0x0dde ff b6 72 ff
        push    ss                     ; 0x0de2 16
        lea     ax, [bp-22h]           ; 0x0de3 8d 46 de (&l2)
        push    ax                     ; 0x0de6 50
        call    FAR PTR @EntryQuery$qnvt1 ; 0x0de7 9a +st3@0x0de8
        add     sp, 8                  ; 0x0dec 83 c4 08
        push    2                      ; 0x0def 6a 02
        push    ss                     ; 0x0df1 16
        lea     ax, [bp-42h]           ; 0x0df2 8d 46 be
        push    ax                     ; 0x0df5 50
        call    FAR PTR @EntryRelease$qnvus ; 0x0df6 9a +st3@0x0df7
        add     sp, 6                  ; 0x0dfb 83 c4 06
EBDFE:
        cmp     dword ptr [bp-7Eh], 0  ; 0x0dfe 66 83 7e 82 00
        je      EBE1B                  ; 0x0e03 74 16
        push    word ptr [bp-7Ch]      ; 0x0e05 ff 76 84
        push    word ptr [bp-7Eh]      ; 0x0e08 ff 76 82
        call    FAR PTR @FarFree$qnvt1 ; 0x0e0a 9a +st3@0x0e0b
        add     sp, 4                  ; 0x0e10 83 c4 04
        mov     dword ptr [bp-7Eh], 0  ; 0x0e13 66 c7 46 82 00000000
EBE1B:
        jmp     EBE27                  ; 0x0e1b eb 0a
EBE1D:
        or      dword ptr [bp-86h], 4  ; 0x0e1d 66 83 8e 7a ff 04
        mov     byte ptr [bp-6Eh], 1   ; 0x0e23 c6 46 92 01 (done=1)
EBE27:
        jmp     EBE35                  ; 0x0e27 eb 0c
EBE29:
        push    ds                     ; 0x0e29 1e (the DGROUP-array law)
        push    1DECh                  ; 0x0e2a 68 ec 1d (EB_MSGDEC)
        call    FAR PTR @Warn29$qnvt1  ; 0x0e2d 9a +st3@0x0e2e
        add     sp, 4                  ; 0x0e32 83 c4 04
EBE35:
        jmp     EBE5B                  ; 0x0e35 eb 24
EBE37:
        mov     al, byte ptr [bp+si-0B4h] ; 0x0e37 8a 82 4c ff
        push    ax                     ; 0x0e3b 50
        push    ss                     ; 0x0e3c 16
        lea     ax, [bp-22h]           ; 0x0e3d 8d 46 de
        push    ax                     ; 0x0e40 50
        call    FAR PTR @EntryAddCh$qnvt1us ; 0x0e41 9a +st3@0x0e42
                                        ; ((34,0x11fd) x2 - the NEW
                                        ; binding-name pair)
        add     sp, 6                  ; 0x0e46 83 c4 06
        mov     al, byte ptr [bp+si-0B4h] ; 0x0e49 8a 82 4c ff
        push    ax                     ; 0x0e4d 50
        push    ss                     ; 0x0e4e 16
        lea     ax, [bp-12h]           ; 0x0e4f 8d 46 ee
        push    ax                     ; 0x0e52 50
        call    FAR PTR @EntryAddCh$qnvt1us ; 0x0e53 9a +st3@0x0e54
        add     sp, 6                  ; 0x0e58 83 c4 06
EBE5B:
        inc     si                     ; 0x0e5b 46
EBE5C:
        cmp     byte ptr [bp-6Eh], 0   ; 0x0e5c 80 7e 92 00
        jne     EBE84                  ; 0x0e60 75 22
        cmp     si, 1Eh                ; 0x0e62 83 fe 1e
        jge     EBE84                  ; 0x0e65 7d 1d
        cmp     byte ptr [bp+si-0B4h], 0 ; 0x0e67 80 ba 4c ff 00
        je      EBE84                  ; 0x0e6c 74 16
        mov     al, byte ptr [bp+si-0B4h] ; 0x0e6e 8a 82 4c ff
        cbw                            ; 0x0e72 98
        cmp     ax, 0Dh                ; 0x0e73 3d 0d 00
        je      EBE84                  ; 0x0e76 74 0c
        mov     al, byte ptr [bp+si-0B4h] ; 0x0e78 8a 82 4c ff
        cbw                            ; 0x0e7c 98
        cmp     ax, 0Ah                ; 0x0e7d 3d 0a 00
        jne     EBBF3                  ; 0x0e80 0f 85 6f fd (long jne,
                                        ; closes the loop)
EBE84:
        push    ss                     ; 0x0e84 16
        lea     ax, [bp-22h]           ; 0x0e85 8d 46 de
        push    ax                     ; 0x0e88 50
        call    FAR PTR @RecIsEmpty$qnvt1 ; 0x0e89 9a +st3@0x0e8a
        add     sp, 4                  ; 0x0e8e 83 c4 04
        or      al, al                 ; 0x0e91 0a c0
        jne     EBE9B                  ; 0x0e93 75 06
        or      dword ptr [bp-86h], 8  ; 0x0e95 66 83 8e 7a ff 08
EBE9B:
        cmp     dword ptr [bp-86h], 0  ; 0x0e9b 66 83 be 7a ff 00
        je      EBEE8                  ; 0x0ea1 74 45
        push    26h                    ; 0x0ea3 6a 26
        call    FAR PTR @FarAlloc$qus  ; 0x0ea5 9a +st3@0x0ea6
        add     sp, 2                  ; 0x0eaa 83 c4 02
        mov     [bp-44h], dx           ; 0x0ead 89 56 bc (cell.hi)
        mov     [bp-46h], ax           ; 0x0eb0 89 46 ba (cell.lo)
        or      ax, dx                 ; 0x0eb3 0b c2
        je      EBEE0                  ; 0x0eb5 74 29
        mov     word ptr [bp-60h], 26h ; 0x0eb7 c7 46 a0 26 00 (state
                                        ; 0x26)
        push    dword ptr [bp-86h]     ; 0x0ebc 66 ff 86 7a ff (flags)
        push    0D2h                   ; 0x0ec1 68 d2 00 (imm16 real)
        push    word ptr [bp-44h]      ; 0x0ec4 ff 76 bc
        push    word ptr [bp-46h]      ; 0x0ec7 ff 76 ba
        call    FAR PTR @PoseCreate$qnvt1usus ; 0x0eca 9a +st3@0x0ecb
                                        ; (GA025C - the seg-27 band ctor)
        add     sp, 0Ah                ; 0x0ecf 83 c4 0a
        sub     dword ptr ss:[0010h], 7 ; 0x0ed2 66 36 83 2e 10 00 07
        mov     word ptr [bp-60h], 1Eh ; 0x0ed9 c7 46 a0 1e 00 (state
                                        ; 0x1e)
        jmp     EBEE0                  ; 0x0ede eb 00
EBEE0:
        mov     dx, [bp-44h]           ; 0x0ee0 8b 56 bc
        mov     ax, [bp-46h]           ; 0x0ee3 8b 46 ba
        jmp     EBF34                  ; 0x0ee6 eb 4c
EBEE8:
        push    36h                    ; 0x0ee8 6a 36
        call    FAR PTR @FarAlloc$qus  ; 0x0eea 9a +st3@0x0eeb
        add     sp, 2                  ; 0x0eef 83 c4 02
        mov     [bp-48h], dx           ; 0x0ef2 89 56 b8 (cell2.hi)
        mov     [bp-4Ah], ax           ; 0x0ef5 89 46 b6 (cell2.lo)
        or      ax, dx                 ; 0x0ef8 0b c2
        je      EBF2E                  ; 0x0efa 74 32
        mov     word ptr [bp-60h], 36h ; 0x0efc c7 46 a0 36 00 (state
                                        ; 0x36)
        push    dword ptr [bp-86h]     ; 0x0f01 66 ff 86 7a ff (flags)
        push    ss                     ; 0x0f06 16
        lea     ax, [bp-22h]           ; 0x0f07 8d 46 de (&l2)
        push    ax                     ; 0x0f0a 50
        push    ss                     ; 0x0f0b 16
        lea     ax, [bp-12h]           ; 0x0f0c 8d 46 ee (&l1)
        push    ax                     ; 0x0f0f 50
        push    0D1h                   ; 0x0f10 68 d1 00 (imm16 real)
        push    word ptr [bp-48h]      ; 0x0f13 ff 76 b8
        push    word ptr [bp-4Ah]      ; 0x0f16 ff 76 b6
        push    cs                     ; 0x0f19 0e (the intra-TU
        DB      0E8h,03Fh,0F3h         ; 0x0f1a e8 3f f3 near call - THE
                                        ; TU-EB closure edge, rel16 in
                                        ; TARGET layout (0x0f1d -> 0x025c
                                        ; = -0xCC1): the two spans are
                                        ; DISJOINT, so the parked module
                                        ; cannot express the distance -
                                        ; the raw-DB law (the 68-form
                                        ; precedent). At the G2 cutover
                                        ; EITHER the intervening fns
                                        ; (0x349..0xa64) join TU-EB and
                                        ; this becomes `call NEAR PTR
                                        ; EB25C` with TASM resolving it,
                                        ; OR the cell splits at wiring
                                        ; and the distance is linker-
                                        ; resolved across the two OBJs.
        add     sp, 12h                ; 0x0f1d 83 c4 12
        sub     dword ptr ss:[0010h], 0Bh ; 0x0f20 66 36 83 2e 10 00 0b
        mov     word ptr [bp-60h], 2Eh ; 0x0f27 c7 46 a0 2e 00 (state
                                        ; 0x2e)
        jmp     EBF2E                  ; 0x0f2c eb 00
EBF2E:
        mov     dx, [bp-48h]           ; 0x0f2e 8b 56 b8
        mov     ax, [bp-4Ah]           ; 0x0f31 8b 46 b6
EBF34:
        mov     word ptr ds:[04F5Ah], dx ; 0x0f34 89 16 5a 4f (gCache.hi,
                                        ; DGROUP literals, no fixups)
        mov     word ptr ds:[04F58h], ax ; 0x0f38 a3 58 4f (gCache.lo)
        push    word ptr ds:[04F5Ah]   ; 0x0f3b ff 36 5a 4f
        push    word ptr ds:[04F58h]   ; 0x0f3f ff 36 58 4f
        call    FAR PTR @CachePut$qnvt1 ; 0x0f43 9a +st3@0x0f44
        add     sp, 4                  ; 0x0f48 83 c4 04
        cmp     dword ptr ds:[04F58h], 0 ; 0x0f4b 66 83 3e 58 4f 00
        je      EBFA5                  ; 0x0f51 74 52
        mov     eax, dword ptr ds:[04F58h] ; 0x0f53 66 a1 58 4f
        mov     dword ptr [bp-4Eh], eax ; 0x0f57 66 89 46 b2 (cellB)
        cmp     dword ptr [bp-4Eh], 0  ; 0x0f5b 66 83 7e b2 00
        je      EBF9C                  ; 0x0f60 74 3a
        push    0                      ; 0x0f62 6a 00
        push    word ptr [bp-4Ch]      ; 0x0f64 ff 76 b4
        push    word ptr [bp-4Eh]      ; 0x0f67 ff 76 b2
        call    FAR PTR @ObjDrop$qnvus ; 0x0f6a 9a +st3@0x0f6b
        add     sp, 6                  ; 0x0f6f 83 c4 06
        movzx   eax, ax                ; 0x0f72 66 0f b7 c0
        add     dword ptr ss:[0010h], eax ; 0x0f76 66 36 01 06 10 00
        mov     word ptr [bp-60h], 46h ; 0x0f7c c7 46 a0 46 00 (state
                                        ; 0x46)
        push    3                      ; 0x0f81 6a 03 (the ARMED DELETE:
        push    word ptr [bp-4Ch]      ; 0x0f83 ff 76 b4  the deleting-
        push    word ptr [bp-4Eh]      ; 0x0f86 ff 76 b2  dtor vcall,
        les     bx, [bp-4Eh]           ; 0x0f89 c4 5e b2  the MCD1968
        les     bx, es:[bx]            ; 0x0f8c 26 c4 1f   law)
        call    dword ptr es:[bx]      ; 0x0f8f 26 ff 1f
        add     sp, 6                  ; 0x0f92 83 c4 06
        mov     word ptr [bp-60h], 3Eh ; 0x0f95 c7 46 a0 3e 00 (state
                                        ; 0x3e)
        jmp     EBF9C                  ; 0x0f9a eb 00
EBF9C:
        mov     dword ptr ds:[04F58h], 0 ; 0x0f9c 66 c7 06 58 4f 00000000
EBFA5:
        push    2                      ; 0x0fa5 6a 02
        push    ss                     ; 0x0fa7 16
        lea     ax, [bp-22h]           ; 0x0fa8 8d 46 de (&l2 - the
        push    ax                     ; 0x0fab 50   TLBuf dtor tails)
        call    FAR PTR @EntryRelease$qnvus ; 0x0fac 9a +st3@0x0fad
        add     sp, 6                  ; 0x0fb1 83 c4 06
        push    2                      ; 0x0fb4 6a 02
        push    ss                     ; 0x0fb6 16
        lea     ax, [bp-12h]           ; 0x0fb7 8d 46 ee (&l1)
        push    ax                     ; 0x0fba 50
        call    FAR PTR @EntryRelease$qnvus ; 0x0fbb 9a +st3@0x0fbc
        add     sp, 6                  ; 0x0fc0 83 c4 06
        mov     ax, [bp-6Ch]           ; 0x0fc3 8b 46 94 (the park value)
        mov     word ptr ss:[0014h], ax ; 0x0fc6 36 a3 14 00 (park)
        pop     di                     ; 0x0fca 5f
        pop     si                     ; 0x0fcb 5e
        lea     sp, [bp-2]             ; 0x0fcc 8d 66 fe
        pop     ds                     ; 0x0fcf 1f
        pop     bp                     ; 0x0fd0 5d
        dec     bp                     ; 0x0fd1 4d
        retf                           ; 0x0fd2 cb - the span ends

SEG26C  ENDS
        END
