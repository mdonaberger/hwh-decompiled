; T32MINT.ASM - the seg-53 band-ladder TRANCHE-1 MINT module (ticket
; 009-m16-ladder / 014 sec.4 stub-set extension; wired 20261027-1100,
; lane T1Wiring). The EXT27AM retf-mint form: SEG53C carrier, one
; PUBLIC + label + DB 0CBh per demand root. LINK-A-ONLY: S27CUT-B.RSP
; never references this module (the EXT27AM W3A law; link B keeps its
; pre-T1 evidence state). Rides the S27CUT-A.RSP TAIL immediately after
; EXT27AV/EXT27AM (the carrier-tail law: no ordinal shifts, DGROUP
; stays cseg 57, SEG53C first appearance stays SEG27B.OBJ).
;
; CENSUS (per-mint; demands parsed from the boot-#5 OMF EXTDEFs - see
; /tmp/t1wire census + readout 028; zero exact-spelling PUBLICs exist
; in link A for any of these names = zero LNK-W3B duplicate hazard):
;
;   _O55_0000        no seg-55 provider exists (zero O55_ stems in the
;                    kit) -> retf mint.
;   _O1_402a         the true cell public @Op1_402a$qnv lives only in
;                    EXT27A.ASM (link B; link A links EXT27AV/EXT27AM,
;                    whose @Op1_402a trio is retired) -> retf mint.
;   _O34_0e42        true cell public @Op34_0e42$qnv in O34_0D00.ASM
;   _O34_0f3c        (0x0f3c) + @Op34_0fa8$qnv (0x0fa8) in O34_0F3C.ASM,
;   _O34_0fa8        @Op34_1486$qnv (0x1486) in O34_12CC.ASM - all link
;   _O34_1486        A, none spelled as demanded -> retf mints (the
;                    byte-invisible EXT27AM class, 017 sec.4: 48/48
;                    mints rendered iso-true records; the alias
;                    `jmp FAR PTR real` form would ADD a POINTER
;                    record - rejected, cand-only risk).
;   _O7_025c         true cell public @Op7_025c$qnv in O7_025C.ASM ->
;                    retf mint.
;   _O4_2908         true cell publics @Op4_2908$qnv / @Op4_294a$qnv in
;   _O4_294a         O4_28B9.ASM (the O53_13C0 pair-table DD rows bind
;                    THEM at 0x16ea/0x16f8/0x1706) -> retf mints.
;   _O53_1832        NOT a phantom: C's demand is a compiled
;                    `call far ptr O53_1832` in fn3's asm block
;                    (O53T32C.C line 88) and the boot-#5 OBJ carries a
;                    live loc-3 POINTER fixup to it (site 0x44) - the
;                    kit's fn4-literal-db premise is FALSIFIED; without
;                    a provider the CUT link fatals (undefined symbol).
;                    A TASM label cannot land at absolute 53:0x1832
;                    (fn2's body is BCC-compiled; the module rides
;                    0x243d+), so the retf mint provides the binding
;                    and TLINK's same-seg law (the P2 fold, the 11:51
;                    boot proof) folds the 9a site to the vendor
;                    no-record `0e e8` form. PREDICTED residue: the e8
;                    rel16 = the mint's tail offset instead of -0x1d8 =
;                    a bounded 2-B image drift at the fn3 site
;                    [0x1908,0x190a); record plane stays iso-equal
;                    (fold = no record). G2 ledger row: re-homes when
;                    fn2's body ever carries a real label (T2+ CEO
;                    route); runtime debt (the push-ss/lea block does
;                    not execute; retf returns immediately) rides the
;                    same row.
;
; NOT MINTED (provided elsewhere - duplicating = the @Op51_06a4
; duplicate-public law):
;   F_CHKSTK@        EXT27AM provides (36 demands; do NOT duplicate).
;   _Op53Title1/2/3, _O53T_q4, _O53T2_q4, _O53_16ea_rec,
;   _O53_1714_rec    intra-group: Title1 = A's PUBDEF, Title2 = B's,
;                    Title3 = C's, O53T_q4 = D's (lands 53:0x17ee),
;                    O53T2_q4 = E's (53:0x18ad); the two _rec pair
;                    targets are CELL-EMBEDDED LABEL MINTS in
;                    O53_13C0.ASM at the EXACT offsets 0x16ea / 0x1714
;                    (the 0x1714 row = a byte-identical DB-split
;                    re-transcription; obj_gate 0-drift on O53_13C0).
;
; RE-BIND LAW (the G2 ledger): every mint re-homes to its owner cell's
; real public when that band lands; the demand sites re-resolve in the
; same landing (zero orphaned demands). Image-neutral today: every
; demand site is band code/data inside the T1 cell span.
;
; Wire point: S27CUT-A.RSP line 207 tail, TASM /ml /t.

        .286

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C
; ---- 063 G2 iso-true lift (2026-10-27): the 10 (a)-table mints
; ---- DELETED from this module - each re-homes as a zero-byte label
; ---- mint in its owner cell (T000006A _O55_0000; O34_0D00 _O34_0e42;
; ---- O34_0F3C _O34_0f3c/_O34_0fa8/_O34_10a6; O34_12CC _O34_1486;
; ---- O4_28B9 _O4_2908/_O4_294a; S1HEAPA _O1_402a/_O1_3f8a;
; ---- F_CHKSTK@ -> S1HEAPA @Op1_4106$qnv seat; the EXT27AM F_CHKSTK@
; ---- row retired in the same edit). Segment shrinks 22 -> 12 B; the
; ---- 13 surviving mints re-seat at base 0x1DD7 (post-EXT27AM-shift).
; ---- Survivor below: _O7_025c (no owner mint exists - demand root
; ---- unchanged, re-seats 0x1DD8 -> 0x1DD7).
        PUBLIC  _O7_025c
