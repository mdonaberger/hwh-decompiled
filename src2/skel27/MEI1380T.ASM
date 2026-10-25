; MEI1380T.ASM - the TASM ladder cell 2: MEI1380B's whole zone,
; [0x1338,0x1594) = 604 B of MAIN16.DLL seg 27 (gid 0x10d0), authored
; as period TASM (ticket 001, org run 20261022-0438, 2026-10-22).
; Replaces the BCC -Vs MEI1380B.OBJ (600 B, the -4) at its S27CUT
; slot; band 7,640 -> 7,644. Retires the last -Vs tuple (S27EHVS).
;
; GA48T TWIN (ga0048-ladder-2026-10-22.md): this zone's internal
; layout is BYTE-IDENTICAL to GA0048's [0,0x25c) - same 72-B module
; head, same per-fn 60-B blocks at the same zone offsets, same fn
; shapes. Differences: the publics (Z3 = ...Wrap, not ...Key1) and the
; callee mix per fn. The eh-mach2 -Vs "60-B TypeDescriptor tail"
; special case dies with this landing: the whole zone is authored.
;
; STRUCTURE (MEI1380B.CPP = the derivation record; bytes = zone hex):
;   [0x1338,0x1380)  72 B  module head: three 14-B TD cells
;                          (POINTER -> seg4:0x2908/0x294a x2) + 12-B
;                          tail + three selector chains (PTR32 SELF)
;   [0x1380,0x1416) 150 B  Z1  MenuEntryInit      (the GA0048 twin)
;   [0x1416,0x1452)  60 B  Z2's block (10+14+14+12 cells + 2 chains)
;   [0x1452,0x14d5) 131 B  Z2  MenuEntryInitList  (TextList + near Z1)
;   [0x14d5,0x1511)  60 B  Z3's block (same shape)
;   [0x1511,0x1594) 131 B  Z3  MenuEntryInitWrap  (TextList + 6-arg
;                          near Z1 - the Key-variant body)
;
; FIXUP AUTHORING (identical census to GA48T's zone):
;   EMITTED (20 records): st2 DGROUP x3 `mov ax, DGROUP` (0x1381/
;     0x1453/0x1512) [001-r1: all 3 rows RESTORED to literal b8 ff ff -
;     image law L9; records re-filed to the G2 ledger]; st2 SELF x3 `mov ax, SEG MEIBBLK` -> the head
;     label (0x1393/0x1465/0x1524); st3 x14: F_CHKSTK@ x3 (the M4
;     real body), ___InitExceptBlocks x3 (the trio lcall, EXT27A
;     scaffold today, seg55 at T3), and the seg34 Z-surface: Z1
;     EntryInit10 x2 + EntryQuery x1 + EntryRelease x1 (0x13ae/0x13d6/
;     0x13c6/0x13f2), Z2/Z3 TextListInit x2 + EntryRelease x2
;     (0x1486/0x14b1/0x153f/0x1570).
;   NOT EMITTABLE (10 records, st5 OFFS - the M3 law): the head chains
;     0x136e/0x1376/0x137e, the per-fn block chains 0x1448/0x1450/
;     0x1507/0x150f, and the trio `mov bx` cells 0x1396/0x1468/0x1527
;     (-> 0x1362/0x143c/0x14fb). Raw FF FF placeholder bytes = the
;     target's own image bytes.
;   DEFERRED (9 records, st3 -> seg4 TD pool): the TD cells
;     0x1338/0x1346/0x1354 + 0x1416/0x1420/0x142e + 0x14d5/0x14df/
;     0x14ed -> seg4:0x2908/0x294a. Verbatim FF FF 00 00; convert to
;     `DD FAR PTR @$xt$...` at the full-link cutover.
;
; PUBLICS: the -Vs OBJ's spellings verbatim (work/SKEL27/OBJ/
; MEI1380B.OBJ PUBDEFs): @MenuEntryInit$qnvt1t1 / ...List... /
; ...Wrap... - the @-forms stay as spelled (the shadows law). EXTRNs:
; the same OBJ's EXTDEF surface minus what the authored blocks retire
; (@MenuEntry@$bctr/$bdtr, @__RefDestructorCount$qv,
; ___ExitExceptBlocks).
;
; SEGMENT: SEG27 WORD PUBLIC 'CODE' (the -zCSEG27 merge name).
; 604 B even -> no parity pad. TASM cell: /ml /t (the DT27 line form).
        .286

        EXTRN   F_CHKSTK@:FAR
        EXTRN   ___InitExceptBlocks:FAR
        EXTRN   @EntryInit10$qnvt1:FAR
        EXTRN   @EntryQuery$qnvt1:FAR
        EXTRN   @EntryRelease$qnvus:FAR
        EXTRN   @TextListInit$qnvt1:FAR

