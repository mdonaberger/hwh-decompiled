; EXT43.ASM - skel43's ord-1 scaffold (the EXT27A literal-public class):
; inert retf publics for every EXTRN demanded by the wired SEG40C/SEG41C
; cell sets that has NO real provider in the skeleton link yet.
;
; Ticket 003-task-skel43-widen (org 20261022-2100, lane Skel43Widen).
; Host-side only; NO BOOT (the CEO owns boots).
;
; SURFACE (union of the wired cells' EXTRN sets, gate-extracted):
;   SEG40C (ord-40, 10 cells): 17 CRT @Op1_* + @Op56_{0000,0304}$qnv
;     (the (56,0x0)/(56,0x304) far calls - MAIN16 ord-56 coordinate
;     debt names; the real providers are HH16's SEG41C FN00000@(41,0)
;     and the cluster fn@(41,0x304); their alias publics mint at a
;     later wiring window - the megawire's six-stub retirement
;     precedent).
;   SEG41C (ord-41, 4 cells): + @Op1_{0ecd,0f52,456e}$qnv. The cells'
;     @Op40_{045d,060a,18c9,3cb6,3cdd,3d4e}$qnv EXTRNs are NOT here -
;     they resolve to the REAL SEG40C provider publics (pinning-law
;     bound in the H16 link; the duplicate-public law keeps this
;     scaffold from shadowing them - the 2026-10-22 20:59 skel27 boot
;     failed exactly on this class).
; batch-2 union (ticket 005-r2 / 007, doc p2-mass2-2026-10-23): +33
; inert publics for the wired SEG07C/SEG27C/SEG38C cells - @Op1_480f
; (the ord-7 CRT anchor x3), the (11/14/20/21/22/25/26/36/37) neighbor
; debts, and the @OpIMP_0001/@OpIMP_0003 IMPORT umbrellas (COMMDLG x13
; + GDI x46 far calls parked per the import-debt convention: the
; scaffolds resolve the EXTRNs WITHOUT dragging IMPORT.LIB rows into
; the link - modrefs stay 2; the real per-ordinal import wiring is the
; file-parity lane's lever at a later window).
; 007-r2 union: +2 scaffolds @Op40_{0000,030b} - the ord-7 cells'
; far calls to the (40,0) band resolved UNDEFINED at the 02:1x boot
; (TLINK errored, wrote LEDATA zeros, dropped 10 relocations).
; ord-15 union (ticket 005-task-p2-wire43): +10 inert publics for the
; wired SEG15C cells (@Op1_{40be,415e,41cb,4831} + @Op7_{0126,0177,
; 0225,0ed2} + @Op14_{0b6d,14ba}) - +10 B to the ord-1 _TEXT physical.
;   2026-10-23 DEDUP (ticket 004-ext43-dedup): the four @Op7_* scaffold
;   publics RETIRED - the real SEG07C provider cells (H00003CB/U00003CB +
;   HED21378/UED21378) own them and TLINK flagged the collisions x8 in
;   the archived widen-boot LOG.  Net ord-15 union contribution: +6 B.
;   See the law comment at the deletion site.
; The @Op1_*/@Op56_* names stay in MAIN16 coordinates (G2 record-debt
; ledger re-binds every name to its real EXE target when the providers
; land); the retf bodies are never called - the gate windows never
; execute the band. +22 B to the ord-1 _TEXT physical (merge anchor:
; name/class/combine match C0W's -zC_TEXT contribution).
        .286

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC  @Op1_0113$qnv
@Op1_0113$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0113))
        PUBLIC  @Op1_0dd6$qnv
@Op1_0dd6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0dd6))
        PUBLIC  @Op1_0e00$qnv
@Op1_0e00$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0e00))
        PUBLIC  @Op1_0e4e$qnv
@Op1_0e4e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0e4e))
        PUBLIC  @Op1_0ecd$qnv
@Op1_0ecd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0ecd))
        PUBLIC  @Op1_0ef4$qnv
@Op1_0ef4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0ef4))
        PUBLIC  @Op1_0f52$qnv
@Op1_0f52$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0f52))
        PUBLIC  @Op1_11d7$qnv
@Op1_11d7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x11d7))
        PUBLIC  @Op1_14db$qnv
@Op1_14db$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x14db))
        PUBLIC  @Op1_15d2$qnv
@Op1_15d2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x15d2))
        PUBLIC  @Op1_22ee$qnv
@Op1_22ee$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x22ee))
        PUBLIC  @Op1_326c$qnv
@Op1_326c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x326c))
        PUBLIC  @Op1_328d$qnv
@Op1_328d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x328d))
        PUBLIC  @Op1_3f8a$qnv
@Op1_3f8a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3f8a))
        PUBLIC  @Op1_3fa4$qnv
@Op1_3fa4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3fa4))
        PUBLIC  @Op1_402a$qnv
@Op1_402a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x402a))
        PUBLIC  @Op1_4552$qnv
@Op1_4552$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4552))
        PUBLIC  @Op1_456e$qnv
@Op1_456e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x456e))
        PUBLIC  @Op1_45b1$qnv
@Op1_45b1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x45b1))
        PUBLIC  @Op1_48a6$qnv
@Op1_48a6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x48a6))
        PUBLIC  @Op56_0000$qnv
@Op56_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (56,0x0000))
        PUBLIC  @Op56_0304$qnv
@Op56_0304$qnv:
        DB 0CBh                         ; retf - inert (scaffold (56,0x0304))
        PUBLIC  @Op1_40be$qnv
@Op1_40be$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x40be))
        PUBLIC  @Op1_415e$qnv
@Op1_415e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x415e))
        PUBLIC  @Op1_41cb$qnv
@Op1_41cb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x41cb))
        PUBLIC  @Op1_4831$qnv
@Op1_4831$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4831))
; @Op7_{0126,0177,0225,0ed2}$qnv scaffold stubs RETIRED (dedup 2026-10-23,
; ticket 004-ext43-dedup): the REAL SEG07C provider cells own these four
; publics - H00003CB.ASM/U00003CB.ASM (the FN0126/FN0177/FN0225 wiring
; publics) and HED21378.ASM/UED21378.ASM (FN0ed2) - so the inert scaffold
; PUBDEFs collided per link (TLINK "Error: Op7_...$qnv duplicated", the
; archived widen-boot SKEL43.LOG x8 = 4 names x 2 TLINK runs).  Law
; (record-type-checked over the staged OBJs): the scaffold carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so deletion
; cannot strand a demand; the wired H*/U* demand cells (00002EF/02EF463/
; 04636DE/06DE918) EXTDEF the four and resolve them per link to their OWN
; family's real providers.  The EXT27A precedent (@Op51_06a4$qnv): the
; kit source owns the symbol; the scaffold stub is deleted.
; @Op14_{0b6d,14ba,0bf7,138a}$qnv + @Op10_{14f8,1547}$qnv scaffold stubs
; RETIRED (dedup 2026-10-24, ticket 003-exe-w2): the REAL SEG14C/SEG10C
; provider cells (the W-E2 chains H/U07DED30 @0x0b6d+0x0bf7,
; H/U38A1930 @0x138a+0x14ba, H/U15817A2 @0x14f8+0x1547) own these six
; publics now (PINNING-law bound) - the scaffold PUBDEFs would collide
; per link (TLINK "Error: ... duplicated", the @Op7_*/@Op26_01b8
; precedent).  Retirement is ATOMIC with the wiring round (the
; retire-atomically-with-link-B law): the batch-2 demand cells (ord-7
; H/UDF3201B + H/UED21378 + H/U0BE4ED2 + H/U37818E8; ord-15
; H/U00002EF + H/U02EF463; ord-9 H/U9A) keep resolving the names per
; link, now to the real providers.  Law (record-type-checked over
; this file): the scaffolds carried definition-only membership (PUBDEF
; 0x90, zero EXTDEF 0x8c - this file has no EXTRN rows), so deletion
; cannot strand a demand.  The EXT27A precedent (@Op51_06a4$qnv): the
; kit source owns the symbol; the scaffold stub is deleted.
; (0bf7/138a retired at their batch-2 site below; 14f8/1547 at the
; ord-9 union site below.)
        PUBLIC  @Op1_480f$qnv
@Op1_480f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x480f))
        PUBLIC  @Op1_40d8$qnv