_O7_025c:
        DB 0CBh                         ; retf - mint (7:025c demand root)
; ---- the fn2+0x2e shared-sublabel root (the P2-fold law renders the
; ---- vendor no-record form; 2-B e8 drift predicted - see census)
        PUBLIC  _O53_1832
_O53_1832:
; ---- TRANCHE-2 (kit 045): the 13 T2-stem demand roots (boot-#2
; ---- undefined-symbol census). Same law per row: the true cell
; ---- public is @Op<seg>_<off>$qnv form in a link-A cell ASM (none
; ---- spelled exact -> zero LNK-W3B duplicate hazard); retf mint
; ---- provides the binding; the G2 re-bind law re-homes each row.
; ---- O53_19B9.ASM @Op rows (07_0520/04db/06ab/0635) leave link A
; ---- with the cell retirement -> the mint is the SOLE provider.
; ---- 063 G2 lift: _O1_3f8a DELETED (re-homed to S1HEAPA.ASM @0x3f8a)
        PUBLIC  _O7_0303
_O7_0303:
        DB 0CBh                         ; retf - mint (7:0303, F)
        PUBLIC  _O7_0520
_O7_0520:
        DB 0CBh                         ; retf - mint (7:0520, G)
        PUBLIC  _O7_04db
_O7_04db:
        DB 0CBh                         ; retf - mint (7:04db, G)
; ---- 063 G2 lift: _O34_10a6 DELETED (re-homed to O34_0F3C.ASM @0x10a6)
        PUBLIC  _O42_3df9
_O42_3df9:
        DB 0CBh                         ; retf - mint (42:3df9, G)
        PUBLIC  _O43_08ce
_O43_08ce:
        DB 0CBh                         ; retf - mint (43:08ce, H)
        PUBLIC  _O42_3205
_O42_3205:
        DB 0CBh                         ; retf - mint (42:3205, H)
        PUBLIC  _O7_06ab
_O7_06ab:
        DB 0CBh                         ; retf - mint (7:06ab, H)
        PUBLIC  _O34_1790
_O34_1790:
        DB 0CBh                         ; retf - mint (34:1790, H)
        PUBLIC  _O7_0635
_O7_0635:
        DB 0CBh                         ; retf - mint (7:0635, H)
        PUBLIC  _O7_03ae
_O7_03ae:
        DB 0CBh                         ; retf - mint (7:03ae, K DD row)
        PUBLIC  _O29_16ef
_O29_16ef:
        DB 0CBh                         ; retf - mint (29:16ef, K DD row)
SEG53C  ENDS

        END
