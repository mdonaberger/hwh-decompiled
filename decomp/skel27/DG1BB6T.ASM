; DG1BB6T.ASM - DGROUP steps-3/4 carrier: wall-1e: startup/TTS/proxy + ord-27 t2 zone + String.
; [0x1bb6,0x23f7) = 2113 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 002-task-dgroup-wall1, org run 20261022-1613, 2026-10-22).
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3, the decomp owner map), their data replaces this cell
; at the same slot and DG1BB6T retires. ZERO fixup records originate here:
; block 4 has no in-seg POINTER cells, zeros-A none (spec sec.5).
;
; UNLOCK PUBLICS (labels only at the t2s the debt records hit):
;   0x1e5c  sSelNoSpeak  8 ord-27 OFFSET recs: The-selection-cannot-be-spoken diag
;   0x1f74  sPoseFmt3    15 ord-27 OFFSET recs: the leading-space pose format
;   0x1f94  sPoseTypeMis 11 ord-27 OFFSET recs: pose-type-mismatch diag
;   0x1fb4  sEmpty1FB4   18 ord-27 OFFSET recs: the empty string
;
; WIRING: final slot per the RSP order law (dgroup-steps-2026-10-22
; sec.3b) - between C0D.OBJ and the next contribution in target order.
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      0FFh,0FFh,0FFh,0FFh,001h                       ; 0x1bb6
        DB      000h,000h,000h,000h,000h                       ; 0x1bbb
        DB      'Startup switch problem',0                    ; 0x1bc0
        DB      'Hob_Logo',0                                  ; 0x1bd7
        DB      'Trouble with InitChannels',0                 ; 0x1be0
        DB      'No AppleEvent has been received!',0          ; 0x1bfa
        DB      04Fh,06Fh,06Fh,065h,065h,065h,021h,020h,041h,020h,054h,054h ; 0x1c1b
        DB      053h,020h,045h,072h,072h,06Fh,072h,021h,00Ah,000h ; 0x1c27
        DB      'Hollywood High Help',0                       ; 0x1c31
        DB      'HOLLYWD.HLP',0                               ; 0x1c45
        DB      041h,020h,06Eh,06Fh,06Eh,02Dh,065h,078h,069h,073h,074h,065h ; 0x1c51
        DB      06Eh,074h,020h,066h,069h,06Ch,065h,020h,06Fh,062h,06Ah,065h ; 0x1c5d
        DB      063h,074h,020h,077h,061h,073h,020h,072h,065h,066h,065h,072h ; 0x1c69
        DB      065h,06Eh,063h,065h,064h,02Ch,020h,069h,064h,03Dh,025h,064h ; 0x1c75
        DB      00Ah,000h                                      ; 0x1c81
        DB      'Uncaught exception. Yowza',0                 ; 0x1c83
        DB      000h                                           ; 0x1c9d
        DB      'addObject not supported for Res Files.',0    ; 0x1c9e
        DB      'Out of memory.',0                            ; 0x1cc5
        DB      'Index out of range in Array::operator[]',0   ; 0x1cd4
        DB      'Out of memory.',0                            ; 0x1cfc
        DB      'Index out of range in Array::operator[]',0   ; 0x1d0b
        DB      000h                                           ; 0x1d33
        DB      'Bad index for RefArrayBase',0                ; 0x1d34
        DB      'Bad index for RefArrayBase',0                ; 0x1d4f
        DB      'Bad proxy type in ResProxy::load',0          ; 0x1d6a
        DB      '%ld %ld %hd %hd',0                           ; 0x1d8b
        DB      '%ld %ld %hd %hd',0                           ; 0x1d9b
        DB      050h,072h,06Fh,078h,079h,03Ah,020h,064h,069h,073h,070h,03Dh ; 0x1dab
        DB      025h,064h,02Ch,020h,069h,064h,03Dh,025h,064h,02Ch,020h,074h ; 0x1db7
        DB      079h,070h,065h,03Dh,025h,064h,02Ch,020h,073h,069h,07Ah,065h ; 0x1dc3
        DB      03Dh,025h,06Ch,064h,02Ch,020h,061h,064h,064h,072h,03Dh,025h ; 0x1dcf
        DB      064h,00Ah,000h                                 ; 0x1ddb
        DB      'out of memory',0                             ; 0x1dde
        DB      'DoPronounceDlog()3',0                        ; 0x1dec
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x1dff
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x1e0b
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x1e17
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x1e23
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h ; 0x1e2f
        DB      000h,000h,000h,000h,000h                       ; 0x1e3b
        DB      020h,000h,03Ch,03Ch,020h,025h,068h,064h,020h,025h,073h,020h ; 0x1e40
        DB      025h,073h,020h,03Eh,03Eh,000h,025h,068h,064h,020h,025h,073h ; 0x1e4c
        DB      020h,025h,073h,000h                            ; 0x1e58