@Op1_40d8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x40d8))
; @Op29_*/@Op11_*/@Op32_*/@Op22_* x22 RETIRED (dedup 2026-10-24,
; ticket 001-exe-w7): the REAL provider cells (this round's SEG29C/
; SEG11C/SEG32C/SEG22C chains; publics at exactly these offsets, all
; 22 tool-verified fn starts) own these publics now (PINNING-law
; bound) - the scaffold PUBDEFs would collide per link (TLINK
; "duplicated public", the @Op7_*/@Op8_* dedup precedent). Ord 13's
; four standing scaffolds (mid-fn offsets) STAY - landed-provider
; debt, the W-6 @Op36_*/@Op37_* class. Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the landed demand
; keeps resolving the names per link, now to the real providers. Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -22 B to the ord-1 _TEXT physical.
; @Op14_{0bf7,138a}$qnv RETIRED (dedup 2026-10-24, ticket 003-exe-w2;
; the real SEG14C cells own these publics - law text at the first
; retirement site above).
; @Op20_* x16 RETIRED (dedup 2026-10-24, ticket 003-exe-w6):
; the REAL SEG20C provider cells (this round's chain; publics at
; exactly these offsets, all 16 tool-verified fn starts) own these
; publics now (PINNING-law bound) - the scaffold PUBDEFs would collide
; per link (TLINK "duplicated public", the @Op7_*/@Op8_* dedup
; precedent). Retirement is ATOMIC with the wiring round
; (retire-atomically-with-link law): the landed demand keeps resolving
; the names per link, now to the real providers. Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -16 B to the ord-1 _TEXT physical.
; @Op4_*/@Op21_* x31 RETIRED (dedup 2026-10-24,
; ticket 001-exe-w9): the REAL provider cells (this round's SEG4C/
; SEG21C chains; publics at exactly these offsets, all 31
; tool-verified fn starts) own these publics now (PINNING-law
; bound) - the scaffold PUBDEFs would collide per link (TLINK
; "duplicated public", the @Op7_*/@Op8_* dedup precedent). Ord 24
; carried zero standing scaffolds. Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the landed demand
; keeps resolving the names per link, now to the real providers. Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -31 B to the ord-1 _TEXT physical.
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; @Op12_*/@Op18_*/@Op25_* x26 RETIRED (dedup 2026-10-24,
; ticket 001-exe-w8): the REAL provider cells (this round's SEG12C/
; SEG18C/SEG25C chains; publics at exactly these offsets, all 26
; tool-verified fn starts) own these publics now (PINNING-law
; bound) - the scaffold PUBDEFs would collide per link (TLINK
; "duplicated public", the @Op7_*/@Op8_* dedup precedent). Ord 34
; carried zero standing scaffolds. Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the landed demand
; keeps resolving the names per link, now to the real providers. Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -26 B to the ord-1 _TEXT physical.
; @Op26_01b8$qnv scaffold stub RETIRED (dedup 2026-10-24, ticket
; 001-exe-compose): the REAL SEG26C provider cells (H0191791/U0191791,
; the W-E1 ord-26 chain) own this public now (PINNING-law bound) - the
; scaffold PUBDEF would collide per link (TLINK "Error: Op26_...
; duplicated", the @Op7_* widen-boot precedent).  Retirement is ATOMIC
; with the wiring round (the retire-atomically law): the batch-2 demand
; cells (H/UDCF123C) keep resolving the name per link, now to the real
; provider.  Law (record-type-checked over this file): the scaffold
; carried definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c -
; this file has no EXTRN rows), so deletion cannot strand a demand.
; The EXT27A precedent (@Op51_06a4$qnv): the kit source owns the
; symbol; the scaffold stub is deleted.
; @Op36_* x14 + @Op37_* x18 RETIRED (dedup 2026-10-24, ticket 002-exe-w4):
; the REAL SEG36C/SEG37C provider cells (this round's chains, 11 H/U
; cells per binary; publics at exactly these offsets, every one an fn
; start) own these publics now (PINNING-law bound) - the scaffold
; PUBDEFs would collide per link (TLINK "duplicated public", the
; @Op7_*/@Op8_* dedup precedent). Retirement is ATOMIC with the wiring
; round (retire-atomically-with-link law): the landed SEG07C/SEG08C/
; SEG09C/SEG28C cells keep resolving the names per link, now to the
; real providers. Law (record-type-checked over this file): the
; scaffolds carried definition-only membership (PUBDEF 0x90, zero
; EXTDEF 0x8c), so deletion cannot strand a demand. -32 B to the ord-1
; _TEXT physical.
        PUBLIC  @OpIMP_0001$qnv
@OpIMP_0001$qnv:
        DB 0CBh                         ; retf - inert (scaffold (IMP,0x0001))
        PUBLIC  @OpIMP_0003$qnv
@OpIMP_0003$qnv:
        DB 0CBh                         ; retf - inert (scaffold (IMP,0x0003))
        PUBLIC  @Op40_0000$qnv
@Op40_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (40,0x0000); 007-r2 undefined-symbol class)
        PUBLIC  @Op40_030b$qnv
@Op40_030b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (40,0x030b); 007-r2 undefined-symbol class)
; ord-9 union (ticket 003-task-wire9-exe, doc p2-mass3-2026-10-23): +11
; inert publics for the wired SEG09C cells - @Op1_{395c,3a24} CRT,
; @Op8_{0dd4,0ea1,0f03}, @Op10_{14f8,1547}, @Op25_{0d2e,0d6a},
; @Op37_{0cea,0ee0} (the cells' other EXTRNs already resolve: @Op1_41cb/
; 415e/40be/480f, @Op37_029c/0833/0d03/0ddd/0e33/0e6c/0fd1/0fe6/0ffb/103c,
; @Op22_03dd/054e from the earlier unions). The (9,*)x50 self debts and
; the 15 st5 IMPORT#2:113 (DDEML) sites are parked RAW in the cells - no
; @Op9_*/@OpIMP_0002 EXTRN exists at link (modrefs stay 2; the per-ordinal
; import wiring mints from IMPORT.LIB at a later window per the
; file-parity law). +11 B to the ord-1 _TEXT physical.
        PUBLIC  @Op1_395c$qnv
@Op1_395c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x395c))
        PUBLIC  @Op1_3a24$qnv
@Op1_3a24$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3a24))
; @Op8_{0dd4,0ea1,0f03}$qnv RETIRED (dedup 2026-10-24, ticket 002-exe-w3):
; the REAL SEG08C provider cells (this round's ord-8 chain, H/UBD91173
; @0x0dd4+0x0ea1+0x0f03) own these publics now (PINNING-law bound) - the
; scaffold PUBDEFs would collide per link (TLINK "duplicated public",
; the @Op7_*/@Op26_01b8 precedent).  Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the ord-9 H/U9A cells
; keep resolving the names per link, now to the real providers.  Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand.
; @Op10_{14f8,1547}$qnv RETIRED (dedup 2026-10-24, ticket 003-exe-w2;
; the real SEG10C cells own these publics - law text at the first
; retirement site above).
; (@Op25_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
; (@Op37_* scaffolds retired here too - ticket 002-exe-w4 dedup, law text at the first retirement site above.)
; W-E1 union (ticket 001-exe-compose, doc exe19-26-wiring-2026-10-24):
; +7 inert publics for the wired SEG19C/SEG26C cells - @Op1_41b4 (the
; ord-19 CRT anchor, x6 call sites), @Op20_{0f54,0f74,1a01,1a6e,2b8f,
; 2d2b} (the ord-19 neighbor debts).  Tool-derived: the W-E1 cells'
; EXTRN demand vs the landed provider surface (this scaffold + the
; wired cell publics) leaves exactly these 7 (H/U demand sets
; identical); every other W-E1 EXTRN resolves against real providers
; (@Op7_{03cb,07b7,0a34,1e95}, @Op15_{099e,09d6,0a0e}, @Op37_0e33,
; @Op1_{40be,415e,41cb,480f,4831}, @Op40_0000 + the cells' own family
; publics).  The five IMPORT#2:113 (DDEML modref 2) imm-lit rows in
; ord 26 park per the import-debt convention (no IMPORT.LIB rows;
; modrefs stay 2).  @Op26_01b8 retired above (real provider landed in
; the same wiring round).  Net after both edits: +6 B ord-1.
        PUBLIC  @Op1_41b4$qnv
@Op1_41b4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x41b4))
; (@Op20_* scaffold retired here too - ticket 003-exe-w6 dedup, law text at the first retirement site above.)
; W-E2 union (ticket 003-exe-w2, run 20261024-0252): +17 inert publics
; for the wired SEG10C/SEG14C cells - @Op18_12f7, @Op20_{0e39,10bd,
; 19ce,1e01}, @Op37_{0269,0284,147c}, @Op8_{0352,0b95,0c2a,0d9a} (the
; ord-10 neighbor debts) + @Op13_{690f,6944,69cb,6a59}, @Op22_03b1
; (the ord-14 neighbor debts).  Tool-derived: the W-E2 cells' EXTRN
; demand vs the landed provider surface (this scaffold + the wired
; cell publics) leaves exactly these 17 (H/U demand sets identical);
; every other W-E2 EXTRN resolves against real providers (@Op1_{
; 40be,415e,41cb,480f,4831}, @Op7_{0000,007a,00d0,0126,0177,0225,081d,
; 094a,0be4,0ed2,1378,18e8}, @Op9_{0000,00a8,0228,024a}, @Op15_{0000,
; 09d6,0a0e}, @Op19_{0860,0d5d,18c2,19b1,1a2e}, @Op22_03dd,
; @Op36_0de0, @Op37_{0ddd,103c}, @Op40_{0000,030b}, @OpIMP_0003 + the
; cells' own family publics @Op10_1e29/@Op10_{14f8,1547}/@Op14_{0b6d,
; 0bf7,138a,14ba}).  The ord-10 IMP st3 rows park RAW (not 9a); the
; st5 imm-lits re-bind at the EXE DGROUP cutover (no IMPORT.LIB rows;
; modrefs stay 2).  The six retirements above (@Op14_ x4, @Op10_ x2)
; ran in the same wiring round.  Net after all edits: +11 B ord-1
; (80 -> 91 inert retfs).
; @Op8_0352$qnv RETIRED (dedup 2026-10-24, ticket 002-exe-w3; the real
; SEG08C cells H/U0000581 own this public - law text at the ord-9 union
; site above).
        PUBLIC  @Op8_0b95$qnv
@Op8_0b95$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0b95))
        PUBLIC  @Op8_0c2a$qnv
@Op8_0c2a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0c2a))
        PUBLIC  @Op8_0d9a$qnv
