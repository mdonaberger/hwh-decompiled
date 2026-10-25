; S2BP.ASM - S2B probe provider cell: the far public PUB2F at offset 2.
; Ticket 004-s2bprobe.  TASM /ml /t.  Throwaway scaffolding.
;
; PUB2F must sit at offset != 0 in its own segment so the EMITTABLE
; verdict exercises the full additive tuple (t1 = RB2TP's ordinal,
; t2 = 0x0002 != 0) - the iso S2B rows all have t2 != 0 (30 self-ord,
; 4 -> ord8, 3 -> ord32:1960).  RB2TP carries the pinned 90 90 90 90
; head so adjudicate_s2b.py can identify the provider ordinal from the
; NE image alone (the TLINK map cross-checks it).

        .286

RB2TP   SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RB2TP

        PUBLIC  PUB2F

        nop                                   ; 0x0000
        nop                                   ; 0x0001
PUB2F:  nop                                   ; 0x0002  <- the far public
        nop                                   ; 0x0003  (even tail)

RB2TP   ENDS
        END