; zero-length DGROUP member + group def = the exact form every BCC TU
; contributes; no bytes, no new physical, `mov ax, DGROUP` needs it.
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC  @MenuEntryInit$qnvt1t1
        PUBLIC  @MenuEntryInitList$qnvt1t1
        PUBLIC  @MenuEntryInitWrap$qnvt1t1
        PUBLIC  MEIBBLK
        ASSUME  cs:SEG27

; ===== [0x1338,0x1380) the module head (72 B) =====
MEIBBLK LABEL WORD                     ; the st2-SELF anchor label
; -- cell 1 [0x1338,0x1346): MenuEntryInit's registration cell
        DB 0FFh,0FFh,000h,000h         ; 0x1338 TD ptr -> seg4:0x2908
        DB 004h,000h                   ; 0x133c flags
        DB 0EEh,0FFh                   ; 0x133e dtor delta -12
        DB 000h,000h                   ; 0x1340
        DB 000h,000h                   ; 0x1342
        DB 000h,000h                   ; 0x1344
; -- cell 2 [0x1346,0x1354): MenuEntryInitList's cell
        DB 0FFh,0FFh,000h,000h         ; 0x1346 TD ptr -> seg4:0x294a
        DB 094h,000h                   ; 0x134a
        DB 006h,000h                   ; 0x134c
        DB 000h,000h                   ; 0x134e
        DB 000h,000h                   ; 0x1350
        DB 000h,000h                   ; 0x1352
; -- cell 3 [0x1354,0x1362): MenuEntryInitWrap's cell
        DB 0FFh,0FFh,000h,000h         ; 0x1354 TD ptr -> seg4:0x294a
        DB 0B4h,000h                   ; 0x1358
        DB 006h,000h                   ; 0x135a
        DB 000h,000h                   ; 0x135c
        DB 000h,000h                   ; 0x135e
        DB 000h,000h                   ; 0x1360
; -- tail [0x1362,0x136e): the armed-entry anchor target (bx = 0x1362)
        DB 000h,000h                   ; 0x1362
        DB 000h,000h                   ; 0x1364
        DB 0D0h,0FFh                   ; 0x1366 -30
        DB 000h,000h                   ; 0x1368
        DB 005h,000h                   ; 0x136a
        DB 000h,000h                   ; 0x136c
; -- chain 1 [0x136e,0x1376): PTR32 SELF -> 0x1338 (st5, not emittable)
        DB 0FFh,0FFh                   ; 0x136e offset half
        DB 006h,000h                   ; 0x1370
        DB 005h,000h                   ; 0x1372
        DB 004h,000h                   ; 0x1374
; -- chain 2 [0x1376,0x137e): PTR32 SELF -> 0x1346 (st5, not emittable)
        DB 0FFh,0FFh                   ; 0x1376
        DB 00Eh,000h                   ; 0x1378
        DB 005h,000h                   ; 0x137a
        DB 004h,000h                   ; 0x137c
