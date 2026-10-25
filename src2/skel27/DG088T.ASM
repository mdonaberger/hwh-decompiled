; DG088T.ASM - DGROUP steps-3/4 carrier: wall-1a: script/menu/document/view diag cluster.
; [0x0088,0x0620) = 1432 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 002-task-dgroup-wall1, org run 20261022-1613, 2026-10-22).
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3, the decomp owner map), their data replaces this cell
; at the same slot and DG088T retires. ZERO fixup records originate here:
; block 4 has no in-seg POINTER cells, zeros-A none (spec sec.5).
;
; UNLOCK PUBLICS (labels only at the t2s the debt records hit):

;
; WIRING: final slot per the RSP order law (dgroup-steps-2026-10-22
; sec.3b) - between C0D.OBJ and the next contribution in target order.
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      000h,000h                                      ; 0x0088
        DB      'Unexpected!',0                               ; 0x008a
        DB      'Terminate!',0                                ; 0x0096
        DB      'script\badnews.cp',0                         ; 0x00a1
        DB      'script',0                                    ; 0x00b3
        DB      'Hollywood High',0                            ; 0x00ba
        DB      'Out of memory.',0                            ; 0x00c9
        DB      'script\badnews.cp',0                         ; 0x00d8
        DB      'script',0                                    ; 0x00ea
        DB      054h,068h,065h,072h,065h,020h,069h,073h,020h,06Eh,06Fh,020h ; 0x00f1
        DB      062h,061h,06Ch,06Ch,061h,073h,074h,02Eh,020h,057h,065h,027h ; 0x00fd
        DB      072h,065h,020h,067h,06Fh,069h,06Eh,067h,020h,064h,06Fh,077h ; 0x0109
        DB      06Eh,02Eh,02Eh,02Eh,000h                       ; 0x0115
        DB      'script\badnews.cp',0                         ; 0x011a
        DB      'script',0                                    ; 0x012c
        DB      'Hollywood High',0                            ; 0x0133
        DB      'Out of memory.',0                            ; 0x0142
        DB      'script\badnews.cp',0                         ; 0x0151
        DB      'script',0                                    ; 0x0163
        DB      054h,068h,065h,072h,065h,020h,069h,073h,020h,06Eh,06Fh,020h ; 0x016a
        DB      062h,061h,06Ch,06Ch,061h,073h,074h,02Eh,020h,057h,065h,027h ; 0x0176
        DB      072h,065h,020h,067h,06Fh,069h,06Eh,067h,020h,064h,06Fh,077h ; 0x0182
        DB      06Eh,02Eh,02Eh,02Eh,000h                       ; 0x018e
        DB      'script\badnews.cp',0                         ; 0x0193
        DB      'script',0                                    ; 0x01a5
        DB      'script\badnews.cp',0                         ; 0x01ac
        DB      'script',0                                    ; 0x01be
        DB      000h                                           ; 0x01c5
        DB      04Ah,001h,07Bh,001h,0ACh,001h,0DDh,001h,043h,068h,061h,072h ; 0x01c6
        DB      061h,063h,074h,065h,072h                       ; 0x01d2
        DB      000h,000h,000h                                 ; 0x01d7
        DB      'Bad mood chosen from mood choices menu',0    ; 0x01da
        DB      000h                                           ; 0x0201
        DB      'About',0                                     ; 0x0202
        DB      '86',0                                        ; 0x0208
        DB      'Credits',0                                   ; 0x020b
        DB      '84',0                                        ; 0x0213
        DB      '%hd',0                                       ; 0x0216
        DB      041h,074h,074h,065h,06Dh,070h,074h,020h,074h,06Fh,020h,072h ; 0x021a
        DB      065h,06Dh,06Fh,076h,065h,020h,061h,06Eh,020h,06Fh,062h,06Ah ; 0x0226
        DB      065h,063h,074h,020h,066h,072h,06Fh,06Dh,020h,044h,079h,06Eh ; 0x0232
        DB      052h,065h,066h,041h,072h,072h,061h,079h,020h,074h,068h,061h ; 0x023e
        DB      074h,027h,073h,020h,06Eh,06Fh,074h,020h,074h,068h,065h,072h ; 0x024a
        DB      065h,02Eh,000h                                 ; 0x0256
        DB      'Attempt to insert beyond end of DynRefArray.',0 ; 0x0259
        DB      'Attempt to remove beyond end of DynRefArray.',0 ; 0x0286
        DB      000h                                           ; 0x02b3
        DB      'Header is nil when trying to load a map',0   ; 0x02b4
        DB      'Attempt to save a document without setting its file first.',0 ; 0x02dc
        DB      'Proxy not found in Document::putObject',0    ; 0x0317
        DB      'Hmm. Bad assumption in Document::saveBlock',0 ; 0x033e
        DB      'Header is nil when trying to save a map',0   ; 0x0369
        DB      000h                                           ; 0x0391
        DB      043h,06Ch,069h,063h,06Bh,020h,068h,061h,06Eh,064h,06Ch,069h ; 0x0392
        DB      06Eh,067h,020h,069h,073h,020h,073h,075h,062h,063h,06Ch,061h ; 0x039e
        DB      073h,073h,027h,073h,020h,072h,065h,073h,070h,06Fh,06Eh,073h ; 0x03aa
        DB      069h,062h,069h,06Ch,069h,074h,079h,021h,000h   ; 0x03b6
        DB      04Ch,06Fh,073h,074h,02Dh,066h,06Fh,063h,075h,073h,020h,068h ; 0x03bf
        DB      061h,06Eh,064h,06Ch,069h,06Eh,067h,020h,069h,073h,020h,073h ; 0x03cb
        DB      075h,062h,063h,06Ch,061h,073h,073h,027h,073h,020h,072h,065h ; 0x03d7
        DB      073h,070h,06Fh,06Eh,073h,069h,062h,069h,06Ch,069h,074h,079h ; 0x03e3
        DB      021h,000h                                      ; 0x03ef
        DB      04Bh,065h,079h,073h,074h,072h,06Fh,06Bh,065h,020h,068h,061h ; 0x03f1
        DB      06Eh,064h,06Ch,069h,06Eh,067h,020h,069h,073h,020h,073h,075h ; 0x03fd
        DB      062h,063h,06Ch,061h,073h,073h,027h,073h,020h,072h,065h,073h ; 0x0409
        DB      070h,06Fh,06Eh,073h,069h,062h,069h,06Ch,069h,074h,079h,021h ; 0x0415
        DB      000h                                           ; 0x0421
        DB      043h,061h,06Ch,06Ch,062h,061h,063h,06Bh,020h,068h,061h,06Eh ; 0x0422
        DB      064h,06Ch,069h,06Eh,067h,020h,069h,073h,020h,073h,075h,062h ; 0x042e
        DB      063h,06Ch,061h,073h,073h,027h,073h,020h,072h,065h,073h,070h ; 0x043a
        DB      06Fh,06Eh,073h,069h,062h,069h,06Ch,069h,074h,079h,021h,000h ; 0x0446
        DB      053h,065h,071h,075h,065h,06Eh,063h,065h,02Dh,064h,06Fh,06Eh ; 0x0452
        DB      065h,020h,068h,061h,06Eh,064h,06Ch,069h,06Eh,067h,020h,069h ; 0x045e
        DB      073h,020h,073h,075h,062h,063h,06Ch,061h,073h,073h,027h,073h ; 0x046a
        DB      020h,072h,065h,073h,070h,06Fh,06Eh,073h,069h,062h,069h,06Ch ; 0x0476
        DB      069h,074h,079h,021h,000h                       ; 0x0482
        DB      04Dh,065h,06Eh,075h,020h,068h,061h,06Eh,064h,06Ch,069h,06Eh ; 0x0487
        DB      067h,020h,069h,073h,020h,073h,075h,062h,063h,06Ch,061h,073h ; 0x0493
        DB      073h,027h,073h,020h,072h,065h,073h,070h,06Fh,06Eh,073h,069h ; 0x049f
        DB      062h,069h,06Ch,069h,074h,079h,021h,000h        ; 0x04ab
        DB      053h,068h,06Fh,077h,054h,068h,072h,075h,020h,068h,061h,06Eh ; 0x04b3
        DB      064h,06Ch,069h,06Eh,067h,020h,069h,073h,020h,073h,075h,062h ; 0x04bf
        DB      063h,06Ch,061h,073h,073h,027h,073h,020h,072h,065h,073h,070h ; 0x04cb
        DB      06Fh,06Eh,073h,069h,062h,069h,06Ch,069h,074h,079h,021h,000h ; 0x04d7
        DB      000h                                           ; 0x04e3
        DB      '%hd',0                                       ; 0x04e4
        DB      00Dh,000h,00Dh,000h,00Dh,000h,00Dh,000h,00Dh,00Ah,043h,068h ; 0x04e8
        DB      075h,06Eh,06Bh,03Ah,020h,025h,068h,064h,020h,000h,00Dh,00Ah ; 0x04f4
        DB      043h,068h,075h,06Eh,06Bh,03Ah,020h,025h,068h,064h,020h,000h ; 0x0500
        DB      06Eh,065h,065h,064h,065h,064h,020h,074h,06Fh,020h,063h,06Fh ; 0x050c
        DB      06Eh,073h,074h,072h,075h,063h,074h,020h,061h,020h,043h,068h ; 0x0518
        DB      061h,072h,045h,076h,065h,06Eh,074h,054h,06Fh,06Bh,065h,06Eh ; 0x0524
        DB      020h,062h,075h,074h,073h,020h,069h,074h,073h,020h,061h,06Eh ; 0x0530
        DB      020h,061h,062h,073h,074h,072h,061h,063h,074h,020h,063h,06Ch ; 0x053c
        DB      061h,073h,073h,000h,025h,068h,064h,000h,048h,065h,079h,020h ; 0x0548
        DB      074h,068h,065h,072h,065h,02Eh,000h,048h,069h,020h,074h,068h ; 0x0554
        DB      065h,072h,065h,02Eh,000h,048h,065h,06Ch,06Ch,06Fh,020h,074h ; 0x0560
        DB      068h,065h,072h,065h,02Eh,000h,04Dh,079h,020h,06Eh,061h,06Dh ; 0x056c
        DB      065h,020h,069h,073h,020h,04Eh,061h,06Dh,065h,031h,02Eh,020h ; 0x0578
        DB      049h,027h,06Dh,020h,061h,020h,052h,06Fh,06Ch,065h,054h,069h ; 0x0584
        DB      074h,06Ch,065h,031h,02Ch,020h,061h,06Eh,064h,020h,049h,027h ; 0x0590
        DB      06Dh,020h,069h,06Eh,074h,065h,072h,065h,073h,074h,065h,064h ; 0x059c
        DB      020h,069h,06Eh,020h,048h,06Fh,062h,062h,079h,046h,069h,065h ; 0x05a8
        DB      06Ch,064h,031h,02Eh                            ; 0x05b4
        DB      000h,000h                                      ; 0x05b8
        DB      ':  ',0                                       ; 0x05ba
        DB      ' (offstage):  ',0                            ; 0x05be
        DB      'Times',0                                     ; 0x05cd
        DB      '<< %hd %hd >>',0                             ; 0x05d3
        DB      '%hd %hd',0                                   ; 0x05e1
        DB      000h                                           ; 0x05e9
        DB      'Bad phoneme',0                               ; 0x05ea
        DB      'Trying to get the bounds of the narrator!',0 ; 0x05f6
_DATA   ENDS
DGROUP  GROUP _DATA
        END
