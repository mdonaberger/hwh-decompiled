; DG0620T.ASM - DGROUP steps-3/4 carrier: wall-1b: pose/action engine + res-template mass.
; [0x0620,0x0eb9) = 2201 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 002-task-dgroup-wall1, org run 20261022-1613, 2026-10-22).
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3, the decomp owner map), their data replaces this cell
; at the same slot and DG0620T retires. ZERO fixup records originate here:
; block 4 has no in-seg POINTER cells, zeros-A none (spec sec.5).
;
; UNLOCK PUBLICS (labels only at the t2s the debt records hit):

;
; WIRING: final slot per the RSP order law (dgroup-steps-2026-10-22
; sec.3b) - between C0D.OBJ and the next contribution in target order.
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0620
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x062c
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0638
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0644
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0650
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x065c
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0668
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0674
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x0680
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x068c
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h   ; 0x0698
        DB      'tried to set bad pose',0                     ; 0x06a1
        DB      'Bad index in get-action!',0                  ; 0x06b7
        DB      'Missing action no.%d',0                      ; 0x06d0
        DB      021h,000h,00Dh,00Ah,043h,068h,061h,072h,03Ah,020h,025h,068h ; 0x06e5
        DB      064h,020h,025h,068h,064h,020h,025h,073h,020h,025h,068h,064h ; 0x06f1
        DB      020h,025h,068h,064h,020h,025h,068h,064h,020h,025h,068h,064h ; 0x06fd
        DB      020h,025h,068h,064h,020h,025h,068h,064h,020h,000h,00Dh,00Ah ; 0x0709
        DB      043h,068h,061h,072h,03Ah,020h,025h,068h,064h,020h,025h,068h ; 0x0715
        DB      064h,020h,025h,073h,020h,025h,068h,064h,020h,025h,068h,064h ; 0x0721
        DB      020h,025h,068h,064h,020h,025h,068h,064h,020h,025h,068h,064h ; 0x072d
        DB      020h,025h,068h,064h,000h,06Eh,065h,065h,064h,065h,064h,020h ; 0x0739
        DB      074h,06Fh,020h,063h,06Fh,06Eh,073h,074h,072h,075h,063h,074h ; 0x0745
        DB      020h,061h,020h,043h,061h,063h,068h,065h,054h,06Fh,06Bh,065h ; 0x0751
        DB      06Eh,020h,062h,075h,074h,073h,020h,069h,074h,073h,020h,061h ; 0x075d
        DB      06Eh,020h,061h,062h,073h,074h,072h,061h,063h,074h,020h,063h ; 0x0769
        DB      06Ch,061h,073h,073h,000h,03Ch,03Ch,043h,061h,063h,068h,065h ; 0x0775
        DB      03Eh,03Eh,000h,03Ch,03Ch,043h,061h,063h,068h,065h,054h,06Fh ; 0x0781
        DB      06Bh,065h,06Eh,03Eh,03Eh                       ; 0x078d
        DB      000h,000h                                      ; 0x0792
        DB      '<< %d %d %d >>',0                            ; 0x0794
        DB      041h,06Dh,062h,069h,065h,06Eh,074h,020h,053h,06Fh,075h,06Eh ; 0x07a3
        DB      064h,03Ah,009h,009h,000h                       ; 0x07af
        DB      000h,000h                                      ; 0x07b4
        DB      'Actor::getExpression failed.',0              ; 0x07b6
        DB      000h                                           ; 0x07d3
        DB      020h,000h,03Ch,03Ch,020h,025h,068h,064h,020h,025h,068h,064h ; 0x07d4
        DB      020h,025h,068h,064h,020h,03Eh,03Eh,000h,025h,068h,064h,020h ; 0x07e0
        DB      025h,068h,064h,020h,025h,068h,064h,000h,065h,06Eh,074h,065h ; 0x07ec
        DB      072h,020h,072h,069h,067h,068h,074h,000h,065h,06Eh,074h,065h ; 0x07f8
        DB      072h,020h,06Ch,065h,066h,074h,000h,065h,078h,069h,074h,020h ; 0x0804
        DB      072h,069h,067h,068h,074h,000h,065h,078h,069h,074h,020h,06Ch ; 0x0810
        DB      065h,066h,074h,000h,062h,065h,063h,06Fh,06Dh,065h,020h,076h ; 0x081c
        DB      069h,073h,069h,062h,06Ch,065h,000h,062h,065h,063h,06Fh,06Dh ; 0x0828
        DB      065h,020h,069h,06Eh,076h,069h,073h,069h,062h,06Ch,065h,000h ; 0x0834
        DB      070h,061h,075h,073h,065h,000h,04Fh,075h,074h,020h,06Fh,066h ; 0x0840
        DB      020h,06Dh,065h,06Dh,06Fh,072h,079h,02Eh,000h,049h,06Eh,064h ; 0x084c
        DB      065h,078h,020h,06Fh,075h,074h,020h,06Fh,066h,020h,072h,061h ; 0x0858
        DB      06Eh,067h,065h,020h,069h,06Eh,020h,041h,072h,072h,061h,079h ; 0x0864
        DB      03Ah,03Ah,06Fh,070h,065h,072h,061h,074h,06Fh,072h,05Bh,05Dh ; 0x0870
        DB      000h,000h                                      ; 0x087c
        DB      001h,000h,002h,000h,003h,000h,0D7h,000h,0D0h,007h,0D0h,007h ; 0x087e
        DB      000h,000h                                      ; 0x088a
        DB      010h,027h,020h,04Eh,0FFh,0FFh,0FFh,0FFh,0FFh,0FFh,073h,06Fh ; 0x088c
        DB      06Dh,065h,074h,068h,069h,06Eh,067h,020h,069h,073h,020h,077h ; 0x0898
        DB      072h,06Fh,06Eh,067h,020h,077h,069h,074h,068h,020h,052h,061h ; 0x08a4
        DB      06Eh,064h,028h,029h,000h,045h,06Dh,070h,074h,079h,020h,074h ; 0x08b0
        DB      065h,06Dh,070h,06Ch,061h,074h,065h,020h,069h,06Eh,020h,049h ; 0x08bc
        DB      047h                                           ; 0x08c8
        DB      000h,000h                                      ; 0x08c9
        DB      06Eh,000h,061h,000h,041h,000h,045h,06Dh,070h,074h,079h,020h ; 0x08cb
        DB      074h,065h,06Dh,070h,06Ch,061h,074h,065h,020h,069h,06Eh,020h ; 0x08d7
        DB      049h,047h,000h,048h,065h,000h,053h,068h,065h,048h,065h,000h ; 0x08e3
        DB      048h,065h,053h,068h,065h,000h,068h,065h,000h,073h,068h,065h ; 0x08ef
        DB      000h,069h,074h,000h,048h,069h,073h,000h,048h,065h,072h,048h ; 0x08fb
        DB      069h,073h,000h,048h,069h,073h,048h,065h,072h,000h,068h,069h ; 0x0907
        DB      073h,000h,068h,065h,072h,000h,069h,074h,073h,000h,048h,069h ; 0x0913
        DB      06Dh,000h,048h,065h,072h,048h,069h,06Dh,000h,048h,069h,06Dh ; 0x091f
        DB      048h,065h,072h,000h,068h,069h,06Dh,000h,068h,065h,072h,000h ; 0x092b
        DB      069h,074h,000h,053h,063h,065h,06Eh,065h,000h,053h,065h,074h ; 0x0937
        DB      074h,069h,06Eh,067h,000h,04Eh,061h,06Dh,065h,000h,052h,06Fh ; 0x0943
        DB      06Ch,065h,054h,069h,074h,06Ch,065h,000h,052h,06Fh,06Ch,065h ; 0x094f
        DB      054h,069h,074h,06Ch,065h,050h,06Ch,075h,072h,061h,06Ch,000h ; 0x095b
        DB      052h,06Fh,06Ch,065h,050h,06Ch,075h,072h,061h,06Ch,054h,069h ; 0x0967
        DB      074h,06Ch,065h,000h,052h,06Fh,06Ch,065h,046h,069h,065h,06Ch ; 0x0973
        DB      064h,000h,052h,06Fh,06Ch,065h,056h,065h,072h,062h,000h,052h ; 0x097f
        DB      06Fh,06Ch,065h,041h,062h,069h,06Ch,069h,074h,079h,000h,052h ; 0x098b
        DB      06Fh,06Ch,065h,056h,065h,072h,062h,069h,06Eh,067h,000h,052h ; 0x0997
        DB      06Fh,06Ch,065h,041h,062h,069h,06Ch,069h,074h,079h,069h,06Eh ; 0x09a3
        DB      067h,000h,052h,06Fh,06Ch,065h,041h,062h,069h,06Ch,069h,074h ; 0x09af
        DB      079h,049h,06Eh,067h,000h,052h,06Fh,06Ch,065h,053h,069h,06Eh ; 0x09bb
        DB      067h,075h,06Ch,061h,072h,04Fh,062h,06Ah,065h,063h,074h,000h ; 0x09c7
        DB      052h,06Fh,06Ch,065h,04Fh,062h,06Ah,065h,063h,074h,053h,069h ; 0x09d3
        DB      06Eh,067h,075h,06Ch,061h,072h,000h,052h,06Fh,06Ch,065h,04Fh ; 0x09df
        DB      062h,06Ah,065h,063h,074h,000h,052h,06Fh,06Ch,065h,053h,069h ; 0x09eb
        DB      06Eh,067h,075h,06Ch,061h,072h,04Eh,06Fh,075h,06Eh,000h,052h ; 0x09f7
        DB      06Fh,06Ch,065h,04Eh,06Fh,075h,06Eh,053h,069h,06Eh,067h,075h ; 0x0a03
        DB      06Ch,061h,072h,000h,052h,06Fh,06Ch,065h,04Eh,06Fh,075h,06Eh ; 0x0a0f
        DB      000h,052h,06Fh,06Ch,065h,050h,06Ch,075h,072h,061h,06Ch,04Fh ; 0x0a1b
        DB      062h,06Ah,065h,063h,074h,000h,052h,06Fh,06Ch,065h,04Fh,062h ; 0x0a27
        DB      06Ah,065h,063h,074h,050h,06Ch,075h,072h,061h,06Ch,000h,052h ; 0x0a33
        DB      06Fh,06Ch,065h,050h,06Ch,075h,072h,061h,06Ch,04Eh,06Fh,075h ; 0x0a3f
        DB      06Eh,000h,052h,06Fh,06Ch,065h,04Eh,06Fh,075h,06Eh,050h,06Ch ; 0x0a4b
        DB      075h,072h,061h,06Ch,000h,048h,06Fh,062h,062h,079h,046h,069h ; 0x0a57
        DB      065h,06Ch,064h,000h,048h,06Fh,062h,062h,079h,054h,069h,074h ; 0x0a63
        DB      06Ch,065h,050h,06Ch,075h,072h,061h,06Ch,000h,048h,06Fh,062h ; 0x0a6f
        DB      062h,079h,050h,06Ch,075h,072h,061h,06Ch,054h,069h,074h,06Ch ; 0x0a7b
        DB      065h,000h,048h,06Fh,062h,062h,079h,054h,069h,074h,06Ch,065h ; 0x0a87
        DB      000h,048h,06Fh,062h,062h,079h,056h,065h,072h,062h,000h,048h ; 0x0a93
        DB      06Fh,062h,062h,079h,041h,062h,069h,06Ch,069h,074h,079h,000h ; 0x0a9f
        DB      048h,06Fh,062h,062h,079h,056h,065h,072h,062h,069h,06Eh,067h ; 0x0aab
        DB      000h,048h,06Fh,062h,062h,079h,041h,062h,069h,06Ch,069h,074h ; 0x0ab7
        DB      079h,049h,06Eh,067h,000h,048h,06Fh,062h,062h,079h,041h,062h ; 0x0ac3
        DB      069h,06Ch,069h,074h,079h,069h,06Eh,067h,000h,048h,06Fh,062h ; 0x0acf
        DB      062h,079h,053h,069h,06Eh,067h,075h,06Ch,061h,072h,04Fh,062h ; 0x0adb
        DB      06Ah,065h,063h,074h,000h,048h,06Fh,062h,062h,079h,04Fh,062h ; 0x0ae7
        DB      06Ah,065h,063h,074h,053h,069h,06Eh,067h,075h,06Ch,061h,072h ; 0x0af3
        DB      000h,048h,06Fh,062h,062h,079h,04Fh,062h,06Ah,065h,063h,074h ; 0x0aff
        DB      000h,048h,06Fh,062h,062h,079h,053h,069h,06Eh,067h,075h,06Ch ; 0x0b0b
        DB      061h,072h,04Eh,06Fh,075h,06Eh,000h,048h,06Fh,062h,062h,079h ; 0x0b17
        DB      04Eh,06Fh,075h,06Eh,053h,069h,06Eh,067h,075h,06Ch,061h,072h ; 0x0b23
        DB      000h,048h,06Fh,062h,062h,079h,04Eh,06Fh,075h,06Eh,000h,048h ; 0x0b2f
        DB      06Fh,062h,062h,079h,050h,06Ch,075h,072h,061h,06Ch,04Fh,062h ; 0x0b3b
        DB      06Ah,065h,063h,074h,000h,048h,06Fh,062h,062h,079h,04Fh,062h ; 0x0b47
        DB      06Ah,065h,063h,074h,050h,06Ch,075h,072h,061h,06Ch,000h,048h ; 0x0b53
        DB      06Fh,062h,062h,079h,050h,06Ch,075h,072h,061h,06Ch,04Eh,06Fh ; 0x0b5f
        DB      075h,06Eh,000h,048h,06Fh,062h,062h,079h,04Eh,06Fh,075h,06Eh ; 0x0b6b
        DB      050h,06Ch,075h,072h,061h,06Ch,000h,04Dh,06Fh,06Fh,064h,000h ; 0x0b77
        DB      04Dh,06Fh,06Fh,064h,06Ch,079h,000h,04Dh,06Fh,06Fh,064h,051h ; 0x0b83
        DB      075h,065h,073h,074h,069h,06Fh,06Eh,049h,06Eh,074h,072h,06Fh ; 0x0b8f
        DB      000h,04Dh,06Fh,06Fh,064h,051h,075h,065h,073h,074h,069h,06Fh ; 0x0b9b
        DB      06Eh,054h,061h,067h,000h,04Dh,06Fh,06Fh,064h,053h,074h,061h ; 0x0ba7
        DB      074h,065h,06Dh,065h,06Eh,074h,049h,06Eh,074h,072h,06Fh,000h ; 0x0bb3
        DB      04Dh,06Fh,06Fh,064h,053h,074h,061h,074h,065h,06Dh,065h,06Eh ; 0x0bbf
        DB      074h,054h,061h,067h,000h,053h,065h,074h,074h,069h,06Eh,067h ; 0x0bcb
        DB      056h,065h,072h,062h,000h,053h,065h,074h,074h,069h,06Eh,067h ; 0x0bd7
        DB      041h,062h,069h,06Ch,069h,074h,079h,000h,053h,063h,065h,06Eh ; 0x0be3
        DB      065h,056h,065h,072h,062h,000h,053h,063h,065h,06Eh,065h,041h ; 0x0bef
        DB      062h,069h,06Ch,069h,074h,079h,000h,053h,065h,074h,074h,069h ; 0x0bfb
        DB      06Eh,067h,056h,065h,072h,062h,069h,06Eh,067h,000h,053h,065h ; 0x0c07
        DB      074h,074h,069h,06Eh,067h,041h,062h,069h,06Ch,069h,074h,079h ; 0x0c13
        DB      069h,06Eh,067h,000h,053h,063h,065h,06Eh,065h,056h,065h,072h ; 0x0c1f
        DB      062h,069h,06Eh,067h,000h,053h,063h,065h,06Eh,065h,041h,062h ; 0x0c2b
        DB      069h,06Ch,069h,074h,079h,069h,06Eh,067h,000h,053h,065h,074h ; 0x0c37
        DB      074h,069h,06Eh,067h,056h,065h,072h,062h,049h,06Eh,067h,000h ; 0x0c43
        DB      053h,065h,074h,074h,069h,06Eh,067h,041h,062h,069h,06Ch,069h ; 0x0c4f
        DB      074h,079h,049h,06Eh,067h,000h,053h,063h,065h,06Eh,065h,056h ; 0x0c5b
        DB      065h,072h,062h,049h,06Eh,067h,000h,053h,063h,065h,06Eh,065h ; 0x0c67
        DB      041h,062h,069h,06Ch,069h,074h,079h,049h,06Eh,067h,000h,053h ; 0x0c73
        DB      065h,074h,074h,069h,06Eh,067h,053h,069h,06Eh,067h,075h,06Ch ; 0x0c7f
        DB      061h,072h,04Fh,062h,06Ah,065h,063h,074h,000h,053h,065h,074h ; 0x0c8b
        DB      074h,069h,06Eh,067h,04Fh,062h,06Ah,065h,063h,074h,053h,069h ; 0x0c97
        DB      06Eh,067h,075h,06Ch,061h,072h,000h,053h,065h,074h,074h,069h ; 0x0ca3
        DB      06Eh,067h,04Fh,062h,06Ah,065h,063h,074h,000h,053h,063h,065h ; 0x0caf
        DB      06Eh,065h,053h,069h,06Eh,067h,075h,06Ch,061h,072h,04Fh,062h ; 0x0cbb
        DB      06Ah,065h,063h,074h,000h,053h,063h,065h,06Eh,065h,04Fh,062h ; 0x0cc7
        DB      06Ah,065h,063h,074h,053h,069h,06Eh,067h,075h,06Ch,061h,072h ; 0x0cd3
        DB      000h,053h,063h,065h,06Eh,065h,04Fh,062h,06Ah,065h,063h,074h ; 0x0cdf
        DB      000h,053h,065h,074h,074h,069h,06Eh,067h,050h,06Ch,075h,072h ; 0x0ceb
        DB      061h,06Ch,04Fh,062h,06Ah,065h,063h,074h,000h,053h,063h,065h ; 0x0cf7
        DB      06Eh,065h,050h,06Ch,075h,072h,061h,06Ch,04Fh,062h,06Ah,065h ; 0x0d03
        DB      063h,074h,000h,043h,068h,061h,072h,061h,063h,074h,065h,072h ; 0x0d0f
        DB      041h,062h,069h,06Ch,069h,074h,079h,000h,043h,068h,061h,072h ; 0x0d1b
        DB      061h,063h,074h,065h,072h,056h,065h,072h,062h,000h,041h,063h ; 0x0d27
        DB      074h,06Fh,072h,041h,062h,069h,06Ch,069h,074h,079h,000h,041h ; 0x0d33
        DB      063h,074h,06Fh,072h,056h,065h,072h,062h,000h,043h,068h,061h ; 0x0d3f
        DB      072h,061h,063h,074h,065h,072h,041h,062h,069h,06Ch,069h,074h ; 0x0d4b
        DB      079h,069h,06Eh,067h,000h,043h,068h,061h,072h,061h,063h,074h ; 0x0d57
        DB      065h,072h,056h,065h,072h,062h,069h,06Eh,067h,000h,041h,063h ; 0x0d63
        DB      074h,06Fh,072h,041h,062h,069h,06Ch,069h,074h,079h,069h,06Eh ; 0x0d6f
        DB      067h,000h,041h,063h,074h,06Fh,072h,056h,065h,072h,062h,069h ; 0x0d7b
        DB      06Eh,067h,000h,043h,068h,061h,072h,061h,063h,074h,065h,072h ; 0x0d87
        DB      041h,062h,069h,06Ch,069h,074h,079h,049h,06Eh,067h,000h,043h ; 0x0d93
        DB      068h,061h,072h,061h,063h,074h,065h,072h,056h,065h,072h,062h ; 0x0d9f
        DB      049h,06Eh,067h,000h,041h,063h,074h,06Fh,072h,041h,062h,069h ; 0x0dab
        DB      06Ch,069h,074h,079h,049h,06Eh,067h,000h,041h,063h,074h,06Fh ; 0x0db7
        DB      072h,056h,065h,072h,062h,049h,06Eh,067h,000h,043h,068h,061h ; 0x0dc3
        DB      072h,061h,063h,074h,065h,072h,053h,069h,06Eh,067h,075h,06Ch ; 0x0dcf
        DB      061h,072h,04Eh,06Fh,075h,06Eh,000h,043h,068h,061h,072h,061h ; 0x0ddb
        DB      063h,074h,065h,072h,053h,069h,06Eh,067h,075h,06Ch,061h,072h ; 0x0de7
        DB      04Fh,062h,06Ah,065h,063h,074h,000h,043h,068h,061h,072h,061h ; 0x0df3
        DB      063h,074h,065h,072h,04Fh,062h,06Ah,065h,063h,074h,053h,069h ; 0x0dff
        DB      06Eh,067h,075h,06Ch,061h,072h,000h,043h,068h,061h,072h,061h ; 0x0e0b
        DB      063h,074h,065h,072h,04Fh,062h,06Ah,065h,063h,074h,000h,041h ; 0x0e17
        DB      063h,074h,06Fh,072h,053h,069h,06Eh,067h,075h,06Ch,061h,072h ; 0x0e23
        DB      04Fh,062h,06Ah,065h,063h,074h,000h,041h,063h,074h,06Fh,072h ; 0x0e2f
        DB      04Fh,062h,06Ah,065h,063h,074h,053h,069h,06Eh,067h,075h,06Ch ; 0x0e3b
        DB      061h,072h,000h,041h,063h,074h,06Fh,072h,04Fh,062h,06Ah,065h ; 0x0e47
        DB      063h,074h,000h,043h,068h,061h,072h,061h,063h,074h,065h,072h ; 0x0e53
        DB      050h,06Ch,075h,072h,061h,06Ch,04Eh,06Fh,075h,06Eh,000h,043h ; 0x0e5f
        DB      068h,061h,072h,061h,063h,074h,065h,072h,050h,06Ch,075h,072h ; 0x0e6b
        DB      061h,06Ch,04Fh,062h,06Ah,065h,063h,074h,000h,043h,068h,061h ; 0x0e77
        DB      072h,061h,063h,074h,065h,072h,04Fh,062h,06Ah,065h,063h,074h ; 0x0e83
        DB      050h,06Ch,075h,072h,061h,06Ch,000h,041h,063h,074h,06Fh,072h ; 0x0e8f
        DB      050h,06Ch,075h,072h,061h,06Ch,04Fh,062h,06Ah,065h,063h,074h ; 0x0e9b
        DB      000h,041h,063h,074h,06Fh,072h,04Fh,062h,06Ah,065h,063h,074h ; 0x0ea7
        DB      050h,06Ch,075h,072h,061h,06Ch                  ; 0x0eb3
_DATA   ENDS
DGROUP  GROUP _DATA
        END
