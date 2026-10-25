; EXT27AV.ASM - the LINK-A-ONLY SEG53C carrier TWIN of EXT27A.ASM
; (005-wire-finish vacate, 2026-10-23, org run 20261023-1902). With
; lanes 9-13 landed, ord-1 is FULLY tiled at 24,581 B - EXT27A's 123 B
; of _TEXT scaffold must vacate. Link B (S27CUT-B.RSP) still links
; EXT27A.OBJ as the pre-band evidence artifact, so EXT27A.ASM stays
; _TEXT byte-identical and this twin (same publics, same bodies, same
; 8 alias EXTRNs resolving to EXT27AM's publics) carries link A's
; scaffold in SEG53C - the SEG27B.ASM stub-declared placeholder
; physical (the SEG27AO empty-SEGDEF law). SEG53C first appearance
; stays SEG27B.OBJ (RSP line 22); the carrier modules ride the RSP
; TAIL, so no ordinal shifts and DGROUP stays cseg 57.
; Carrier siblings: SKELD53C.OBJ (SKELD27.C -zCSEG53C, the PQ0E6E
; -zCSEG50C idiom) + EXT27AM.OBJ (retargeted in the same edit).
; Publics: identical set to EXT27A.ASM - the EXTRN-union battery
; (0 MISSING) arbitrates survival. Wire point: S27CUT-A.RSP TAIL.
;
; The F_CHKSTK@ note below is EXT27A.ASM lineage (this twin carries
; the same PUBLIC/EXTRN/body set verbatim): every band TU compiles -N
; and demands the stack-check helper as EXTDEF "F_CHKSTK@"; the
; trailing '@' is not a C++ identifier character, so the publics are
; emitted at assembly level. Body inert: -N callers pass the locals
; size in AX and the helper only probes the stack; the gate windows
; never execute the band.
; Also carries the three publics BCC's front end will not let a C++
; TU define (boot-2/3/4 findings; STAGED, UNVERIFIED as a set):
;   @__RefDestructorCount$qv - front-end builtin, every C++ definition
;     redeclares with a type mismatch;
;   ___InitExceptBlocks / ___ExitExceptBlocks - the band EXTDEFs are
;     bare 3-underscore names; extern "C" gains a cdecl '_' prefix
;     (3-underscore source -> 4-underscore public, boot-3) and the
;     2-underscore builtin names reject extern "C" outright (boot-4:
;     "Only one of a set of overloaded functions can be C").
        .286

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        PUBLIC  @__RefDestructorCount$qv
        PUBLIC  ___InitExceptBlocks
        PUBLIC  ___ExitExceptBlocks
        PUBLIC  @MenuEntry@$bctr$qnv
        PUBLIC  @MenuEntry@$bdtr$qv
        EXTRN   @MenuEntry@0$bctr$qnv:FAR
        EXTRN   @MenuEntry@0$bdtr$qv:FAR
; 002-r1 (2026-10-23): the EXTRNs stay - the @0 names mint in EXT27AM.ASM
; (the cutover link-A-only mint module): link A resolves them to
; EXT27AM's retf publics, link B (which never sees EXT27AM) resolves
; them to EXT27.OBJ's publics - today's green state, unchanged. The
; no-EXTRN^PUBLIC law is per-module: this module holds no PUBLIC of
; these names.
; M4 chkstk swap (g1-chain 2026-10-22, eh-td decision section 4): the
; inert F_CHKSTK@ retf scaffold is DROPPED here - the band TUs' F_CHKSTK@
; EXTDEFs now resolve to the real RTL8 body staged as HCHK27G.ASM
; (in-gate TASM product H_CHKSTK.OBJ, added to the S27CUT RSPs; M4
; acceptance = the fix_census chkstk sub-row flips stub->real, 52 records
; single-t2, and _stkovrmsg lands in DGROUP - the G2 spine cell, priced 0
; against ord-27).
@__RefDestructorCount$qv:
        DB 0CBh                         ; retf - inert (scaffold)
___InitExceptBlocks:
        DB 0CBh                         ; retf - inert (scaffold)
___ExitExceptBlocks:
        DB 0CBh                         ; retf - inert (scaffold)
; gc0cdat ladder (2026-10-22, session 10): the creator's seg55:0x18c9
; ErrBox2 lcall needs a scaffold public until EHCORE lands (the T3
; law: seg55 targets ride the ord-1 scaffold today - the
; ___InitExceptBlocks precedent). Stub public count 43 -> 44, +1 B
; ord-1 physical (recorded).
        PUBLIC  @ErrBox2$qnvt1t1
@ErrBox2$qnvt1t1:
        DB 0CBh                         ; retf - inert (scaffold)
; ord26-gaps wiring (ticket 001 org 20261022-1540): body for the
; ScenePair6 literal public above (same inert scaffold class).
@ScenePair6$qnvt1t2t3:
        DB 0CBh                         ; retf - inert (scaffold)
; EC1354L demands (session-17 fix-forward, OBJ-dump-proven un-C++-able:
; BCC 4.52 compresses repeated t1 - the WireOrd26B2 calibration): the
; 2-far*-arg EntryQuery + the 1-far*-arg DynListPurge mangles. Inert
; retf scaffold until seg34 lands (the G2 conversion list).
        PUBLIC  @EntryQuery$qnvt1t1
@EntryQuery$qnvt1t1:
        DB 0CBh                         ; retf - inert (scaffold)
        PUBLIC  @DynListPurge$qnvt1
@DynListPurge$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold)
; the session-17 sweep's last two (s27_extdefs diff, non-lib class):
; CastBind 2-far* + Op34_1a28 1-far* - same repeated-t1 law.
        PUBLIC  @CastBind$qnvt1t1
