; EXT27AM.ASM - the 002-r1 cutover MINT module (2026-10-23, ticket 002-r1;
; census readout 002-cut-over E1 + the lane-3 co-riders of manifest
; 001-s1-fpconv sec.E). LINK-A-ONLY: S27CUT-B.RSP never references this
; module, so link B keeps EXT27.OBJ as the pre-band evidence artifact
; (session ruling) with zero duplicate-public exposure - minting
; EXT27.OBJ's public names inside EXT27A.ASM itself would have
; duplicated them in link B (which links EXT27.OBJ AND EXT27A.OBJ) and
; fataled LNK-B (the boot-02 @Op51_06a4 duplicate law).
;
; 005-wire-finish VACATE (2026-10-23, org run 20261023-1902): with lanes
; 9-13 landed, ord-1 is FULLY tiled at 24,581 B - the scaffold tail
; (SKELD16 35 B + EXT27A 123 B + this module) must NOT occupy _TEXT.
; This module's segment retargets _TEXT -> SEG53C (the scaffold-tail
; carrier: SEG27B.ASM's stub-declared placeholder physical, retired
; stub byte law of SEG27AO). SEG53C first appearance stays SEG27B.OBJ
; (RSP line 22) - the carrier modules ride the RSP TAIL (after DG4F0CBT)
; so no ordinal shifts and DGROUP stays cseg 57 (the corridor law).
; The carrier siblings: SKELD53C.OBJ (SKELD27.C, -zCSEG53C, the PQ0E6E
; -zCSEG50C idiom) + EXT27AV.OBJ (the link-B EXT27A carrier twin).
;
; CONTENT: 178 inert retf scaffold publics.
; - 159 = the EXT27.OBJ demand census (EXT27 retires from S27CUT-A.RSP;
;   record-type-checked membership, zero lib pull-hazard, zero other-OBJ
;   provider - readout 002-cut-over E1).
; - +11 = the 001-ord1-parity TAIL-VACATE mints (2026-10-23, org run
;   20261023-2028): F_CHKSTK@ (the 36 T*/G* cell demands, after the
;   H_CHKSTK.OBJ drop - its DGROUP string cell DG4A14T replaces the OBJ),
;   __WEP (the C0D demand; kills the CWL wep.c pull; the 0x00e7 site
;   then renders the target image form 9a ff ff 00 00 + POINTER record),
;   __errorExitBox (H_CHKSTK/SETARGV0 demand; kills the errexit pull),
;   and the corridor-member demand roots _fflush ___write __rtl_write
;   _lseek _memcpy _fputs _malloc _free - with these defined explicitly
;   the 17 standing CWL tail pulls (fflush/flushout/fputs/write/writea/
;   lseek/isatty/memcpy/strlen/strrchr/fmemcpy/fmemset/heap/asmmem/
;   fheap/errexit/wep) never fire and the corridor/pull _TEXT appends
;   ZERO past 0x6005. Binding debt rides the G2 ledger (the retf mints
;   re-bind when the provider bands land); image-neutral - every demand
;   site is corridor code that re-homes to SEG53C in the same edit.
; - -2 retirements: __errorBox (003-s1-exit-time, wire 005 - the real
;   body landed in S1EXITC.ASM) and __WEP (002-wire-compose, org
;   20261023-2124 - the real body lands seg2 0x1dd1 in S2TAIL.ASM;
;   the C0D demand re-binds there, target form 9a ff ff 00 00 + st3).
; - +9 = the 002-wire-compose mints (org 20261023-2124): the five O48
;   compiled-cutover demand roots (_O48New _Ord12Pair _O48Disp14
;   _O48Disp1C _O48Disp2C; 002-o48-cutover M3) + the four seg-2 wiring
;   providers (@Op1_0f26$qnv @Op1_47c9$qnv @Op1_47eb$qnv @Op23_16d5$qnv;
;   the seg-2 EXTRN union's only unprovided names - see the section
;   comment at the block).
; - FIDRQQ/FIERQQ/FIWRQQ retired 001-r1: real definitions come from
;   S1FPINI2 (CWL fpinit definitions half).
; - __errorBox RETIRED 003-s1-exit-time (wire 005, atomic with the
;   S1EXITC.OBJ RSP insert): the real body lands seg1 0x4f97 in
;   S1EXITC.ASM; the 1-site bounded image drift this mint absorbed is
;   retired with it.
; - @Op51_06a4$qnv returns here (the 002-r2 deletion was against
;   EXT27.OBJ's live public; EXT27 retires from link A at this cutover).
; - @Fstrcmp$qnct1: the deferred S1STRMEM-public option (003-s1-strings)
;   was not taken; the mint stands until the CEO moves it.
; - 6 mints RETIRED 085-mint16 (2026-10-28, atomic with the owner-cell
;   landings; duplicate-public law): @BaseInit -> O29_14F2.ASM 0x18d0,
;   __errorExitBox -> S1EXITC.ASM 0x5030, _Ord12Pair -> O12_1A8E.ASM
;   0x1c58, @Op1_0f26 -> S1STRMEM.ASM 0x0f26, @Op1_47c9 -> S1HEAPB.ASM
;   0x47c9 (piece-end boundary), @Op1_47eb -> HSPUSH.OBJ PUBDEF row
;   (piece +6 = 0x47eb; image-neutral). The remaining +11/+9 rows stand
;   until the whole-module vacate (078 step 2).
; EXT27AV.ASM's 8 alias EXTRNs resolve to this module's publics in
; link A (the far-jmp aliases jump FAR PTR across modules; both now in
; SEG53C). +170 B in the SEG53C carrier; the G2 record-debt ledger
; re-binds every name to its real target when the provider bands land.
; Wire point: S27CUT-A.RSP TAIL (after DG4F0CBT.OBJ, with SKELD53C.OBJ
; and EXT27AV.OBJ). Segment = SEG53C (the vacate carrier).

        .286

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG53C
        PUBLIC  @CachePut$qnvt1
@CachePut$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @CastDrop$qnvus
@CastDrop$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @CastInit$qnvusul
@CastInit$qnvusul:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @DynListAdd$qnvt1ususus
@DynListAdd$qnvt1ususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @DynListDtor$qnvus
@DynListDtor$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @DynListFetch$qnv
@DynListFetch$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @DynListFill$qnvusus
@DynListFill$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @DynListOp$qnvt1us
@DynListOp$qnvt1us:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @DynListOp$qnvus
@DynListOp$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @DynListSet$qnvusus
@DynListSet$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @EntryAddCh$qnvt1us
@EntryAddCh$qnvt1us:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @EntryAdopt$qnvt1
@EntryAdopt$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @EntryBaseCtor$qusususususl
@EntryBaseCtor$qusususususl:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @EntryBoundedGet$qlus
@EntryBoundedGet$qlus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @EntryInit10$qnvt1
@EntryInit10$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @EntryQuery$qnvt1
@EntryQuery$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @EntryRelease$qnvus
@EntryRelease$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ErrBox54$qnvt1
@ErrBox54$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @FarAlloc$qus
@FarAlloc$qus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @FarAllocW$qus
@FarAllocW$qus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @FarFree$qnv
@FarFree$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @FarFree$qnvt1
@FarFree$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Fstrcmp$qnct1
@Fstrcmp$qnct1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @IsAlpha$quc
@IsAlpha$quc:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @IsDigit$quc
@IsDigit$quc:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ListAppendStr$qnvl
@ListAppendStr$qnvl:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ListAppendStr$qnvt1
@ListAppendStr$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ListCtor$qnv
@ListCtor$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ListOpen28$qnv
@ListOpen28$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @LookupFmt$qnvlnust3t1
@LookupFmt$qnvlnust3t1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @MenuAppendAll$qnvusus
@MenuAppendAll$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @MenuAssign9$qnvt1
@MenuAssign9$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @MenuCleanup9$qnvus
@MenuCleanup9$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @MenuEntry@0$bctr$qnv
@MenuEntry@0$bctr$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @MenuEntry@0$bdtr$qv
@MenuEntry@0$bdtr$qv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @MenuEntry@0$bnew$qui
@MenuEntry@0$bnew$qui:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @MenuInit9$qnvusl
@MenuInit9$qnvusl:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O10_12cd$qusus
@O10_12cd$qusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O16_063d$qnvususus
@O16_063d$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O16_08b1$qnvus
@O16_08b1$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O16_08e1$qnvus
@O16_08e1$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O17_0785$qnvusus
@O17_0785$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O17_08af$qnvusus
@O17_08af$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O17_09d3$qnvusus
@O17_09d3$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O29_0951$qnvus
@O29_0951$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O29_0a51$qnvus
@O29_0a51$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O29_10ec$qnvucus
@O29_10ec$qnvucus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_098c$qnvus
@O37_098c$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_0d84$qnvususus
@O37_0d84$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1058$qnvususus
@O37_1058$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_10bd$qnvusususus
@O37_10bd$qnvusususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1137$qnvususus
@O37_1137$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1194$qnvususus
@O37_1194$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_11f1$qnvusususus
@O37_11f1$qnvusususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1254$qnvususususus
@O37_1254$qnvususususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_12bd$qnvusususus
@O37_12bd$qnvusususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1348$qnvus
@O37_1348$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_13a1$qnvus
@O37_13a1$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_13fa$qnvus
@O37_13fa$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1436$qnvus
@O37_1436$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_189b$qnvusus
@O37_189b$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_194d$qnvusus
@O37_194d$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1996$qnvusus
@O37_1996$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_19c6$qnvususus
@O37_19c6$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1ace$qnvusususus
@O37_1ace$qnvusususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1ba1$qnv
@O37_1ba1$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1c81$qnvus
@O37_1c81$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1ccc$qnvus
@O37_1ccc$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1ebc$qnvususus
@O37_1ebc$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O37_1f74$qnvususus
@O37_1f74$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O47_0a60$qnvus
@O47_0a60$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O47_0b88$qnvus
@O47_0b88$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O47_0f8f$qnvus
@O47_0f8f$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O48_1dad$qnv
@O48_1dad$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_0daa$qnvus
@O4_0daa$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_0f2b$qnvususus
@O4_0f2b$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_1274$qnvususus
@O4_1274$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_130d$qnvususus
@O4_130d$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_166e$qnvusus
@O4_166e$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_16b2$qnvususus
@O4_16b2$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_17bc$qnvususus
@O4_17bc$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_187e$qnvususus
@O4_187e$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_190b$qnvususus
@O4_190b$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_196a$qnvucus
@O4_196a$qnvucus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_2790$qnvus
@O4_2790$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O4_27c0$qnvus
@O4_27c0$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O51_03fc$qv
@O51_03fc$qv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O51_041f$qv
@O51_041f$qv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O54_0a20$qnvususus
@O54_0a20$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O54_0ab9$qnvucus
@O54_0ab9$qnvucus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O54_0c0d$qnv
@O54_0c0d$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O54_0c38$qnvus
@O54_0c38$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O54_0c60$qnvus
@O54_0c60$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @O54_0c9d$qnvusus
@O54_0c9d$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ObjDrop$qnvus
@ObjDrop$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        ; 001-compose31 (org 20261023-2328, w2a-manifest sec.4): the TWO
        ; @Op10_* inert trios RETIRED - O10_14DF.ASM (ord 10, 5,666 B)
        ; re-PUBLICs both at their true offsets (0x14df / 0x1599, the
        ; landed ord-26 T349A64 consumers); every demand re-resolves to
        ; the real labels in the same landing (zero orphaned demands;
        ; the duplicate-public law - the @Op5_* precedent). -2 B SEG53C.
        PUBLIC  @Op2_0ef8$qnvulul
@Op2_0ef8$qnvulul:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Op2_10f9$qnvt1ul
@Op2_10f9$qnvt1ul:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        ; wave-W4D landing (w4d-manifest sec.4, wired 001-wirew4d, org
        ; 20261024-0900): the @Op42_3b4b$qnvt1ul inert trio RETIRED -
        ; O42_391E.ASM mints the real offset-pinned public at 0x3b4b
        ; (the duplicate-public law). T349A64's demanding EMITTED call
        ; FAR PTR row re-resolves from the inert scaffold to REAL
        ; ord-42 code (consuming bytes untouched; only the provider
        ; side re-binds). -1 B SEG53C. (EXT27AM is LINK-A ONLY - the
        ; W3A law; link B keeps its pre-wave evidence state.)
        ; wave-W3E landing (w3e-manifest sec.3, wired 001-wire36, org
        ; 20261024-0401): the @Op51_06a4$qnv + @Op51_1be4$qulnv inert trios
        ; RETIRED - O51_0746 mints (51,0x06a4) (superseding the 002-r2
        ; EXT27.CPP chain note above) and O51_1A8A mints (51,0x1be4);
        ; T349A64 + T011A3B7 + O43_0000's rows re-resolve in the same
        ; landing (zero orphaned demands; the duplicate-public law).
        ; -2 B SEG53C.
; wave-W1B landing (ticket 004-wave-w1b, wired by 002-w1-compose, org
; 20261023-2235): the @Op54_0f2e$qnv scaffold trio RETIRED here -
; O54_0EA8.ASM mints the real offset-pinned public at 0x0f2e (the
; duplicate-public law). -1 B SEG53C. @Op51_1be4$qulnv above STANDS
; (O43_0000's demand; no real provider until seg-51 lands).
        PUBLIC  @Ord12Q$qnv
@Ord12Q$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord29Guard$qnv
@Ord29Guard$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord29Stamp$qnvus
@Ord29Stamp$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord29StrDtor$qnv
@Ord29StrDtor$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord40Get2$qnv
@Ord40Get2$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord40Rel$qnvul
@Ord40Rel$qnvul:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord40Tail$qnv
@Ord40Tail$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord42Sync2$qnv
@Ord42Sync2$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord48SwapW$qnvusus
@Ord48SwapW$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Ord49Q$qnv
@Ord49Q$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PopupHideThing44$qnvl
@PopupHideThing44$qnvl:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PopupRemove45$qnvlus
@PopupRemove45$qnvlus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseCleanup7$qnvus
@PoseCleanup7$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseCleanup7b$qnvus
@PoseCleanup7b$qnvus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseCreate$qnvt1usus
@PoseCreate$qnvt1usus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseDone7$qnv
@PoseDone7$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseField7$qnvust1
@PoseField7$qnvust1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseGet7$qnv
@PoseGet7$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseInit7$qnvt1ususus
@PoseInit7$qnvt1ususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseInit7$qnvusususus
@PoseInit7$qnvusususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseInit7b$qnv
@PoseInit7b$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseMode7$qnvusus
@PoseMode7$qnvusus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PosePair7$qnv
@PosePair7$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseReset$qnv
@PoseReset$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @PoseSet7$qnvuslus
@PoseSet7$qnvuslus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RecCtor$qnvt1ululult1
@RecCtor$qnvt1ululult1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RecFail10$qnvususulusususususul
@RecFail10$qnvususulusususususul:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RecFind$qnususululul
@RecFind$qnususululul:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RecFmt$qnvt1usus
@RecFmt$qnvt1usus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RecIsEmpty$qnvt1
@RecIsEmpty$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RecRead$qnusust1ululululul
@RecRead$qnusust1ululululul:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RecSeek$qnvt1t1usus
@RecSeek$qnvt1t1usus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RefArrayAppend$qusususus
@RefArrayAppend$qusususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RefArrayCall727$qnvusl
@RefArrayCall727$qnvusl:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RefArrayDrop7$qnvususus
@RefArrayDrop7$qnvususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RefArrayFetch$qnvl
@RefArrayFetch$qnvl:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @RefArrayRemoveAt$qnvl
@RefArrayRemoveAt$qnvl:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ScanFields$qulnvt2t2t2
@ScanFields$qulnvt2t2t2:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @SceneApply$qnvt1
@SceneApply$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @SceneGet$qnv
@SceneGet$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @SceneReset$qnv
@SceneReset$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @SpriteObj@0$bctr$qus
@SpriteObj@0$bctr$qus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @SpriteObj@0$bdtr$qv
@SpriteObj@0$bdtr$qv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @TLBuf@0$bctr$qnv
@TLBuf@0$bctr$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @TLBuf@0$bdtr$qv
@TLBuf@0$bdtr$qv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @TLKey@0$bctr$qnvt1
@TLKey@0$bctr$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @TLKey@0$bdtr$qv
@TLKey@0$bdtr$qv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @TallyFree$qususus
@TallyFree$qususus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @TextListInit$qnvt1
@TextListInit$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @ThingFetch12$qus
@ThingFetch12$qus:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Warn29$qnv
@Warn29$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @Warn29$qnvt1
@Warn29$qnvt1:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @errFmt1$qnv
@errFmt1$qnv:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @strlen1$qnuc
@strlen1$qnuc:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
        PUBLIC  @strlen2$qnc
@strlen2$qnc:
        DB 0CBh                         ; retf - inert (scaffold - EXT27 retirement)
; ---- 001-ord1-parity tail-vacate mints (2026-10-23, +11): the CWL
; ---- pull roots + the F_CHKSTK@ demand after the H_CHKSTK.OBJ drop.
; ---- 063 G2 iso-true lift (2026-10-27): the F_CHKSTK@ mint DELETED
; ---- here - re-homed to S1HEAPA.ASM (the @Op1_4106$qnv seat, label
; ---- mint in the same owner edit round). Module shrinks 171 -> 170 B;
; ---- the downstream EXT27AM mint seats shift -1 B; T32MINT re-bases
; ---- 0x1DD8 -> 0x1DD7.
; ---- 002-wire-compose mint retirement (2026-10-23, org 20261023-2124):
; ---- the __WEP mint DELETED - the real body lands seg2 0x1dd1 in
; ---- S2TAIL.ASM (PUBLIC __WEP, FUN_1008_1dd1 return-1 retf 2 stub).
; ---- Atomic with the 12 S2*.OBJ RSP insert: duplicate-public fatal
; ---- otherwise (the 003-s1-exit-time __errorBox law). The C0D `call
; ---- __WEP` demand re-binds to S2TAIL's body at link and renders the
; ---- target form 9a ff ff 00 00 + st3 -> (2,0x1dd1); the CWL wep.c
; ---- pull stays dead (the name is defined in-link either way).
; ---- 085-mint16: the __errorExitBox retf row RETIRED - the real body
; ---- labels S1EXITC.ASM 0x5030 (FUN_1000_5030); atomic (duplicate law).
        PUBLIC  _fflush
_fflush:
        DB 0CBh                         ; retf - mint (fflush pull root)
        PUBLIC  ___write
___write:
        DB 0CBh                         ; retf - mint (write pull root)
        PUBLIC  __rtl_write
__rtl_write:
        DB 0CBh                         ; retf - mint (writea pull root)
        PUBLIC  _lseek
_lseek:
        DB 0CBh                         ; retf - mint (lseek pull root)
        PUBLIC  _memcpy
_memcpy:
        DB 0CBh                         ; retf - mint (memcpy pull root)
        PUBLIC  _fputs
_fputs:
        DB 0CBh                         ; retf - mint (fputs pull root)
        PUBLIC  _malloc
_malloc:
        DB 0CBh                         ; retf - mint (heap pull root)
        PUBLIC  _free
_free:
        DB 0CBh                         ; retf - mint (heap pull root)
; 003-s1-exit-time mint retirement (2026-10-23, wire 005): the __errorBox
; mint DELETED - the real body lands in S1EXITC.ASM (PUBLIC __errorBox,
; seg1 0x4f97, WIN87EM!1=__FPMATH real row at 0x4fef). Atomic with the
; S1EXITC.OBJ RSP insert: duplicate-public fatal otherwise (the boot-02
; @Op51_06a4 law). The 1-site bounded image drift the mint absorbed is
; RETIRED; the far-call demand re-binds to S1EXITC's body at link.
; ---- 002-wire-compose mints (2026-10-23, org 20261023-2124), +9:
; ---- five O48 compiled-cutover demand roots (002-o48-cutover M3,
; ---- link-A-only carrier, rides the RSP tail - no ordinal shifts,
; ---- DGROUP stays cseg 57; +5 B SEG53C, absorbed by the +4,477
; ---- vacate-remainder ledger) and four seg-2 wiring providers (the
; ---- seg-2 EXTRN union's only unprovided names; the other 8 of the
; ---- 12 demanded cross-segment names already resolve - 6 vs this
; ---- module's standing EXT27AV EXT1 stubs, 2 vs the landed T000006A/
; ---- T55B seg-55 cell publics).
        PUBLIC  _O48New
_O48New:
        DB 0CBh                         ; retf - inert (scaffold (1,0x402a))
        PUBLIC  _O48Disp14
_O48Disp14:
        DB 0CBh                         ; retf - inert (scaffold; slot DGROUP:0x4f20 runtime-populated)
        PUBLIC  _O48Disp1C
_O48Disp1C:
        DB 0CBh                         ; retf - inert (scaffold; slot DGROUP:0x4f28 runtime-populated)
        PUBLIC  _O48Disp2C
_O48Disp2C:
        DB 0CBh                         ; retf - inert (scaffold; slot DGROUP:0x4f38 runtime-populated)
        ; 085-mint16 (2026-10-28): the @Op1_0f26/47c9/47eb retf trio RETIRED -
        ; the real labels landed S1STRMEM.ASM 0x0f26, S1HEAPB.ASM 0x47c9
        ; (piece-end boundary) and the HSPUSH.OBJ PUBDEF row (piece +6 =
        ; 0x47eb). Atomic with the mints (duplicate-public law); trio
        ; -3 B, module -6 B with the other three rows.
        ; 001-converge32 (org 20261024-0025, w2b-manifest sec.4): the
        ; @Op23_16d5$qnv inert trio RETIRED - O23_15E7.ASM (ord 23,
        ; 6,552 B) re-PUBLICs it at its true offset (0x16d5; the landed
        ; seg-2 S2TAIL consumer). Every demand re-resolves to the real
        ; label in the same landing (zero orphaned demands; the
        ; duplicate-public law). -1 B SEG53C.
SEG53C  ENDS

        END