@Op8_0d9a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0d9a))
        PUBLIC  @Op13_690f$qnv
@Op13_690f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x690f))
        PUBLIC  @Op13_6944$qnv
@Op13_6944$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x6944))
        PUBLIC  @Op13_69cb$qnv
@Op13_69cb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x69cb))
        PUBLIC  @Op13_6a59$qnv
@Op13_6a59$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x6a59))
; (@Op18_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
; (@Op20_* scaffold retired here too - ticket 003-exe-w6 dedup, law text at the first retirement site above.)
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op37_* scaffolds retired here too - ticket 002-exe-w4 dedup, law text at the first retirement site above.)
; W-3 union (ticket 002-exe-w3, run 20261024-0401): +26 inert publics
; for this round's SEG08C/SEG28C twin cells (ord-8 x6+6, ord-28 x3+3) -
; @Op1_{11dd,156c,4a8f} CRT, @Op11_19ba, @Op17_{0619,067c}, @Op20_11f8,
; @Op21_15b0, @Op22_060b, @Op25_17af, @Op29_{0a76,2890,28f5,2970},
; @Op36_{0158,01fd,0256,027d,0312,03a2,03f2,0457}, @Op37_{1010,1027,
; 15b5} (the neighbor debts; ords 11/17/20/21/22/25/29/36/37 are still
; pads/rank-unlanded) + @OpIMP_0002 (the IMPORT#2 umbrella).  Tool-derived:
; the 18 cells' EXTRN demand (68 names, H/U sets identical) minus the
; wired provider surface + this scaffold's publics leaves exactly these
; 26; every other new EXTRN resolves against real providers (@Op1_{
; 40be,415e,41cb,480f}, @Op8_{0b95,0c2a,0d9a} (staying scaffolds),
; @Op9_* (SEG09C), @Op10_{14f8,1547} + the NEW wiring publics
; @Op10_{15b9,1652,17a2} minted on the landed SEG10C cells this round,
; @Op18_12f7, @Op20_{0e39,10bd,19ce,1e01}, @Op22_{03b1,03dd,054e},
; @Op25_{0d2e,0d6a}, @Op36_0de0, @Op37_{0269,0284,147c,029c,0833,0d03,
; 0ddd,0e33,0e6c,0fd1,0fe6,0ffb,103c}, @Op38_*/@Op40_*/@Op41_* (real
; cell chains), @OpIMP_{0001,0003}).  The ord-8/28 self far-calls and
; IMP non-9a sites park RAW in the cells (the TLINK same-seg fold law
; - the W3 ord-10 5-diff root cause); st5 imm-lits re-bind at the EXE
; DGROUP cutover.  Retirements this round: @Op8_{0352,0dd4,0ea1,0f03}
; (real SEG08C publics landed; sites above).  Net: 91 -> 113 inert
; retfs, +22 B ord-1.
        PUBLIC  @Op1_11dd$qnv
@Op1_11dd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x11dd))
        PUBLIC  @Op1_156c$qnv
@Op1_156c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x156c))
        PUBLIC  @Op1_4a8f$qnv
@Op1_4a8f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4a8f))
; (@Op11_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; @Op17_* x2 RETIRED (dedup 2026-10-24, ticket 002-exe-w5):
; the REAL SEG17C provider cells (this round's chain, 6 H/U cells per
; binary; publics at exactly these offsets, both fn starts) own these
; publics now (PINNING-law bound) - the scaffold PUBDEFs would collide
; per link (TLINK "duplicated public", the @Op7_*/@Op8_* dedup
; precedent). Retirement is ATOMIC with the wiring round
; (retire-atomically-with-link law): the landed demand keeps resolving
; the names per link, now to the real providers. Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -2 B to the ord-1 _TEXT physical.
; (@Op20_* scaffold retired here too - ticket 003-exe-w6 dedup, law text at the first retirement site above.)
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op25_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
; (@Op29_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op36/37_* scaffolds retired here too - ticket 002-exe-w4 dedup, law text at the first retirement site above.)
        PUBLIC  @OpIMP_0002$qnv
@OpIMP_0002$qnv:
        DB 0CBh                         ; retf - inert (scaffold IMPORT#2 umbrella)
; W-4 union (ticket 002-exe-w4, run 20261024-0705, tool-derived residual
; via union3637.py): +16 inert publics for the wired SEG37C/SEG36C
; cells - @Op1_{1410,148f,14b6,15dc,32f7,337d,4598,45b4,45d6,45f7} CRT,
; @Op20_04e1, @Op21_1241, @Op22_021a, @Op25_0ede, @Op33_05fc neighbor
; providers, and the @OpIMP_0000 IMPORT#0 umbrella (3 far calls; the
; cells' other EXTRNs already resolve from the earlier unions). +16 B
; to the ord-1 _TEXT physical; net this round 113 -> 97 inert retfs
; (32 scaffolds retired atomically with the real SEG36C/SEG37C publics
; - law at the first retirement site).

        PUBLIC  @Op1_1410$qnv
@Op1_1410$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x1410))
        PUBLIC  @Op1_148f$qnv
@Op1_148f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x148f))
        PUBLIC  @Op1_14b6$qnv
@Op1_14b6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x14b6))
        PUBLIC  @Op1_15dc$qnv
@Op1_15dc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x15dc))
        PUBLIC  @Op1_32f7$qnv
@Op1_32f7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x32f7))
        PUBLIC  @Op1_337d$qnv
@Op1_337d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x337d))
        PUBLIC  @Op1_4598$qnv
@Op1_4598$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4598))
        PUBLIC  @Op1_45b4$qnv
@Op1_45b4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x45b4))
        PUBLIC  @Op1_45d6$qnv
@Op1_45d6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x45d6))
        PUBLIC  @Op1_45f7$qnv
@Op1_45f7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x45f7))
; (@Op20_* scaffold retired here too - ticket 003-exe-w6 dedup, law text at the first retirement site above.)
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op25_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
; @Op33_*/@Op23_*/@Op16_*/@Op35_* x46 RETIRED (dedup 2026-10-24,
; ticket 001-exe-w10a): the REAL provider cells (this round's
; SEG33C/SEG23C/SEG16C/SEG35C relay chains; publics at exactly these
; offsets on every demanding side - THE PER-SIDE RETIREMENT LAW: the
; walk cut tables differ per binary, the relay law; the relay mint
; law mints every walked fn start per side) own these publics now
; (PINNING-law bound) - the scaffold PUBDEFs would collide per link
; (TLINK "duplicated public", the @Op7_*/@Op8_* dedup precedent).
; Retirement is ATOMIC with the wiring round
; (retire-atomically-with-link law): the landed demand keeps
; resolving the names per link, now to the real providers. Law
; (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -46 B to the ord-1 _TEXT
; physical.
        PUBLIC  @OpIMP_0000$qnv
@OpIMP_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (IMP,0x0000); IMPORT#0 umbrella)

; W-5 union (ticket 002-exe-w5, run 20261024-0800, tool-derived residual
; via union317.py): +26 inert publics for the wired SEG03C/SEG17C cells
; - @Op1_{12cc,48ac} CRT, @Op5_0c15, @Op11_{0000,0cf8,1d9c,1dc7},
; @Op21_{02a4,1609,163e}, @Op22_004f, @Op25_{02ec,04d7,053c,0560,0582,
; 05af,06c3,06eb,097f,0b96}, @Op28_{08fc,0925}, @Op29_0cc1, and
; @Op36_{009e,00d6} neighbor providers (no new IMPORT umbrellas - the
; cells' IMP demand is the landed IMPORT#0..#3 band; the cells' other
; EXTRNs already resolve from the earlier unions). +26 B to the ord-1
; _TEXT physical; net this round 97 -> 121 inert retfs (2 @Op17_*
; scaffolds retired atomically with the real SEG17C publics - law at
; the first retirement site).

        PUBLIC  @Op1_12cc$qnv
@Op1_12cc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x12cc))
        PUBLIC  @Op1_48ac$qnv
@Op1_48ac$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x48ac))
        PUBLIC  @Op5_0c15$qnv
@Op5_0c15$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0c15))
; (@Op11_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op25_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
        PUBLIC  @Op28_08fc$qnv
@Op28_08fc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x08fc))
        PUBLIC  @Op28_0925$qnv
@Op28_0925$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0925))
; (@Op29_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
        PUBLIC  @Op36_009e$qnv
@Op36_009e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x009e))
        PUBLIC  @Op36_00d6$qnv
@Op36_00d6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x00d6))

; W-6 union (ticket 003-exe-w6, run 20261024-0900, tool-derived residual
; via x620_build.py): +19 inert publics for the wired SEG20C/SEG06C
; cells - @Op1_153a CRT, @Op4_06ff, @Op22_06c8, @Op32_{035c,05e4,0695},
; and @Op36_{0cc8,10f5} + @Op37_{162f,1a7a,1c90,1f11,1f68} neighbor
; providers (no new IMPORT umbrellas - both ords' IMP demand is the
; landed IMPORT#0..#3 band).  THE FIXDELTA RIDER: ord 6's fixup tables
; differ per binary (11/11 records, identical soffset sets; the three
; (23,*) far-call targets shift in UNLOCK), so the H cell demands
; @Op23_{0c15,0c3b,0d1a} and the U cell demands @Op23_{0c0c,0c32,0d11}
; - the union covers both sides of the link (6 distinct names; each
; link uses only its side's 3).  @Op36_*/@Op37_* are LANDED-provider
; debts (the wired cells never minted those offsets; they retire when
; the SEG36C/SEG37C mint sets extend, the W-5 @Op28_*/@Op36_*
; precedent).  +19 B to the ord-1 _TEXT physical; net this round
; 121 -> 124 inert retfs (16 @Op20_* scaffolds retired atomically with
; the real SEG20C publics - law at the first retirement site).

        PUBLIC  @Op1_153a$qnv
@Op1_153a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x153a))
; (@Op4_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op23_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
; (@Op32_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
        PUBLIC  @Op36_0cc8$qnv
@Op36_0cc8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x0cc8))
        PUBLIC  @Op36_10f5$qnv