sSelNoSpeak LABEL BYTE
        PUBLIC  sSelNoSpeak
        DB      054h,068h,065h,020h,073h,065h,06Ch,065h,063h,074h,069h,06Fh ; 0x1e5c
        DB      06Eh,020h,063h,061h,06Eh,020h,06Eh,06Fh,074h,020h,062h,065h ; 0x1e68
        DB      020h,073h,070h,06Fh,06Bh,065h,06Eh,02Eh,000h,054h,068h,065h ; 0x1e74
        DB      020h,073h,065h,06Ch,065h,063h,074h,069h,06Fh,06Eh,020h,063h ; 0x1e80
        DB      061h,06Eh,020h,06Eh,06Fh,074h,020h,062h,065h,020h,073h,070h ; 0x1e8c
        DB      06Fh,06Bh,065h,06Eh,020h,062h,065h,063h,061h,075h,073h,065h ; 0x1e98
        DB      020h,069h,074h,020h,069h,073h,020h,074h,06Fh,06Fh,020h,06Ch ; 0x1ea4
        DB      06Fh,06Eh,067h,02Eh,000h,054h,068h,065h,020h,073h,065h,06Ch ; 0x1eb0
        DB      065h,063h,074h,069h,06Fh,06Eh,020h,063h,061h,06Eh,020h,06Eh ; 0x1ebc
        DB      06Fh,074h,020h,062h,065h,020h,073h,070h,06Fh,06Bh,065h,06Eh ; 0x1ec8
        DB      020h,062h,065h,063h,061h,075h,073h,065h,020h,069h,074h,020h ; 0x1ed4
        DB      069h,06Eh,063h,06Ch,075h,064h,065h,073h,020h,061h,020h,073h ; 0x1ee0
        DB      074h,061h,067h,065h,020h,064h,069h,072h,065h,063h,074h,069h ; 0x1eec
        DB      06Fh,06Eh,02Eh,000h,054h,06Fh,020h,063h,068h,061h,06Eh,067h ; 0x1ef8
        DB      065h,020h,074h,068h,065h,020h,070h,072h,06Fh,06Eh,075h,06Eh ; 0x1f04
        DB      063h,069h,061h,074h,069h,06Fh,06Eh,020h,06Fh,066h,020h,061h ; 0x1f10
        DB      020h,077h,06Fh,072h,064h,02Ch,020h,079h,06Fh,075h,020h,06Dh ; 0x1f1c
        DB      075h,073h,074h,020h,066h,069h,072h,073h,074h,020h,06Dh,061h ; 0x1f28
        DB      06Bh,065h,020h,061h,020h,073h,065h,06Ch,065h,063h,074h,069h ; 0x1f34
        DB      06Fh,06Eh,020h,069h,06Eh,020h,074h,068h,065h,020h,073h,063h ; 0x1f40
        DB      072h,069h,070h,074h,02Eh,000h,054h,068h,065h,020h,073h,065h ; 0x1f4c
        DB      06Ch,065h,063h,074h,069h,06Fh,06Eh,020h,063h,061h,06Eh,020h ; 0x1f58
        DB      06Eh,06Fh,074h,020h,062h,065h,020h,073h,070h,06Fh,06Bh,065h ; 0x1f64
        DB      06Eh,02Eh                                      ; 0x1f70
        DB      000h,000h                                      ; 0x1f72
sPoseFmt3 LABEL BYTE
        PUBLIC  sPoseFmt3
        DB      020h,000h,03Ch,03Ch,020h,025h,068h,064h,020h,025h,068h,064h ; 0x1f74
        DB      020h,025h,068h,064h,020h,03Eh,03Eh,000h,025h,068h,064h,020h ; 0x1f80
        DB      025h,068h,064h,020h,025h,068h,064h,000h        ; 0x1f8c
sPoseTypeMis LABEL BYTE
        PUBLIC  sPoseTypeMis
        DB      050h,06Fh,073h,065h,020h,074h,079h,070h,065h,020h,064h,06Fh ; 0x1f94
        DB      065h,073h,06Eh,027h,074h,020h,06Dh,061h,074h,063h,068h,020h ; 0x1fa0
        DB      069h,074h,073h,020h,049h,044h                  ; 0x1fac
        DB      000h,000h                                      ; 0x1fb2
