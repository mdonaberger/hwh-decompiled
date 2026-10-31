; DG4A14T.ASM - DGROUP corridor string cell: the RTL8 chkstk module's
; "Runtime Error: Stack Overflow" data, DGROUP 0x4a14..0x4a32 (30 B).
; (001-ord1-parity, org run 20261023-2028; the H_CHKSTK.OBJ DROP - the
; enumerated lane-10 composition decision.)
;
; LAW: H_CHKSTK.OBJ carried TWO contributions. Its _TEXT (the 43-B
; chkstk body) is a DUPLICATE - the target's chkstk lives at seg1
; 0x4103 INSIDE S1HEAPA's DB-verbatim bytes (the 1-B recompile skew is
; already absorbed there) - and it appended past the fully-tiled 24,581
; ord-1 end, so the OBJ drops from S27CUT-A.RSP (link B keeps it: B
; links H_CHKSTK.OBJ at its tail and must stay the pre-band evidence
; artifact; HCHK27G.ASM is untouched). Its DGROUP 30-B string is
; corridor-critical: this cell replaces it at the SAME S27CUT-A.RSP
; slot (between DG49FET.OBJ and DG4A32CT.OBJ) so the corridor interleave
; and the 20,886 raw-0 ord-57 are unchanged.
;
; Content: "Runtime Error: Stack Overflow" NUL-terminated, byte-exact
; vs iso_extract/MAIN16.DLL ord-57 [0x4a14,0x4a32) (and the 20:25 cand -
; the string was the one H_CHKSTK.OBJ contribution the corridor held).
; F_CHKSTK@ (the one demand the dropped code satisfied - 36 T*/G* cell
; EXTDEFs) mints in EXT27AM.ASM.
;
; Gate: obj_gate ASM-mode, ordinal 57, [0x4a14,0x4a32). ASCII-only.
; No PUBLIC (H_CHKSTK's seg2 carried none). Start EVEN (0x4a14).
; TASM /ml /t (S27CUT.BAT corridor block).
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      052h,075h,06eh,074h,069h,06dh,065h,020h,045h,072h,072h,06fh,072h,03ah,020h,053h ; 0x4a14
        DB      074h,061h,063h,06bh,020h,04fh,076h,065h,072h,066h,06ch,06fh,077h,000h ; 0x4a24
_DATA   ENDS
DGROUP  GROUP _DATA
        END
