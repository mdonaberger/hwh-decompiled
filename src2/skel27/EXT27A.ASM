; EXT27A.ASM - the F_CHKSTK@ lib-pull stub (seg27-link-run-2026-10-21
; S7 recipe, sixth of six). Every band TU compiles -N and demands the
; stack-check helper as EXTDEF "F_CHKSTK@"; the trailing '@' is not a
; C++ identifier character, so this one public is emitted at assembly
; level (Borland's own RTL sources define the same name via TASM).
; The segment merges into the ord-1 CRT band (_TEXT name/class/combine
; match C0DL + EXT27's -zC_TEXT contribution): zero extra physicals.
; Body inert: -N callers pass the locals size in AX and the helper
; only probes the stack; the gate windows never execute the band.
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

_TEXT   SEGMENT WORD PUBLIC 'CODE'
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
        PUBLIC  @Op34_1a28$qnvt1
@Op34_1a28$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold)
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
        PUBLIC  @Op1_402a$qnv
@Op1_402a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x402a))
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
        PUBLIC  @Op1_3f8a$qnv
@Op1_3f8a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x3f8a))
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
        PUBLIC  @Op1_4106$qnv
@Op1_4106$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x4106))
        PUBLIC  @Op56_0000$qnv
@Op56_0000$qnv:
        DB 0CBh                         ; retf - inert (scaffold (56,0x0000))
; d-class RE-HOME landing (004-d-class manifest item 9, wired 20261024):
; the @Op56_0304$qnv inert retf trio RETIRED here - T00E8A2D.ASM (ord 56)
; mints the real public at 0x0304 (the cluster fn A entry) in the same
; landing. This module stays in link B (the evidence state) AND
; T00E8A2D.OBJ links in BOTH links, so leaving this trio alive fatals
; link B with a duplicate public (the retire-atomically-with-link-B
; rule). Every demand (T55D's 0x07b6/0x089b calls, S1REAL's 0x382f call
; + 0x3886 DD slot) re-resolves to the real entry (the duplicate-public
; law).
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
        PUBLIC  @Op5_06cc$qnv
@Op5_06cc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x06cc))
        PUBLIC  @Op5_075a$qnv
@Op5_075a$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x075a))
        PUBLIC  @Op5_07e8$qnv
@Op5_07e8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x07e8))
        PUBLIC  @Op5_0841$qnv
@Op5_0841$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0841))
        PUBLIC  @Op5_090e$qnv
@Op5_090e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x090e))
        PUBLIC  @Op5_095b$qnv
@Op5_095b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x095b))
        PUBLIC  @Op5_09c9$qnv
@Op5_09c9$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x09c9))
        PUBLIC  @Op5_0aa1$qnv
@Op5_0aa1$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0aa1))
        PUBLIC  @Op5_0b5b$qnv
@Op5_0b5b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0b5b))
        PUBLIC  @Op5_0bc3$qnv
@Op5_0bc3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0bc3))
        PUBLIC  @Op5_0c72$qnv
@Op5_0c72$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0c72))
        PUBLIC  @Op5_0cd2$qnv
@Op5_0cd2$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0cd2))
        PUBLIC  @Op5_0d30$qnv
@Op5_0d30$qnv:
        DB 0CBh                         ; retf - inert (scaffold (5,0x0d30))
        PUBLIC  @Op7_12dc$qnv
@Op7_12dc$qnv:
        DB 0CBh                         ; retf - inert (scaffold (7,0x12dc))
        PUBLIC  @Op7_1334$qnv
@Op7_1334$qnv:
        DB 0CBh                         ; retf - inert (scaffold (7,0x1334))
        PUBLIC  @Op7_138d$qnv
@Op7_138d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (7,0x138d))
        PUBLIC  @Op7_13ae$qnv
@Op7_13ae$qnv:
        DB 0CBh                         ; retf - inert (scaffold (7,0x13ae))
        PUBLIC  @Op7_1406$qnv
@Op7_1406$qnv:
        DB 0CBh                         ; retf - inert (scaffold (7,0x1406))
        PUBLIC  @Op14_02d3$qnv
@Op14_02d3$qnv:
        DB 0CBh                         ; retf - inert (scaffold (14,0x02d3))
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
        ; 001-converge32 (org 20261024-0025, w2b-manifest sec.4 review):
        ; these TWO @Op25_* inert trios STAND - link B (S27CUT-B.RSP)
        ; carries T0575878.OBJ (the @Op25_0331/@Op25_0667 demander) and
        ; NO O25 cells (the link-A-only law), so THIS file is link B's
        ; only provider; retiring the rows would fatal LNK-B undefined.
        ; The link-A duplicate fatals were closed at the true carriers
        ; (EXT27AV/EXT27AM). FUTURE: when/if B's W2 slot is ticketed
        ; (its O25 group insert), these rows retire ATOMICALLY with it.
        PUBLIC  @Op25_0331$qnv