@CastBind$qnvt1t1:
        DB 0CBh                         ; retf - inert (scaffold)
; wave-W3A landing (w3a-manifest, cells by 002-wave-w3a, wired by
; 001-converge33, org 20261024-0109): the @Op34_1a28$qnvt1 inert trio
; RETIRED - O34_1907.ASM mints the real public at 0x1a28; every demand
; re-resolves in the same landing (the duplicate-public law). -3 B
; SEG53C.
; eh-mach 2026-10-21: the -Vs TypeDescriptor tail demands the PLAIN
; ctor/dtor spellings (no vtable-adjust @0); EXT27.CPP's stub class
; carries the virtual-dtor @0 forms. Far-jmp aliases bind the plain
; spellings to the same code (+10 B ord-1 physical, recorded).
@MenuEntry@$bctr$qnv:
        jmp     FAR PTR @MenuEntry@0$bctr$qnv
@MenuEntry@$bdtr$qv:
        jmp     FAR PTR @MenuEntry@0$bdtr$qv
; 001-r1 bank adjudication: the landing TUs' local classes (TLBuf /
; TLKey / SpriteObj) demand the PLAIN ctor/dtor spellings through
; their EH registrations; undefined, TLINK 7.1 synthesizes dtor
; thunks + TypeDescriptors INTO SEG26C/SEG28C (+138/+220). Same
; alias law as MenuEntry: plain publics bind to the @0 forms
; EXT27.CPP's virtual-dtor stub classes emit (map proof:
; __tpdsc__[menuentry] in-set, never synthesized).
        PUBLIC  @TLBuf@$bctr$qnv
        PUBLIC  @TLBuf@$bdtr$qv
        PUBLIC  @TLKey@$bctr$qnvt1
        PUBLIC  @TLKey@$bdtr$qv
        PUBLIC  @SpriteObj@$bctr$qus
        PUBLIC  @SpriteObj@$bdtr$qv
