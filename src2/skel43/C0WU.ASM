; C0WU.ASM - UNLOCK.EXE ord-1 _TEXT C0W body band [0x000c,0x01a4) (408 B of
;         21,366; the Borland CRT startup body; the F3 C0W-true wave).
; SPLIT LAW (ticket 005-seg1-split, org run 20261029-1700, lane Seg1Split):
;         the 12-B CGINITCB init-head ([0x0000,0x000c): eb 0a "CGINITCB"
;         b8 00) moved OUT to CGPADU.ASM - the INITCB pad module, linked
;         FIRST in seg-1 order - so the skel43 link model matches the
;         campaign order table exactly (seg1-order.txt: INITCB [0x0000,
;         0x000c) + C0W [0x000c,0x01a4); pad_check seam 12 + 408 = 420).
;         POSITION-NEUTRAL: pad emits 12 B, C0W drops 12 B - every seat
;         keeps its iso offset.  ROW OFFSET COMMENTS are MODULE-relative
;         post-split (0x0000 = C0WSTART = iso 0x000c); label iso
;         annotations and the PUBLICS list below stay ISO.
; TWIN LAW: the twin-C0W head eb 0b 90 (3 B) v iso eb 0a (2 B) was the +1
;         internal shift; the twin's render is 403/420 F1-drift
;         (first-diff@0x1).  These stems are DB-VERBATIM from this side's
;         own iso seg-1 (the [0,0x1a4) band; the [0,0xc) head zone rides
;         in CGPADH/CGPADU) - 12 bytes differ H<->U in 6 DGROUP
;         word-literal clusters (0x047/0x04a, 0x0bf/0x0c2, 0x0f9/0x0fc;
;         the per-binary DGROUP class, delta H = U + 0x7EE) - per-side
;         stems (C0WH from HH16, C0WU from UNLOCK).
; THE 7 ISO RECORDS (iso seg-1 table idx 0-6, all st=POINTER, img ff ff
;         00 00): 0x13->(40,0x363) the __ExceptInit call re-pointed to
;         the landed @Op40_0363$qnv mint (twin called it in-seg and TLINK
;         folded it to 90 0e e8 - no record); 5 imports at 0x1c/0x55/
;         0x5e/0x78/0x8e = KERNEL.91 INITTASK, KERNEL.30 WAITEVENT,
;         USER.5 INITAPP, USER.1 MESSAGEBOX, KERNEL.132 GETWINFLAGS (the
;         IMPORT.LIB names, twin-proven at boot #14: identical ordinals);
;         0xdc->(35,0x05be) H / (35,0x05ae) U - the twin's call WINMAIN
;         re-pointed to the landed @Op35 mints (105's F3 edit; the
;         WINMAIN alias on HH001/UH001 is no longer consumed by C0W).
; PUBLICS at iso offsets: __INITAPPCALLED@0x62, __WINMAINCALL@0xdb,
;         __cleanup@0xf2, __checknull@0x104, __restorezero@0x105,
;         __terminate@0x106, __GetDGROUP@0x11b - all twin publics minus
;         the head-nop shift; the DGROUP st3 seats re-bind IN-BAND.
;         + the 122 Â§1.1 seat mint @Op1_0113$qnv@0x113 (the MAIN16
;         coordinate; zero byte inserts - see the co-label; retires the
;         EXT43 triplet atomically; the G2 MAIN16-coordinate re-bind
;         law, 017 Â§5-b, lands the 4 demander far calls iso-true at
;         (1,0x11b) = __GetDGROUP below; readout 128).
; DGROUP SCAFFOLD = twin C0WG.ASM verbatim (NULL 36 B, _DATA 138 B incl.
;         CopyRight/CodeGuard strings, the zero-len _CVTSEG/_SCNSEG/
;         _CONST/_INIT_/_EXIT_/_BSS set) - DGROUP is byte-equal, stays
;         so.  _FPSEG is PRE-SUPPRESSED at source (empty segment, no
;         __FPVector): renders the fp_sidecar post-fix SEGDEF form
;         (ACBP 48, len 0); suppress_fpseg has nothing to do on it.
; SEGMENT BYTE first-definer: the twin's WORD SEGDEF left seg-1 the only
;         non-1d50 segment; BYTE matches the 28-cell flip law.  _TEXT is
;         DECLARED FIRST (the twin's SEGDEF-order law: the BEGDATA NULL
;         must not precede it or TLINK re-orders the auto-data segment
;         to ord 1 - measured in the rig).
; Gates: obj_gate --asm 0-drift [0x000c,0x01a4) vs the iso slice; TASM
;         /ml /t; TLINK in the rig; pad_check seam C0W 408 B -> LDTRUNC
;         0x01a4 exact.  Ticket 114-c0w-true, org run 20261028, lane
;         C0WTrue; split per 005-seg1-split, org run 20261029-1700.

        .286

        EXTRN   INITTASK:FAR
        EXTRN   WAITEVENT:FAR
        EXTRN   INITAPP:FAR
        EXTRN   MESSAGEBOX:FAR
        EXTRN   GETWINFLAGS:FAR
        EXTRN   @Op40_0363$qnv:FAR
        EXTRN   @Op35_05ae$qnv:FAR

        PUBLIC  __acrtused
__acrtused      EQU     0
        PUBLIC  __DestructorCount
__DestructorCount EQU   10h
        PUBLIC  __Exception_list
__Exception_list EQU    14h

_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

        PUBLIC  @Op1_0113$qnv
        PUBLIC  __INITAPPCALLED
        PUBLIC  __WINMAINCALL
        PUBLIC  __cleanup
        PUBLIC  __checknull
        PUBLIC  __restorezero
        PUBLIC  __terminate
        PUBLIC  __GetDGROUP

C0WSTART:                                ; iso 0x000c (head 12 B in CGPADU)
        DB 053h, 051h, 006h, 033h ; 0x0000
        DB 0c0h, 050h ; 0x0004
        CALL    FAR PTR @Op40_0363$qnv          ; 0x0006 9a +st3 -> (40,0x0363) __ExceptInit re-point EMITTED
        DB 058h, 007h, 059h, 05bh ; 0x000b
        CALL    FAR PTR INITTASK                ; 0x000f 9a +st3 -> IMPORT (ord-true) EMITTED
        DB 00bh, 0c0h, 075h, 003h, 0e9h, 0e8h, 000h, 036h, 0c7h, 006h, 014h, 000h, 0ffh, 0ffh, 08ch, 006h ; 0x0014
        DB 038h, 000h, 089h, 01eh, 03eh, 000h, 089h, 036h, 03ch, 000h, 089h, 03eh, 03ah, 000h, 089h, 016h ; 0x0024
        DB 040h, 000h, 033h, 0c0h, 01eh, 007h, 0bfh, 0c8h, 046h, 0b9h, 0bah, 085h, 02bh, 0cfh, 0fch, 0f3h ; 0x0034
        DB 0aah, 033h, 0c0h, 050h ; 0x0044
        CALL    FAR PTR WAITEVENT               ; 0x0048 9a +st3 -> IMPORT (ord-true) EMITTED
        DB 0ffh, 036h, 03ah, 000h ; 0x004d
        CALL    FAR PTR INITAPP                 ; 0x0051 9a +st3 -> IMPORT (ord-true) EMITTED
__INITAPPCALLED:
        DB 083h, 03eh, 0b8h, 000h, 000h, 074h, 016h, 060h, 06ah, 000h, 01eh, 068h, 076h, 000h, 01eh, 068h ; 0x0056
        DB 0a6h, 000h, 068h, 010h, 010h ; 0x0066
        CALL    FAR PTR MESSAGEBOX              ; 0x006b 9a +st3 -> IMPORT (ord-true) EMITTED
        DB 061h, 033h, 0c0h, 00bh, 0c0h, 075h, 003h, 0e9h, 089h, 000h, 0b4h, 030h, 0cdh, 021h, 0a3h, 042h ; 0x0070
        DB 000h ; 0x0080
        CALL    FAR PTR GETWINFLAGS             ; 0x0081 9a +st3 -> IMPORT (ord-true) EMITTED
        DB 0a9h, 001h, 000h, 074h, 006h, 0c7h, 006h, 032h, 000h, 008h, 000h, 0a9h, 000h, 004h, 074h, 006h ; 0x0086
        DB 0c7h, 006h, 036h, 000h, 001h, 000h, 025h, 00eh, 000h, 0d1h, 0e8h, 0a9h, 004h, 000h, 075h, 005h ; 0x0096
        DB 00bh, 0c0h, 074h, 001h, 040h, 0a3h, 034h, 000h, 08ch, 0d8h, 08eh, 0c0h, 0beh, 07ah, 046h, 0bfh ; 0x00a6
        DB 0aah, 046h, 0e8h, 057h, 000h, 0ffh, 036h, 03ah, 000h, 0ffh, 036h, 03ch, 000h, 0ffh, 036h, 038h ; 0x00b6
        DB 000h, 0ffh, 036h, 03eh, 000h, 0ffh, 036h, 040h, 000h ; 0x00c6
__WINMAINCALL:
        CALL    FAR PTR @Op35_05ae$qnv          ; 0x00cf 9a +st3 -> (35,0x05ae) EMITTED (the iso-true F3 re-point)
        DB 050h, 083h, 03eh, 049h, 000h, 000h, 075h, 005h, 090h, 00eh, 0e8h, 01fh, 049h, 090h, 00eh, 0e8h ; 0x00d4
        DB 02fh, 049h ; 0x00e4
__cleanup:
        DB 08ch, 0d8h, 08eh, 0c0h, 056h, 057h, 0beh, 0aah, 046h, 0bfh, 0c8h, 046h, 0e8h, 061h, 000h, 05fh ; 0x00e6
        DB 05eh, 0cbh ; 0x00f6
__checknull:
        DB 0cbh ; 0x00f8
__restorezero:
        DB 0cbh ; 0x00f9
__terminate:
        DB 08bh, 0ech, 08ah, 046h, 004h, 0b4h, 04ch, 0cdh, 021h, 0b0h, 0ffh, 050h, 090h ; 0x00fa
@Op1_0113$qnv:                          ; = iso 0x0113 (the 122 Â§1.1 mint: the MAIN16-coordinate seat, zero byte inserts; the G2 MAIN16-coordinate re-bind law, 017 Â§5-b, re-binds the 4 demander far calls iso-true to (1,0x11b) = __GetDGROUP below; retires the EXT43 triplet atomically - readout 128)
        DB 00eh, 0e8h, 0f5h ; 0x0107
        DB 048h, 0b4h, 04ch, 0cdh, 021h ; 0x010a
__GetDGROUP:
        DB 08ch, 0d0h, 0cbh, 0b8h, 000h, 001h, 08bh, 0d7h, 08bh, 0deh, 03bh, 0dfh, 074h, 019h, 026h, 080h ; 0x010f
        DB 03fh, 0ffh, 074h, 00eh, 026h, 08ah, 04fh, 001h, 032h, 0edh, 03bh, 0c8h, 073h, 004h, 08bh, 0c1h ; 0x011f
        DB 08bh, 0d3h, 083h, 0c3h, 006h, 0ebh, 0e3h, 03bh, 0d7h, 074h, 01bh, 08bh, 0dah, 026h, 080h, 03fh ; 0x012f
        DB 000h, 026h, 0c6h, 007h, 0ffh, 006h, 074h, 007h, 026h, 0ffh, 05fh, 002h, 007h, 0ebh, 0c4h, 026h ; 0x013f
        DB 0ffh, 057h, 002h, 007h, 0ebh, 0bdh, 0c3h, 0b4h, 000h, 08bh, 0d7h, 08bh, 0deh, 03bh, 0dfh, 074h ; 0x014f
        DB 017h, 026h, 080h, 03fh, 0ffh, 074h, 00ch, 026h, 038h, 067h, 001h, 072h, 006h, 026h, 08ah, 067h ; 0x015f
        DB 001h, 08bh, 0d3h, 083h, 0c3h, 006h, 0ebh, 0e5h, 03bh, 0d7h, 074h, 01bh, 08bh, 0dah, 026h, 080h ; 0x016f
        DB 03fh, 000h, 026h, 0c6h, 007h, 0ffh, 006h, 074h, 007h, 026h, 0ffh, 05fh, 002h, 007h, 0ebh, 0c7h ; 0x017f
        DB 026h, 0ffh, 057h, 002h, 007h, 0ebh, 0c0h, 0c3h, 000h ; 0x018f

_TEXT   ENDS

_FARDATA SEGMENT PARA PUBLIC 'FAR_DATA'
_FARDATA ENDS

_FARBSS SEGMENT PARA PUBLIC 'FAR_BSS'
_FARBSS ENDS

NULL    SEGMENT PARA PUBLIC 'BEGDATA'
        DB      16 DUP (0)
        DB      4 DUP (0)
        DB      2 DUP (0)
        DB      4 DUP (0)
        DB      6 DUP (0)
        DB      2 DUP (0)
        DB      2 DUP (0)
NULL    ENDS

_DATA   SEGMENT PARA PUBLIC 'DATA'
        PUBLIC  _errno
_errno          DW      0
        PUBLIC  __protected
__protected     DW      0
        PUBLIC  __8086
__8086          DW      0
        PUBLIC  __8087
__8087          DW      0
        PUBLIC  __psp
__psp           DW      0
        PUBLIC  __hInstance
__hInstance     DW      0
        PUBLIC  __hPrev
__hPrev         DW      0
        PUBLIC  __pszCmdline
__pszCmdline    DW      0
        PUBLIC  __cmdShow
__cmdShow       DW      0
        PUBLIC  __version
__version       LABEL   WORD
        PUBLIC  __osversion
__osversion     LABEL   WORD
        PUBLIC  __osmajor
__osmajor       DB      0
        PUBLIC  __osminor
__osminor       DB      0
        PUBLIC  __osmode
__osmode        DB      0
        PUBLIC  __WinAllocFlag
__WinAllocFlag  DW      0
        PUBLIC  __LockWIN87EM
__LockWIN87EM   DW      1
        PUBLIC  __abend
__abend         DW      0

CopyRight       DB      'Borland C++ - Copyright 1995 Borland Intl.',0

CGFailMessage   DB      'CodeGuard cannot be run with multiple processes',0
CGMessageTitle  DB      'CodeGuard Message',0
CGFail          DW      0
_DATA   ENDS

_CONST  SEGMENT WORD PUBLIC 'CONST'
_CONST  ENDS

_FPSEG  SEGMENT WORD PUBLIC 'DATA'
_FPSEG  ENDS

_CVTSEG SEGMENT WORD PUBLIC 'DATA'
        PUBLIC  __RealCvtVector
__RealCvtVector LABEL   WORD
_CVTSEG ENDS

_SCNSEG SEGMENT WORD PUBLIC 'DATA'
        PUBLIC  __ScanTodVector
__ScanTodVector LABEL   WORD
_SCNSEG ENDS

_INIT_  SEGMENT WORD PUBLIC 'INITDATA'
_INIT_  ENDS

_INITEND_ SEGMENT BYTE PUBLIC 'INITDATA'
_INITEND_ ENDS

_EXIT_  SEGMENT WORD PUBLIC 'EXITDATA'
_EXIT_  ENDS

_EXITEND_ SEGMENT BYTE PUBLIC 'EXITDATA'
_EXITEND_ ENDS

_BSS    SEGMENT WORD PUBLIC 'BSS'
_BSS    ENDS

_BSSEND SEGMENT BYTE PUBLIC 'BSSEND'
_BSSEND ENDS

DGROUP  GROUP   NULL, _DATA, _CONST, _FPSEG, _CVTSEG, _SCNSEG, _INIT_, _INITEND_, _EXIT_, _EXITEND_, _BSS, _BSSEND

; ENTRY LAW (ticket 026-entry-word-c, org run 20261029-1700, lane
;         EntryWordC): BARE END - the C0WSTART END-label made this module
;         the link's ONLY MODEND start-address carrier (TASM renders
;         `END C0WSTART` as MODEND attrs c1h, frame/tgt = segidx 1,
;         disp 0), so TLINK resolved CS:IP = 1:0x000C (seg-1 base 0x000c
;         = the C0W seat after the 12-B INITCB pad) where the iso entry
;         is 1:0x0000 = the pad's byte 0, the eb 0a "CGINITCB" trampoline
;         jmp itself.  ZERO start-address carriers is TLINK-FATAL ("No
;         program entry point", rig-measured) and TWO link with the
;         FIRST RSP row winning - the entry label lives in CGPADU.ASM
;         (`CGINIT:` + `END CGINIT`; CEO SPEC, twin CGPADH), this module
;         stays bare.  The C0WSTART label itself STAYS (module-local,
;         not public; the obj_gate label pin).  Rig: both full links
;         render 1:0x0000; each product differs from its baseline link
;         in exactly 1 byte (NE+0x14 low 0x0c -> 0x00); ne_cmp 43/43
;         both; fixdiff ord-1 +0 (form 5 standing) and ord-31 3/0/10/582
;         byte-held.
        END
