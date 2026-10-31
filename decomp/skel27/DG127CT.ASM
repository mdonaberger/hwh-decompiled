; DG127CT.ASM - DGROUP steps-3/4 carrier: wall-1d: UI/file/driver errors + exits/enters.
; [0x127c,0x1bb6) = 2362 B of MAIN16.DLL ord 57, bytes verbatim
; (ticket 002-task-dgroup-wall1, org run 20261022-1613, 2026-10-22).
;
; RETIREMENT DISPOSITION (the DG3D28T law): staged period-TASM carrier for
; the app TUs whose _DATA lands here; when the owning BCC TUs compile
; (spec sec.8 step 3, the decomp owner map), their data replaces this cell
; at the same slot and DG127CT retires. ZERO fixup records originate here:
; block 4 has no in-seg POINTER cells, zeros-A none (spec sec.5).
;
; UNLOCK PUBLICS (labels only at the t2s the debt records hit):

;
; WIRING: final slot per the RSP order law (dgroup-steps-2026-10-22
; sec.3b) - between C0D.OBJ and the next contribution in target order.
; Start EVEN. TASM /ml /t. No RSP edit from the authoring lane; the CEO grafts.
        .286
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DB      'Header: %hd %ld %ld %hd %hd %hd %hd %hd %hd',0 ; 0x127c
        DB      'Header: %hd %ld %ld %hd ',0                  ; 0x12a8
        DB      '%hd ',0                                      ; 0x12c1
        DB      'Out of memory.',0                            ; 0x12c6
        DB      'Index out of range in Array::operator[]',0   ; 0x12d5
        DB      000h                                           ; 0x12fd
        DB      ' faces',0                                    ; 0x12fe
        DB      ' right',0                                    ; 0x1305
        DB      ' left',0                                     ; 0x130c
        DB      '<< %hd %hd %hd >>',0                         ; 0x1312
        DB      '%hd %hd %hd',0                               ; 0x1324
        DB      046h,069h,06Ch,065h,04Fh,062h,06Ah,065h,063h,074h,03Ah,03Ah ; 0x1330
        DB      074h,072h,061h,06Eh,073h,06Ch,061h,074h,065h,049h,06Eh,020h ; 0x133c
        DB      069h,073h,020h,073h,075h,062h,063h,06Ch,061h,073h,073h,027h ; 0x1348
        DB      073h,020h,072h,065h,073h,070h,06Fh,06Eh,073h,069h,062h,069h ; 0x1354
        DB      06Ch,069h,074h,079h,02Eh,000h                  ; 0x1360
        DB      046h,069h,06Ch,065h,04Fh,062h,06Ah,065h,063h,074h,03Ah,03Ah ; 0x1366
        DB      074h,072h,061h,06Eh,073h,06Ch,061h,074h,065h,04Fh,075h,074h ; 0x1372
        DB      020h,069h,073h,020h,073h,075h,062h,063h,06Ch,061h,073h,073h ; 0x137e
        DB      027h,073h,020h,072h,065h,073h,070h,06Fh,06Eh,073h,069h,062h ; 0x138a
        DB      069h,06Ch,069h,074h,079h,02Eh,000h             ; 0x1396
        DB      000h                                           ; 0x139d
        DB      'Hollywood High - ',0                         ; 0x139e
        DB      'Whoops! This show was created using a version of "Hollywood High" in which the original "Hollywood" was unlocked. To play this show run "Unlock Hollywood" on this system.',0 ; 0x13b0
        DB      'Whoops! This show was created using the original "Hollywood." To play this show run "Unlock Hollywood" or install the original "Hollywood" on this system.',0 ; 0x145b
        DB      '|Hollywood High (*.hhi)|*.HHI|Hollywood (*.sho)|*.SHO|All Files (*.*)|*.*|',0 ; 0x14f6
        DB      000h                                           ; 0x1541
        DB      'pUntitled.hhi',0                             ; 0x1542
        DB      'HHI',0                                       ; 0x1550
        DB      'Untitled',0                                  ; 0x1554
        DB      'Do you want to save your changes before closing?',0 ; 0x155d
        DB      'Do you want to save your changes before closing?',0 ; 0x158e
        DB      'Hollywood High(TM) can only open one file at a time',0 ; 0x15bf
        DB      041h,020h,06Eh,06Fh,06Eh,02Dh,065h,078h,069h,073h,074h,065h ; 0x15f3
        DB      06Eh,074h,020h,066h,069h,06Ch,065h,020h,06Fh,062h,06Ah,065h ; 0x15ff
        DB      063h,074h,020h,077h,061h,073h,020h,072h,065h,066h,065h,072h ; 0x160b
        DB      065h,06Eh,063h,065h,064h,02Ch,020h,069h,064h,03Dh,025h,064h ; 0x1617
        DB      00Ah,000h                                      ; 0x1623
        DB      'Uncaught exception when opening a dragon file',0 ; 0x1625
        DB      'The file is not a Hollywood(TM) or Hollywood High(TM) file, or is damaged.',0 ; 0x1653
        DB      'Hollywood High(TM) has encountered a problem saving the file.',0 ; 0x169e
        DB      'The file called "%s" cannot be opened for reading. (Error %d: %s)',0 ; 0x16dc
        DB      'The file called "%s" cannot be opened for writing. (Error %d: %s)',0 ; 0x171e
        DB      'Driver does not respond to read requests',0  ; 0x1760
        DB      'Driver does not respond to write requests',0 ; 0x1789
        DB      'Driver reference number does not match unit table',0 ; 0x17b3
        DB      'Driver reference number specifies a nil handle in unit table',0 ; 0x17e5
        DB      'Request aborted by KillIO',0                 ; 0x1822
        DB      'Driver not open',0                           ; 0x183c
        DB      'File directory full',0                       ; 0x184c
        DB      'Disk is full',0                              ; 0x1860
        DB      'No such volume',0                            ; 0x186d
        DB      'I/O error',0                                 ; 0x187c
        DB      'Bad filename',0                              ; 0x1886
        DB      'File not open',0                             ; 0x1893
        DB      'Logical end-of-file reached',0               ; 0x18a1
        DB      'Attempt to position mark before start of file',0 ; 0x18bd
        DB      'Too many files open',0                       ; 0x18eb
        DB      'File or directory not found, or incomplete pathname',0 ; 0x18ff
        DB      'Hardware volume lock',0                      ; 0x1933
        DB      'File is locked',0                            ; 0x1948
        DB      'Software volume lock',0                      ; 0x1957
        DB      'File busy, directory not empty, or working directory control block open',0 ; 0x196c
        DB      'Duplicate filename and version',0            ; 0x19b4
        DB      'File already open for writing',0             ; 0x19d3
        DB      'Bad reference number',0                      ; 0x19f1
        DB      'Attempt to open locked file for writing',0   ; 0x1a06
        DB      052h,065h,061h,064h,02Fh,077h,072h,069h,074h,065h,020h,070h ; 0x1a2e
        DB      065h,072h,06Dh,069h,073h,073h,069h,06Fh,06Eh,020h,064h,06Fh ; 0x1a3a
        DB      065h,073h,06Eh,027h,074h,020h,061h,06Ch,06Ch,06Fh,077h,020h ; 0x1a46
        DB      077h,072h,069h,074h,069h,06Eh,067h,000h        ; 0x1a52
        DB      'Directory not found or incomplete pathname',0 ; 0x1a5a
        DB      'User does not have the correct access',0     ; 0x1a85
        DB      'A directory exists with that name',0         ; 0x1aab
        DB      000h                                           ; 0x1acd
        DB      ' exits left',0                               ; 0x1ace
        DB      ' exits right',0                              ; 0x1ada
        DB      '<< %hd %hd %hd >>',0                         ; 0x1ae7
        DB      '%hd %hd %hd',0                               ; 0x1af9
        DB      000h                                           ; 0x1b05
        DB      'needed to construct a EventToken buts its an abstract class',0 ; 0x1b06
        DB      'Times',0                                     ; 0x1b42
        DB      ' enters from offstage left',0                ; 0x1b48
        DB      ' enters from offstage right',0               ; 0x1b63
        DB      '<< %hd %hd %hd %hd %hd >>',0                 ; 0x1b7f
        DB      '%hd %hd %hd %hd %hd',0                       ; 0x1b99
        DB      000h,000h,000h,000h,000h,000h,000h,000h,000h   ; 0x1bad
_DATA   ENDS
DGROUP  GROUP _DATA
        END