; ord26-gaps wiring (ticket 001 org 20261022-1540): T349A64's
; @ScenePair6$qnvt1t2t3 demand is BCC-mangle-impossible - t2/t3 repeats
; with no first-use introduction in the string, no C++ prototype emits
; it (the draft's 4x void far* shape mangles $qnvt1t1t1) - so the
; demand joins the literal-public class (the __RefDestructorCount
; precedent). Inert retf scaffold until seg42:0x32e7 lands; the G2
; record-debt ledger re-binds the name to its target value either way.
        PUBLIC  @ScenePair6$qnvt1t2t3
        EXTRN   @TLBuf@0$bctr$qnv:FAR
        EXTRN   @TLBuf@0$bdtr$qv:FAR
        EXTRN   @TLKey@0$bctr$qnvt1:FAR
        EXTRN   @TLKey@0$bdtr$qv:FAR
        EXTRN   @SpriteObj@0$bctr$qus:FAR
        EXTRN   @SpriteObj@0$bdtr$qv:FAR
; 002-r1: the six EXTRNs stay for the same EXT27AM/EXT27 split reason
; (see the MenuEntry note above).
@TLBuf@$bctr$qnv:
        jmp     FAR PTR @TLBuf@0$bctr$qnv
@TLBuf@$bdtr$qv:
        jmp     FAR PTR @TLBuf@0$bdtr$qv
@TLKey@$bctr$qnvt1:
        jmp     FAR PTR @TLKey@0$bctr$qnvt1
@TLKey@$bdtr$qv:
        jmp     FAR PTR @TLKey@0$bdtr$qv
@SpriteObj@$bctr$qus:
        jmp     FAR PTR @SpriteObj@0$bctr$qus
@SpriteObj@$bdtr$qv:
        jmp     FAR PTR @SpriteObj@0$bdtr$qv
; twin-wiring 20261022-1753 (ticket 001-task-twin-wiring): the ord-56
; cell set's provider scaffold + the ord-50 fn44 stub pair - 17 inert
; retf publics (+17 B ord-1 physical; the @EntryQuery/@DynListPurge
; literal-public class, mangle-proof at assembly level). ord-56 names =
; the T0000E8/T00E8A2D EXTRN set exactly (15; TA2DE8 demands nothing,
; TAE8C38 is raw DB); ord-50 names = T4421D4's two NEW demands
; (ord50-remainder SS6/SS8: neither is in the farm's 68-EXTDEF set;
; until these landed T4421D4 stayed UNWIRED - undefined-symbol fatal).
; The G2 record-debt ledger re-binds every name to its real target
; ((55,0x3cdd) etc.) when the bands land; arg-shape cleanup notes are
; g2-next SS A4.3 (cleanup: nothing/pop cx/pop di/add sp,N per site).
; megawire 20261022 (ticket 006-task-megawire): SIX of the 17 retire -
; @Op55_{3cdd,3cb6,3d4e,060a,045d,18c9}$qnv now resolve to the REAL
; ord-55 publics (T036305AD FN045D / T05AD0EFD FN060A / T0EFD1ADA
; FN18C9 / T3C2FD64 FN3CB6/FN3CDD/FN3D4E, SEG55C wired this window);
; the duplicate-public law forced the retirement (the @CastCount$qv
; precedent). -6 B ord-1. The remaining 11 stand (the @Op1_*/@O*_
; scaffold class - no real providers until the CRT/seg-34/37/4 cells
; land).
; m16tail (2026-10-24, run 20261024-1400): the @Op1_402a inert trio
; RETIRED - S1HEAPA.ASM mints the real offset-pinned public at (1,0x402a);
; the O53 DD-conversion demand class re-binds in the same landing (the
; @Op29_1963 law). -1 B SEG53C.
;        PUBLIC  @Op1_402a$qnv
;@Op1_402a$qnv:
;        DB 0CBh                         ; retf - inert (scaffold (1,0x402a)) [RETIRED m16tail 20261024-1400]
        PUBLIC  @Op1_4552$qnv
@Op1_4552$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4552))
        PUBLIC  @Op1_0e00$qnv
@Op1_0e00$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0e00))
        PUBLIC  @Op1_0ecd$qnv
@Op1_0ecd$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0ecd))
        PUBLIC  @Op1_0e4e$qnv
@Op1_0e4e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0e4e))
        PUBLIC  @Op1_0f52$qnv
@Op1_0f52$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0f52))
; m16tail (2026-10-24): @Op1_3f8a trio RETIRED - S1HEAPA.ASM mints the
; real (1,0x3f8a) in the same landing. -1 B SEG53C.
;        PUBLIC  @Op1_3f8a$qnv
;@Op1_3f8a$qnv:
;        DB 0CBh                         ; retf - inert (scaffold (1,0x3f8a)) [RETIRED m16tail 20261024-1400]
        PUBLIC  @Op1_456e$qnv
