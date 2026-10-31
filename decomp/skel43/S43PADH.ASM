; RETIRED FROM THE LINK (ticket 005-task-p2-wire43, org 20261022-2300):
; this monolithic pad file no longer stages or links. The SEG15C real
; cells must take ordinal 15 by first appearance, which requires the pad
; chain to be READ AS TWO FILES around the SEG15C cell group - the link
; now uses S43PADHA.ASM (SEG02C..SEG14C) + S43PADHB.ASM (SEG16C..SEG39C).
; This file stays in src2/skel43/ as the record (the S41CU law).
; S43PADH.ASM - skel43 H16-link ordinal cushions SEG02C..SEG39C (38
; placeholders; the SEG27A/SEG27B scaffold law). The boots' MAP law: a
; link's ordinals assign by FIRST APPEARANCE walking the RSP - the
; gate-link _TEXT is ord 1 (C0W), so these 38 one-byte cushions put the
; REAL SEG40C/SEG41C cells at their DEF-declared ordinals 40/41; the
; lib-pulled CWL _TEXTB/_TEXTC then land 42/43 and the auto segment
; (DGROUP) stays last (44). DEF-declared but still-undefined stanzas
; (SEG42D/SEG43D) create nothing (the twin boot's nseg=4 proof).
; SCAFFOLD: each segment is one never-called retf byte; a cushion
; RETIRES when its real band lands (the pad stanza itself stays as the
; merge anchor - the SEG27B law). SEG40C/SEG41C stanzas are BORN
; RETIRED here - this window's real cells own those physicals (an
; intact cushion would append behind the landing = 15,717/3,129).
; Ticket 003-task-skel43-widen (org 20261022-2100). Host-side only.
        .286

SEG02C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG02C  ENDS

SEG03C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh                         ; retf - never called (scaffold)
SEG03C  ENDS

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG04C  ENDS

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG05C  ENDS

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG06C  ENDS

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG07C  ENDS

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG08C  ENDS

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG09C  ENDS

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG10C  ENDS

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG11C  ENDS

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG12C  ENDS

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG13C  ENDS

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG14C  ENDS

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG15C  ENDS

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG16C  ENDS

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG17C  ENDS

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG18C  ENDS

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG19C  ENDS

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG20C  ENDS

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG21C  ENDS

SEG22C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG22C  ENDS

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG23C  ENDS

SEG24C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG24C  ENDS

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG25C  ENDS

SEG26C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG26C  ENDS

SEG27C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG27C  ENDS

SEG28C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG28C  ENDS

SEG29C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG29C  ENDS

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG30C  ENDS

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG31C  ENDS

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG32C  ENDS

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG33C  ENDS

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG34C  ENDS

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG35C  ENDS

SEG36C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG36C  ENDS

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG37C  ENDS

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG38C  ENDS

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG39C  ENDS

; SEG40C/SEG41C are BORN RETIRED in this link - this window's real cells
; own those physicals (an intact cushion would append behind the landing
; = 15,717/3,129). Their stanzas live in HH16.DEF (the merge anchors).

        END
