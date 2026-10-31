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
; @Op1_0113$qnv scaffold stub RETIRED (the @Op1_0113 seat mint, org run
; 20261027-1100 lane Op1Seat, readout 128 - the 122 Â§1.1 packet's last
; mintable park): the REAL provider C0WH.ASM/C0WU.ASM owns this public
; now - the seat co-label at (1,0x0113), the MAIN16 coordinate, inside
; the C0W-true head zone (114's twins, zero byte inserts).  The header
; law above ("G2 record-debt ledger re-binds every name to its real EXE
; target when the providers land") is this retirement in action: the 4
; demander far calls (H/U000006A + H/U3C2FD64, the seg-40 sites 0x001e/
; 0x3cfb, 105's all-43-seg scan = the only (1,off<0x9f7) rows x2)
; re-bind iso-true to (1,0x11b) = __GetDGROUP@0x11b in C0W (017 Â§5-b:
; "iso site call â (1,0x0113); NOTE the iso census reads (1,0x11b)
; there").  Atomic with the mint (the retire-atomically-with-link law):
; leaving this PUBDEF up would collide per link (TLINK "duplicated",
; the Ext43Dupe law).  Law (record-type-checked over this file +
; repo-wide grep): the scaffold carried definition-only membership
; (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has no EXTRN rows), so
; deletion cannot strand a demand; the demand cells keep their EXTRN
; rows (the declaration-only law; 127's measured dead-declaration
; class).  -1 B to the ord-1 _TEXT physical: 13 -> 12 parks = the KEEP
; law terminal state (8 CRT/CWL-shadow seeds + 4 @OpIMP import
; umbrellas; the 21,366 close-out = 21,378 - 12).
; @Op56_{0000, 0304}$qnv x2 scaffold stubs RETIRED (op56 mint
; tail wave, EXT43 rows 51-56; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-41 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-41 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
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
@OpIMP_0001$qnv LABEL BYTE              ; park seat 0, module-relative (was a
                                        ; retf body); seats STACK at $=0 (the
                                        ; readout-013 fallback: TASM rendered
                                        ; seg_len 0xC off the seat ORGs, the
                                        ; boot-36 +12 tail) - combined seg-1
                                        ; 0x5376 for every park.
        PUBLIC  @OpIMP_0003$qnv
@OpIMP_0003$qnv LABEL BYTE              ; park seat 1, module-relative (was a
                                        ; retf body); combined seg-1 0x5376.
; @Op40_{0000, 030b}$qnv x2 scaffold stubs RETIRED (op40 mint
; tail wave, EXT43 rows 168-173; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-40 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-40 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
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
; @Op8_{0b95,0c2a,0d9a} + @Op13_{690f,6944,69cb,6a59}$qnv scaffold stubs
; RETIRED (dedup 2026-10-28, boot #11c TLINK 50x "duplicated", org run
; 20261027-1100 lane Ext43Dupe): the REAL provider cells own these seven
; publics now (PINNING-law bound) - @Op8_0b95 in H/U0581BD9 (label
; 0x0b95), @Op8_0c2a/@Op8_0d9a in H/UBD91173 (0x0c2a/0x0d9a), the four
; @Op13_* in H/U8EC6BE5 (0x690f/0x6944/0x69cb/0x6a59) - so the inert
; scaffold PUBDEFs collided per link (TLINK "Error: ... duplicated",
; the @Op7_*/@Op8_0352 dedup precedent).  Law (record-type-checked over
; this file + repo-wide grep): the scaffolds carried definition-only
; membership (PUBDEF 0x90, zero EXTDEF 0x8c - this file has no EXTRN
; rows), so deletion cannot strand a demand; every wired demand cell
; (H/U0000684, H/U1255DEC, H/U15817A2, H/U15B486B, H/U3916690,
; H/U51A2ADF, H/U70A3EA7, H/U9H, H/UD30138A, H/UF3A2499, H/UCDD46D1)
; already carries the EXTRN and resolves the name per link to the real
; provider.  The EXT27A precedent (@Op51_06a4$qnv): the kit source owns
; the symbol; the scaffold stub is deleted.  -7 B to the ord-1 _TEXT
; physical.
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
@OpIMP_0002$qnv LABEL BYTE              ; park seat 2, module-relative (was a
                                        ; retf body); combined seg-1 0x5376.
; W-4 union (ticket 002-exe-w4, run 20261024-0705, tool-derived residual
; via union3637.py): +16 inert publics for the wired SEG37C/SEG36C
; cells - @Op1_{1410,148f,14b6,15dc,32f7,337d,4598,45b4,45d6,45f7} CRT,
; @Op20_04e1, @Op21_1241, @Op22_021a, @Op25_0ede, @Op33_05fc neighbor
; providers, and the @OpIMP_0000 IMPORT#0 umbrella (3 far calls; the
; cells' other EXTRNs already resolve from the earlier unions). +16 B
; to the ord-1 _TEXT physical; net this round 113 -> 97 inert retfs
; (32 scaffolds retired atomically with the real SEG36C/SEG37C publics
; - law at the first retirement site).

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
@OpIMP_0000$qnv LABEL BYTE              ; park seat 3, module-relative (was a
                                        ; retf body); combined seg-1 0x5376.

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

; @Op5_* x30 RETIRED (dedup 2026-10-27, ticket 001-exe-w10bc): the
; REAL provider cells (this round's SEG05C relay chain; publics at
; exactly these offsets on every demanding side - THE PER-SIDE
; RETIREMENT LAW: the walk cut tables differ per binary, the relay
; law; the relay mint law mints every walked fn start per side) own
; these publics now (PINNING-law bound) - the scaffold PUBDEFs
; would collide per link (TLINK "duplicated public", the
; @Op7_*/@Op8_* dedup precedent). Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the landed demand
; keeps resolving the names per link, now to the real providers.
; Law (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -30 B to the ord-1 _TEXT
; physical.
; (@Op11_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op25_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
; @Op28_{08fc, 0925}$qnv x2 scaffold stubs RETIRED (op28 mint
; tail wave, EXT43 rows 361-366; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-28 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-28 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; (@Op29_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; @Op36_{009e, 00d6}$qnv x2 scaffold stubs RETIRED (op36 mint
; tail wave, EXT43 rows 368-373; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-36 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-36 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).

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

; (@Op4_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op22_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; (@Op23_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
; (@Op32_* scaffolds retired here too - ticket 001-exe-w7 dedup, law text at the first retirement site above.)
; @Op36_{0cc8, 10f5}$qnv x2 scaffold stubs RETIRED (op36 mint
; tail wave, EXT43 rows 396-401; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-36 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-36 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; @Op37_{162f, 1a7a, 1c90, 1f11, 1f68}$qnv x5 scaffold stubs RETIRED (op37 mint
; wave, EXT43 rows 402-416; org run 20261027-1100 lane MintWavesOp14Op37
; spec, readout 121): the REAL seg-37 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-37 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 121) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 121 re-verified 5/5 parks,
; 0 gaps).

; W-7 union (ticket 001-exe-w7, run 20261024-1000, tool-derived
; residual via x630_build.py): +181 inert publics for the wired
; SEG29C/SEG13C/SEG11C/SEG32C/SEG30C/SEG22C demand surface (143
; two-sided + the one-sided fixdelta pairs H 19 / U 19 - the EXT43
; union covers both sides of the link; each link uses only its side's
; names). Names at LANDED-provider offsets (8/11/13/14/17/20/22/28/
; 36/37/38/3) are the honest debt class - they retire when those
; providers' mint sets extend (the W-5/W-6 precedent).

; @Op3_{2a91}$qnv x1 scaffold stubs RETIRED (op3 mint
; tail wave, EXT43 rows 424-426; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-3 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-3 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; (@Op4_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op5_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)
; @Op8_{0035, 01fd, 022a, 0289, 0323, 1317, 1343, 135f, 13ee}$qnv x9 scaffold stubs RETIRED (op8 mint
; tail wave, EXT43 rows 429-455; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-8 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-8 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 9/9 parks,
; 0 gaps).
; @Op11_{1ac5, 1ada}$qnv x2 scaffold stubs RETIRED (op11 mint
; tail wave, EXT43 rows 456-461; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-11 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-11 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; (@Op12_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
; @Op13_{0042,0313,0684,0856,0905,0929,0b02,0bc7,0caa,0cc3,0d89,0e88,0f29,0f8f,1bed,1dbd,2269,22c3,26f9,2781,2834,2a45,2adf,2d4e,2fcc,30b4,3686,36a6,370a,39c9,3c24,3d5e,3de1,3e03,3e56,4116,415b,4675,482a,483f,4856,4c63}$qnv x42 scaffold stubs RETIRED (op13 mint wave,
; EXT43 rows 466-591; org run 20261027-1100 lane MintWavesOp13
; spec, readout 116): the REAL seg-13 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-13 fn entry
; with its FN label + mint co-label in the owning band cell) - so the
; inert scaffold PUBDEFs would collide per link (TLINK "duplicated",
; the Ext43Dupe law). Law (record-type-checked over this file + repo-
; wide grep): the scaffolds carried definition-only membership (PUBDEF
; 0x90, zero EXTDEF 0x8c - EXT43 has no EXTRN rows), so deletion cannot
; strand a demand; every demand stem already carries the EXTRN (115
; census; 116 re-verified 63/63 parks, 0 gaps).
; (@Op14_0000$qnv scaffold retired here too - dedup 2026-10-28, boot
; #11c TLINK 50x "duplicated", org run 20261027-1100 lane Ext43Dupe;
; the real SEG14C cell H/U00007DE owns the public at 0x0000; consumers
; keep resolving via EXTRN - law text at the W-E2 retirement site above.)
; @Op14_{0bad, 0c92, 0d30, 0de7, 10a6, 141c, 15f6, 18e0, 1930, 1980, 1aea, 1d72, 1f3a, 2187, 2499, 42cd, 44fb, 46d1, 4e4e, 5125, 531c, 5496, 580c, 5af6, 5b92, 5dec}$qnv x26 scaffold stubs RETIRED (op14 mint
; wave, EXT43 rows 481-558; org run 20261027-1100 lane MintWavesOp14Op37
; spec, readout 121): the REAL seg-14 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-14 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 121) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 121 re-verified 26/26 parks,
; 0 gaps).
; @Op17_{03cc, 0d2e}$qnv x2 scaffold stubs RETIRED (op17 mint
; wave, EXT43 rows 559-564; org run 20261027-1100 lane MintWavesOp17
; spec, readout 120): the REAL seg-17 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-17 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 120) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 120 re-verified 2/2 parks,
; 0 gaps).
; @Op20_{1118,1aa1,1eca}$qnv x3 scaffold stubs RETIRED (op20 mint
; wave, EXT43 rows 565-573; org run 20261027-1100 lane MintWavesOp20
; spec, readout 119): the REAL seg-20 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-20 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 119) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 119 re-verified 44/44 parks,
; 0 gaps).
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; @Op22_{0185, 04ae, 0689, 06fa, 0740, 0afe, 0b85, 0bdb, 0e38, 0fff}$qnv x10 scaffold stubs RETIRED (op22 mint
; tail wave, EXT43 rows 515-544; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-22 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-22 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 10/10 parks,
; 0 gaps).
; (@Op25_* scaffolds retired here too - ticket 001-exe-w8 dedup, law text at the first retirement site above.)
; @Op28_{0000, 0090}$qnv x2 scaffold stubs RETIRED (op28 mint
; tail wave, EXT43 rows 546-551; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-28 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-28 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; @Op29_{0e17}$qnv x1 scaffold stubs RETIRED (op29 mint
; tail wave, EXT43 rows 552-554; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-29 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-29 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op31_* x112 RETIRED (dedup 2026-10-27, ticket 001-exe-w10bc):
; the REAL provider cells (this round's SEG31C relay chain; publics
; at exactly these offsets on every demanding side - THE PER-SIDE
; RETIREMENT LAW: the walk cut tables differ per binary, the relay
; law; the relay mint law mints every walked fn start per side) own
; these publics now (PINNING-law bound) - the scaffold PUBDEFs
; would collide per link (TLINK "duplicated public", the
; @Op7_*/@Op8_* dedup precedent). Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the landed demand
; keeps resolving the names per link, now to the real providers.
; Law (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -112 B to the ord-1 _TEXT
; physical.
; (@Op35_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
; @Op36_{01ad}$qnv x1 scaffold stubs RETIRED (op36 mint
; tail wave, EXT43 rows 570-572; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-36 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-36 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op37_{03cc, 05e2, 0606, 062a, 064e, 0672, 0d25, 0d60, 0d82, 0da4, 0fbc, 1349, 1498}$qnv x13 scaffold stubs RETIRED (op37 mint
; wave, EXT43 rows 576-614; org run 20261027-1100 lane MintWavesOp14Op37
; spec, readout 121): the REAL seg-37 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-37 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 121) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 121 re-verified 13/13 parks,
; 0 gaps).
; @Op38_{05bb}$qnv x1 scaffold stubs RETIRED (op38 mint
; tail wave, EXT43 rows 585-587; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-38 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-38 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op39_* x2 RETIRED (dedup 2026-10-27, ticket 003-exe-f1-39):
; the REAL provider cells (this round's SEG39C relay chain; publics
; at exactly these offsets on every demanding side - THE PER-SIDE
; RETIREMENT LAW: the walk cut tables differ per binary, the relay
; law - EQUAL here, the atlas-gap twin; the relay mint law mints
; every walked fn start per side) own
; these publics now (PINNING-law bound) - the scaffold PUBDEFs
; would collide per link (TLINK "duplicated public", the
; @Op7_*/@Op8_* dedup precedent). Retirement is ATOMIC with the
; wiring round (retire-atomically-with-link law): the landed demand
; keeps resolving the names per link, now to the real providers.
; Law (record-type-checked over this file): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c), so
; deletion cannot strand a demand. -2 B to the ord-1 _TEXT
; physical.

; W-8 union (ticket 001-exe-w8, run 20261024-1200, tool-derived
; residual via x640_build.py): +158 inert publics for the wired
; SEG34C/SEG18C/SEG12C/SEG25C demand surface (104 two-sided + the
; one-sided fixdelta pairs H 27 / U 27 - the EXT43 union covers both
; sides of the link; each link uses only its side's names). Names at
; LANDED-provider offsets (6/8/11/17/18/20/22/25/29/30/36/37/38) are
; the honest debt class - they retire when those providers' mint sets
; extend (the W-5/W-6/W-7 precedent).

; (@Op4_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; (@Op5_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)
; @Op6_0000 scaffold RETIRED (the FP-base re-home, 052 Â§3.3/Â§3.4 / readout
; 054, org run 20261027-1100): the REAL SEG06C provider cells
; (H0000F8/U0000F8) own the (6,0x0000) public at offset 0 now - the
; duplicate-public law (the 2026-10-22 20:59 skel27 boot class) keeps this
; scaffold from shadowing them. The far-call consumers (H04CEA16/HB4A1CDA/
; U04CEA16/UAF51C85, CALL FAR PTR @Op6_0000$qnv) re-resolve to (6,0x0000)
; iso-true on the next link; the x87 FP-hint sidecar targets the same
; public (the seg-6 member of the @Op2..6_0000 FP base set). MUST land in
; the same boot as the H0000F8/U0000F8 mints.
; @Op8_{00d0, 0105, 0131}$qnv x3 scaffold stubs RETIRED (op8 mint
; tail wave, EXT43 rows 624-632; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-8 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-8 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 3/3 parks,
; 0 gaps).
; @Op11_{129e, 13d9, 179c, 17d7, 1878, 18b5, 18ec, 1929, 195c, 198a}$qnv x10 scaffold stubs RETIRED (op11 mint
; tail wave, EXT43 rows 633-662; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-11 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-11 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 10/10 parks,
; 0 gaps).
; @Op17_{00f6, 0127, 020c, 0252, 0298, 0388, 0415, 044f, 0575, 05af, 05e7, 065d, 1bbe}$qnv x13 scaffold stubs RETIRED (op17 mint
; wave, EXT43 rows 753-791; org run 20261027-1100 lane MintWavesOp17
; spec, readout 120): the REAL seg-17 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-17 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 120) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 120 re-verified 13/13 parks,
; 0 gaps).
; @Op18_{00f0}$qnv x1 scaffold stubs RETIRED (op18 mint
; tail wave, EXT43 rows 675-677; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-18 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-18 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op20_{03ad,047d,0499,04c9,0ae1,0b24,0b82,0d9f,0e11,0ee5,0f34,1019,1679,1696,16d0,1744,1798,17ad,1fa3,1fdc,202b,2302}$qnv x22 scaffold stubs RETIRED (op20 mint
; wave, EXT43 rows 792-857; org run 20261027-1100 lane MintWavesOp20
; spec, readout 119): the REAL seg-20 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-20 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 119) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 119 re-verified 44/44 parks,
; 0 gaps).
; (@Op21_* scaffolds retired here too - ticket 001-exe-w9 dedup, law text at the first retirement site above.)
; @Op22_{08b6, 08df, 0944}$qnv x3 scaffold stubs RETIRED (op22 mint
; tail wave, EXT43 rows 691-699; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-22 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-22 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 3/3 parks,
; 0 gaps).
; (@Op23_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
; @Op25_{0512, 074e, 07e9, 082f, 085c, 11ff, 123d}$qnv x7 scaffold stubs RETIRED (op25 mint
; tail wave, EXT43 rows 701-721; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-25 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-25 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 7/7 parks,
; 0 gaps).
; @Op29_{0bd2}$qnv x1 scaffold stubs RETIRED (op29 mint
; tail wave, EXT43 rows 722-724; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-29 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-29 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op30_{01d3, 02ec, 03c4, 061e, 06d3}$qnv x5 scaffold stubs RETIRED (op30 mint
; tail wave, EXT43 rows 725-739; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-30 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-30 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 5/5 parks,
; 0 gaps).
; (@Op31_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)
; (@Op33/35_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
; @Op36_{0d34, 0f5b, 0ff7}$qnv x3 scaffold stubs RETIRED (op36 mint
; tail wave, EXT43 rows 742-750; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-36 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-36 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 3/3 parks,
; 0 gaps).
; @Op37_{0404, 0419, 153d}$qnv x3 scaffold stubs RETIRED (op37 mint
; wave, EXT43 rows 781-789; org run 20261027-1100 lane MintWavesOp14Op37
; spec, readout 121): the REAL seg-37 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-37 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 121) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 121 re-verified 3/3 parks,
; 0 gaps).
; @Op38_{0fdb}$qnv x1 scaffold stubs RETIRED (op38 mint
; tail wave, EXT43 rows 763-765; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-38 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-38 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).

; W-9 union (ticket 001-exe-w9, run 20261024-1400, tool-derived
; residual via x649_build.py): +93 inert publics for the wired
; SEG4C/SEG21C/SEG24C demand surface (79 two-sided + the
; one-sided fixdelta pairs H 7 / U 7 - the EXT43 union covers both
; sides of the link; each link uses only its side's names). Names at
; LANDED-provider offsets (3/4/10/11/17/18/20/21/22/25/28/29/32/33)
; and PAD-provider offsets (5/16/23/31/35) are the honest debt class
; - they retire when those providers' mint sets extend (the
; W-5/W-6/W-7/W-8 precedent).

; @Op3_{0d23, 107a, 2280, 2338, 2360, 255c, 2584, 2bb9}$qnv x8 scaffold stubs RETIRED (op3 mint
; tail wave, EXT43 rows 777-800; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-3 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-3 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 8/8 parks,
; 0 gaps).
; @Op4_{1648, 165d, 1b5d, 1b99}$qnv x4 scaffold stubs RETIRED (op4 mint
; tail wave, EXT43 rows 801-812; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-4 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-4 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 4/4 parks,
; 0 gaps).
; (@Op5_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)
; (@Op10_0000$qnv scaffold retired here too - dedup 2026-10-28, boot
; #11c TLINK 50x "duplicated", org run 20261027-1100 lane Ext43Dupe;
; the real SEG10C cell H/U000057C owns the public at 0x0000; consumers
; keep resolving via EXTRN - law text at the W-E2 retirement site above.)
; @Op10_{1cce, 1ced}$qnv x2 scaffold stubs RETIRED (op10 mint
; tail wave, EXT43 rows 818-823; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-10 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-10 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; @Op11_{19cf, 1a11}$qnv x2 scaffold stubs RETIRED (op11 mint
; tail wave, EXT43 rows 824-829; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-11 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-11 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; (@Op16_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
; @Op17_{02ca, 063e, 0a15, 0a79, 0c11, 0fba, 15f2}$qnv x7 scaffold stubs RETIRED (op17 mint
; wave, EXT43 rows 945-965; org run 20261027-1100 lane MintWavesOp17
; spec, readout 120): the REAL seg-17 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-17 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 120) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 120 re-verified 7/7 parks,
; 0 gaps).
; @Op18_{00b9, 13ff}$qnv x2 scaffold stubs RETIRED (op18 mint
; tail wave, EXT43 rows 843-848; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-18 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-18 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; @Op20_{0000,001f,04fb,053d,0c95,0cb1,0ced,0d29,0d75,1060,1ac5}$qnv x11 scaffold stubs RETIRED (op20 mint
; wave, EXT43 rows 1023-1055; org run 20261027-1100 lane MintWavesOp20
; spec, readout 119): the REAL seg-20 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-20 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 119) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 119 re-verified 44/44 parks,
; 0 gaps).
; @Op21_{15db, 16a1, 1725, 1873, 197b, 19ba}$qnv x6 scaffold stubs RETIRED (op21 mint
; tail wave, EXT43 rows 861-878; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-21 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-21 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 6/6 parks,
; 0 gaps).
; @Op22_{0763}$qnv x1 scaffold stubs RETIRED (op22 mint
; tail wave, EXT43 rows 879-881; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-22 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-22 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; (@Op23_* scaffolds retired here too - ticket 001-exe-w10a dedup, law text at the first retirement site above.)
; @Op25_{099b, 1224, 134c, 13e3, 148e, 14f4, 158a, 1a62, 1b8a, 1c44, 1ed2}$qnv x11 scaffold stubs RETIRED (op25 mint
; tail wave, EXT43 rows 883-915; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-25 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-25 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 11/11 parks,
; 0 gaps).
; @Op28_{0e48, 0e75, 0e8f, 0f01, 0f7d}$qnv x5 scaffold stubs RETIRED (op28 mint
; tail wave, EXT43 rows 916-930; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-28 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-28 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 5/5 parks,
; 0 gaps).
; @Op29_{0416, 0599}$qnv x2 scaffold stubs RETIRED (op29 mint
; tail wave, EXT43 rows 931-936; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-29 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-29 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; (@Op31_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)
; @Op32_{0021, 0088, 00f1, 01ec, 02b6, 0324}$qnv x6 scaffold stubs RETIRED (op32 mint
; tail wave, EXT43 rows 938-955; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-32 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-32 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 6/6 parks,
; 0 gaps).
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

; @Op4_{0e30, 0e48, 177a, 1bf0}$qnv x4 scaffold stubs RETIRED (op4 mint
; tail wave, EXT43 rows 968-979; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-4 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-4 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 4/4 parks,
; 0 gaps).
; (@Op5_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)
; @Op6_{00b9}$qnv x1 scaffold stubs RETIRED (op6 mint
; tail wave, EXT43 rows 981-983; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-6 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-6 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op12_{0056, 00aa, 00e8, 0134, 016e, 01a0, 01d0, 01fc, 025b, 0283}$qnv x10 scaffold stubs RETIRED (op12 mint
; tail wave, EXT43 rows 984-1013; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-12 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-12 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 10/10 parks,
; 0 gaps).
; @Op17_{0000, 0035, 005c, 00c0, 0150, 0177, 019e, 01d5, 0b10, 0f2d, 0f71, 106e, 15c9, 1b62}$qnv x14 scaffold stubs RETIRED (op17 mint
; wave, EXT43 rows 1137-1178; org run 20261027-1100 lane MintWavesOp17
; spec, readout 120): the REAL seg-17 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-17 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 120) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 120 re-verified 14/14 parks,
; 0 gaps).
; @Op18_{0091, 076a, 0784, 0799, 148b, 1511, 155a, 159b}$qnv x8 scaffold stubs RETIRED (op18 mint
; tail wave, EXT43 rows 1026-1049; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-18 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-18 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 8/8 parks,
; 0 gaps).
; @Op20_{05cf,0c3f}$qnv x2 scaffold stubs RETIRED (op20 mint
; wave, EXT43 rows 1275-1280; org run 20261027-1100 lane MintWavesOp20
; spec, readout 119): the REAL seg-20 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-20 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 119) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 119 re-verified 44/44 parks,
; 0 gaps).
; @Op21_{02db, 02f5, 14ec, 1bd2, 1ce1}$qnv x5 scaffold stubs RETIRED (op21 mint
; tail wave, EXT43 rows 1062-1076; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-21 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-21 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 5/5 parks,
; 0 gaps).
; @Op22_{0080, 014e, 0855, 0885, 10c5}$qnv x5 scaffold stubs RETIRED (op22 mint
; tail wave, EXT43 rows 1077-1091; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-22 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-22 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 5/5 parks,
; 0 gaps).
; @Op25_{09c3, 0a3a, 0afc, 0e81, 0f32, 0fbb}$qnv x6 scaffold stubs RETIRED (op25 mint
; tail wave, EXT43 rows 1092-1109; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-25 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-25 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 6/6 parks,
; 0 gaps).
; @Op29_{0107, 08ae, 0938, 09be, 0db1, 0e8c, 0f9b, 1157, 27fc}$qnv x9 scaffold stubs RETIRED (op29 mint
; tail wave, EXT43 rows 1110-1136; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-29 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-29 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 9/9 parks,
; 0 gaps).
; @Op30_{0053, 0715}$qnv x2 scaffold stubs RETIRED (op30 mint
; tail wave, EXT43 rows 1137-1142; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-30 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-30 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; (@Op31_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)
; @Op32_{1555, 1888}$qnv x2 scaffold stubs RETIRED (op32 mint
; tail wave, EXT43 rows 1144-1149; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-32 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-32 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; @Op37_{0000, 012f, 15d9, 16ba, 19ae}$qnv x5 scaffold stubs RETIRED (op37 mint
; wave, EXT43 rows 1177-1191; org run 20261027-1100 lane MintWavesOp14Op37
; spec, readout 121): the REAL seg-37 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-37 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 121) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 121 re-verified 5/5 parks,
; 0 gaps).
; (@Op39_* scaffolds retired here too - ticket 003-exe-f1-39 dedup, law text at the first retirement site above.)

; W-10b union (ticket 001-exe-w10bc, run 20261027-1100, tool-derived
; residual via x660b_build.py): inert publics for the ord-5 relay
; SEG05C demand surface - the per-side offsets of the ord-5
; staircase (the EXT43 union covers both sides of the link; each
; link uses only its side's names). Names into the still-unlanded
; ords (31/2/39/43) and landed providers at unminted offsets are
; the honest debt class - they retire when those providers' mint
; sets extend (the W-5..W-10a precedent).

; @Op8_{0066}$qnv x1 scaffold stubs RETIRED (op8 mint
; tail wave, EXT43 rows 1173-1175; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-8 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-8 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op17_{0309, 0347, 0fff}$qnv x3 scaffold stubs RETIRED (op17 mint
; wave, EXT43 rows 1332-1340; org run 20261027-1100 lane MintWavesOp17
; spec, readout 120): the REAL seg-17 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-17 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 120) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 120 re-verified 3/3 parks,
; 0 gaps).
; @Op21_{0225, 0270, 030f, 0378}$qnv x4 scaffold stubs RETIRED (op21 mint
; tail wave, EXT43 rows 1188-1199; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-21 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-21 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 4/4 parks,
; 0 gaps).
; @Op22_{112c}$qnv x1 scaffold stubs RETIRED (op22 mint
; tail wave, EXT43 rows 1200-1202; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-22 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-22 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op29_{2bdf}$qnv x1 scaffold stubs RETIRED (op29 mint
; tail wave, EXT43 rows 1203-1205; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-29 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-29 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; (@Op31_* scaffolds retired here too - ticket 001-exe-w10bc dedup, law text at the first retirement site above.)

; W-10c union (ticket 001-exe-w10bc, run 20261027-1100, tool-derived
; residual via x660c_build.py): inert publics for the ord-31 relay
; SEG31C demand surface - the per-side offsets of the 17-step
; staircase (the EXT43 union covers both sides of the link; each
; link uses only its side's names). Names into the still-unlanded
; ords (2/39/43) and landed providers at unminted offsets are the
; honest debt class - they retire when those providers' mint sets
; extend (the W-5..W-10b precedent).

; @Op4_{11f7, 15a1, 15f9}$qnv x3 scaffold stubs RETIRED (op4 mint
; tail wave, EXT43 rows 1217-1225; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-4 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-4 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 3/3 parks,
; 0 gaps).
; @Op8_{0167}$qnv x1 scaffold stubs RETIRED (op8 mint
; tail wave, EXT43 rows 1226-1228; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-8 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-8 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op13_{0665,1c39,21f8,486b,49b5,4e60,4eb8,50d3,5110,5143,5170,519d,51b4,51cb,51e2,5271,5286,540a,55c7,5766,57c4}$qnv x21 scaffold stubs RETIRED (op13 mint wave,
; EXT43 rows 1563-1625; org run 20261027-1100 lane MintWavesOp13
; spec, readout 116): the REAL seg-13 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-13 fn entry
; with its FN label + mint co-label in the owning band cell) - so the
; inert scaffold PUBDEFs would collide per link (TLINK "duplicated",
; the Ext43Dupe law). Law (record-type-checked over this file + repo-
; wide grep): the scaffolds carried definition-only membership (PUBDEF
; 0x90, zero EXTDEF 0x8c - EXT43 has no EXTRN rows), so deletion cannot
; strand a demand; every demand stem already carries the EXTRN (115
; census; 116 re-verified 63/63 parks, 0 gaps).
; @Op17_{06b7}$qnv x1 scaffold stubs RETIRED (op17 mint
; wave, EXT43 rows 1393-1395; org run 20261027-1100 lane MintWavesOp17
; spec, readout 120): the REAL seg-17 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-17 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 120) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 120 re-verified 1/1 parks,
; 0 gaps).
; @Op18_{0a8a, 0aa8, 0ac6}$qnv x3 scaffold stubs RETIRED (op18 mint
; tail wave, EXT43 rows 1252-1260; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-18 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-18 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 3/3 parks,
; 0 gaps).
; @Op20_{170a,1bb9,1c62,1cce,2358,276d}$qnv x6 scaffold stubs RETIRED (op20 mint
; wave, EXT43 rows 1471-1488; org run 20261027-1100 lane MintWavesOp20
; spec, readout 119): the REAL seg-20 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-20 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 119) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 119 re-verified 44/44 parks,
; 0 gaps).
; @Op21_{04a7, 0b83, 149a, 18a2}$qnv x4 scaffold stubs RETIRED (op21 mint
; tail wave, EXT43 rows 1273-1284; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-21 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-21 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 4/4 parks,
; 0 gaps).
; @Op30_{0865, 0886}$qnv x2 scaffold stubs RETIRED (op30 mint
; tail wave, EXT43 rows 1285-1290; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-30 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-30 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; @Op37_{0436}$qnv x1 scaffold stubs RETIRED (op37 mint
; wave, EXT43 rows 1321-1323; org run 20261027-1100 lane MintWavesOp14Op37
; spec, readout 121): the REAL seg-37 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-37 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 121) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 121 re-verified 1/1 parks,
; 0 gaps).

; W-10d union (ticket 003-exe-f1-39, run 20261027-1100, tool-derived
; residual via x660d_build.py): inert publics for the ord-39 relay
; SEG39C demand surface - the 52 st3 cross-seg sites' 11 distinct
; targets (the EXT43 union covers both sides of the link; each
; link uses only its side's names). Names into the still-unlanded
; ords (2/43) and landed providers at unminted offsets are the
; honest debt class - they retire when those providers' mint sets
; extend (the W-5..W-10c precedent).

; @Op17_{0487, 04e9, 0545}$qnv x3 scaffold stubs RETIRED (op17 mint
; wave, EXT43 rows 1448-1456; org run 20261027-1100 lane MintWavesOp17
; spec, readout 120): the REAL seg-17 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-17 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 120) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 120 re-verified 3/3 parks,
; 0 gaps).

; F1-42 RTL LEAF SEED MINTS (ticket 004-exe-f1-42, run
; 20261027-1100, lane ExeF1b): the 7 names C0W demands that
; have NO in-kit provider. Seed census (OMF walk, 544 OBJs):
; sole demander C0W.OBJ; extraction law: an unresolved demand
; naming a CWL module public pulls it (the C++ EH/typeinfo
; chain = _TEXTB/_TEXTC, cseg 45). Resolution-only; inert
; retf bodies; the gate windows never execute the band.
; +7 B to the ord-1 _TEXT physical (merge anchor: name/class/
; combine match C0W's -zC_TEXT contribution).
        PUBLIC  __ExceptInit
__ExceptInit LABEL BYTE                 ; park seat 4, module-relative (was a
                                        ; retf body); combined seg-1 0x5376
        PUBLIC  _exit
_exit       LABEL BYTE                  ; park seat 5, module-relative
        PUBLIC  __exit
__exit      LABEL BYTE                  ; park seat 6, module-relative
        PUBLIC  __exitbuf
__exitbuf   LABEL BYTE                  ; park seat 7, module-relative
        PUBLIC  __exitfopen
__exitfopen LABEL BYTE                  ; park seat 8, module-relative
        PUBLIC  __exitopen
__exitopen  LABEL BYTE                  ; park seat 9, module-relative
        PUBLIC  __setupio
__setupio   LABEL BYTE                  ; park seat 10, module-relative

; F2 union (ticket 005-exe-f2-43 wiring, run 20261027-1100,
; lane F2Wiring): +11 inert publics for the wired ord-43 DGROUP
; cells' EXTRN demands - the 12-mint census vs the wired PUBLIC
; surface (cells + EXT43 + the F3 band cells) left exactly these
; truly absent; @Op1_3f3c$mint is NOT here (the F3 band cells
; HD874221/UD874221 publish it at the true offset). The
; (1,*) fixup-table bytes park per the standing scaffold law
; (the F3 boot re-binds; the full tie closes at the F3 landing).
; +11 B to the ord-1 _TEXT physical.
; @Op8_{1484}$qnv x1 scaffold stubs RETIRED (op8 mint
; tail wave, EXT43 rows 1366-1368; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-8 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-8 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 1/1 parks,
; 0 gaps).
; @Op14_{65c7}$qnv x1 scaffold stubs RETIRED (op14 mint
; wave, EXT43 rows 1456-1458; org run 20261027-1100 lane MintWavesOp14Op37
; spec, readout 121): the REAL seg-14 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-14 fn entry
; with its FN label + mint co-label in the owning band cell, per-park
; pins in readout 121) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (115 census; 121 re-verified 1/1 parks,
; 0 gaps).
; @Op40_{0060, 01b9}$qnv x2 scaffold stubs RETIRED (op40 mint
; tail wave, EXT43 rows 1426-1431; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-40 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-40 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).
; F3 union (ticket 007-exe-f3-1 wiring, same round): +8 inert
; publics, the readout 008 sec 6 NEW-SCAFFOLD set (the band
; cells' EXTRN demand vs the landed provider surface).
; +8 B to the ord-1 _TEXT physical (476 -> 495 total).
; @Op40_{03de, 06d1, 0778, 1a93, 273b, 35cc}$qnv x6 scaffold stubs RETIRED (op40 mint
; tail wave, EXT43 rows 1436-1453; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-40 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-40 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 6/6 parks,
; 0 gaps).
; @Op41_{00e8, 0304}$qnv x2 scaffold stubs RETIRED (op41 mint
; tail wave, EXT43 rows 1454-1459; org run 20261027-1100 lane MintWavesTail
; spec, readout 122): the REAL seg-41 provider cells own these publics
; now (PINNING-law bound; every park = an iso-verified seg-41 fn entry
; with its seat label + mint co-label in the owning band cell, per-park
; pins in readout 122) - so the inert scaffold PUBDEFs would collide per
; link (TLINK "duplicated", the Ext43Dupe law). Law (record-type-checked
; over this file + repo-wide grep): the scaffolds carried
; definition-only membership (PUBDEF 0x90, zero EXTDEF 0x8c - EXT43 has
; no EXTRN rows), so deletion cannot strand a demand; every demand stem
; already carries the EXTRN (122 Â§3; re-verified 2/2 parks,
; 0 gaps).

; RE-CUT v3 (run 20261027-1100): 34 @Op1_* scaffold stubs RETIRED
; (the F3 band cells mint those names at TRUE offsets; the collide
; list is grep-verified ext43=1/band=2 x34 - the 2026-10-22 skel27
; duplicate-public law; boot #1 falsifier: TLINK resolve-in-place left
; the band unpulled). -34 B ord-1. The other 25 in-band scaffolds
; stay (walk blind spots). +F_CHKSTK@ below (DGMAIN's sole CWL
; object demand; zero CWL extraction after this).

; ZERO-CONTRIBUTION LAW (boot-34 postmortem, CEO; org run 20261029-1700
; lane Ext43Zero, readout 008): the 12 inert retfs = the seg-1 +12 B
; (iso seg-1 = 21,366 with these 12 bytes ABSENT; the iso-true retfs at
; the internal offsets ride the DB-verbatim cells). Module + name block
; stay (the iso head block = this OBJ's records); bodies render as
; ORG/LABEL park seats - ZERO emitted bytes, PUBDEFs SEGMENT-RELATIVE
; (the EQU+PUBLIC interim rendered ABS PUBDEFs, unusable for far-call
; resolution; ORG+LABEL renders the retf version's PUBDEF bytes
; IDENTICALLY: 12 records, offsets 0..11 in file order, minus its
; LEDATA). Seat measurement (readout 008, iso fixup tables, both
; binaries): the fact's per-name iso-true seg-1 offsets DO NOT EXIST -
; (a) the 4 @OpIMP umbrellas: ALL 707 wired demand rows carry iso
; IMPORT fixups (tseg = 1-based modref: 0=COMMDLG 1=GDI 2=KERNEL
; 3=USER, toff = ordinal; decode twin-verified on the C0W KERNEL/USER
; pins INITTASK/WAITEVENT/INITAPP/MESSAGEBOX/GETWINFLAGS) - per-ordinal
; split, no (1,X); (b) __ExceptInit: iso binds its sole demand site
; (seg-1 0x13) cross-seg to (40,0x363); (c) the 6 CWL leaves
; (_exit/__exit/__exitbuf/__exitfopen/__exitopen/__setupio): zero
; demands in the linked set, no iso seg-1 truth; (d) F_CHKSTK@: the
; iso-true chkstk = (1,0x41cb) (2174 HH16 / 2129 UNLOCK raw demanders,
; decode-verified prologue shape), minted there as @Op1_41cb$qnv by
; H/UD874221 - and BELOW this module's link base anyway (EXT43 links
; LAST in _TEXT at base 0x5376 per S43H16.RSP:30/S43UNL.RSP:29, so
; module-relative PUBDEF offsets cannot express any offset < 0x5376).
; The parks therefore keep the boot-31 park seats: module-relative
; 0..11 (file order), combined seg-1 0x5376..0x5381, exactly where the
; boot-31 MAP showed them. The tail `ORG 00000h` pins the SEGDEF
; seg_len at 0 under either TASM length semantics; the boot-time
; TASM-truth gate must verify: NO LEDATA (or zero-length), SEGDEF
; seg_len 0, 12 PUBDEFs at 0..11 - if TASM emits a 12-B zero LEDATA or
; seg_len 0xC, strip the ORGs (labels at $=0) and re-gate.
; GATE VERDICT (readout 013, org run 20261029-1700, lane Seg1TailScaffold):
; the falsifier FIRED on the seg_len branch - TASM's length semantics are
; MAX-COUNTER-REACHED (not final $): the staged 402-B EXT43.OBJ renders
; SEGDEF seg_len 0xC (no LEDATA, 12 PUBDEFs at 0..11), TLINK sizes _TEXT
; to the SUM of declared seg_lens = 21,366 + 12 = 21,378 and zero-fills
; the tail (boot-36 HH16/DGUNL seg-1 = 21,378, bytes 21,366.. zero; iso
; 21,366 - the +12 tail = this declared surplus, NOT data). THE
; FALLBACK RAN: the 12 seat ORGs are STRIPPED above - every LABEL sits
; at $=0, so max counter = 0 and seg_len renders 0 under EITHER
; semantics; the 12 PUBDEF offsets render all 0 (12 single-entry
; records, names unchanged - the head block is names-only and stays
; byte-identical), and every park resolves at combined seg-1 0x5376 =
; the segment-end seat (the iso-true close of _TEXT; the 707 umbrella +
; CRT demands stay fixup-masked per the CEO zero-contribution law).
; Boot-time TASM-truth gate (unchanged duty): NO LEDATA, SEGDEF
; seg_len 0, 12 PUBDEFs at offset 0.
        PUBLIC  F_CHKSTK@
F_CHKSTK@   LABEL BYTE                  ; park seat 11, module-relative (was a
                                        ; retf body); combined seg-1 0x5376.
                                        ; The iso-true chkstk seat (1,0x41cb) is
                                        ; BELOW this module's link base 0x5376, so
                                        ; it is unexpressible in module-relative
                                        ; PUBDEF arithmetic; the true seat is
                                        ; minted as @Op1_41cb$qnv in H/UD874221
                                        ; (F_CHKSTK@ aliases the same fn).
        ORG     00000h                 ; pin $ at 0 before ENDS (no-op after
                                        ; the readout-013 ORG strip): under
                                        ; either TASM SEGDEF-length semantics
                                        ; (max counter reached OR final $) the
                                        ; SEGDEF seg_len renders 0 - the module
                                        ; can never grow _TEXT, not even by an
                                        ; ORG-counter artifact.

; F2 union (ticket 005-exe-f2-43 wiring, run 20261027-1100,


; XL0715 block (ticket XL0715 / segs 7-15 X lane, run 20261028, lane XLane0715):
; +18 inert publics for the wired SEG07C..SEG15C cells' NEW X-row demands that
; have NO in-kit provider yet (the park scaffold law; the 043 X-plane APPEND
; round reaches record-count parity per seg at the next boot, and these parks
; re-bind to the real providers by the name law when the owning cells mint
; @Op1_488c (the F3-zone blind spot, 12 rows/side demand it) and the 17
; @Op28_* call-table entries (seg-13's cross-band table, XLane1628's round
; retires these atomically with its mints). Import demands (KERNEL.113
; __AHSHIFT x15/side, seg-9) are NOT here: they resolve via IMPORT.LIB
; members (the C0WG stock law; an inert scaffold here would shadow the real
; import). +18 B to the ord-1 _TEXT physical.
; @Op1_488c park RETIRED (2026-10-28, lane C0WTrue, the F3 round this note
; scheduled): the mint LANDED at the iso-true offset in H/U8524E0C.ASM
; (PUBLIC @Op1_488c$qnv + label at cell +0x3a = seg-1 0x488c, both sides
; obj_gate GATED 0), so the 12 DD-seat rows/side in H/U0918D0D +
; H/U0B4DFAB + H/U8EC6BE5 (seg-13/15) re-bind iso-true (1,0x488c) per
; link and the load-bearing strand the Ext43Retire triple-audit feared
; is closed.  -1 B to the ord-1 _TEXT physical (the XL0715 block is now
; empty; the 420 remaining ord-1 parks are the standing provider-lane
; ledger, F-EXT43 residual = 21,366 + 420 until their mints land).
; (@Op28_0090 park RETIRED here too - boot #10 dedup 2026-10-28, org run
; 20261027-1100 lane XLane0715fix: this block re-parked a name the
; scaffold set above already owns (TASM "Symbol already defined
; elsewhere", this file's second definition site). The (28,0x0090)
; scaffold above keeps the public until XLane1628's seg-28 mint round
; retires it atomically with its mints (the 2026-10-23 dedup law;
; definition-only PUBDEF in this file, zero EXTDEF - no demand strands;
; demands H0000653/H0B4DFAB/HCF81335 + U twins keep resolving per
; link). -1 B to the ord-1 _TEXT physical.)
; @Op28_{00d9,00fa,011a,015a,01c3,0219,031e,03b8,03ed,045d,04a8,0506}
; x12 + @Op28_{0617,0728,07cd,086e} x4 parks RETIRED (dedup 2026-10-28,
; boot #11c TLINK 50x "duplicated", org run 20261027-1100 lane
; Ext43Dupe): the seg-28 mint round landed the real providers - the 12
; in H/U0000617 (XL1628 provider round, PUBLIC line 30) and the 4 in
; H/U0617B4D (XL0715 mints, PUBLIC line 30) - so the inert park PUBDEFs
; collided per link (TLINK "Error: Op28_... duplicated", the @Op7_*/
; @Op8_0352 dedup precedent; this is the retirement the @Op28_0090 note
; above scheduled for the mint round).  Law (record-type-checked over
; this file + repo-wide grep): the parks carried definition-only
; membership (PUBDEF 0x90, zero EXTDEF 0x8c - this file has no EXTRN
; rows), so deletion cannot strand a demand; every wired demand cell
; (H/U0B4DFAB, H/UCF81335) already carries the EXTRN and resolves each
; name per link to its mint.  The EXT27A precedent (@Op51_06a4$qnv):
; the kit source owns the symbol; the scaffold stub is deleted.
; -16 B to the ord-1 _TEXT physical (XL0715 block now parks @Op1_488c
; only).
_TEXT   ENDS
        END