@Op36_10f5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x10f5))
        PUBLIC  @Op37_162f$qnv
@Op37_162f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x162f))
        PUBLIC  @Op37_1a7a$qnv
@Op37_1a7a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x1a7a))
        PUBLIC  @Op37_1c90$qnv
@Op37_1c90$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x1c90))
        PUBLIC  @Op37_1f11$qnv
@Op37_1f11$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x1f11))
        PUBLIC  @Op37_1f68$qnv
@Op37_1f68$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x1f68))

; W-7 union (ticket 001-exe-w7, run 20261024-1000, tool-derived
; residual via x630_build.py): +181 inert publics for the wired
; SEG29C/SEG13C/SEG11C/SEG32C/SEG30C/SEG22C demand surface (143
; two-sided + the one-sided fixdelta pairs H 19 / U 19 - the EXT43
; union covers both sides of the link; each link uses only its side's
; names). Names at LANDED-provider offsets (8/11/13/14/17/20/22/28/
; 36/37/38/3) are the honest debt class - they retire when those
; providers' mint sets extend (the W-5/W-6 precedent).

        PUBLIC  @Op1_0f43$qnv
@Op1_0f43$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0f43))
        PUBLIC  @Op1_10ce$qnv
@Op1_10ce$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x10ce))
        PUBLIC  @Op1_14f8$qnv
@Op1_14f8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x14f8))
        PUBLIC  @Op1_1c76$qnv
@Op1_1c76$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x1c76))
        PUBLIC  @Op1_1e7c$qnv
@Op1_1e7c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x1e7c))
        PUBLIC  @Op1_392a$qnv
@Op1_392a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x392a))
        PUBLIC  @Op1_3a5a$qnv
@Op1_3a5a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3a5a))
        PUBLIC  @Op1_3a71$qnv
@Op1_3a71$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3a71))
        PUBLIC  @Op3_2a91$qnv
@Op3_2a91$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x2a91))
; (@Op4_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
        PUBLIC  @Op5_0021$qnv
@Op5_0021$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0021))
        PUBLIC  @Op5_062a$qnv
@Op5_062a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x062a))
        PUBLIC  @Op5_07bc$qnv
@Op5_07bc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x07bc))
        PUBLIC  @Op5_08e4$qnv
@Op5_08e4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x08e4))
        PUBLIC  @Op5_0eb7$qnv
@Op5_0eb7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0eb7))
        PUBLIC  @Op5_20ba$qnv
@Op5_20ba$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x20ba) HH16-side fixdelta)
        PUBLIC  @Op5_21e2$qnv
@Op5_21e2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x21e2) UNLOCK-side fixdelta)
        PUBLIC  @Op8_0035$qnv
@Op8_0035$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0035))
        PUBLIC  @Op8_01fd$qnv
@Op8_01fd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x01fd))
        PUBLIC  @Op8_022a$qnv
@Op8_022a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x022a))
        PUBLIC  @Op8_0289$qnv
@Op8_0289$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0289))
        PUBLIC  @Op8_0323$qnv
@Op8_0323$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0323))
        PUBLIC  @Op8_1317$qnv
@Op8_1317$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x1317))
        PUBLIC  @Op8_1343$qnv
@Op8_1343$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x1343))
        PUBLIC  @Op8_135f$qnv
@Op8_135f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x135f))
        PUBLIC  @Op8_13ee$qnv
@Op8_13ee$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x13ee))
        PUBLIC  @Op11_1ac5$qnv
@Op11_1ac5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x1ac5))
        PUBLIC  @Op11_1ada$qnv
@Op11_1ada$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x1ada))
; (@Op12_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
        PUBLIC  @Op13_0042$qnv
@Op13_0042$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0042))
        PUBLIC  @Op13_0313$qnv
@Op13_0313$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0313))
        PUBLIC  @Op13_0684$qnv
@Op13_0684$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0684))
        PUBLIC  @Op13_0856$qnv
@Op13_0856$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0856))
        PUBLIC  @Op13_0905$qnv
@Op13_0905$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0905))
        PUBLIC  @Op13_0929$qnv
@Op13_0929$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0929))
        PUBLIC  @Op13_0b02$qnv
@Op13_0b02$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0b02))
        PUBLIC  @Op13_0bc7$qnv
@Op13_0bc7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0bc7))
        PUBLIC  @Op13_0caa$qnv
@Op13_0caa$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0caa))
        PUBLIC  @Op13_0cc3$qnv
@Op13_0cc3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0cc3))
        PUBLIC  @Op13_0d89$qnv
@Op13_0d89$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0d89))
        PUBLIC  @Op13_0e88$qnv
@Op13_0e88$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0e88))
        PUBLIC  @Op13_0f29$qnv
@Op13_0f29$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0f29))
        PUBLIC  @Op13_0f8f$qnv
@Op13_0f8f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x0f8f))
        PUBLIC  @Op13_1bed$qnv
@Op13_1bed$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x1bed))
        PUBLIC  @Op13_1dbd$qnv
@Op13_1dbd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x1dbd))
        PUBLIC  @Op13_2269$qnv
@Op13_2269$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x2269))
        PUBLIC  @Op13_22c3$qnv
@Op13_22c3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x22c3))
        PUBLIC  @Op13_26f9$qnv
@Op13_26f9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x26f9))
        PUBLIC  @Op13_2781$qnv
@Op13_2781$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x2781))
        PUBLIC  @Op13_2834$qnv
@Op13_2834$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x2834))
        PUBLIC  @Op13_2a45$qnv
@Op13_2a45$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x2a45))
        PUBLIC  @Op13_2adf$qnv
@Op13_2adf$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x2adf))
        PUBLIC  @Op13_2d4e$qnv
@Op13_2d4e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x2d4e))
        PUBLIC  @Op13_2fcc$qnv
@Op13_2fcc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x2fcc))
        PUBLIC  @Op13_30b4$qnv
@Op13_30b4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x30b4))
        PUBLIC  @Op13_3686$qnv
@Op13_3686$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x3686))
        PUBLIC  @Op13_36a6$qnv
@Op13_36a6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x36a6))
        PUBLIC  @Op13_370a$qnv
@Op13_370a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x370a))
        PUBLIC  @Op13_39c9$qnv
@Op13_39c9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x39c9))
        PUBLIC  @Op13_3c24$qnv
@Op13_3c24$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x3c24))
        PUBLIC  @Op13_3d5e$qnv
@Op13_3d5e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x3d5e))
        PUBLIC  @Op13_3de1$qnv
@Op13_3de1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x3de1))
        PUBLIC  @Op13_3e03$qnv
@Op13_3e03$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x3e03))
        PUBLIC  @Op13_3e56$qnv
@Op13_3e56$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x3e56))
        PUBLIC  @Op13_4116$qnv
@Op13_4116$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x4116))
        PUBLIC  @Op13_415b$qnv
@Op13_415b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x415b))
        PUBLIC  @Op13_4675$qnv
@Op13_4675$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x4675))
        PUBLIC  @Op13_482a$qnv
@Op13_482a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x482a))
        PUBLIC  @Op13_483f$qnv
@Op13_483f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x483f))
        PUBLIC  @Op13_4856$qnv
@Op13_4856$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x4856))
        PUBLIC  @Op13_4c63$qnv
@Op13_4c63$qnv:
        DB 0CBh                         ; retf - inert (scaffold (13,0x4c63))
        PUBLIC  @Op14_0000$qnv
@Op14_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x0000))
        PUBLIC  @Op14_0bad$qnv
@Op14_0bad$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x0bad))
        PUBLIC  @Op14_0c92$qnv
@Op14_0c92$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x0c92))
        PUBLIC  @Op14_0d30$qnv
@Op14_0d30$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x0d30))
        PUBLIC  @Op14_0de7$qnv
@Op14_0de7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x0de7))
        PUBLIC  @Op14_10a6$qnv
@Op14_10a6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x10a6))
        PUBLIC  @Op14_141c$qnv
@Op14_141c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x141c))
        PUBLIC  @Op14_15f6$qnv
@Op14_15f6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x15f6))
        PUBLIC  @Op14_18e0$qnv
@Op14_18e0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x18e0))
        PUBLIC  @Op14_1930$qnv
@Op14_1930$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x1930))
        PUBLIC  @Op14_1980$qnv
@Op14_1980$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x1980))
        PUBLIC  @Op14_1aea$qnv
@Op14_1aea$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x1aea))
        PUBLIC  @Op14_1d72$qnv
@Op14_1d72$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x1d72))
        PUBLIC  @Op14_1f3a$qnv
@Op14_1f3a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x1f3a))
        PUBLIC  @Op14_2187$qnv
@Op14_2187$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x2187))
        PUBLIC  @Op14_2499$qnv
@Op14_2499$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x2499))
        PUBLIC  @Op14_42cd$qnv
@Op14_42cd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x42cd))
        PUBLIC  @Op14_44fb$qnv
