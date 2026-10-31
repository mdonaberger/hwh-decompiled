; O35_215F.ASM - MAIN16.DLL ord-35 cell [0x215f,0x22b6) (343 B of 8886; seg 35 gid 0x1110, run [0x215f,0x22b6) - BYTE at the odd seam, segment total 8886 even).
; Segment md5 ddea04e355d36d9b049708aed91ad18d. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 34: st3 x34; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; THE HUB VERDICT (landed-EMITTED law APPLIED, verdict
; ALL-PARKED): the live EXTRN sweep returns ZERO @Op35_ rows in any
; skel27 cell; the landed inbound demand is 26
; records from 6 LANDED sources (by-st st2 3 / st3 23;
; distinct target offsets 16; top 0x21e2 x3, 0x1536 x3, 0x226a x3, 0x16c8 x2) -- ALL
; carried parked at source (the cells' park + PROV_DEBT
; annotation rows).  Zero mints; the hub demand re-binds at
; the record-parity passes (the G2 ledger; the mint-ready
; O35_ cells take the provider PUBLICs at that round).
; Armed-st5 inbound rows are permanent on the TASM side (the
; session-34 honest-scope law; the compiled-TU track).
; WIRING (documented, NOT applied - CEO routes; the wire lane
; owns the wire files): TASM /ml /t; the SEG35C block then the
; SEG44C block as the wave-W4E group, LINK A ONLY (S27CUT-A.RSP),
; in the FINAL W4 rank order recomputed from
; segments-manifest.json:
;   29(24) < 50(38) < 17(39) < 35(40) < 11(41) < 8(42) < 40(43)
;   < 4(44) < 42(45) < 44(46)   (Sigma 110,320 B; the full W4
;   wave)
; i.e. the O35_ block slots BETWEEN the O17 group and the O11
; group (current RSP lines 163/164) and the O44_ block slots
; AFTER the O42 group and BEFORE the T-cell tail (current lines
; 183/184; the O42_3DF9.OBJ+ row continues into the O44 block).
; GLOB-SORT HAZARD: O44_*/O35_* sort lexically BEFORE the
; O4_*/O3_* files ('4'/'5' < '_' at position 3), so a naive glob
; scatters the W4E band INTO the W4A/W3 blocks - the group order
; is EXPLICIT.  The pre-flight found NO PQ0E6E-class partial
; carrier for either segment - zero -zCSEG35C/-zCSEG44C tokens
; exist; the SEG27B.ASM stub bytes retire (SEG35C block lines
; 68-70, stub byte line 69; SEG44C block lines 125-127, stub
; byte line 126; empty SEGDEFs retained - the stub-byte
; retirement law; the SEG41C/SEG43C blocks in the same file are
; the in-file precedent).  The EXT27AV.ASM @Op44_2c2b$qnv trio
; (lines 377-379) retires name-matched, ATOMIC (the LINK-A
; provider; duplicate-public fatal otherwise); the EXT27A.ASM
; trio (lines 408-410) STAYS (LINK-B-ONLY, the W3A law).  See
; src2/target/w4e-manifest.md for the full choreography, the
; per-ord DD-flags note, census reconciliation, and the hub
; verdicts.
; BYTE SEGDEF (start 0x215f ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 002-w4e, org run 20261024-0900, lane W4e.

        .286

        EXTRN   @Op33_100c$qnv:FAR

        PUBLIC  @Op35_2171$qnv, _O35_2171
        PUBLIC  @Op35_226a$qnv, _O35_226a
SEG35C  SEGMENT BYTE PUBLIC 'CODE'
; MINTS T9 (boot-33 tranche, lane Tq9): @Op35_21e2$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op35_21e2$qnv
        ASSUME  cs:SEG35C

        DB 004h, 000h, 090h, 020h, 00ah, 000h                                                ; 0x215f
        DD     FAR PTR @Op33_100c$qnv                                                        ; 0x2165 st3@ (33,0x100c) EMITTED
        DB      053h, 063h, 065h, 06Eh, 065h, 020h, 02Ah, 000h  ; 0x2169 | 0x2169
@Op35_2171$qnv:
_O35_2171:
        DB      004h, 000h, 090h, 020h, 00Ah, 000h  ; 0x2171
        DB 0ffh, 0ffh, 000h, 000h, 054h, 06fh, 06bh, 065h, 06eh, 050h, 06ch, 061h, 079h, 049h; 0x2177 | st3@ (35,0x2192) park @0x2177
        DB 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh, 06eh, 020h, 02ah, 000h, 019h; 0x2185
        DB 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h, 000h; 0x2193
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h, 003h; 0x21a1
        DB 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 04ch, 000h, 054h, 06fh, 06bh, 065h, 06eh; 0x21af | st3@ (52,0x145d) park @0x21b0
        DB 050h, 06ch, 061h, 079h, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06fh; 0x21bd
        DB 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h, 000h, 000h; 0x21cb | st3@ (35,0x226a) park @0x21ce
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h             ; 0x21d9 | st3@ (8,0x22c7) park @0x21e2
@Op35_21e2$qnv  LABEL   BYTE
        DB 0ffh, 0ffh, 000h, 000h, 000h                                     ; 0x21e2 (split tail)
        DB 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h ; pre-split piece
; MINTS T2Ledger16 (readout 022): @Op35_21f2$qnv - true-split at
; the additive home (zero image bytes, the 104 sec-2 class).
        PUBLIC  @Op35_21f2$qnv
@Op35_21f2$qnv:
        DB 0ffh, 0ffh, 000h ; 0x21e7
; | st3@ (36,0x0015) park @0x21ea; st3@ (36,0x00e2) park @0x21ee; st3@ (8,0x1c81) park @0x21f2
        DB 000h, 000h, 000h, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh; 0x21f5 | st3@ (51,0x1e72) park @0x2202; st3@ (2,0x1d86) park @0x21fe; st3@ (35,0x04b7) park @0x21fa
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h; 0x2203 | st3@ (2,0x17d2) park @0x2206; st3@ (2,0x17f2) park @0x220e; st3@ (2,0x1793) park @0x220a
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh; 0x2211 | st3@ (28,0x131b) park @0x2212; st3@ (28,0x1304) park @0x221e; st3@ (2,0x1902) park @0x221a; st3@ (35,0x1af2) park @0x2216
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h; 0x221f | st3@ (2,0x1954) park @0x2222; st3@ (2,0x1b92) park @0x222a; st3@ (35,0x061d) park @0x2226
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh; 0x222d | st3@ (35,0x17ca) park @0x222e; st3@ (35,0x0f0d) park @0x223a; st3@ (35,0x0f38) park @0x2236; st3@ (35,0x0e0c) park @0x2232
        DB 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h; 0x223b | st3@ (35,0x0ee2) park @0x223e; st3@ (10,0x0adf) park @0x2246; st3@ (51,0x1871) park @0x2242
        DB 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 018h; 0x2249 | st3@ (35,0x1019) park @0x224a; st3@ (35,0x135f) park @0x2252; st3@ (35,0x1a6e) park @0x224e
        DB 000h, 060h, 000h, 0ffh, 0ffh, 000h, 000h, 08bh, 0dch, 036h, 083h, 047h, 004h, 0e8h; 0x2257 | st3@ (35,0x225e) park @0x225a
        DB      090h, 090h, 0E9h, 04Dh, 0E2h  ; 0x2265 | 0x2265
@Op35_226a$qnv:
_O35_226a:
        DB      019h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h  ; 0x226a
        DB 010h, 038h, 000h, 044h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x2273
        DB 000h, 000h, 000h, 002h, 000h, 002h, 000h, 0ffh, 0ffh, 000h, 000h, 005h, 000h, 048h; 0x2281 | st3@ (52,0x0325) park @0x2288
        DB 000h, 054h, 06fh, 06bh, 065h, 06eh, 049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h; 0x228f
        DB 069h, 06fh, 06eh, 000h, 000h, 0ffh, 0ffh, 000h, 000h, 000h, 000h, 003h, 000h, 000h; 0x229d | st3@ (4,0x2c69) park @0x22a2
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h                  ; 0x22ab

SEG35C  ENDS
        END
