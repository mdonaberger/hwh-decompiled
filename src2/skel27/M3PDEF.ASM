; M3PDEF.ASM - the M3 probe's definer stub (CMPWIN5 boot 2, 2026-10-22):
; gives TLINK a definition for MPEXTF so the probe OBJs link into a
; throwaway NE and the additive-flag question closes at the NE level.
; M3PROBE.ASM's own FIXUPP stream is untouched (MPEXTF stays EXTRN
; there - the fd=0x56 stamp shape depends on it). Probe-only, never
; band material. See src2/target/cmpwin5-2026-10-22.md sec.M3.
        .286
MPDEF   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC MPEXTF
MPEXTF  LABEL FAR
        DB 0CBh                         ; retf - 1-B body, zero syntax risk
MPDEF   ENDS
        END