@Op14_44fb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x44fb))
        PUBLIC  @Op14_46d1$qnv
@Op14_46d1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x46d1))
        PUBLIC  @Op14_4e4e$qnv
@Op14_4e4e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x4e4e))
        PUBLIC  @Op14_5125$qnv
@Op14_5125$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x5125))
        PUBLIC  @Op14_531c$qnv
@Op14_531c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x531c))
        PUBLIC  @Op14_5496$qnv
@Op14_5496$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x5496))
        PUBLIC  @Op14_580c$qnv
@Op14_580c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x580c))
        PUBLIC  @Op14_5af6$qnv
@Op14_5af6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x5af6))
        PUBLIC  @Op14_5b92$qnv
@Op14_5b92$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x5b92))
        PUBLIC  @Op14_5dec$qnv
@Op14_5dec$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x5dec))
        PUBLIC  @Op17_03cc$qnv
@Op17_03cc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x03cc))
        PUBLIC  @Op17_0d2e$qnv
@Op17_0d2e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0d2e))
        PUBLIC  @Op20_1118$qnv
@Op20_1118$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1118))
        PUBLIC  @Op20_1aa1$qnv
@Op20_1aa1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1aa1))
        PUBLIC  @Op20_1eca$qnv
@Op20_1eca$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1eca))
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
        PUBLIC  @Op22_0185$qnv
@Op22_0185$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0185))
        PUBLIC  @Op22_04ae$qnv
@Op22_04ae$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x04ae))
        PUBLIC  @Op22_0689$qnv
@Op22_0689$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0689))
        PUBLIC  @Op22_06fa$qnv
@Op22_06fa$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x06fa))
        PUBLIC  @Op22_0740$qnv
@Op22_0740$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0740))
        PUBLIC  @Op22_0afe$qnv
@Op22_0afe$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0afe))
        PUBLIC  @Op22_0b85$qnv
@Op22_0b85$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0b85))
        PUBLIC  @Op22_0bdb$qnv
@Op22_0bdb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0bdb))
        PUBLIC  @Op22_0e38$qnv
@Op22_0e38$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0e38))
        PUBLIC  @Op22_0fff$qnv
@Op22_0fff$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0fff))
; (@Op25_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
        PUBLIC  @Op28_0000$qnv
@Op28_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0000))
        PUBLIC  @Op28_0090$qnv
@Op28_0090$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0090))
        PUBLIC  @Op29_0e17$qnv
@Op29_0e17$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0e17))
        PUBLIC  @Op31_2475$qnv
@Op31_2475$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2475) UNLOCK-side fixdelta)
        PUBLIC  @Op31_24b9$qnv
@Op31_24b9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x24b9) HH16-side fixdelta)
        PUBLIC  @Op31_2994$qnv
@Op31_2994$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2994) UNLOCK-side fixdelta)
        PUBLIC  @Op31_2a0f$qnv
@Op31_2a0f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2a0f) HH16-side fixdelta)
        PUBLIC  @Op31_315a$qnv
@Op31_315a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x315a) UNLOCK-side fixdelta)
        PUBLIC  @Op31_31ed$qnv
@Op31_31ed$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x31ed) HH16-side fixdelta)
        PUBLIC  @Op31_3253$qnv
@Op31_3253$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3253) UNLOCK-side fixdelta)
        PUBLIC  @Op31_32e6$qnv
@Op31_32e6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x32e6) HH16-side fixdelta)
        PUBLIC  @Op31_3371$qnv
@Op31_3371$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3371) UNLOCK-side fixdelta)
        PUBLIC  @Op31_3404$qnv
@Op31_3404$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3404) HH16-side fixdelta)
        PUBLIC  @Op31_3d62$qnv
@Op31_3d62$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3d62) UNLOCK-side fixdelta)
        PUBLIC  @Op31_3e52$qnv
@Op31_3e52$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3e52) HH16-side fixdelta)
        PUBLIC  @Op31_438d$qnv
@Op31_438d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x438d) UNLOCK-side fixdelta)
        PUBLIC  @Op31_4467$qnv
@Op31_4467$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x4467) UNLOCK-side fixdelta)
        PUBLIC  @Op31_447d$qnv
@Op31_447d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x447d) HH16-side fixdelta)
        PUBLIC  @Op31_4557$qnv
@Op31_4557$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x4557) HH16-side fixdelta)
        PUBLIC  @Op31_45ff$qnv
@Op31_45ff$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x45ff) UNLOCK-side fixdelta)
        PUBLIC  @Op31_469d$qnv
@Op31_469d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x469d) UNLOCK-side fixdelta)
        PUBLIC  @Op31_46ef$qnv
@Op31_46ef$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x46ef) HH16-side fixdelta)
        PUBLIC  @Op31_478d$qnv
@Op31_478d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x478d) HH16-side fixdelta)
        PUBLIC  @Op31_4f2b$qnv
@Op31_4f2b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x4f2b) UNLOCK-side fixdelta)
        PUBLIC  @Op31_501b$qnv
@Op31_501b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x501b) HH16-side fixdelta)
        PUBLIC  @Op31_5f66$qnv
@Op31_5f66$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x5f66) UNLOCK-side fixdelta)
        PUBLIC  @Op31_6021$qnv
@Op31_6021$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x6021) UNLOCK-side fixdelta)
        PUBLIC  @Op31_6056$qnv
@Op31_6056$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x6056) HH16-side fixdelta)
        PUBLIC  @Op31_6111$qnv
@Op31_6111$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x6111) HH16-side fixdelta)
        PUBLIC  @Op31_6a5e$qnv
@Op31_6a5e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x6a5e) UNLOCK-side fixdelta)
        PUBLIC  @Op31_6b4e$qnv
@Op31_6b4e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x6b4e) HH16-side fixdelta)
; (@Op35_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
        PUBLIC  @Op36_01ad$qnv
@Op36_01ad$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x01ad))
        PUBLIC  @Op37_03cc$qnv
@Op37_03cc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x03cc))
        PUBLIC  @Op37_05e2$qnv
@Op37_05e2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x05e2))
        PUBLIC  @Op37_0606$qnv
@Op37_0606$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0606))
        PUBLIC  @Op37_062a$qnv
@Op37_062a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x062a))
        PUBLIC  @Op37_064e$qnv
@Op37_064e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x064e))
        PUBLIC  @Op37_0672$qnv
@Op37_0672$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0672))
        PUBLIC  @Op37_0d25$qnv
@Op37_0d25$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0d25))
        PUBLIC  @Op37_0d60$qnv
@Op37_0d60$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0d60))
        PUBLIC  @Op37_0d82$qnv
@Op37_0d82$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0d82))
        PUBLIC  @Op37_0da4$qnv
@Op37_0da4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0da4))
        PUBLIC  @Op37_0fbc$qnv
@Op37_0fbc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0fbc))
        PUBLIC  @Op37_1349$qnv
@Op37_1349$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x1349))
        PUBLIC  @Op37_1498$qnv
@Op37_1498$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x1498))
        PUBLIC  @Op38_05bb$qnv
@Op38_05bb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (38,0x05bb))
        PUBLIC  @Op39_0079$qnv
@Op39_0079$qnv:
        DB 0CBh                         ; retf - inert (scaffold (39,0x0079))

; W-8 union (ticket 001-exe-w8, run 20261024-1200, tool-derived
; residual via x640_build.py): +158 inert publics for the wired
; SEG34C/SEG18C/SEG12C/SEG25C demand surface (104 two-sided + the
; one-sided fixdelta pairs H 27 / U 27 - the EXT43 union covers both
; sides of the link; each link uses only its side's names). Names at
; LANDED-provider offsets (6/8/11/17/18/20/22/25/29/30/36/37/38) are
; the honest debt class - they retire when those providers' mint sets
; extend (the W-5/W-6/W-7 precedent).

        PUBLIC  @Op1_1600$qnv
@Op1_1600$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x1600))
        PUBLIC  @Op1_3d10$qnv
@Op1_3d10$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3d10))
        PUBLIC  @Op1_4a6b$qnv
@Op1_4a6b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4a6b))
; (@Op4_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
        PUBLIC  @Op5_0048$qnv
@Op5_0048$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0048))
        PUBLIC  @Op5_013b$qnv
@Op5_013b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x013b))
        PUBLIC  @Op5_0916$qnv
@Op5_0916$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0916))
        PUBLIC  @Op5_10b0$qnv
@Op5_10b0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x10b0))
        PUBLIC  @Op5_1321$qnv
@Op5_1321$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x1321))
        PUBLIC  @Op5_1412$qnv
@Op5_1412$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x1412))
        PUBLIC  @Op5_28ad$qnv
@Op5_28ad$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x28ad) HH16-side fixdelta)
        PUBLIC  @Op5_2939$qnv
@Op5_2939$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2939) HH16-side fixdelta)
        PUBLIC  @Op5_2987$qnv
@Op5_2987$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2987) HH16-side fixdelta)
        PUBLIC  @Op5_29c1$qnv
@Op5_29c1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x29c1) HH16-side fixdelta)
        PUBLIC  @Op5_29d5$qnv
@Op5_29d5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x29d5) UNLOCK-side fixdelta)
        PUBLIC  @Op5_29f5$qnv
@Op5_29f5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x29f5) HH16-side fixdelta)
        PUBLIC  @Op5_2a27$qnv
@Op5_2a27$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2a27) HH16-side fixdelta)
        PUBLIC  @Op5_2a61$qnv
