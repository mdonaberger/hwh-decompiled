; RECPRBB.ASM - record-debt probe, provider cell + the st5 emission rows
; (ticket 004-record-probe).  TASM /ml /t.  Throwaway scaffolding.
;
; RBTEXT2 carries the two publics the other cells consume (RB2PUB @0,
; RB2PUB2 @2) plus the two st5-shaped rows copied from the kit's own
; staged RTL8 fpinit.ASM compile (.vm/work/SKEL27/OBJ/S1FPINIT.OBJ):
;
;   S1b  mov word ptr __FPVector, offset GETMODULEHANDLE
;        THE fpinit line-91 form.  In S1FPINIT.OBJ the OFFSET-of-FAR
;        immediate renders as an OMF loc=5 (offset32/PTR32) fixup with
;        00 00 LEDATA content -- the M3 law's "TASM cannot emit st5"
;        refuted at OBJ level by the kit's own staged object.  This row
;        measures the NE side: does TLINK /Twd translate loc5 -> st5,
;        and what lands on disk (ff ff placeholder or 00 00 drift)?
;   S1c  mov ax, offset GETMODULEHANDLE
;        the armed-b8 canonical form.  BCC renders loc1 (ATOL.OBJ x147,
;        fd 0x56); TASM's rendering (loc1 or loc5) is a measured row.
;
; __FPVector is PUBDEFined by C0DL.OBJ (the probe README proved the
; C0DL public set), so both rows resolve with zero undefineds.

        .286

        EXTRN   GETMODULEHANDLE:FAR             ; IMPORT.LIB KERNEL!47
        EXTRN   __FPVector:DWORD                ; C0DL PUBDEF (fpinit: dword)

; zero-length DGROUP member + group def (the T0000E8 BCC-TU form) so the
; S1b memory operand assembles ds-relative like the fpinit original
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

RBTEXT2 SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RBTEXT2
        ASSUME  ds:DGROUP

        PUBLIC  RB2PUB
        PUBLIC  RB2PUB2
RB2PUB:                                         ; 0x0000
        nop                                     ; 90
        nop                                     ; 90
RB2PUB2:                                        ; 0x0002
        nop                                     ; 90

        RBST5L  DW      0000h                   ; local st5 destination
S1b:    mov     word ptr __FPVector, offset GETMODULEHANDLE
S1c:    mov     ax, offset GETMODULEHANDLE

RBTEXT2 ENDS
        END
