; TDPSTUB.ASM - the temporary @$xt$ TypeDescriptor provider stub for the
; band link (eh-td-decision-2026-10-21 §1.5 item 3 + §2b; staged by
; t1-t4-staging-2026-10-22). Lands WITH boot B3 (the BC5 recompile) —
; NOT with B1: the BCC 4.52 TUs emit per-TU in-band TD tails and never
; EXTDEF @$xt$ (the TD-pool law, eh-mach2 §3). BC5's recompiled band
; TUs EXTDEF the shared TD publics; this stub defines them so the band
; link closes at zero undefineds until the ord-4 pool lands at cutover
; (the documented, accepted band pattern - the stub-farm law, E3 §4(a)).
;
; Segment: merges into the ord-1 CRT band (_TEXT name/class/combine
; match C0DL + EXT27's -zC_TEXT contribution - the EXT27A §7 merge
; law): zero extra physicals beyond the 6 inert bytes below.
;
; SPELLING TABLE (eh-td §2.1/§2b; the @$xt$ internals are compiler-
; internal publics and take the compiler's own spelling UNDOUBLED -
; the MA18B2 OBJ evidence: TLINK published __tpdsc__[menuentry far*]
; = @$xt$n9MenuEntry with companion @$xt$9MenuEntry, the 0xB0 records
; carrying the TD sizes 0x16/0x3c). The mangled-name shadows law
; (converge-loop §73-75: BCC mangles `extern char far X[]` to __X -
; TASM publics double the underscore) governs only C-VISIBLE externs
; (_ZUnitMethods/__ZUMEND precedent, ZUM27.ASM:30-34); it does NOT
; apply to the @$xt$ internals.
;
;   public                what it stands in for (target ord-4 pool)
;   --------------------  ------------------------------------------
;   @$xt$6String          the 60-B class TD   @ ord4:0x2908
;   @$xt$n6String         the 22-B PTR-TD     @ ord4:0x294a ("String *")
;   @$xt$9Animation       class TD            (pool mate)
;   @$xt$n9Animation      PTR-TD              ("Animation *")
;   @$xt$n12ActionDialog  PTR-TD              ("ActionDialog *")
;   @$xt$n12DialogObject  PTR-TD              ("DialogObject *")
;
; [INFERENCE·mechanical, eh-td §2.1] the Animation/ActionDialog/
; DialogObject spellings follow the cited BC5 form (@$xt$7filebuf,
; @$xt$4xmsg, @$xt$18istream_withassign in BC5's CRTLDLL.LIB); they
; are to be confirmed byte-wise by M1's OBJ dump, not assumed - if the
; B3 OBJs EXTDEF further @$xt$ spellings (e.g. MenuEntry's own TDs),
; extend this table: one PUBLIC + one inert byte per spelling.
;
; Body inert (0CBh retf - the EXT27A scaffold idiom): the gate windows
; never execute the band; the consumers' PTR32/OFFSET fixups land
; stub-class (seg-1) until cutover.
;
; RETIREMENT TICKET (eh-td §1.5 item 3 / §2.2; owner = the G2-6 ord-4
; pool window): when the ord-4 pool lands - BC5-native on the M1-PASS
; branch (the class-owning TUs publish the real @$xt$ publics) or the
; period-TASM pool TU TDP27G.ASM on the fallback - this file's publics
; DUPLICATE the pool's and must retire: drop TDPSTUB.ASM, its TASM
; cell + FAIL line in S27CUT.BAT, its OBJ lines in S27CUT-A/B.RSP, and
; its STAGECUT.SH copy line. Acceptance at retirement: the 48 in-band
; consumer refs (0x2908 x17 + 0x294a x31 target-side) carry pool-class
; fixups, fix_census seg04 row -50 -> -2, zero undefineds, and no
; @$xt$ public remains defined twice.
        .286

_TEXT   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC  @$xt$6String
        PUBLIC  @$xt$n6String
        PUBLIC  @$xt$9Animation
        PUBLIC  @$xt$n9Animation
        PUBLIC  @$xt$n12ActionDialog
        PUBLIC  @$xt$n12DialogObject
@$xt$6String:
        DB 0CBh                         ; retf - inert (scaffold)
@$xt$n6String:
        DB 0CBh                         ; retf - inert (scaffold)
@$xt$9Animation:
        DB 0CBh                         ; retf - inert (scaffold)
@$xt$n9Animation:
        DB 0CBh                         ; retf - inert (scaffold)
@$xt$n12ActionDialog:
        DB 0CBh                         ; retf - inert (scaffold)
@$xt$n12DialogObject:
        DB 0CBh                         ; retf - inert (scaffold)
_TEXT   ENDS
        END
