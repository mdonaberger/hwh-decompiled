; RETIRED FROM THE LINK (ticket 005-task-p2-wire43, org 20261022-2300):
; this monolithic pad file no longer stages or links. The SEG15C real
; cells must take ordinal 15 by first appearance, which requires the pad
; chain to be READ AS TWO FILES around the SEG15C cell group - the link
; now uses S43PADUA.ASM (SEG02C..SEG14C) + S43PADUB.ASM (SEG16C..SEG39C).
; This file stays in src2/skel43/ as the record (the S41CU law).
; S43PADU.ASM - skel43 UNL-link ordinal cushions SEG02C..SEG39C (38
; placeholders; the SEG27A/SEG27B scaffold law). Same first-appearance
; law as S43PADH.ASM (see its header): the pads put the REAL UNLOCK
; ord-40 cells at DEF ordinal 40 and DGROUP last. SEG40C and SEG41C are
; both RETIRED in this link - the real cells own the physicals (SEG40C
; born-retired, ticket 003; SEG41C's cushion S41CU retired when the
; UN-41 cells landed, ticket 002-task-unlock41 - an intact cushion would
; append behind the landing = 15,717 / 3,129). Their stanzas live in
; UNLOCK.DEF (the merge anchors). Ticket 003-task-skel43-widen (org
; 20261022-2100) + 002-task-unlock41 (org 20261022-2300). Host-side only.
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

; SEG40C is BORN RETIRED in this link - the ten UNLOCK ord-40 cells own
; the physical (an intact cushion would append behind the landing
; = 15,717). Its stanza lives in UNLOCK.DEF (the merge anchor).
; SEG41C is RETIRED likewise - the four UNLOCK ord-41 cells own the
; physical (= 3,128; the old S41CU cushion left the link, ticket 002).


        END