@Op5_2a61$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2a61) UNLOCK-side fixdelta)
        PUBLIC  @Op5_2aaf$qnv
@Op5_2aaf$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2aaf) UNLOCK-side fixdelta)
        PUBLIC  @Op5_2ae9$qnv
@Op5_2ae9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2ae9) UNLOCK-side fixdelta)
        PUBLIC  @Op5_2b1d$qnv
@Op5_2b1d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2b1d) UNLOCK-side fixdelta)
        PUBLIC  @Op5_2b4f$qnv
@Op5_2b4f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x2b4f) UNLOCK-side fixdelta)
        PUBLIC  @Op6_0000$qnv
@Op6_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (6,0x0000))
        PUBLIC  @Op8_00d0$qnv
@Op8_00d0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x00d0))
        PUBLIC  @Op8_0105$qnv
@Op8_0105$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0105))
        PUBLIC  @Op8_0131$qnv
@Op8_0131$qnv:
        DB 0CBh                         ; retf - inert (scaffold (8,0x0131))
        PUBLIC  @Op11_129e$qnv
@Op11_129e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x129e))
        PUBLIC  @Op11_13d9$qnv
@Op11_13d9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x13d9))
        PUBLIC  @Op11_179c$qnv
@Op11_179c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x179c))
        PUBLIC  @Op11_17d7$qnv
@Op11_17d7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x17d7))
        PUBLIC  @Op11_1878$qnv
@Op11_1878$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x1878))
        PUBLIC  @Op11_18b5$qnv
@Op11_18b5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x18b5))
        PUBLIC  @Op11_18ec$qnv
@Op11_18ec$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x18ec))
        PUBLIC  @Op11_1929$qnv
@Op11_1929$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x1929))
        PUBLIC  @Op11_195c$qnv
@Op11_195c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x195c))
        PUBLIC  @Op11_198a$qnv
@Op11_198a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x198a))
        PUBLIC  @Op17_00f6$qnv
@Op17_00f6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x00f6))
        PUBLIC  @Op17_0127$qnv
@Op17_0127$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0127))
        PUBLIC  @Op17_020c$qnv
@Op17_020c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x020c))
        PUBLIC  @Op17_0252$qnv
@Op17_0252$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0252))
        PUBLIC  @Op17_0298$qnv
@Op17_0298$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0298))
        PUBLIC  @Op17_0388$qnv
@Op17_0388$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0388))
        PUBLIC  @Op17_0415$qnv
@Op17_0415$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0415))
        PUBLIC  @Op17_044f$qnv
@Op17_044f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x044f))
        PUBLIC  @Op17_0575$qnv
@Op17_0575$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0575))
        PUBLIC  @Op17_05af$qnv
@Op17_05af$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x05af))
        PUBLIC  @Op17_05e7$qnv
@Op17_05e7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x05e7))
        PUBLIC  @Op17_065d$qnv
@Op17_065d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x065d))
        PUBLIC  @Op17_1bbe$qnv
@Op17_1bbe$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x1bbe))
        PUBLIC  @Op18_00f0$qnv
@Op18_00f0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x00f0))
        PUBLIC  @Op20_03ad$qnv
@Op20_03ad$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x03ad))
        PUBLIC  @Op20_047d$qnv
@Op20_047d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x047d))
        PUBLIC  @Op20_0499$qnv
@Op20_0499$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0499))
        PUBLIC  @Op20_04c9$qnv
@Op20_04c9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x04c9))
        PUBLIC  @Op20_0ae1$qnv
@Op20_0ae1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0ae1))
        PUBLIC  @Op20_0b24$qnv
@Op20_0b24$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0b24))
        PUBLIC  @Op20_0b82$qnv
@Op20_0b82$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0b82))
        PUBLIC  @Op20_0d9f$qnv
@Op20_0d9f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0d9f))
        PUBLIC  @Op20_0e11$qnv
@Op20_0e11$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0e11))
        PUBLIC  @Op20_0ee5$qnv
@Op20_0ee5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0ee5))
        PUBLIC  @Op20_0f34$qnv
@Op20_0f34$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0f34))
        PUBLIC  @Op20_1019$qnv
@Op20_1019$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1019))
        PUBLIC  @Op20_1679$qnv
@Op20_1679$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1679))
        PUBLIC  @Op20_1696$qnv
@Op20_1696$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1696))
        PUBLIC  @Op20_16d0$qnv
@Op20_16d0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x16d0))
        PUBLIC  @Op20_1744$qnv
@Op20_1744$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1744))
        PUBLIC  @Op20_1798$qnv
@Op20_1798$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1798))
        PUBLIC  @Op20_17ad$qnv
@Op20_17ad$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x17ad))
        PUBLIC  @Op20_1fa3$qnv
@Op20_1fa3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1fa3))
        PUBLIC  @Op20_1fdc$qnv
@Op20_1fdc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1fdc))
        PUBLIC  @Op20_202b$qnv
@Op20_202b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x202b))
        PUBLIC  @Op20_2302$qnv
@Op20_2302$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x2302))
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
        PUBLIC  @Op22_08b6$qnv
@Op22_08b6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x08b6))
        PUBLIC  @Op22_08df$qnv
@Op22_08df$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x08df))
        PUBLIC  @Op22_0944$qnv
@Op22_0944$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0944))
; (@Op23_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
        PUBLIC  @Op25_0512$qnv
@Op25_0512$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0512))
        PUBLIC  @Op25_074e$qnv
@Op25_074e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x074e))
        PUBLIC  @Op25_07e9$qnv
@Op25_07e9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x07e9))
        PUBLIC  @Op25_082f$qnv
@Op25_082f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x082f))
        PUBLIC  @Op25_085c$qnv
@Op25_085c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x085c))
        PUBLIC  @Op25_11ff$qnv
@Op25_11ff$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x11ff))
        PUBLIC  @Op25_123d$qnv
@Op25_123d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x123d))
        PUBLIC  @Op29_0bd2$qnv
@Op29_0bd2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0bd2))
        PUBLIC  @Op30_01d3$qnv
@Op30_01d3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (30,0x01d3))
        PUBLIC  @Op30_02ec$qnv
@Op30_02ec$qnv:
        DB 0CBh                         ; retf - inert (scaffold (30,0x02ec))
        PUBLIC  @Op30_03c4$qnv
@Op30_03c4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (30,0x03c4))
        PUBLIC  @Op30_061e$qnv
@Op30_061e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (30,0x061e))
        PUBLIC  @Op30_06d3$qnv
@Op30_06d3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (30,0x06d3))
        PUBLIC  @Op31_144d$qnv
@Op31_144d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x144d) UNLOCK-side fixdelta)
        PUBLIC  @Op31_1486$qnv
@Op31_1486$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x1486) UNLOCK-side fixdelta)
        PUBLIC  @Op31_1491$qnv
@Op31_1491$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x1491) HH16-side fixdelta)
        PUBLIC  @Op31_14ca$qnv
@Op31_14ca$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x14ca) HH16-side fixdelta)
        PUBLIC  @Op31_1644$qnv
@Op31_1644$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x1644) UNLOCK-side fixdelta)
        PUBLIC  @Op31_1688$qnv
@Op31_1688$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x1688) HH16-side fixdelta)
        PUBLIC  @Op31_2b35$qnv
@Op31_2b35$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2b35) UNLOCK-side fixdelta)
        PUBLIC  @Op31_2b66$qnv
@Op31_2b66$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2b66) UNLOCK-side fixdelta)
        PUBLIC  @Op31_2b91$qnv
@Op31_2b91$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2b91) UNLOCK-side fixdelta)
        PUBLIC  @Op31_2bb0$qnv
@Op31_2bb0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2bb0) HH16-side fixdelta)
        PUBLIC  @Op31_2be1$qnv
@Op31_2be1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2be1) HH16-side fixdelta)
        PUBLIC  @Op31_2c0c$qnv
@Op31_2c0c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2c0c) HH16-side fixdelta)
        PUBLIC  @Op31_2cda$qnv
@Op31_2cda$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2cda) UNLOCK-side fixdelta)
        PUBLIC  @Op31_2d55$qnv
@Op31_2d55$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2d55) HH16-side fixdelta)
        PUBLIC  @Op31_33b9$qnv
@Op31_33b9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x33b9) UNLOCK-side fixdelta)
        PUBLIC  @Op31_344c$qnv
@Op31_344c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x344c) HH16-side fixdelta)
        PUBLIC  @Op31_3677$qnv
@Op31_3677$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3677) UNLOCK-side fixdelta)
        PUBLIC  @Op31_370a$qnv
@Op31_370a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x370a) HH16-side fixdelta)
        PUBLIC  @Op31_376f$qnv
@Op31_376f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x376f) UNLOCK-side fixdelta)
        PUBLIC  @Op31_3837$qnv
@Op31_3837$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3837) HH16-side fixdelta)
        PUBLIC  @Op31_46f9$qnv
@Op31_46f9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x46f9) UNLOCK-side fixdelta)
        PUBLIC  @Op31_47e9$qnv
@Op31_47e9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x47e9) HH16-side fixdelta)
        PUBLIC  @Op31_5e7a$qnv
@Op31_5e7a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x5e7a) UNLOCK-side fixdelta)
        PUBLIC  @Op31_5f6a$qnv
@Op31_5f6a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x5f6a) HH16-side fixdelta)
        PUBLIC  @Op31_60cd$qnv
@Op31_60cd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x60cd) UNLOCK-side fixdelta)
        PUBLIC  @Op31_615f$qnv
