; DG23F7T.ASM - DGROUP steps-3/4 carrier: zeros-A (block 5): the 258-B zero array.
; [0x23f7,0x24f9) = 258 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 002-task-dgroup-wall1, org run 20261022-1613, 2026-10-22).
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3, the decomp owner map), their data replaces this cell
; at the same slot and DG23F7T retires. ZERO fixup records originate here:
; block 4 has no in-seg POINTER cells, zeros-A none (spec sec.5).
;
; UNLOCK PUBLICS (labels only at the t2s the debt records hit):
;   0x23f8  ZA1          49 OFFSET recs (ords 35:30 36:19): zeros-A anchor
;
; WIRING: final slot per the RSP order law (dgroup-steps-2026-10-22
; sec.3b) - between C0D.OBJ and the next contribution in target order.
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      000h                                           ; 0x23f7
ZA1 LABEL BYTE
        PUBLIC  ZA1
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x23f8
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2404
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2410
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x241c
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2428
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2434
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2440
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x244c
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2458
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2464
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2470
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x247c
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2488
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x2494
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x24a0
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x24ac
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x24b8
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x24c4
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x24d0
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x24dc
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x24e8
        DB      000h,000h,000h,000h,000h                       ; 0x24f4
_DATA   ENDS
DGROUP  GROUP _DATA
        END
