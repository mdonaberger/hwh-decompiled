; PROBESTB.ASM - throwaway probe hand-parked FP byte-shape park
; (ticket 002-r1-fpprobe).  TASM /ml /t.  NOT part of any link that
; ships.
;
; 002-r1 CHANGE: LibEntry/WEP moved OUT of this stub.  The probe now
; links the vanilla BC4 DLL startup C:\BORLAND\LIB\C0DL.OBJ (large-
; model /Twd DLL startup - the same interface the kit's own C0D.OBJ
; cell implements as the first object of the house S27CUT-A.RSP
; link).  C0DL PUBDEFines LibEntry, WEP, __hInstance, __terminate,
; __cleanup, __checknull, __restorezero, __GetDGROUP, __WinAllocFlag,
; __FPVector, __LockWIN87EM, _errno and EXTDEFs LIBMAIN/__WEP/
; __LockDLL/__setupio, all four defined by CWL.LIB members (libmain.c,
; wep.c, lockdll.c, setupio.c).  Keeping the stub's own LibEntry/WEP
; would now be a duplicate-public link error.
;
; One segment on purpose:
;   SHPTEXT - the byte-shape park.  SEPARATE segment = separate NE
;             ordinal = isolated fixup attribution in the measurement
;             script (every alg=3 record landing on SHPTEXT is a
;             TASM-sourced record; records on the merged _TEXT
;             ordinal are C0DL-startup/BCC-sourced from PROBEFP.OBJ
;             and the C0DL members).
;
; The parked shapes (ticket scope item 3) - target classes per the
; seg1-spine manifest §4 + the RTL8 EMU sources:
;   9b d8..df   plain {WAIT ESC n}        t1=5  (EMUVARS.ASI ints 34h+n)
;   90 9b       {NOP, FWAIT}              t1=6  (EMUVARS.ASI tenth int;
;                                               measured target: all 16
;                                               t1=6 sites are 90 9b)
;   9b 26 d8..  {WAIT ES: ESC n}          t1=4  (EMUVARS.ASI ninth int)
;   9b 9b       the manifest §4 '9b 9b x16' claim - parked to test
;               whether TLINK classes it t1=6 too (or at all)
; Shape rows are padded with 90h so no two parked sites concatenate
; into an accidental third pattern; sites are told apart in the NE by
; their soff byte context (each pattern is distinct at [-1..+3]).
;
; LAWS honored: no EXTRN and PUBLIC on the same symbol in one cell
; (__FPMATH is EXTRN-only; the SHP_* labels are PUBLIC-only); comment
; rows start with ';' only.

                EXTRN __FPMATH:FAR      ;IMPORT.LIB: WIN87EM ordinal 1
                                        ;(the R6 modtab-render trigger)

SHPTEXT         SEGMENT WORD PUBLIC 'CODE'
                ASSUME  CS:SHPTEXT

                PUBLIC  SHP_PLAIN, SHP_NPW, SHP_ES, SHP_FWFW, SHP_FPM

; shape 1: plain FWAIT+ESC (target t1=5 class)
SHP_PLAIN       LABEL   BYTE
                DB      09Bh, 0D8h, 0C1h, 090h, 090h

; shape 2: NOP+FWAIT (target t1=6 class, the EMU tenth interrupt)
SHP_NPW         LABEL   BYTE
                DB      090h, 09Bh, 0D8h, 0C1h, 090h

; shape 3: FWAIT+ES:-override ESC (target t1=4 class, the ninth int)
SHP_ES          LABEL   BYTE
                DB      09Bh, 026h, 0D8h, 007h, 090h

; shape 4: FWAIT+FWAIT (manifest §4's '9b 9b x16' claim under test)
SHP_FWFW        LABEL   BYTE
                DB      09Bh, 09Bh, 0D8h, 0C1h, 090h

; WIN87EM.__FPMATH ordinal import: 9a + import-by-ordinal fixup
; (alg=1, modref=WIN87EM, ordinal 1) - gives R6 the WIN87EM modtab
; entry to render.
SHP_FPM         PROC    FAR
                CALL    FAR PTR __FPMATH
                RETF
SHP_FPM         ENDP

SHPTEXT         ENDS

                END
