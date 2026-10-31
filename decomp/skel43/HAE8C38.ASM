; HAE8C38.ASM - HH16 ord-41 (SEG41C) variant of src2/skel27/TAE8C38.ASM
; [0xae8,0xc38) 336 B. Ticket 003-task-skel43-widen (org 20261022-2100,
; lane Skel43Widen). Bytes = the M16 cell verbatim (zero twin sites in the TD
; tail - measured); SEGMENT renamed for the SEG41C physical. Gate:
;   python3 src2/skel43/../skel27/obj_gate.py --target iso_extract/HH16.EXE --ordinal 41 \
;       --asm src2/skel43/HAE8C38.ASM=0xae8-0xc38
; TAE8C38.ASM - the MAIN16 ord-56 TAIL cell: the five -Vs TypeDescriptor
; blocks (string::lengtherror / xalloc / xmsg / string / string::
; outofrange), [0x0ae8,0x0c38) = 336 B of MAIN16.DLL seg 56 (gid 0x11b8,
; 3,128 B), authored as period TASM (ticket 001-task-twin-wiring, org run
; 20261022-1753, loop session 18). This is the LAST un-authored ord-56
; span (g2-next SS A5): with this cell wired, SEG41C covers 3,128/3,128 B
; physical and 2,722/2,722 of non-fixup pre-boot. Serves MAIN16-56 =
; HH16-41 = UNLOCK-41 (the 98.40% triple byte-twin; zero per-binary
; deltas in this zone - no DGROUP immediates here).
;
; STRUCTURE (byte-verbatim DB, census walk 2026-10-22; all offsets =
; target SEG41C): five TypeDescriptor blocks in target order, each the
; {04 00 03 00 26 00, vtable far-ptr slot, len words, 02 00 02 00,
; ff ff, 05 00, name-len, name, 00, next-ptr} shape (island1/island2
; precedent - T0000E8 SS[0x006d,0x00e8), T00E8A2D SS[0x01b0,0x0304)):
;   blk-1 [0x0ae8,0x0b38)  "string::lengtherror"  TD (name @0x0b0e)
;   blk-2 [0x0b38,0x0b78)  "xalloc"               TD (name @0x0b5e)
;   blk-3 [0x0b78,0x0ba8)  "xmsg"                 TD (name @0x0b9e)
;   blk-4 [0x0ba8,0x0be8)  "string"               TD (name @0x0bdc)
;   blk-5 [0x0be8,0x0c38)  "string::outofrange"   TD (name @0x0c12)
; g2-next SS2 called the zone "vtables + 2 TDs"; the byte walk shows the
; five-TD form above (the vtable-slot class is the blocks' far-ptr
; fields). The 3 in-segment name strings here + 2 in T0000E8 + 6 in
; island2 = the census' 13 strings exactly.
;
; FIXUP AUTHORING (target zone = 8 records, ALL st3 POINTER, ALL
; raw/debt DB - the parked-table class; zero emitted fixups):
;   0x0b06 -> (1,0x52fc)  blk-1 vtable slot  (CRT typeinfo bank)
;   0x0b22 -> (56,0x0b78) blk-1 next-ptr     (-> blk-3 head, self)
;   0x0b54 -> (1,0x534b)  blk-2 vtable slot
;   0x0b64 -> (56,0x0b78) blk-2 next-ptr     (-> blk-3 head, self)
;   0x0b96 -> (55,0x0778) blk-3 vtable slot  (same target as T0000E8's
;                                          xmsg TD slot @0x00cd)
;   0x0bce -> (56,0x0304) blk-4 vtable slot  (-> the cluster's fn A)
;   0x0c08 -> (1,0x539a)  blk-5 vtable slot
;   0x0c24 -> (56,0x0b78) blk-5 next-ptr     (-> blk-3 head, self)
; The three (56,0x0b78) self-ptrs and the (56,0x0304) fn-A ptr bind when
; their owning cells land (TA2DE8/T00E8A2D are in the same wired set);
; as raw DB the bytes are already exact - the G2 record-debt ledger
; carries the 8 slots (record-debt-2026-10-22 class). The file image at
; every site is ff ff 00 00 (the census img field), rendered verbatim.
; The ord-1 typeinfo-bank consumers (g2-next SS2: ord-1 records
; @0x51a5..0x52b7 -> 0xae8/0xb36/0xb78/0xbb0/0xbea) are target-side
; records our cand does not reproduce - not this cell's rows.
;
; PUBLICS: none - the consumers here are DATA fixups from other
; segments (ord-1 banks, target-side) and self next-ptrs; OMF data
; fixups from future cells/bands resolve segment:offset without a
; public at the target (the island1 self-ptr @0x009b -> (56,0x00af)
; precedent, T0000E8's own island).
;
; SEGMENT: SEG41C WORD PUBLIC 'CODE' (the SEG27B.ASM merge anchor
; physical - its 1-B stub byte retires this window, the SEG28C/SEG50C
; law: an intact cushion byte would append behind the landing and make
; SEG41C 3,129). PARITY: TA2DE8 contributes BYTE (starts odd 0x0a2d,
; 187 B) so this cell starts EVEN at 0x0ae8; WORD SEGDEF takes no pad;
; 336 B even -> SEG41C ends 0x0c38 = 3,128 EXACT, zero pad, no stub.
; TASM cell: /ml /t.
;
; PREEMPTIVE-LAW AUDIT (session-17 debug-trail laws, this zone):
;   9a-park law: ZERO 9a bytes in the 336 B (byte scan 2026-10-22; the
;       zone is pure data - five TD blocks). No same-seg far-call park
;       sites exist; the 8 far-ptr DATUMS are DB bytes, not call sites,
;       and TLINK rewrites only call-site 9a forms (the g1-plus5 law).
;   les word ptr law: ZERO c4/c5 opcodes (pure data zone).
;   ds:[0xxxxh] literals: N/A - no instructions authored; the two
;       ff ff words per block are the target's own pointer-datum
;       placeholder bytes, rendered verbatim as DB.
;   odd-start/odd-end law: starts 0x0ae8 EVEN, ends 0x0c38 EVEN; WORD
;       SEGDEF - no BYTE SEGDEF needed (TA2DE8 upstream carries the
;       seam's BYTE form).
        .286

; zero-length DGROUP member + group def (the BCC-TU form)
        PUBLIC  @Op41_0ae8$qnv
        PUBLIC  @Op41_0b36$qnv
        PUBLIC  @Op41_0b78$qnv
        PUBLIC  @Op41_0bb0$qnv
        PUBLIC  @Op41_0bea$qnv
        EXTRN   @Op1_52f4$qnv:FAR
        EXTRN   @Op41_0304$qnv:FAR
        EXTRN   @Op40_0778$qnv:FAR
        EXTRN   @Op1_52a5$qnv:FAR
        EXTRN   @Op1_5256$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG41C

; ===== [0x0ae8,0x0c38) the tail TD blocks - raw DB, 8 debt slots =====
@Op41_0ae8$qnv:                          ; = iso 0x0ae8 (the step-2b record-program public)
        DB      004h,000h,003h,000h,026h,000h,0FFh,0FFh,007h,000h,03Ah,000h,046h,000h,000h,000h ; 0x0ae8 |....&.....:.F...|
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h  ; 0x0af8
        DD      FAR PTR @Op1_5256$qnv             ; 0x001e dd +st3 -> (1,0x5256) X2942
        DB 005h, 000h, 04ah, 000h, 073h, 074h, 072h, 069h, 06eh, 067h, 03ah, 03ah, 06ch, 065h  ; 0x0b0a
        DB 06eh, 067h, 074h, 068h, 065h, 072h, 072h, 06fh, 072h, 000h  ; 0x0b18
        DD      FAR PTR @Op41_0b78$qnv            ; 0x003a dd +st3 -> (41,0x0b78) X2942
        DB 000h, 000h                             ; 0x0b26
        DB 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0b28
@Op41_0b36$qnv:                          ; = iso 0x0b36 (the step-2b record-program public)
        DB 006h, 000h ; 0x0b36
        DB      003h,000h,026h,000h,0FFh,0FFh,007h,000h,02Eh,000h,03Ah,000h,000h,000h,000h,000h ; 0x0b38 |..&.......:.....|
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 002h, 000h, 002h, 000h  ; 0x0b48
        DD      FAR PTR @Op1_52a5$qnv             ; 0x006c dd +st3 -> (1,0x52a5) X2942
        DB 005h, 000h, 03eh, 000h, 078h, 061h, 06ch, 06ch, 06fh, 063h, 000h, 000h  ; 0x0b58
        DD      FAR PTR @Op41_0b78$qnv            ; 0x007c dd +st3 -> (41,0x0b78) X2942
        DB      000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0b68 |................|
@Op41_0b78$qnv:                          ; = iso 0x0b78 (the step-2b record-program public)
        DB      004h,000h,003h,000h,026h,000h,0FFh,0FFh,003h,000h,02Ch,000h,030h,000h,000h,000h ; 0x0b78 |....&.....,.0...|
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h  ; 0x0b88
        DD      FAR PTR @Op40_0778$qnv            ; 0x00ae dd +st3 -> (40,0x0778) X2942
        DB 005h, 000h, 034h, 000h, 078h, 06dh, 073h, 067h, 000h, 000h, 000h, 000h, 000h, 000h  ; 0x0b9a
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0ba8
@Op41_0bb0$qnv:                          ; = iso 0x0bb0 (the step-2b record-program public)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh ; 0x0bb0
        DB      003h,000h,02Eh,000h,032h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0bb8 |....2...........|
        DB 000h, 000h, 001h, 000h, 001h, 000h     ; 0x0bc8
        DD      FAR PTR @Op41_0304$qnv            ; 0x00e6 dd +st3 -> (41,0x0304) X2942
        DB 005h, 000h, 036h, 000h, 073h, 074h     ; 0x0bd2
        DB      072h,069h,06Eh,067h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0bd8 |ring............|
        DB 000h, 000h ; 0x0be8
@Op41_0bea$qnv:                          ; = iso 0x0bea (the step-2b record-program public)
        DB 004h, 000h, 003h, 000h, 026h, 000h, 0FFh, 0FFh, 007h, 000h, 03Ah, 000h, 046h, 000h ; 0x0bea
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,002h,000h ; 0x0bf8 |................|
        DD      FAR PTR @Op1_52f4$qnv             ; 0x0120 dd +st3 -> (1,0x52f4) X2942
        DB 005h, 000h, 04ah, 000h, 073h, 074h, 072h, 069h, 06eh, 067h, 03ah, 03ah  ; 0x0c0c
        DB 06fh, 075h, 074h, 06fh, 066h, 072h, 061h, 06eh, 067h, 065h, 000h, 000h  ; 0x0c18
        DD      FAR PTR @Op41_0b78$qnv            ; 0x013c dd +st3 -> (41,0x0b78) X2942
        DB      000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0c28 |................|

SEG41C  ENDS
        END