@Op25_0331$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0331))
        PUBLIC  @Op25_0667$qnv
@Op25_0667$qnv:
        DB 0CBh                         ; retf - inert (scaffold (25,0x0667))
        PUBLIC  @Op29_1a6d$qnv
@Op29_1a6d$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x1a6d))
        PUBLIC  @Op34_0e42$qnv
@Op34_0e42$qnv:
        DB 0CBh                         ; retf - inert (scaffold (34,0x0e42))
        PUBLIC  @Op34_0f3c$qnv
@Op34_0f3c$qnv:
        DB 0CBh                         ; retf - inert (scaffold (34,0x0f3c))
        PUBLIC  @Op34_0fa8$qnv
@Op34_0fa8$qnv:
        DB 0CBh                         ; retf - inert (scaffold (34,0x0fa8))
        PUBLIC  @Op34_1486$qnv
@Op34_1486$qnv:
        DB 0CBh                         ; retf - inert (scaffold (34,0x1486))
        PUBLIC  @Op51_00be$qnv
@Op51_00be$qnv:
        DB 0CBh                         ; retf - inert (scaffold (51,0x00be))
        PUBLIC  @Op51_0122$qnv
@Op51_0122$qnv:
        DB 0CBh                         ; retf - inert (scaffold (51,0x0122))
; 002-r2 (2026-10-23): stub DELETED - EXT27.CPP already PUBDEFs
; @Op51_06a4$qnv (the only EXT27A/EXT27.OBJ exact-name collision;
; boot 02's LNK-A/B duplicate error, TLINK-proven).
        PUBLIC  @Op51_0f4b$qnv
@Op51_0f4b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (51,0x0f4b))
; fixpar2 (2026-10-23, run 20261023-0906): the ord-28 tail wiring window -
; 9 inert retf publics (+9 B ord-1 physical; the twin-wiring literal-public
; class). @Op1_2c65 = the batch-3 note's reserved demand (TB9BCC6); the
; seg-21/29/44/51/54 names = the tail-four cells' EXTRN union (Wire28
; union census 2026-10-23: 9 MISSING). The G2 record-debt ledger re-binds
; every name to its real target ((1,0x2c65)/(21,0x1884)/(29,0x1963)/
; (44,0x2c2b)/(54,0x0eeb)/(51,0x04ae)/(51,0x14de)/(51,0x15da)/
; (51,0x167e)) when the bands land.
        PUBLIC  @Op1_2c65$qnv
@Op1_2c65$qnv:
        DB 0CBh                         ; retf - inert (scaffold (1,0x2c65))
        PUBLIC  @Op21_1884$qnv
@Op21_1884$qnv:
        DB 0CBh                         ; retf - inert (scaffold (21,0x1884))
        PUBLIC  @Op29_1963$qnv
@Op29_1963$qnv:
        DB 0CBh                         ; retf - inert (scaffold (29,0x1963))
        PUBLIC  @Op44_2c2b$qnv
@Op44_2c2b$qnv:
        DB 0CBh                         ; retf - inert (scaffold (44,0x2c2b))
        PUBLIC  @Op54_0eeb$qnv
@Op54_0eeb$qnv:
        DB 0CBh                         ; retf - inert (scaffold (54,0x0eeb))
        PUBLIC  @Op51_04ae$qnv
@Op51_04ae$qnv:
        DB 0CBh                         ; retf - inert (scaffold (51,0x04ae))
        PUBLIC  @Op51_14de$qnv
@Op51_14de$qnv:
        DB 0CBh                         ; retf - inert (scaffold (51,0x14de))
        PUBLIC  @Op51_15da$qnv
@Op51_15da$qnv:
        DB 0CBh                         ; retf - inert (scaffold (51,0x15da))
        PUBLIC  @Op51_167e$qnv
@Op51_167e$qnv:
        DB 0CBh                         ; retf - inert (scaffold (51,0x167e))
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
_TEXT   ENDS
; 002-r2 (2026-10-23): the 002-r1 ABS0 AT-segment restore is DELETED -
; it fataled TLINK ("General error in module C0DG near 0x677") and the
; target never needed it: iso MAIN16 seg1 rel 0x7e carries the resolved
; dual-flavor bytes 90 0e e8 d5 4f (lock routine at seg1 rel 0x5058,
; NO fixup record at the slot - records 0x75/0x8c only). __LOCKDLL is
; debt-converted C0DG-side (DB-verbatim call bytes; extrn deleted).
        END
