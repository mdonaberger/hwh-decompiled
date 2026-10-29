; T33GRG.ASM - MAIN16.DLL ord-53 T3-wave CARVE stem: the O53_06FB cell's
; data run [0x08d7,0x0a00) (297 B) as TASM DB-verbatim. T3 stem O53T333G
; RETIRED to this form (org run 20261027-1100, boot-5 adjudication): BCC
; 4.0 BASM has NO file-scope data form that carries label-prefixed dd
; far-ptr rows with in-block label references - boot-4: public-before-
; label CC-fail (fixed at the block tail, T3FixB 057 sec.7); boot-5:
; dd-to-LATER-label CC-fails (08f7@104, 0957@130, 09b8@186, 09c6@189 -
; the single-pass asm scanner has no forward-label data form). No C/BASM
; species remains; the MTC0C6AT TASM-retirement route lands (T33CAR
; 333C precedent, same boot).
;
; FORM: the cell twin src2/skel27/O53_06FB.ASM rows 113-163 verbatim
; (obj_gate 0-drift iso-anchored byte truth). 19 EMITTED st3 DD sites
; site-for-site vs the target NE PTR set. The 3 st5 slot sites
; (0x09ee/0x09f6/0x09fe) stay PARKED RAW (the twin's FF FF rows, the
; 047 sec.6 P2-park class: image vendor-exact, the iso rows stay
; target-only in the 035 sec.6 park-10 census). BYTE align = the
; odd-start law (the cell twin SEG53C BYTE PUBLIC 'CODE').
;
; PUBLICS: the 17 C-spelled seats (the retired stem's public set:
; 08d7 08db 08df 08eb 08ef 08f7 0947 0957 09a7 09b7 09b8 09bc 09c6
; 09ca 09d4 09d8 09e2) - the wave demands (_O53_0947 x2A/2B,
; _O53_08f7/_O53_09b8 x7C/336C, _O53_09e2/_O53_09c6/_O53_09d8 x334A/C/E)
; all bind here at the iso seats. The 049-mint-wiring (b) label mints at
; THESE seats in owner cells OUTSIDE the wave are unaffected (this stem
; OWNS the run's seats; no cross-module duplicate - 056 sec.1 census law).
; The four twin mangled labels (@Op53_08f7/0947/0957/09a7$qnv) ride as
; labels for the DD FAR PTR self-refs; no PUBLIC needed (no outside
; consumer: the retiring cells' consumers are all in-wave, 049-mint-
; wiring sec.1.2 census).
;
; RETIRED: O53T333G.C stays in skel27/ as the derivation record (the
; EC1354.CPP precedent); CMPW8_3G.RSP stays (rig record). Wave RSP slot
; 333G = T33GRG.OBJ, iso order 333F -> T33GRG -> 334A.
; GATE: python3 obj_gate.py --target ../../iso_extract/MAIN16.DLL
;       --ordinal 53 --segname SEG53C --asm T33GRG.ASM=0x8d7-0xa00

        .286

        EXTRN   _O44_43ae:FAR
        EXTRN   _O44_4212:FAR
        EXTRN   _O4_2908:FAR
        EXTRN   _O4_294a:FAR
        EXTRN   _O35_226a:FAR
        EXTRN   _Op53_081b:FAR
        EXTRN   _Op53_0888:FAR
        EXTRN   _Op53_06a2:FAR
        EXTRN   _Op53_06fb:FAR
        EXTRN   _Op53_0572:FAR
        EXTRN   _Op53_05cb:FAR
        EXTRN   _Op53Free:FAR
        EXTRN   _Op53Switch:FAR

        PUBLIC  @O53_09a7$qv
SEG53C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG53C

        PUBLIC  _O53_08d7, _O53_08db, _O53_08df, _O53_08eb, _O53_08ef
        PUBLIC  _O53_08f7, _O53_0947, _O53_0957, _O53_09a7, _O53_09b7
        PUBLIC  _O53_09b8, _O53_09bc, _O53_09c6, _O53_09ca, _O53_09d4
        PUBLIC  _O53_09d8, _O53_09e2

; ---- run [0x08d7,0x0a00) - the cell-twin rows 113-163 verbatim ----
_O53_08d7:
@Op53_08d7$qnv:
        DD      FAR PTR _O44_43ae         ; 0x08d7 EMITTED -> (44,0x43ae)
_O53_08db:
        DB      000h                      ; 0x08db
        DB 000h, 000h, 000h               ; 0x08dc
_O53_08df:
        DD      FAR PTR _Op53_081b        ; 0x08df st3@ (53,0x81b) EMITTED
        DD      FAR PTR _Op53_0888        ; 0x08e3 st3@ (53,0x888) EMITTED
        DD      FAR PTR _O53_08f7         ; 0x08e7 st3@ (53,0x8f7) EMITTED (in-block label; the twin mangled alias rides at :80)
_O53_08eb:
        DB 000h, 000h, 000h, 000h         ; 0x08eb
_O53_08ef:
        DD      FAR PTR _Op53_06a2        ; 0x08ef st3@ (53,0x6a2) EMITTED
        DD      FAR PTR _Op53_06fb        ; 0x08f3 st3@ (53,0x6fb) EMITTED
_O53_08f7:
@Op53_08f7$qnv:
        DB 01bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h ; 0x08f7
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h ; 0x0905
        DB 003h, 000h                     ; 0x0913
        DD      FAR PTR _Op53_06a2        ; 0x0915 st3@ (53,0x6a2) EMITTED
        DB 005h, 000h, 04ch, 000h, 054h, 06fh, 06bh, 065h, 06eh, 050h, 061h, 075h, 073h, 065h ; 0x0919
        DB      049h, 06Eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 000h ; 0x0927
        DD      FAR PTR _O35_226a         ; 0x0933 EMITTED -> (35,0x226a)
        DB      000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0937
        DB 000h, 000h, 000h, 000h         ; 0x0943
_O53_0947:
@Op53_0947$qnv:
        DD      FAR PTR _O53_0957         ; 0x0947 st3@ (53,0x957) EMITTED (self, in-stem label)
        DB 000h, 000h, 000h, 000h         ; 0x094b
        DD      FAR PTR _Op53_0572        ; 0x094f st3@ (53,0x572) EMITTED
        DD      FAR PTR _Op53_05cb        ; 0x0953 st3@ (53,0x5cb) EMITTED
_O53_0957:
@Op53_0957$qnv:
        DB 01bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 03ch, 000h, 048h, 000h ; 0x0957
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 003h, 000h ; 0x0965
        DB 003h, 000h                     ; 0x0973
        DD      FAR PTR _Op53_0572        ; 0x0975 st3@ (53,0x572) EMITTED
        DB 005h, 000h, 04ch, 000h, 054h, 06fh, 06bh, 065h, 06eh, 053h, 06fh, 075h, 06eh, 064h ; 0x0979
        DB      049h, 06Eh, 073h, 074h, 072h, 075h, 063h, 074h, 069h, 06Fh, 06Eh, 000h ; 0x0987
        DD      FAR PTR _O35_226a         ; 0x0993 EMITTED -> (35,0x226a)
        DB      000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0997
        DB      000h, 000h, 000h, 000h    ; 0x09a3
_O53_09a7:
@Op53_09a7$qnv:
@O53_09a7$qv:
        DD      FAR PTR _O44_4212         ; 0x09a7 EMITTED -> (44,0x4212)
        DB      000h, 000h, 000h, 000h    ; 0x09ab
        DD      FAR PTR _Op53Free         ; 0x09af st3@ (53,0x2f0) EMITTED
        DD      FAR PTR _Op53Switch       ; 0x09b3 st3@ (53,0x349) EMITTED
_O53_09b7:
        DB      000h                      ; 0x09b7
_O53_09b8:
        DD      FAR PTR _O4_2908          ; 0x09b8 EMITTED -> (4,0x2908)
_O53_09bc:
        DB      004h, 000h, 0EEh, 0FFh, 000h, 000h, 000h, 000h, 000h ; 0x09bc
        DB      000h                      ; 0x09c5
_O53_09c6:
        DD      FAR PTR _O4_294a          ; 0x09c6 EMITTED -> (4,0x294a)
_O53_09ca:
        DB      094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x09ca
        DB      000h                      ; 0x09d3
_O53_09d4:
        DD      FAR PTR _O4_294a          ; 0x09d4 EMITTED -> (4,0x294a)
_O53_09d8:
        DB      0B4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x09d8
_O53_09e2:
        DB 000h, 000h, 000h, 000h, 000h, 0d0h, 0ffh, 000h, 000h, 005h, 000h, 000h, 000h, 0ffh ; 0x09e1 | st5@ (53,0x09b8) park @0x09ee RAW
        DB 0ffh, 006h, 000h, 005h, 000h, 004h, 000h, 0ffh, 0ffh, 00eh, 000h, 005h, 000h, 004h ; 0x09ef | st5@ (53,0x09c6) park @0x09f6 RAW
        DB 000h, 0ffh, 0ffh               ; 0x09fd | st5@ (53,0x09d4) park @0x09fe RAW

SEG53C  ENDS
        END