@Op1_456e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x456e))
        PUBLIC  @Op1_45b1$qnv
@Op1_45b1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x45b1))
        PUBLIC  @O37_1e0f$qnvt1ust1
@O37_1e0f$qnvt1ust1:
        DB 0CBh                         ; retf - inert (scaffold (37,0x1e0f))
        PUBLIC  @O4_177a$qnvt1ust1
@O4_177a$qnvt1ust1:
        DB 0CBh                         ; retf - inert (scaffold (4,0x177a))
; megawire 20261022 (ticket 006-task-megawire): the wired ord-55 +
; ord-39 cell sets' remaining provider scaffold - 14 inert retf publics
; (+14 B ord-1; the twin-wiring literal-public class). ord-55 names =
; the 11 CRT @Op1_* demands NOT already scaffolded (T000006A..T3C2FD64
; EXTRN set minus the six {402a,4552,0e00,0e4e,3f8a,45b1} stubs above),
; ord-39 names = @Op1_4106$qnv (the EXT1 scaffold, unlanded - the
; parked T25C294 precedent, same name, same landing window) + the 2
; band names @Op56_{0000,0304}$qnv (T05AD0EFD's demands; the ord-56
; side owns the real entries - their alias publics mint at a later
; wiring window, when the duplicate-public law retires these stubs the
; same way the six @Op55_* stubs retired above). The G2 record-debt
; ledger re-binds every name to its real target ((1,0x0113) etc.) when
; the providers land.
        PUBLIC  @Op1_0113$qnv
@Op1_0113$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0113))
        PUBLIC  @Op1_0dd6$qnv
@Op1_0dd6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0dd6))
        PUBLIC  @Op1_0ef4$qnv
@Op1_0ef4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x0ef4))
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
        PUBLIC  @Op1_3fa4$qnv
@Op1_3fa4$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3fa4))
        PUBLIC  @Op1_48a6$qnv
@Op1_48a6$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x48a6))
; m16tail (2026-10-24): @Op1_4106 trio RETIRED - S1HEAPA.ASM mints the
; real (1,0x4106); the ord-10 EMITTED call band re-binds to it (iso-exact).
; -1 B SEG53C.
;        PUBLIC  @Op1_4106$qnv
;@Op1_4106$qnv:
;        DB 0CBh                         ; retf - inert (scaffold (1,0x4106)) [RETIRED m16tail 20261024-1400]
        PUBLIC  @Op56_0000$qnv
@Op56_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (56,0x0000))
; d-class RE-HOME landing (004-d-class manifest item 9, wired 20261024):
; the @Op56_0304$qnv inert retf trio RETIRED here - T00E8A2D.ASM (ord 56)
; mints the real public at 0x0304 (the cluster fn A entry) in the same
; landing (the duplicate-public law; the retire-atomically-with-link-B
; rule). This module ALSO vacates link A entirely in the same wave (the
; SEG53C parking-lot vacate, w3c-manifest sec.2: RSP row + BAT/STAGE
; build rows dropped); the retirement protects any future re-wiring
; from re-duplicating the real T00E8A2D public.
; batch-3 wiring 20261023 (ticket 002-task-wire-m16): the wired ord-24 +
; ord-28-head + ord-31 cell sets' remaining CRT provider scaffold - 3
; inert retf publics (+3 B ord-1; the megawire literal-public class).
; Names = the three @Op1_* demands NOT already scaffolded across
; T00002E2/T0878D13/T0D13F6B (the wired cells' full EXTRN union law,
; EXT43 precedent). @Op1_2c65 (TB9BCC6's demand) waits for the ord-28
; tail wiring window - the tail-four stay parked on the 993-B FD07BA
; re-author (g2-queue sec.1 disposition). The G2 record-debt ledger
; re-binds every name to its real target when the providers land.
        PUBLIC  @Op1_3bea$qnv
@Op1_3bea$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3bea))
        PUBLIC  @Op1_3cc8$qnv
@Op1_3cc8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3cc8))
        PUBLIC  @Op1_4080$qnv
