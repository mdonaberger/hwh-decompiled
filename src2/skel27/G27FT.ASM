; G27FT.ASM - the cutover tail stub: the band's last 28 B
; [0x1e1f,0x1e3b). Replaces G27F.ASM (147 B) at the cutover: GF1DA8T.OBJ
; + GF1DCBT.OBJ claim [0x1da8,0x1e1f); this stub carries
;   [0x1e1f,0x1e2f) 16 B  - the 3-far-cell tail fragment
;                          {s4:2ca3 type-desc, s28:0039, s28:0106}
;                          (gap-tickets 2026-10-21 sec.2.3, owner
;                          ?-unknown - fill retires with that census)
;   [0x1e2f,0x1e3b) 12 B  - the pose method table
;                          {s4:2b91, NULL, s27:1706 PoseReset}; the
;                          table sits at the ODD offset 0x1e2f in the
;                          target, so it is an intra-contribution label
;                          (_PoseMethods at +16), not a word-aligned
;                          module start. GE160C stamps &entry[2]
;                          (0x1e37) as a LITERAL (no EXTDEF), so the
;                          public here is documentation, not a demand.
; SESSION-15 (g1-plus5): (a) SEGDEF WORD->BYTE — the target seam at
; 0x1e1f is UNPADDED (GF1DCBT ends odd 0x1e1f; this cell starts ODD);
; WORD alignment made TLINK pad it (the +5's pad #3... see the doc).
; (b) the 0CB FILL replaced by the TARGET's own image bytes verbatim
; (the pad law: verbatim = 100%-target-truth): the target's unmasked
; cells here are the two 4-B zero runs at +4 and +20; everything else
; is PTR32 record cells (5 records: 0x1e1f s4:2ca3, 0x1e27 s28:0039,
; 0x1e2b s28:0106, 0x1e2f s4:2b91, 0x1e37 s27:1706) which seg_cmp
; masks — those records stay G2 literal-debt rows (gap-tickets 2.3).
; The ODD 28-B end keeps the band ending odd at 0x1e3b (the target's
; parity). LINK ORDER LAW: this OBJ must be the LAST SEG27 slot
; (after GF1DCBT.OBJ) — it was wired between MF1CE0T and SC1D7B,
; parking 28 B of fill at 0x1d7b where SetCallbacks lives (session-14's
; 191 shift-class ranges); the RSP move is documented in
; src2/target/g1-plus5-2026-10-22.md (the CEO's wiring step).
        .286
        EXTRN   @Op28_0039$qnv:FAR   ; fixpar2 demand
        EXTRN   @Op28_0106$qnv:FAR   ; fixpar2 demand
        EXTRN   @PoseDtor$qn8PoseNode:FAR   ; fixpar2 demand
SEG27   SEGMENT BYTE PUBLIC 'CODE'
; MINTS TQ1 (readout 026): @Op27_1e1f$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op27_1e1f$qnv
@Op27_1e1f$qnv  LABEL   BYTE
        PUBLIC _PoseMethods
        DB 0FFh,0FFh,000h,000h          ; 0x1e1f tail fragment cell 1 (s4:2ca3)
        DB 000h,000h,000h,000h          ; 0x1e23 NULL gap (unmasked: MUST be zeros)
        DD      FAR PTR @Op28_0039$qnv                  ; 0x1e27 st3 -> (28,0x0039) EMITTED (fixpar2)
        DD      FAR PTR @Op28_0106$qnv                  ; 0x1e2b st3 -> (28,0x0106) EMITTED (fixpar2)
_PoseMethods     LABEL WORD
; MINTS TQ1 (readout 026): @Op27_1e2f$qnv (additive home at the standing row start; zero image bytes)
        PUBLIC  @Op27_1e2f$qnv
@Op27_1e2f$qnv  LABEL   BYTE
        DB 0FFh,0FFh,000h,000h          ; 0x1e2f entry[0] (s4:2b91)
        DB 000h,000h,000h,000h          ; 0x1e33 entry[1] NULL (unmasked: zeros)
        DD      FAR PTR @PoseDtor$qn8PoseNode           ; 0x1e37 st3 -> (27,0x1706) EMITTED (fixpar2)
SEG27   ENDS
        END
