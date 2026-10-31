; DG0EB9T.ASM - DGROUP steps-3/4 carrier: wall-1c: GetStrListResString + Header format block.
; [0x0eb9,0x127c) = 963 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 002-task-dgroup-wall1, org run 20261022-1613, 2026-10-22).
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3, the decomp owner map), their data replaces this cell
; at the same slot and DG0EB9T retires. ZERO fixup records originate here:
; block 4 has no in-seg POINTER cells, zeros-A none (spec sec.5).
;
; UNLOCK PUBLICS (labels only at the t2s the debt records hit):

;
; WIRING: final slot per the RSP order law (dgroup-steps-2026-10-22
; sec.3b) - between C0D.OBJ and the next contribution in target order.
; Start ODD -> BYTE SEGDEF (the MAAT law). TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT BYTE PUBLIC 'DATA'
        DB      000h,000h                                      ; 0x0eb9
        DB      'GetStrListResString failed. ID=%d; index=%d',0 ; 0x0ebb
        DB      02Eh,000h,047h,065h,074h,054h,065h,078h,074h,052h,065h,073h ; 0x0ee7
        DB      053h,074h,072h,069h,06Eh,067h,020h,066h,061h,069h,06Ch,065h ; 0x0ef3
        DB      064h,02Eh,020h,049h,044h,03Dh,025h,064h,000h,02Eh,000h,043h ; 0x0eff
        DB      06Ch,069h,063h,06Bh,020h,074h,068h,065h,020h,062h,075h,074h ; 0x0f0b
        DB      074h,06Fh,06Eh,073h,020h,074h,06Fh,020h,074h,068h,065h,020h ; 0x0f17
        DB      072h,069h,067h,068h,074h,020h,074h,06Fh,020h,067h,065h,06Eh ; 0x0f23
        DB      065h,072h,061h,074h,065h,020h,069h,064h,065h,061h,073h,021h ; 0x0f2f
        DB      000h,00Dh,000h,025h,068h,064h,000h,049h,06Eh,020h,074h,068h ; 0x0f3b
        DB      065h,020h,066h,075h,06Ch,06Ch,020h,076h,065h,072h,073h,069h ; 0x0f47
        DB      06Fh,06Eh,020h,06Fh,066h,020h,048h,06Fh,06Ch,06Ch,079h,077h ; 0x0f53
        DB      06Fh,06Fh,064h,020h,079h,06Fh,075h,020h,063h,061h,06Eh,020h ; 0x0f5f
        DB      063h,068h,061h,06Eh,067h,065h,020h,074h,068h,065h,020h,063h ; 0x0f6b
        DB      068h,061h,072h,061h,063h,074h,065h,072h,027h,073h,020h,076h ; 0x0f77
        DB      06Fh,069h,063h,065h,02Eh,000h,049h,06Eh,020h,074h,068h,065h ; 0x0f83
        DB      020h,066h,075h,06Ch,06Ch,020h,076h,065h,072h,073h,069h,06Fh ; 0x0f8f
        DB      06Eh,020h,06Fh,066h,020h,048h,06Fh,06Ch,06Ch,079h,077h,06Fh ; 0x0f9b
        DB      06Fh,064h,020h,079h,06Fh,075h,020h,063h,061h,06Eh,020h,063h ; 0x0fa7
        DB      068h,061h,06Eh,067h,065h,020h,074h,068h,065h,020h,063h,068h ; 0x0fb3
        DB      061h,072h,061h,063h,074h,065h,072h,027h,073h,020h,072h,06Fh ; 0x0fbf
        DB      06Ch,065h,02Eh,000h,049h,06Eh,020h,074h,068h,065h,020h,066h ; 0x0fcb
        DB      075h,06Ch,06Ch,020h,076h,065h,072h,073h,069h,06Fh,06Eh,020h ; 0x0fd7
        DB      06Fh,066h,020h,048h,06Fh,06Ch,06Ch,079h,077h,06Fh,06Fh,064h ; 0x0fe3
        DB      020h,079h,06Fh,075h,020h,063h,061h,06Eh,020h,063h,068h,061h ; 0x0fef
        DB      06Eh,067h,065h,020h,074h,068h,065h,020h,063h,068h,061h,072h ; 0x0ffb
        DB      061h,063h,074h,065h,072h,027h,073h,020h,068h,06Fh,062h,062h ; 0x1007
        DB      079h,02Eh,000h,059h,06Fh,075h,020h,062h,06Ch,065h,077h,020h ; 0x1013
        DB      069h,074h,020h,073h,063h,072h,069h,070h,074h,06Dh,06Fh,064h ; 0x101f
        DB      065h,02Eh,000h,059h,06Fh,075h,020h,063h,061h,06Eh,020h,076h ; 0x102b
        DB      069h,065h,077h,020h,074h,068h,065h,020h,06Dh,061h,06Eh,079h ; 0x1037
        DB      020h,073h,065h,06Ch,065h,063h,074h,069h,06Fh,06Eh,073h,020h ; 0x1043
        DB      066h,06Fh,072h,020h,063h,068h,061h,072h,061h,063h,074h,065h ; 0x104f
        DB      072h,020h,072h,06Fh,06Ch,065h,073h,02Ch,020h,068h,06Fh,062h ; 0x105b
        DB      062h,069h,065h,073h,02Ch,020h,061h,06Eh,064h,020h,076h,06Fh ; 0x1067
        DB      069h,063h,065h,073h,02Ch,020h,062h,075h,074h,020h,079h,06Fh ; 0x1073
        DB      075h,020h,063h,061h,06Eh,06Eh,06Fh,074h,020h,063h,068h,061h ; 0x107f
        DB      06Eh,067h,065h,020h,074h,068h,065h,06Dh,020h,069h,06Eh,020h ; 0x108b
        DB      074h,068h,069h,073h,020h,053h,061h,06Dh,070h,06Ch,065h,072h ; 0x1097
        DB      02Eh,000h,04Eh,065h,077h,020h,06Dh,065h,06Eh,075h,020h,069h ; 0x10a3
        DB      074h,065h,06Dh,020h,064h,06Fh,065h,073h,06Eh,027h,074h,020h ; 0x10af
        DB      077h,06Fh,072h,06Bh,02Eh,000h,04Fh,070h,065h,06Eh,020h,06Dh ; 0x10bb
        DB      065h,06Eh,075h,020h,069h,074h,065h,06Dh,020h,064h,06Fh,065h ; 0x10c7
        DB      073h,06Eh,027h,074h,020h,077h,06Fh,072h,06Bh,02Eh,000h,043h ; 0x10d3
        DB      06Ch,06Fh,073h,065h,020h,06Dh,065h,06Eh,075h,020h,069h,074h ; 0x10df
        DB      065h,06Dh,020h,064h,06Fh,065h,073h,06Eh,027h,074h,020h,077h ; 0x10eb
        DB      06Fh,072h,06Bh,02Eh,000h,049h,06Eh,020h,074h,068h,065h,020h ; 0x10f7
        DB      066h,075h,06Ch,06Ch,020h,076h,065h,072h,073h,069h,06Fh,06Eh ; 0x1103
        DB      020h,06Fh,066h,020h,048h,06Fh,06Ch,06Ch,079h,077h,06Fh,06Fh ; 0x110f
        DB      064h,020h,070h,06Ch,061h,079h,065h,072h,073h,020h,063h,061h ; 0x111b
        DB      06Eh,020h,073h,061h,076h,065h,020h,074h,068h,065h,069h,072h ; 0x1127
        DB      020h,06Dh,06Fh,076h,069h,065h,073h,02Eh,000h,053h,061h,076h ; 0x1133
        DB      065h,020h,041h,073h,020h,06Dh,065h,06Eh,075h,020h,069h,074h ; 0x113f
        DB      065h,06Dh,020h,064h,06Fh,065h,073h,06Eh,027h,074h,020h,077h ; 0x114b
        DB      06Fh,072h,06Bh,02Eh,000h,050h,072h,069h,06Eh,074h,020h,06Dh ; 0x1157
        DB      065h,06Eh,075h,020h,069h,074h,065h,06Dh,020h,064h,06Fh,065h ; 0x1163
        DB      073h,06Eh,027h,074h,020h,077h,06Fh,072h,06Bh,02Eh,000h,050h ; 0x116f
        DB      061h,067h,065h,053h,065h,074h,075h,070h,020h,06Dh,065h,06Eh ; 0x117b
        DB      075h,020h,069h,074h,065h,06Dh,020h,064h,06Fh,065h,073h,06Eh ; 0x1187
        DB      027h,074h,020h,077h,06Fh,072h,06Bh,02Eh,000h,054h,068h,069h ; 0x1193
        DB      073h,020h,076h,06Fh,069h,063h,065h,020h,069h,073h,020h,075h ; 0x119f
        DB      06Eh,061h,076h,061h,069h,06Ch,061h,062h,06Ch,065h,02Eh,000h ; 0x11ab
        DB      043h,06Ch,069h,063h,06Bh,020h,06Fh,06Eh,020h,074h,068h,065h ; 0x11b7
        DB      020h,054h,068h,065h,061h,074h,065h,072h,020h,062h,075h,074h ; 0x11c3
        DB      074h,06Fh,06Eh,020h,061h,06Eh,064h,020h,074h,068h,065h,06Eh ; 0x11cf
        DB      020h,063h,06Ch,069h,063h,06Bh,020h,06Fh,06Eh,020h,074h,068h ; 0x11db
        DB      065h,020h,070h,072h,06Fh,06Ah,065h,063h,074h,06Fh,072h,020h ; 0x11e7
        DB      074h,06Fh,020h,076h,069h,065h,077h,020h,074h,068h,065h,020h ; 0x11f3
        DB      06Dh,06Fh,076h,069h,065h,020h,066h,072h,06Fh,06Dh,020h,074h ; 0x11ff
        DB      068h,065h,020h,054h,068h,065h,061h,074h,065h,072h,02Eh,020h ; 0x120b
        DB      020h,054h,068h,065h,06Eh,020h,072h,065h,074h,075h,072h,06Eh ; 0x1217
        DB      020h,074h,06Fh,020h,074h,068h,065h,020h,073h,063h,072h,069h ; 0x1223
        DB      070h,074h,020h,062h,079h,020h,063h,06Ch,069h,063h,06Bh,069h ; 0x122f
        DB      06Eh,067h,020h,045h,078h,069h,074h,020h,061h,06Eh,064h,020h ; 0x123b
        DB      062h,065h,067h,069h,06Eh,020h,063h,072h,065h,061h,074h,069h ; 0x1247
        DB      06Eh,067h,020h,079h,06Fh,075h,072h,020h,06Fh,077h,06Eh,020h ; 0x1253
        DB      06Dh,06Fh,076h,069h,065h,02Eh,000h,059h,06Fh,075h,020h,062h ; 0x125f
        DB      06Ch,065h,077h,020h,069h,074h,020h,064h,065h,066h,061h,075h ; 0x126b
        DB      06Ch,074h,02Eh                                 ; 0x1277
        DB      000h,000h                                      ; 0x127a
_DATA   ENDS
DGROUP  GROUP _DATA
        END