sEmpty1FB4 LABEL BYTE
        PUBLIC  sEmpty1FB4
        DB      000h                                           ; 0x1fb4
        DB      043h,061h,06Eh,027h,074h,020h,067h,065h,074h,020h,070h,06Fh ; 0x1fb5
        DB      070h,075h,070h,020h,066h,072h,06Fh,06Dh,020h,065h,06Eh,067h ; 0x1fc1
        DB      069h,06Eh,065h,020h,069h,06Eh,020h,050h,06Fh,070h,075h,070h ; 0x1fcd
        DB      04Dh,065h,06Eh,075h,03Ah,03Ah,073h,065h,074h,000h ; 0x1fd9
        DB      000h                                           ; 0x1fe3
        DB      '<< %hd %hd >>',0                             ; 0x1fe4
        DB      'Pause',0                                     ; 0x1ff2
        DB      '%hd %hd',0                                   ; 0x1ff8
        DB      'needed to construct a ParaToken buts its an abstract class',0 ; 0x2000
        DB      ':  ',0                                       ; 0x203b
        DB      'Times',0                                     ; 0x203f
        DB      000h                                           ; 0x2045
        DB      045h,072h,072h,06Fh,072h,03Ah,020h,027h,025h,073h,027h,00Ah ; 0x2046
        DB      000h                                           ; 0x2052
        DB      'Copy constructors are outlawed!',0           ; 0x2053
        DB      046h,061h,074h,061h,06Ch,03Ah,020h,027h,025h,073h,027h,00Ah ; 0x2073
        DB      000h                                           ; 0x207f
        DB      '(OSErr = %d) %s',0                           ; 0x2080
        DB      'Hey there.',0                                ; 0x2090
        DB      'Hi there.',0                                 ; 0x209b
        DB      'Hello there.',0                              ; 0x20a5
        DB      ' moves',0                                    ; 0x20b2
        DB      '<< %hd %hd %hd %hd >>',0                     ; 0x20b9
        DB      '%hd %hd %hd %hd',0                           ; 0x20cf
        DB      000h                                           ; 0x20df
        DB      ' looks ',0                                   ; 0x20e0
        DB      '<< %hd %hd %hd >>',0                         ; 0x20e8
        DB      '%hd %hd %hd',0                               ; 0x20fa
        DB      001h                                           ; 0x2106
        DB      000h,000h,000h                                 ; 0x2107
        DB      'scriptAppendResSearchPathEntry() 1',0        ; 0x210a
        DB      'Sound1',0                                    ; 0x212d
        DB      'Sound2',0                                    ; 0x2134
        DB      'Sound3',0                                    ; 0x213b
        DB      'Sound4',0                                    ; 0x2142
        DB      'Sound5',0                                    ; 0x2149
        DB      'Actors2',0                                   ; 0x2150
        DB      'Actors2',0                                   ; 0x2158
        DB      'Actors3',0                                   ; 0x2160
        DB      'Actors3',0                                   ; 0x2168
        DB      'Actors4',0                                   ; 0x2170
        DB      'Actors4',0                                   ; 0x2178
        DB      'Scenes2',0                                   ; 0x2180
        DB      'Scenes2',0                                   ; 0x2188
        DB      'Scenes3',0                                   ; 0x2190
        DB      'Scenes3',0                                   ; 0x2198
        DB      'Actors1',0                                   ; 0x21a0
        DB      'Actors1',0                                   ; 0x21a8
        DB      'Actors1',0                                   ; 0x21b0
        DB      'Actors1',0                                   ; 0x21b8
        DB      'Actors1',0                                   ; 0x21c0
        DB      'Scenes1',0                                   ; 0x21c8
        DB      'Scenes1',0                                   ; 0x21d0
        DB      'Actors1',0                                   ; 0x21d8
        DB      'Actors1',0                                   ; 0x21e0
        DB      'Actors1',0                                   ; 0x21e8
        DB      'Actors1',0                                   ; 0x21f0
        DB      'Actors1',0                                   ; 0x21f8
        DB      044h,069h,072h,074h,079h,020h,070h,072h,06Fh,078h,079h,03Ah ; 0x2200
        DB      020h,074h,079h,070h,065h,03Dh,025h,064h,02Ch,020h,069h,064h ; 0x220c
        DB      03Dh,025h,064h,00Ah,000h                       ; 0x2218
        DB      00Ah,00Ah,000h                                 ; 0x221d
        DB      00Ah,053h,06Ch,06Fh,074h,073h,03Ah,00Ah,000h   ; 0x2220
        DB      053h,06Ch,06Fh,074h,020h,06Eh,06Fh,02Eh,020h,025h,064h,03Ah ; 0x2229
        DB      020h,073h,074h,061h,072h,074h,03Dh,025h,064h,02Ch,020h,065h ; 0x2235
        DB      06Eh,064h,03Dh,025h,064h,020h,028h,073h,069h,07Ah,065h,03Dh ; 0x2241
        DB      025h,064h,029h,00Ah,000h                       ; 0x224d
        DB      00Ah,000h,00Dh,00Ah,04Dh,061h,070h,03Ah,020h,000h,03Ch,03Ch ; 0x2252
        DB      000h,03Eh,03Eh,020h,000h,04Eh,06Fh,020h,073h,06Ch,06Fh,074h ; 0x225e
        DB      020h,066h,06Fh,075h,06Eh,064h,020h,069h,06Eh,020h,04Dh,061h ; 0x226a
        DB      070h,03Ah,03Ah,069h,06Eh,069h,074h,044h,06Fh,063h,053h,069h ; 0x2276
        DB      07Ah,065h,000h,04Fh,075h,074h,020h,06Fh,066h,020h,06Dh,065h ; 0x2282
        DB      06Dh,06Fh,072h,079h,02Eh,000h,049h,06Eh,064h,065h,078h,020h ; 0x228e
        DB      06Fh,075h,074h,020h,06Fh,066h,020h,072h,061h,06Eh,067h,065h ; 0x229a
        DB      020h,069h,06Eh,020h,041h,072h,072h,061h,079h,03Ah,03Ah,06Fh ; 0x22a6
        DB      070h,065h,072h,061h,074h,06Fh,072h,05Bh,05Dh,000h,052h,069h ; 0x22b2
        DB      064h,069h,063h,075h,06Ch,06Fh,075h,073h,020h,069h,06Eh,069h ; 0x22be
        DB      074h,069h,061h,06Ch,069h,07Ah,065h,072h,073h,020h,069h,06Eh ; 0x22ca
        DB      020h,053h,075h,062h,053h,074h,072h,069h,06Eh,067h,000h,053h ; 0x22d6
        DB      075h,062h,073h,063h,072h,069h,070h,074h,020h,06Fh,075h,074h ; 0x22e2
        DB      020h,06Fh,066h,020h,072h,061h,06Eh,067h,065h,020h,069h,06Eh ; 0x22ee
        DB      020h,053h,075h,062h,053h,074h,072h,069h,06Eh,067h,000h,055h ; 0x22fa
        DB      06Eh,069h,06Dh,070h,06Ch,065h,06Dh,065h,06Eh,074h,065h,064h ; 0x2306
        DB      020h,073h,074h,075h,066h,066h,020h,069h,06Eh,020h,053h,075h ; 0x2312
        DB      062h,053h,074h,072h,069h,06Eh,067h,03Ah,03Ah,06Fh,070h,065h ; 0x231e
        DB      072h,061h,074h,06Fh,072h,03Dh,000h,055h,06Eh,069h,06Dh,070h ; 0x232a
        DB      06Ch,065h,06Dh,065h,06Eh,074h,065h,064h,020h,073h,074h,075h ; 0x2336
        DB      066h,066h,020h,069h,06Eh,020h,053h,075h,062h,053h,074h,072h ; 0x2342
        DB      069h,06Eh,067h,03Ah,03Ah,06Fh,070h,065h,072h,061h,074h,06Fh ; 0x234e
        DB      072h,03Dh,000h,04Ch,06Fh,06Fh,06Bh,069h,06Eh,067h,020h,062h ; 0x235a
        DB      065h,079h,06Fh,06Eh,064h,020h,065h,06Eh,064h,073h,020h,069h ; 0x2366
        DB      06Eh,020h,053h,075h,062h,053h,074h,072h,069h,06Eh,067h,020h ; 0x2372
        DB      069h,06Eh,020h,053h,075h,062h,053h,074h,072h,069h,06Eh,067h ; 0x237e
        DB      03Ah,03Ah,06Dh,06Fh,076h,065h,045h,06Eh,064h,042h,079h ; 0x238a
        DB      000h,000h,000h                                 ; 0x2395
        DB      'Bad index in String::operator[]',0           ; 0x2398
        DB      'Unterminated string.',0                      ; 0x23b8
        DB      'Unknown escape in String::fromInputString',0 ; 0x23cd
_DATA   ENDS
DGROUP  GROUP _DATA
        END