@Op1_4080$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4080))
; 002-r1 (2026-10-23, boot-measured): the 03:3x boot held 85 undefined
; symbols x2 links - the +3 above was NOT the wired cells' full EXTRN
; union. THIS is the full gap (38 inert retf publics, +38 B ord-1; the
; EXT43/EXT27A law, CEO correction 002-r1): every demand of the 14
; wired cells not already resolved. EXCLUDED (resolved elsewhere, the
; duplicate-public law): @Op24_{0ec1,0f0e}$qnv (FixPar's REAL publics
; in T0575878/T0D13F6B), @Op55_{0000,030b}$qnv (FixPar's pinned-label
; conversion on T000006A/T55B - stubs here would duplicate). The G2
; record-debt ledger re-binds every name to its real target when the
; provider bands land; the ord-24 intra-band stubs (0947..0cba) retire
; the same way the six @Op55_* megawire stubs retired.
; wave-W1A landing (w1a-manifest sec.5, wired by 002-w1-compose, org
; 20261023-2235): the THIRTEEN @Op5_* inert retf mints below RETIRED -
; O5_0000.ASM (ord 5, 3,482 B, link A only) re-PUBLICs all 13 at their
; true offsets (0x06cc 0x075a 0x07e8 0x0841 0x090e 0x095b 0x09c9 0x0aa1
; 0x0b5b 0x0bc3 0x0c72 0x0cd2 0x0d30); every demand re-resolves to the
; real labels in the same landing (zero orphaned demands; the
; duplicate-public law). -13 B SEG53C.
; wave-W2D landing (w2d-manifest sec.4, wired by 001-converge33, org
; 20261024-0109): the FIVE @Op7_* inert retf trios below RETIRED -
; O7_12DC.ASM/O7_1406.ASM (ord 7, 6,316 B, link A only) re-PUBLIC all
; five at their true offsets (0x12dc 0x1334 0x138d 0x13ae 0x1406); the
; demanders T025C575/T0575878/T0878D13 re-resolve to the real labels in
; the same landing (zero orphaned demands; the duplicate-public law).
; -15 B SEG53C.
        ; wave-W3D landing (w3d-manifest sec.4, wired 001-wire36, org
        ; 20261024-0401): the @Op14_02d3$qnv inert trio RETIRED - O14_0219
        ; mints the real offset-pinned public at (14,0x02d3); T0995EB3's
        ; five EMITTED rows re-resolve in the same landing (zero orphaned
        ; demands; the duplicate-public law). -1 B SEG53C.
        PUBLIC  @Op24_0947$qnv
@Op24_0947$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x0947))
        PUBLIC  @Op24_09e9$qnv
@Op24_09e9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x09e9))
        PUBLIC  @Op24_0ad0$qnv
@Op24_0ad0$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x0ad0))
        PUBLIC  @Op24_0b27$qnv
@Op24_0b27$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x0b27))
        PUBLIC  @Op24_0b93$qnv
@Op24_0b93$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x0b93))
        PUBLIC  @Op24_0c20$qnv
@Op24_0c20$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x0c20))
        PUBLIC  @Op24_0c62$qnv
@Op24_0c62$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x0c62))
        PUBLIC  @Op24_0cba$qnv
@Op24_0cba$qnv:
        DB 0CBh                         ; retf - inert (scaffold (24,0x0cba))
        ; 001-converge32 (org 20261024-0025, w2b-manifest sec.4): the TWO
        ; @Op25_* inert trios RETIRED here too - this link-B carrier twin
        ; would duplicate the O25_025C/O25_0667 PUBLICs (the boot-02
        ; fatal class); leaving either file's rows alive fatals its link.
; wave-W4C landing (w4c-manifest sec.1.4, wired 001-wirew4c, org
; 20261024-0800): the @Op29_1a6d$qnv inert trio RETIRED - O29_1A6D.ASM
; mints the real offset-pinned public at (29,0x1a6d); the 18 demanding
; EMITTED rows re-resolve in the same landing (the duplicate-public
; law). -1 B SEG53C.
; wave-W3A landing (w3a-manifest, cells by 002-wave-w3a, wired by
; 001-converge33, org 20261024-0109): the FOUR @Op34_{0e42,0f3c,0fa8,
; 1486}$qnv inert trios RETIRED - O34_0F3C/O34_0D00/O34_12CC/O34_1907
; mint the real publics (0x0e42 0x0f3c 0x0fa8 0x1486); every demand
; re-resolves in the same landing (the duplicate-public law). -12 B
; SEG53C.
        ; wave-W3E landing (w3e-manifest sec.3, wired 001-wire36, org
        ; 20261024-0401): the @Op51_00be$qnv + @Op51_0122$qnv inert trios
        ; RETIRED - O51_0000 mints both real offset-pinned publics
        ; ((51,0x00be)/(51,0x0122)); T0878D13's rows re-resolve in the same
        ; landing (zero orphaned demands; the duplicate-public law).
        ; -2 B SEG53C.