@Op31_615f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x615f) UNLOCK-side fixdelta)
        PUBLIC  @Op31_61bd$qnv
@Op31_61bd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x61bd) HH16-side fixdelta)
        PUBLIC  @Op31_6216$qnv
@Op31_6216$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x6216) UNLOCK-side fixdelta)
        PUBLIC  @Op31_624f$qnv
@Op31_624f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x624f) HH16-side fixdelta)
        PUBLIC  @Op31_6306$qnv
@Op31_6306$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x6306) HH16-side fixdelta)
; (@Op33/35_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
        PUBLIC  @Op36_0d34$qnv
@Op36_0d34$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x0d34))
        PUBLIC  @Op36_0f5b$qnv
@Op36_0f5b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x0f5b))
        PUBLIC  @Op36_0ff7$qnv
@Op36_0ff7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (36,0x0ff7))
        PUBLIC  @Op37_0404$qnv
@Op37_0404$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0404))
        PUBLIC  @Op37_0419$qnv
@Op37_0419$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0419))
        PUBLIC  @Op37_153d$qnv
@Op37_153d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x153d))
        PUBLIC  @Op38_0fdb$qnv
@Op38_0fdb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (38,0x0fdb))

; W-9 union (ticket 001-exe-w9, run 20261024-1400, tool-derived
; residual via x649_build.py): +93 inert publics for the wired
; SEG4C/SEG21C/SEG24C demand surface (79 two-sided + the
; one-sided fixdelta pairs H 7 / U 7 - the EXT43 union covers both
; sides of the link; each link uses only its side's names). Names at
; LANDED-provider offsets (3/4/10/11/17/18/20/21/22/25/28/29/32/33)
; and PAD-provider offsets (5/16/23/31/35) are the honest debt class
; - they retire when those providers' mint sets extend (the
; W-5/W-6/W-7/W-8 precedent).

        PUBLIC  @Op3_0d23$qnv
@Op3_0d23$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x0d23))
        PUBLIC  @Op3_107a$qnv
@Op3_107a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x107a))
        PUBLIC  @Op3_2280$qnv
@Op3_2280$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x2280))
        PUBLIC  @Op3_2338$qnv
@Op3_2338$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x2338))
        PUBLIC  @Op3_2360$qnv
@Op3_2360$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x2360))
        PUBLIC  @Op3_255c$qnv
@Op3_255c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x255c))
        PUBLIC  @Op3_2584$qnv
@Op3_2584$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x2584))
        PUBLIC  @Op3_2bb9$qnv
@Op3_2bb9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (3,0x2bb9))
        PUBLIC  @Op4_1648$qnv
@Op4_1648$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x1648))
        PUBLIC  @Op4_165d$qnv
@Op4_165d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x165d))
        PUBLIC  @Op4_1b5d$qnv
@Op4_1b5d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x1b5d))
        PUBLIC  @Op4_1b99$qnv
@Op4_1b99$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x1b99))
        PUBLIC  @Op5_13c3$qnv
@Op5_13c3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x13c3))
        PUBLIC  @Op10_0000$qnv
@Op10_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (10,0x0000))
        PUBLIC  @Op10_1cce$qnv
@Op10_1cce$qnv:
        DB 0CBh                         ; retf - inert (scaffold (10,0x1cce))
        PUBLIC  @Op10_1ced$qnv
@Op10_1ced$qnv:
        DB 0CBh                         ; retf - inert (scaffold (10,0x1ced))
        PUBLIC  @Op11_19cf$qnv
@Op11_19cf$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x19cf))
        PUBLIC  @Op11_1a11$qnv
@Op11_1a11$qnv:
        DB 0CBh                         ; retf - inert (scaffold (11,0x1a11))
; (@Op16_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
        PUBLIC  @Op17_02ca$qnv
@Op17_02ca$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x02ca))
        PUBLIC  @Op17_063e$qnv
@Op17_063e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x063e))
        PUBLIC  @Op17_0a15$qnv
@Op17_0a15$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0a15))
        PUBLIC  @Op17_0a79$qnv
@Op17_0a79$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0a79))
        PUBLIC  @Op17_0c11$qnv
@Op17_0c11$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0c11))
        PUBLIC  @Op17_0fba$qnv
@Op17_0fba$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0fba))
        PUBLIC  @Op17_15f2$qnv
@Op17_15f2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x15f2))
        PUBLIC  @Op18_00b9$qnv
@Op18_00b9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x00b9))
        PUBLIC  @Op18_13ff$qnv
@Op18_13ff$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x13ff))
        PUBLIC  @Op20_0000$qnv
@Op20_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0000))
        PUBLIC  @Op20_001f$qnv
@Op20_001f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x001f))
        PUBLIC  @Op20_04fb$qnv
@Op20_04fb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x04fb))
        PUBLIC  @Op20_053d$qnv
@Op20_053d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x053d))
        PUBLIC  @Op20_0c95$qnv
@Op20_0c95$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0c95))
        PUBLIC  @Op20_0cb1$qnv
@Op20_0cb1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0cb1))
        PUBLIC  @Op20_0ced$qnv
@Op20_0ced$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0ced))
        PUBLIC  @Op20_0d29$qnv
@Op20_0d29$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0d29))
        PUBLIC  @Op20_0d75$qnv
@Op20_0d75$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0d75))
        PUBLIC  @Op20_1060$qnv
@Op20_1060$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1060))
        PUBLIC  @Op20_1ac5$qnv
@Op20_1ac5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x1ac5))
        PUBLIC  @Op21_15db$qnv
@Op21_15db$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x15db))
        PUBLIC  @Op21_16a1$qnv
@Op21_16a1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x16a1))
        PUBLIC  @Op21_1725$qnv
@Op21_1725$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x1725))
        PUBLIC  @Op21_1873$qnv
@Op21_1873$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x1873))
        PUBLIC  @Op21_197b$qnv
@Op21_197b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x197b))
        PUBLIC  @Op21_19ba$qnv
@Op21_19ba$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x19ba))
        PUBLIC  @Op22_0763$qnv
@Op22_0763$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0763))
; (@Op23_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
        PUBLIC  @Op25_099b$qnv
@Op25_099b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x099b))
        PUBLIC  @Op25_1224$qnv
@Op25_1224$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x1224))
        PUBLIC  @Op25_134c$qnv
@Op25_134c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x134c))
        PUBLIC  @Op25_13e3$qnv
@Op25_13e3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x13e3))
        PUBLIC  @Op25_148e$qnv
@Op25_148e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x148e))
        PUBLIC  @Op25_14f4$qnv
@Op25_14f4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x14f4))
        PUBLIC  @Op25_158a$qnv
@Op25_158a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x158a))
        PUBLIC  @Op25_1a62$qnv
@Op25_1a62$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x1a62))
        PUBLIC  @Op25_1b8a$qnv
@Op25_1b8a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x1b8a))
        PUBLIC  @Op25_1c44$qnv
@Op25_1c44$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x1c44))
        PUBLIC  @Op25_1ed2$qnv
@Op25_1ed2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x1ed2))
        PUBLIC  @Op28_0e48$qnv
@Op28_0e48$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0e48))
        PUBLIC  @Op28_0e75$qnv
@Op28_0e75$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0e75))
        PUBLIC  @Op28_0e8f$qnv
@Op28_0e8f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0e8f))
        PUBLIC  @Op28_0f01$qnv
@Op28_0f01$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0f01))
        PUBLIC  @Op28_0f7d$qnv
@Op28_0f7d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (28,0x0f7d))
        PUBLIC  @Op29_0416$qnv
@Op29_0416$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0416))
        PUBLIC  @Op29_0599$qnv
@Op29_0599$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0599))
        PUBLIC  @Op31_0000$qnv
@Op31_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x0000))
        PUBLIC  @Op31_008b$qnv
@Op31_008b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x008b))
        PUBLIC  @Op31_0c0e$qnv
@Op31_0c0e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x0c0e) UNLOCK-side fixdelta)
        PUBLIC  @Op31_0c52$qnv
@Op31_0c52$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x0c52) HH16-side fixdelta)
        PUBLIC  @Op31_0c74$qnv
@Op31_0c74$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x0c74) UNLOCK-side fixdelta)
        PUBLIC  @Op31_0cb8$qnv
@Op31_0cb8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x0cb8) HH16-side fixdelta)
        PUBLIC  @Op31_5e40$qnv
@Op31_5e40$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x5e40) UNLOCK-side fixdelta)
        PUBLIC  @Op31_5f30$qnv
@Op31_5f30$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x5f30) HH16-side fixdelta)
        PUBLIC  @Op32_0021$qnv
@Op32_0021$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x0021))
        PUBLIC  @Op32_0088$qnv
@Op32_0088$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x0088))
        PUBLIC  @Op32_00f1$qnv
@Op32_00f1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x00f1))
        PUBLIC  @Op32_01ec$qnv
@Op32_01ec$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x01ec))
        PUBLIC  @Op32_02b6$qnv
@Op32_02b6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x02b6))
        PUBLIC  @Op32_0324$qnv
@Op32_0324$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x0324))
; (@Op33/35_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)

; W-10a union (ticket 001-exe-w10a, run 20261024-1600, tool-derived
; residual via x660_build.py): inert publics for the relay
; SEG33C/SEG23C/SEG16C/SEG35C demand surface - the per-side offsets
; of the relay staircase (the EXT43 union covers both sides of the
; link; each link uses only its side's names). Names into the
; still-unlanded ords (5/31/2/39/43) and landed providers at
; unminted offsets are the honest debt class - they retire when
; those providers' mint sets extend (the W-5/W-6/W-7/W-8/W-9
; precedent).

        PUBLIC  @Op1_1598$qnv
