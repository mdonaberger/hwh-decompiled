; G27FT.ASM - the cutover tail stub: the band's last 28 B
; [0x1e1f,0x1e3b). Replaces G27F.ASM (147 B) at the cutover: GF1DA8.OBJ
; + GF1DCB.OBJ claim [0x1da8,0x1e1f); this stub carries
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
; SCAFFOLD: byte content is fill; the tables' real content retires with
; the data-table authoring ticket (DgroupTicket lane). The ODD 28-B end
; keeps the band ending odd at 0x1e3b (the target's parity).
        .286
SEG27   SEGMENT WORD PUBLIC 'CODE'
        DB 16 dup(0CBh)                 ; tail fragment fill
        PUBLIC _PoseMethods
_PoseMethods     LABEL WORD
        DB 12 dup(0CBh)                 ; pose table span; fill retires
                                        ; with the pose-table ticket
SEG27   ENDS
        END