; 002-r2 (2026-10-23): stub DELETED - EXT27.CPP already PUBDEFs
; @Op51_06a4$qnv (the only EXT27A/EXT27.OBJ exact-name collision;
; boot 02's LNK-A/B duplicate error, TLINK-proven).
        ; wave-W3E landing (w3e-manifest sec.3, wired 001-wire36, org
        ; 20261024-0401): the @Op51_0f4b$qnv inert trio RETIRED - O51_0E70
        ; mints the real offset-pinned public at (51,0x0f4b); T0995EB3's
        ; row re-resolves in the same landing (the duplicate-public law).
        ; -1 B SEG53C.
; fixpar2 (2026-10-23, run 20261023-0906): the ord-28 tail wiring window -
; 9 inert retf publics (+9 B ord-1 physical; the twin-wiring literal-public
; class). @Op1_2c65 = the batch-3 note's reserved demand (TB9BCC6); the
; seg-21/29/44/51/54 names = the tail-four cells' EXTRN union (Wire28
; union census 2026-10-23: 9 MISSING). The G2 record-debt ledger re-binds
; every name to its real target ((1,0x2c65)/(21,0x1884)/(29,0x1963)/
; (44,0x2c2b)/(54,0x0eeb)/(51,0x04ae)/(51,0x14de)/(51,0x15da)/
; (51,0x167e)) when the bands land.
; m16tail (2026-10-24): @Op1_2c65 + @Op21_1884 trios RETIRED -
; S1STDIO.ASM mints the real (1,0x2c65), O21_1801.ASM the real
; (21,0x1884); the ord-10/19/46/9 EMITTED call bands re-bind (iso-exact).
; -2 B SEG53C.
;        PUBLIC  @Op1_2c65$qnv
;@Op1_2c65$qnv:
;        DB 0CBh                         ; retf - inert (scaffold (1,0x2c65)) [RETIRED m16tail 20261024-1400]
;        PUBLIC  @Op21_1884$qnv
;@Op21_1884$qnv:
;        DB 0CBh                         ; retf - inert (scaffold (21,0x1884)) [RETIRED m16tail 20261024-1400]
; wave-W4C landing (w4c-manifest sec.1.4, wired 001-wirew4c, org
; 20261024-0800): the @Op29_1963$qnv inert trio RETIRED - O29_14F2.ASM
; mints the real offset-pinned public at (29,0x1963); the 9 demanding
; EMITTED rows re-resolve in the same landing (the duplicate-public
; law). -1 B SEG53C. The fixpar2 G2 ledger row above re-binds to the
; real target. EXT27A keeps its identical trios (LINK-B-ONLY, the W3A
; law; link B never links the O29 cells).
        ; wave-W4E landing (w4e-manifest sec.1.4, wired 001-wirew4d
        ; round-2, org 20261024-0900): the @Op44_2c2b$qnv inert trio
        ; RETIRED - O44_2A1C.ASM mints the real offset-pinned public at
        ; 0x2c2b (the duplicate-public law). TB9BCC6's demanding EMITTED
        ; call FAR PTR row re-resolves from the inert scaffold to REAL
        ; ord-44 code (consuming bytes untouched; only the provider side
        ; re-binds). -1 B SEG53C. EXT27A keeps its identical trio
        ; (LINK-B-ONLY, the W3A law; link B never links the O44 cells).