@Op1_1598$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x1598))
        PUBLIC  @Op1_1634$qnv
@Op1_1634$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x1634))
        PUBLIC  @Op1_1f34$qnv
@Op1_1f34$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x1f34))
        PUBLIC  @Op1_4b6f$qnv
@Op1_4b6f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4b6f))
        PUBLIC  @Op4_0e30$qnv
@Op4_0e30$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x0e30))
        PUBLIC  @Op4_0e48$qnv
@Op4_0e48$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x0e48))
        PUBLIC  @Op4_177a$qnv
@Op4_177a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x177a))
        PUBLIC  @Op4_1bf0$qnv
@Op4_1bf0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (4,0x1bf0))
        PUBLIC  @Op5_13f3$qnv
@Op5_13f3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x13f3))
        PUBLIC  @Op5_217f$qnv
@Op5_217f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x217f) HH16-side relay demand)
        PUBLIC  @Op5_22a7$qnv
@Op5_22a7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x22a7) UNLOCK-side relay demand)
        PUBLIC  @Op6_00b9$qnv
@Op6_00b9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (6,0x00b9))
        PUBLIC  @Op12_0056$qnv
@Op12_0056$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x0056))
        PUBLIC  @Op12_00aa$qnv
@Op12_00aa$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x00aa))
        PUBLIC  @Op12_00e8$qnv
@Op12_00e8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x00e8))
        PUBLIC  @Op12_0134$qnv
@Op12_0134$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x0134))
        PUBLIC  @Op12_016e$qnv
@Op12_016e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x016e))
        PUBLIC  @Op12_01a0$qnv
@Op12_01a0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x01a0))
        PUBLIC  @Op12_01d0$qnv
@Op12_01d0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x01d0))
        PUBLIC  @Op12_01fc$qnv
@Op12_01fc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x01fc))
        PUBLIC  @Op12_025b$qnv
@Op12_025b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x025b))
        PUBLIC  @Op12_0283$qnv
@Op12_0283$qnv:
        DB 0CBh                         ; retf - inert (scaffold (12,0x0283))
        PUBLIC  @Op17_0000$qnv
@Op17_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0000))
        PUBLIC  @Op17_0035$qnv
@Op17_0035$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0035))
        PUBLIC  @Op17_005c$qnv
@Op17_005c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x005c))
        PUBLIC  @Op17_00c0$qnv
@Op17_00c0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x00c0))
        PUBLIC  @Op17_0150$qnv
@Op17_0150$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0150))
        PUBLIC  @Op17_0177$qnv
@Op17_0177$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0177))
        PUBLIC  @Op17_019e$qnv
@Op17_019e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x019e))
        PUBLIC  @Op17_01d5$qnv
@Op17_01d5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x01d5))
        PUBLIC  @Op17_0b10$qnv
@Op17_0b10$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0b10))
        PUBLIC  @Op17_0f2d$qnv
@Op17_0f2d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0f2d))
        PUBLIC  @Op17_0f71$qnv
@Op17_0f71$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x0f71))
        PUBLIC  @Op17_106e$qnv
@Op17_106e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x106e))
        PUBLIC  @Op17_15c9$qnv
@Op17_15c9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x15c9))
        PUBLIC  @Op17_1b62$qnv
@Op17_1b62$qnv:
        DB 0CBh                         ; retf - inert (scaffold (17,0x1b62))
        PUBLIC  @Op18_0091$qnv
@Op18_0091$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x0091))
        PUBLIC  @Op18_076a$qnv
@Op18_076a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x076a))
        PUBLIC  @Op18_0784$qnv
@Op18_0784$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x0784))
        PUBLIC  @Op18_0799$qnv
@Op18_0799$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x0799))
        PUBLIC  @Op18_148b$qnv
@Op18_148b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x148b))
        PUBLIC  @Op18_1511$qnv
@Op18_1511$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x1511))
        PUBLIC  @Op18_155a$qnv
@Op18_155a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x155a))
        PUBLIC  @Op18_159b$qnv
@Op18_159b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (18,0x159b))
        PUBLIC  @Op20_05cf$qnv
@Op20_05cf$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x05cf))
        PUBLIC  @Op20_0c3f$qnv
@Op20_0c3f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (20,0x0c3f))
        PUBLIC  @Op21_02db$qnv
@Op21_02db$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x02db))
        PUBLIC  @Op21_02f5$qnv
@Op21_02f5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x02f5))
        PUBLIC  @Op21_14ec$qnv
@Op21_14ec$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x14ec))
        PUBLIC  @Op21_1bd2$qnv
@Op21_1bd2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x1bd2))
        PUBLIC  @Op21_1ce1$qnv
@Op21_1ce1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x1ce1))
        PUBLIC  @Op22_0080$qnv
@Op22_0080$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0080))
        PUBLIC  @Op22_014e$qnv
@Op22_014e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x014e))
        PUBLIC  @Op22_0855$qnv
@Op22_0855$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0855))
        PUBLIC  @Op22_0885$qnv
@Op22_0885$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x0885))
        PUBLIC  @Op22_10c5$qnv
@Op22_10c5$qnv:
        DB 0CBh                         ; retf - inert (scaffold (22,0x10c5))
        PUBLIC  @Op25_09c3$qnv
@Op25_09c3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x09c3))
        PUBLIC  @Op25_0a3a$qnv
@Op25_0a3a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0a3a) HH16-side relay demand)
        PUBLIC  @Op25_0afc$qnv
@Op25_0afc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0afc) HH16-side relay demand)
        PUBLIC  @Op25_0e81$qnv
@Op25_0e81$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0e81))
        PUBLIC  @Op25_0f32$qnv
@Op25_0f32$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0f32))
        PUBLIC  @Op25_0fbb$qnv
@Op25_0fbb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0fbb))
        PUBLIC  @Op29_0107$qnv
@Op29_0107$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0107))
        PUBLIC  @Op29_08ae$qnv
@Op29_08ae$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x08ae))
        PUBLIC  @Op29_0938$qnv
@Op29_0938$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0938))
        PUBLIC  @Op29_09be$qnv
@Op29_09be$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x09be))
        PUBLIC  @Op29_0db1$qnv
@Op29_0db1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0db1))
        PUBLIC  @Op29_0e8c$qnv
@Op29_0e8c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0e8c))
        PUBLIC  @Op29_0f9b$qnv
@Op29_0f9b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x0f9b))
        PUBLIC  @Op29_1157$qnv
@Op29_1157$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x1157))
        PUBLIC  @Op29_27fc$qnv
@Op29_27fc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x27fc))
        PUBLIC  @Op30_0053$qnv
@Op30_0053$qnv:
        DB 0CBh                         ; retf - inert (scaffold (30,0x0053))
        PUBLIC  @Op30_0715$qnv
@Op30_0715$qnv:
        DB 0CBh                         ; retf - inert (scaffold (30,0x0715))
        PUBLIC  @Op31_04a9$qnv
@Op31_04a9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x04a9) UNLOCK-side relay demand)
        PUBLIC  @Op31_04ed$qnv
@Op31_04ed$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x04ed) HH16-side relay demand)
        PUBLIC  @Op31_2673$qnv
@Op31_2673$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x2673) UNLOCK-side relay demand)
        PUBLIC  @Op31_26b7$qnv
@Op31_26b7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x26b7) HH16-side relay demand)
        PUBLIC  @Op31_36b4$qnv
@Op31_36b4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x36b4) UNLOCK-side relay demand)
        PUBLIC  @Op31_3748$qnv
@Op31_3748$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x3748) HH16-side relay demand)
        PUBLIC  @Op31_5c3d$qnv
@Op31_5c3d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x5c3d) UNLOCK-side relay demand)
        PUBLIC  @Op31_5d2d$qnv
@Op31_5d2d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x5d2d) HH16-side relay demand)
        PUBLIC  @Op31_67d7$qnv
@Op31_67d7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x67d7) UNLOCK-side relay demand)
        PUBLIC  @Op31_67f6$qnv
@Op31_67f6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x67f6) UNLOCK-side relay demand)
        PUBLIC  @Op31_68c7$qnv
@Op31_68c7$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x68c7) HH16-side relay demand)
        PUBLIC  @Op31_68e6$qnv
@Op31_68e6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (31,0x68e6) HH16-side relay demand)
        PUBLIC  @Op32_1555$qnv
@Op32_1555$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x1555))
        PUBLIC  @Op32_1888$qnv
@Op32_1888$qnv:
        DB 0CBh                         ; retf - inert (scaffold (32,0x1888))
        PUBLIC  @Op37_0000$qnv
@Op37_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x0000))
        PUBLIC  @Op37_012f$qnv
@Op37_012f$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x012f))
        PUBLIC  @Op37_15d9$qnv
@Op37_15d9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x15d9))
        PUBLIC  @Op37_16ba$qnv
@Op37_16ba$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x16ba))
        PUBLIC  @Op37_19ae$qnv
@Op37_19ae$qnv:
        DB 0CBh                         ; retf - inert (scaffold (37,0x19ae))
        PUBLIC  @Op39_0832$qnv
@Op39_0832$qnv:
        DB 0CBh                         ; retf - inert (scaffold (39,0x0832))

_TEXT   ENDS
        END
