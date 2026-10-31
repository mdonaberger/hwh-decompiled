; RECPRBP.ASM - record-debt probe, SACRIFICIAL cell (ticket 004-record-probe).
; TASM /ml /t.  Compiled in every pass but LINKED ONLY in pass 2
; (RECLNK2.RSP -> RECPRB2.DLL): if any row fatals TLINK, pass 1's
; RECPRB.DLL still exists and the measurement survives.  Throwaway.
;
; ROWS (P1..P4):
;   P1  DD OFFSET FAR PTR RB2PUB   the M3 row: "DD OFFSET farExt -> FIXUPP32
;                                  0x9D which TLINK /Twd fatally rejects".
;                                  Pass-2 measures the fatal; the OBJ walk
;                                  proves whether TASM really emits 0x9D.
;   P2  DW OFFSET RB2PUB2          DW OFFSET of a FAR-typed ext: loc1 or
;                                  loc5?  (D3's sibling with FAR typing.)
;   P3  mov word ptr RBST5L, offset RB2PUB   local-dst st5 shape (S1b's
;                                  sibling with a local destination).
;   P4  DD FAR PTR DGROUP:DGPUB    group-qualified DD (the fd 0x16/0x14
;                                  DGROUP-frame family DGDDE.OBJ carries).

        .286

        EXTRN   RB2PUB:FAR                      ; RECPRBB RBTEXT2+0
        EXTRN   RB2PUB2:FAR                     ; RECPRBB RBTEXT2+2
        EXTRN   DGPUB:NEAR                      ; RECPRBD RBDATA+0

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

RBPTXT  SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RBPTXT
        ASSUME  ds:DGROUP

RBST5L  DW      0000h                   ; local st5 destination (data-in-code)
P1:     DD      OFFSET FAR PTR RB2PUB
P2:     DW      OFFSET RB2PUB2
;P3:    mov     word ptr RBST5L, offset RB2PUB   ; rb-fix: OFFSET-of-FAR-ext in a code seg = the CS-unreachable TASM class (a finding: this emission form is unassemblable - folds into the C2/E permanent disposition)

RBPTXT  ENDS

RBPDTA  SEGMENT WORD PUBLIC 'DATA'
P4:     DB      000h,000h,000h,000h              ; rb-fix: any seg-override DD in a DATA seg is the unreachable-CS class; literal control row
RBPDTA  ENDS

        END