; wave-W1B landing (ticket 004-wave-w1b, wired by 002-w1-compose, org
; 20261023-2235): the @Op54_0eeb$qnv scaffold trio RETIRED here in the
; same round - O54_0EA8.ASM mints the real offset-pinned public at
; 0x0eeb (the fixpar2 row class; duplicate-public fatal otherwise).
; -1 B SEG53C. Combined wave-W1 ledger for this file: -14.
        ; wave-W3E landing (w3e-manifest sec.3, wired 001-wire36, org
        ; 20261024-0401): the FOUR @Op51_{04ae,14de,15da,167e}$qnv inert
        ; trios RETIRED - O51_04CA/O51_15DA mint the real offset-pinned
        ; publics ((51,0x04ae)/(51,0x14de)/(51,0x15da)/(51,0x167e));
        ; TF9613C4's rows re-resolve in the same landing (zero orphaned
        ; demands; the duplicate-public law). -4 B SEG53C. Combined
        ; wave-W3E ledger for this file: -7.
; 002-r1 cutover mint block (2026-10-23, ticket 002-r1; census readout
; 002-cut-over E1 + the lane-3 co-riders of manifest 001-s1-fpconv sec.E):
; EXT27.OBJ retires from S27CUT-A.RSP, so every demand it resolved mints
; here as an inert retf scaffold public (the @Op1_0ef4 literal-public
; class) - 159 rows, demand-census-derived (record-type-checked; zero
; lib pull-hazard, zero other-OBJ provider). PLUS the lane-3 co-riders:
; FIDRQQ/FIERQQ/FIWRQQ (provider existence only - MEASURED: the 123
; WIN87EM alg3+st5 records are NAME-KEYED, target words (5,0)x97/
; (4,0)x10/(6,0)x16 == F97/E10/W16 per the shipped NE; the per-member
; obj-vs-shipped diffs hold ZERO FI*RQQ-valued data fixups - xcvt's 4
; rows are self-referential SEGDEF-1 segment-offset fixups (target =
; xcvt's own band base 0x7c6), pow10/sqrt rows are modrm rewrites -
; so free retf mints are image- and record-safe and keep the forbidden
; CWL fpinit pull out) and __errorBox (the ONE lane-3 demand with no
; carrier: its call resolves to seg1 0x4f97 in the shipped image, a
; lane-11 offset - no cell owns it yet, so this mint absorbs a 1-site
; bounded image drift, G2-debt class, until lane 11 lands).
; The eight far-jmp alias EXTRNs above are DELETED in the same edit
; (no-EXTRN^PUBLIC law): their jmp FAR PTR targets are now these
; local mint labels. +163 B ord-1 scaffold; the G2 record-debt ledger
; re-binds every name to its real target when the provider bands land.
; NOTE: @Op51_06a4$qnv returns here (the 002-r2 deletion was against
; EXT27.OBJ's live public; EXT27 retires at this cutover). The
; @Fstrcmp$qnct1 S1STRMEM-public option (003-s1-strings) was not taken;
; the mint stands until the CEO moves it.
; 002-r1 FINAL DISPOSITION (2026-10-23): the 163-row mint block does NOT
; live in this file. Link B (S27CUT-B.RSP) links EXT27.OBJ AND this
; module; minting EXT27.OBJ's 159 public names here would duplicate in
; B and fatal LNK-B (the boot-02 @Op51_06a4 duplicate law). The block
; moved verbatim to EXT27AM.ASM - a cutover-link-A-only module (RSP A
; line 2 after EXT27A.OBJ; B never references it, so B keeps EXT27 as
; the pre-band evidence artifact, session ruling intact). This file's
; 8 alias EXTRNs stay (they resolve to EXT27AM's publics in link A and
; to EXT27.OBJ's publics in link B - the no-EXTRN^PUBLIC law is
; per-module: EXT27A holds no PUBLIC of those 8 names).
SEG53C  ENDS
; 002-r2 (2026-10-23): the 002-r1 ABS0 AT-segment restore is DELETED -
; it fataled TLINK ("General error in module C0DG near 0x677") and the
; target never needed it: iso MAIN16 seg1 rel 0x7e carries the resolved
; dual-flavor bytes 90 0e e8 d5 4f (lock routine at seg1 rel 0x5058,
; NO fixup record at the slot - records 0x75/0x8c only). __LOCKDLL is
; debt-converted C0DG-side (DB-verbatim call bytes; extrn deleted).
        END