; -- chain 3 [0x137e,0x1380): PTR32 SELF -> 0x1354 (st5; the record's
;    4-B span runs into Z1's first opcode - the overlap artifact)
        DB 0FFh,0FFh                   ; 0x137e

; ===== [0x1380,0x1416) Z1 MenuEntryInit (150 B) =====
@MenuEntryInit$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x1380 armed-mov imm-literal debt (57,0x1fb4) RESTORED 001-r1 (image law: the mov form renders LEDATA b8 00 00 over the target's FF FF; record re-filed to the G2 ledger)
        inc     bp                     ; 0x1383
        push    bp                     ; 0x1384
        mov     bp, sp                 ; 0x1385
        push    ds                     ; 0x1387
        mov     ds, ax                 ; 0x1388
        mov     ax, 2Eh                ; 0x138a frame 0x2e
        call    FAR PTR F_CHKSTK@      ; 0x138d 9a +st3@0x138e
        mov     ax, SEG MEIBBLK        ; 0x1392 b8 +st2@0x1393
        mov     bx, 0FFFFh             ; 0x1395 bb ff ff (st5 ->0x1362
                                        ; not emittable; target bytes)
        call    FAR PTR ___InitExceptBlocks ; 0x1398 9a +st3@0x1399
        mov     word ptr [bp-24h], 6   ; 0x139d state 6
        push    word ptr [bp+0Ch]      ; 0x13a2 src.hi
        push    word ptr [bp+0Ah]      ; 0x13a5 src.lo
        push    ss                     ; 0x13a8
        lea     ax, [bp-12h]           ; 0x13a9 &obj
        push    ax                     ; 0x13ac
        call    FAR PTR @EntryInit10$qnvt1 ; 0x13ad 9a +st3@0x13ae
        add     sp, 8                  ; 0x13b2
        mov     word ptr [bp-24h], 0Eh ; 0x13b5 state 0xe
        push    word ptr [bp+10h]      ; 0x13ba key.hi
        push    word ptr [bp+0Eh]      ; 0x13bd key.lo
        push    ss                     ; 0x13c0
        lea     ax, [bp-12h]           ; 0x13c1
        push    ax                     ; 0x13c4
        call    FAR PTR @EntryQuery$qnvt1 ; 0x13c5 9a +st3@0x13c6
        add     sp, 8                  ; 0x13ca
        push    dx                     ; 0x13cd r.hi
        push    ax                     ; 0x13ce r.lo
        push    word ptr [bp+8]        ; 0x13cf node.hi
        push    word ptr [bp+6]        ; 0x13d2 node.lo
        call    FAR PTR @EntryInit10$qnvt1 ; 0x13d5 9a +st3@0x13d6
        add     sp, 8                  ; 0x13da
        mov     dx, word ptr [bp+8]    ; 0x13dd r = node
        mov     ax, word ptr [bp+6]    ; 0x13e0
        mov     word ptr [bp-24h], 16h ; 0x13e3 state 0x16
        push    dx                     ; 0x13e8
        push    ax                     ; 0x13e9
        push    2                      ; 0x13ea 6a 02
        push    ss                     ; 0x13ec
        lea     ax, [bp-12h]           ; 0x13ed
        push    ax                     ; 0x13f0
        call    FAR PTR @EntryRelease$qnvus ; 0x13f1 9a +st3@0x13f2
        add     sp, 6                  ; 0x13f6
        mov     word ptr [bp-24h], 0Eh ; 0x13f9 state 0xe
        add     word ptr [bp-16h], 4   ; 0x13fe tally += 4
        adc     word ptr [bp-14h], 0   ; 0x1402
        mov     ax, word ptr [bp-30h]  ; 0x1406 the park value
        mov     word ptr ss:[0014h], ax ; 0x1409 the inline park
        pop     ax                     ; 0x140d
        pop     dx                     ; 0x140e
        lea     sp, [bp-2]             ; 0x140f
        pop     ds                     ; 0x1412
        pop     bp                     ; 0x1413
        dec     bp                     ; 0x1414
        retf                          ; 0x1415 cb

; ===== [0x1416,0x1452) Z2's block (60 B) =====
        DB 0FFh,0FFh,000h,000h         ; 0x1416 TD ptr -> seg4:0x2908
        DB 004h,000h,0EEh,0FFh         ; 0x141a
        DB 000h,000h                   ; 0x141e
        DB 0FFh,0FFh,000h,000h         ; 0x1420 TD ptr -> seg4:0x294a
        DB 094h,000h                   ; 0x1424
        DB 006h,000h                   ; 0x1426
        DB 6 dup(000h)                 ; 0x1428
        DB 0FFh,0FFh,000h,000h         ; 0x142e TD ptr -> seg4:0x294a
        DB 0B4h,000h                   ; 0x1432
        DB 006h,000h                   ; 0x1434
        DB 6 dup(000h)                 ; 0x1436
        DB 4 dup(000h)                 ; 0x143c tail (bx anchor)
        DB 0D0h,0FFh                   ; 0x1440 -30
        DB 000h,000h                   ; 0x1442
        DB 005h,000h                   ; 0x1444
        DB 000h,000h                   ; 0x1446
        DB 0FFh,0FFh                   ; 0x1448 chain1 (st5 ->0x1416)
        DB 006h,000h                   ; 0x144a
        DB 005h,000h                   ; 0x144c
        DB 004h,000h                   ; 0x144e
        DB 0FFh,0FFh                   ; 0x1450 chain2 (st5 ->0x142e)

; ===== [0x1452,0x14d5) Z2 MenuEntryInitList (131 B) =====
@MenuEntryInitList$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x1452 armed-mov imm-literal debt (57,0x1fb4) RESTORED 001-r1 (image law; record re-filed to the G2 ledger)
        inc     bp                     ; 0x1455
        push    bp                     ; 0x1456
        mov     bp, sp                 ; 0x1457
        push    ds                     ; 0x1459
        mov     ds, ax                 ; 0x145a
        mov     ax, 2Eh                ; 0x145c
        call    FAR PTR F_CHKSTK@      ; 0x145f 9a +st3@0x1460
        mov     ax, SEG MEIBBLK        ; 0x1464 b8 +st2@0x1465
        mov     bx, 0FFFFh             ; 0x1467 bb ff ff (st5 ->0x143c)
        call    FAR PTR ___InitExceptBlocks ; 0x146a 9a +st3@0x146b
        mov     word ptr [bp-24h], 6   ; 0x146f state 6
        push    word ptr [bp+10h]      ; 0x1474 key.hi (HOISTED pair)
        push    word ptr [bp+0Eh]      ; 0x1477 key.lo
        push    word ptr [bp+0Ch]      ; 0x147a list.hi
        push    word ptr [bp+0Ah]      ; 0x147d list.lo
        push    ss                     ; 0x1480
        lea     ax, [bp-12h]           ; 0x1481 &obj
        push    ax                     ; 0x1484
        call    FAR PTR @TextListInit$qnvt1 ; 0x1485 9a +st3@0x1486
        add     sp, 8                  ; 0x148a (4 real words only)
        push    dx                     ; 0x148d r.hi
        push     ax                    ; 0x148e r.lo
        push    word ptr [bp+8]        ; 0x148f node.hi
        push    word ptr [bp+6]        ; 0x1492 node.lo
        push    cs                     ; 0x1495 0e (intra-TU form)
        call    NEAR PTR @MenuEntryInit$qnvt1t1 ; 0x1496 e8 e7 fe
        add     sp, 0Ch                ; 0x1499 (6 words)
        mov     dx, word ptr [bp+8]    ; 0x149c r = node
        mov     ax, word ptr [bp+6]    ; 0x149f
        mov     word ptr [bp-24h], 0Eh ; 0x14a2 state 0xe
        push    dx                     ; 0x14a7
        push    ax                     ; 0x14a8
        push    2                      ; 0x14a9
        push    ss                     ; 0x14ab
        lea     ax, [bp-12h]           ; 0x14ac
        push    ax                     ; 0x14af
        call    FAR PTR @EntryRelease$qnvus ; 0x14b0 9a +st3@0x14b1
        add     sp, 6                  ; 0x14b5
        mov     word ptr [bp-24h], 6   ; 0x14b8 state 6
        add     word ptr [bp-16h], 4   ; 0x14bd tally += 4
        adc     word ptr [bp-14h], 0   ; 0x14c1
        mov     ax, word ptr [bp-30h]  ; 0x14c5
        mov     word ptr ss:[0014h], ax ; 0x14c8 park
        pop     ax                     ; 0x14cc
        pop     dx                     ; 0x14cd
        lea     sp, [bp-2]             ; 0x14ce
        pop     ds                     ; 0x14d1
        pop     bp                     ; 0x14d2
        dec     bp                     ; 0x14d3
        retf                          ; 0x14d4 cb

; ===== [0x14d5,0x1511) Z3's block (60 B) =====
        DB 0FFh,0FFh,000h,000h         ; 0x14d5 TD ptr -> seg4:0x2908
        DB 004h,000h,0EEh,0FFh         ; 0x14d9
        DB 000h,000h                   ; 0x14dd
        DB 0FFh,0FFh,000h,000h         ; 0x14df TD ptr -> seg4:0x294a
        DB 094h,000h                   ; 0x14e3
        DB 006h,000h                   ; 0x14e5
        DB 6 dup(000h)                 ; 0x14e7
        DB 0FFh,0FFh,000h,000h         ; 0x14ed TD ptr -> seg4:0x294a
        DB 0B4h,000h                   ; 0x14f1
        DB 006h,000h                   ; 0x14f3
        DB 6 dup(000h)                 ; 0x14f5
        DB 4 dup(000h)                 ; 0x14fb tail (bx anchor)
        DB 0D0h,0FFh                   ; 0x14ff -30
        DB 000h,000h                   ; 0x1501
        DB 005h,000h                   ; 0x1503
        DB 000h,000h                   ; 0x1505
        DB 0FFh,0FFh                   ; 0x1507 chain1 (st5 ->0x14d5)
        DB 006h,000h                   ; 0x1509
        DB 005h,000h                   ; 0x150b
        DB 004h,000h                   ; 0x150d
        DB 0FFh,0FFh                   ; 0x150f chain2 (st5 ->0x14ed)

; ===== [0x1511,0x1594) Z3 MenuEntryInitWrap (131 B) =====
@MenuEntryInitWrap$qnvt1t1:
        DB      0B8h,0FFh,0FFh                          ; 0x1511 armed-mov imm-literal debt (57,0x1fb4) RESTORED 001-r1 (image law; record re-filed to the G2 ledger)
        inc     bp                     ; 0x1514
        push    bp                     ; 0x1515
        mov     bp, sp                 ; 0x1516
        push    ds                     ; 0x1518
        mov     ds, ax                 ; 0x1519
        mov     ax, 2Eh                ; 0x151b
        call    FAR PTR F_CHKSTK@      ; 0x151e 9a +st3@0x151f
        mov     ax, SEG MEIBBLK        ; 0x1523 b8 +st2@0x1524
        mov     bx, 0FFFFh             ; 0x1526 bb ff ff (st5 ->0x14fb)
        call    FAR PTR ___InitExceptBlocks ; 0x1529 9a +st3@0x152a
        mov     word ptr [bp-24h], 6   ; 0x152e state 6
        push    word ptr [bp+10h]      ; 0x1533 key.hi
        push    word ptr [bp+0Eh]      ; 0x1536 key.lo
        push    ss                     ; 0x1539
        lea     ax, [bp-12h]           ; 0x153a &obj
        push    ax                     ; 0x153d
        call    FAR PTR @TextListInit$qnvt1 ; 0x153e 9a +st3@0x153f
        add     sp, 8                  ; 0x1543
        push    dx                     ; 0x1546 r.hi
        push    ax                     ; 0x1547 r.lo
        push    word ptr [bp+0Ch]      ; 0x1548 arg2.hi (the dead
                                        ; middle slot pushed verbatim)
        push    word ptr [bp+0Ah]      ; 0x154b arg2.lo
        push    word ptr [bp+8]        ; 0x154e node.hi
        push    word ptr [bp+6]        ; 0x1551 node.lo
        push    cs                     ; 0x1554
        call    NEAR PTR @MenuEntryInit$qnvt1t1 ; 0x1555 e8 28 fe
        add     sp, 0Ch                ; 0x1558
        mov     dx, word ptr [bp+8]    ; 0x155b r = node
        mov     ax, word ptr [bp+6]    ; 0x155e
        mov     word ptr [bp-24h], 0Eh ; 0x1561 state 0xe
        push    dx                     ; 0x1566
        push    ax                     ; 0x1567
        push    2                      ; 0x1568
        push    ss                     ; 0x156a
        lea     ax, [bp-12h]           ; 0x156b
        push    ax                     ; 0x156e
        call    FAR PTR @EntryRelease$qnvus ; 0x156f 9a +st3@0x1570
        add     sp, 6                  ; 0x1574
        mov     word ptr [bp-24h], 6   ; 0x1577 state 6
        add     word ptr [bp-16h], 4   ; 0x157c tally += 4
        adc     word ptr [bp-14h], 0   ; 0x1580
        mov     ax, word ptr [bp-30h]  ; 0x1584
        mov     word ptr ss:[0014h], ax ; 0x1587 park
        pop     ax                     ; 0x158b
        pop     dx                     ; 0x158c
        lea     sp, [bp-2]             ; 0x158d
        pop     ds                     ; 0x1590
        pop     bp                     ; 0x1591
        dec     bp                     ; 0x1592
        retf                          ; 0x1593 cb - the zone ends

SEG27   ENDS
        END
