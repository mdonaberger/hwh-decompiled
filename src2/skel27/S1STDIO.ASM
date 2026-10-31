; S1STDIO.ASM - MAIN16.DLL ord-1 cell [0x17a0,0x3212) (6,770 B of 24,581; seg 1, the CRT spine _TEXT). Manifest lane 7 s1-stdio-file (ticket 003-s1-stdio, org 20261023-1236).
; TILE: DB-verbatim from the target image (iso_extract/MAIN16.DLL e37efffc89caeb8ea4f185b397b7acb7, ord-1 soff 0x40000). Wire point: S27CUT-A.RSP line 2 after S1STR2.OBJ; band ends exactly 0x3212 (lane 8 starts there).
; WORD SEGDEF (0x17a0 and 0x3212 both even; the TLINK pad law - no pad, chain arrives even). 4 fixup sites render L9-literal (rows flagged); the 4 records re-file on the G2 ledger.
; MEMBER MAP (CWL.LIB byte-gates inside this span; 8.3 obj names for the future member-wiring upgrade):
;   ioerror.cas [0x17a0,0x17f2) | isatty.cas [0x17f2,0x1809) | pad 0x1809 | lseek.cas [0x180a,0x1839) | pad 0x1839 |
;   scanner.cas [0x183a,0x1d3a) | vprinter.cas [0x1d3a,0x2213) | DB [0x2213,0x23ca) fflush-flushall | fputs.c [0x23ca,0x2420) |
;   DB [0x2420,0x260c) fseek-class | perror.c [0x260c,0x269c) | DB [0x269c,0x2b9a) putc/fputchar/FPUTN/setvbuf-class |
;   DB [0x2cb4,0x2e62) ___write | chmoda.cas [0x2e62,0x2e85) | pad 0x2e85 | closea.cas [0x2e86,0x2ebd) | pad 0x2ebd |
;   DB [0x2ebe,0x3082) chmod/close-prims+open | opena.cas [0x3082,0x30f0) | writea.cas [0x30f0,0x3178) |
;   ioctl.cas [0x3178,0x3207) | pad 0x3207 | DB [0x3208,0x3212) dos_ioctl tail.
; MINTS 092-mintall16 (fn=1, data=3; the 114-name carrier-vacate mint, iso-true):
;   @Op1_22ee$qnv@0xb4e (iso-true 0001:22ee)
;   @RecFmt$qnvt1usus@0x143f (iso-true 0001:2bdf)
;   @LookupFmt$qnvlnust3t1@0x14c5 (iso-true 0001:2c65)
;   @ScanFields$qulnvt2t2t2@0x14c5 (iso-true 0001:2c65)

        .286

        PUBLIC  @Op1_2c65$qnv, _O1_2c65
_TEXT   SEGMENT WORD PUBLIC 'CODE'
; MINTS T9 (boot-33 tranche, lane Tq9): @Op1_2e18$qnv
; (zero image bytes; header-list PUBLIC - the 028 sec-1 law).
        PUBLIC  @Op1_2e18$qnv
        ASSUME  cs:_TEXT
; 002-r1 carrier public (manifest 001-s1-fpconv sec.E; measured: S1FPMTH1's
; _sprintf near-call resolves to 0x2bdf = sprintf.c pub @0x45): the label
; below marks the byte; zero bytes changed (431 DB rows; obj_gate re-run
; stays 6,770 B / GATED 0).
        PUBLIC  _sprintf
        PUBLIC  @Op1_22ee$qnv
        PUBLIC  @RecFmt$qnvt1usus
        PUBLIC  @LookupFmt$qnvlnust3t1
        PUBLIC  @ScanFields$qulnvt2t2t2

        DB 55h, 8bh, 0ech, 56h, 57h, 8bh, 56h, 04h, 0bh, 0d2h, 7ch, 17h, 83h, 0fah, 58h, 7eh                    ; 0x17a0
        DB 03h, 0bah, 57h, 00h, 89h, 16h, 66h, 44h, 8bh, 0dah, 8ah, 87h, 68h, 44h, 98h, 8bh                    ; 0x17b0
        DB 0d0h, 0ebh, 0eh, 0f7h, 0dah, 3bh, 16h, 6ah, 46h, 7fh, 0e6h, 0c7h, 06h, 66h, 44h, 0ffh                    ; 0x17c0
        DB 0ffh, 89h, 16h, 30h, 00h, 0b8h, 0ffh, 0ffh, 5fh, 5eh, 5dh, 0c2h, 02h, 00h, 55h, 8bh                    ; 0x17d0
        DB 0ech, 56h, 57h, 0ffh, 76h, 04h, 0e8h, 0b7h, 0ffh, 8bh, 46h, 04h, 5fh, 5eh, 5dh, 0c2h                    ; 0x17e0
        DB 02h, 00h, 45h, 55h, 8bh, 0ech, 56h, 57h, 0b8h, 00h, 44h, 8bh, 5eh, 06h, 0cdh, 21h                    ; 0x17f0
        DB 92h, 25h, 80h, 00h, 5fh, 5eh, 5dh, 4dh, 0cbh, 00h, 45h, 55h, 8bh, 0ech, 56h, 57h                    ; 0x1800
        DB 8bh, 5eh, 06h, 03h, 0dbh, 81h, 0a7h, 0feh, 43h, 0ffh, 0fdh, 0b4h, 42h, 8ah, 46h, 0ch                    ; 0x1810
        DB 8bh, 5eh, 06h, 8bh, 4eh, 0ah, 8bh, 56h, 08h, 0cdh, 21h, 72h, 02h, 0ebh, 05h, 50h                    ; 0x1820
        DB 0e8h, 6dh, 0ffh, 99h, 5fh, 5eh, 5dh, 4dh, 0cbh, 00h, 55h, 8bh, 0ech, 83h, 0ech, 2ah                    ; 0x1830
        DB 56h, 57h, 0c7h, 46h, 0fch, 00h, 00h, 0c7h, 46h, 0fah, 00h, 00h, 0ebh, 1bh, 0c4h, 7eh                    ; 0x1840
        DB 10h, 0f6h, 46h, 0ffh, 20h, 74h, 08h, 26h, 0c4h, 3dh, 83h, 46h, 10h, 04h, 0c3h, 26h                    ; 0x1850
        DB 8bh, 3dh, 1eh, 07h, 83h, 46h, 10h, 02h, 0c3h, 06h, 0fch, 8bh, 76h, 0ch, 8eh, 46h                    ; 0x1860
        DB 0eh, 26h, 0ach, 0ah, 0c0h, 74h, 70h, 3ch, 25h, 74h, 6fh, 98h, 97h, 0ffh, 46h, 0fah                    ; 0x1870
        DB 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 56h, 04h, 83h, 0c4h, 04h, 0bh, 0c0h, 7ch, 2bh                    ; 0x1880
        DB 98h, 0bh, 0ffh, 78h, 3bh, 80h, 0bdh, 0c2h, 44h, 01h, 75h, 34h, 93h, 0ah, 0dbh, 78h                    ; 0x1890
        DB 1dh, 80h, 0bfh, 0c2h, 44h, 01h, 75h, 16h, 0ffh, 46h, 0fah, 0ffh, 76h, 0ah, 0ffh, 76h                    ; 0x18a0
        DB 08h, 0ffh, 56h, 04h, 83h, 0c4h, 04h, 0bh, 0c0h, 7fh, 0e1h, 0e9h, 9fh, 03h, 0ffh, 76h                    ; 0x18b0
        DB 0ah, 0ffh, 76h, 08h, 53h, 0ffh, 56h, 06h, 83h, 0c4h, 06h, 0ffh, 4eh, 0fah, 0ebh, 9eh                    ; 0x18c0
        DB 3bh, 0c7h, 74h, 9ah, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 50h, 0ffh, 56h, 06h, 83h, 0c4h                    ; 0x18d0
        DB 06h, 0ffh, 4eh, 0fah, 0e9h, 8ch, 03h, 0e9h, 89h, 03h, 0c7h, 46h, 0f6h, 0ffh, 0ffh, 8eh                    ; 0x18e0
        DB 46h, 0eh, 0c6h, 46h, 0ffh, 20h, 26h, 0ach, 98h, 89h, 76h, 0ch, 97h, 0bh, 0ffh, 7ch                    ; 0x18f0
        DB 19h, 8ah, 9dh, 0c2h, 44h, 32h, 0ffh, 83h, 0fbh, 15h, 76h, 03h, 0e9h, 4eh, 03h, 03h                    ; 0x1900
        DB 0dbh, 2eh, 0ffh, 0a7h, 0eh, 1dh, 97h, 0e9h, 61h, 0ffh, 0e9h, 56h, 03h, 80h, 4eh, 0ffh                    ; 0x1910
        DB 01h, 0ebh, 0d3h, 83h, 0efh, 30h, 87h, 7eh, 0f6h, 0bh, 0ffh, 7ch, 0c9h, 0b8h, 0ah, 00h                    ; 0x1920
        DB 0f7h, 0e7h, 01h, 46h, 0f6h, 0ebh, 0bfh, 80h, 4eh, 0ffh, 08h, 0ebh, 0b9h, 80h, 4eh, 0ffh                    ; 0x1930
        DB 04h, 0ebh, 0b3h, 80h, 4eh, 0ffh, 02h, 0ebh, 0adh, 80h, 66h, 0ffh, 0dfh, 0ebh, 0a7h, 80h                    ; 0x1940
        DB 4eh, 0ffh, 20h, 0ebh, 0a1h, 8bh, 46h, 0fah, 2bh, 0d2h, 0f6h, 46h, 0ffh, 01h, 74h, 56h                    ; 0x1950
        DB 0e9h, 08h, 0ffh, 0beh, 08h, 00h, 0ebh, 0ch, 0beh, 0ah, 00h, 0ebh, 07h, 0beh, 10h, 00h                    ; 0x1960
        DB 0ebh, 02h, 33h, 0f6h, 0f7h, 0c7h, 20h, 00h, 75h, 09h, 83h, 0ffh, 58h, 74h, 04h, 80h                    ; 0x1970
        DB 4eh, 0ffh, 04h, 16h, 8dh, 46h, 0f8h, 50h, 16h, 8dh, 46h, 0fah, 50h, 8bh, 46h, 0f6h                    ; 0x1980
        DB 25h, 0ffh, 7fh, 50h, 56h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 76h, 06h, 0ffh, 76h                    ; 0x1990
        DB 04h, 0e8h, 73h, 1ah, 83h, 0c4h, 14h, 83h, 7eh, 0f8h, 00h, 7eh, 18h, 0f6h, 46h, 0ffh                    ; 0x19a0
        DB 01h, 75h, 0fh, 0ffh, 46h, 0fch, 0e8h, 95h, 0feh, 0abh, 0f6h, 46h, 0ffh, 04h, 74h, 02h                    ; 0x19b0
        DB 92h, 0abh, 0e9h, 0a6h, 0feh, 7ch, 03h, 0e9h, 0a9h, 02h, 0e9h, 90h, 02h, 0e8h, 00h, 00h                    ; 0x19c0
        DB 0e9h, 0a7h, 02h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 50h, 0ffh, 56h, 06h, 83h, 0c4h, 06h                    ; 0x19d0
        DB 0ffh, 4eh, 0fah, 81h, 66h, 0f6h, 0ffh, 7fh, 0e8h, 00h, 00h, 0e9h, 0b7h, 02h, 52h, 3ch                    ; 0x19e0
        DB 3ah, 74h, 19h, 0bh, 0c0h, 7eh, 10h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 50h, 0ffh, 56h                    ; 0x19f0
        DB 06h, 83h, 0c4h, 06h, 0ffh, 4eh, 0fah, 5ah, 8ch, 0dbh, 0ebh, 1fh, 0e8h, 00h, 00h, 0e9h                    ; 0x1a00
        DB 93h, 02h, 5bh, 0bh, 0c0h, 7eh, 14h, 52h, 53h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 50h                    ; 0x1a10
        DB 0ffh, 56h, 06h, 83h, 0c4h, 06h, 0ffh, 4eh, 0fah, 5bh, 5ah, 0f6h, 46h, 0ffh, 01h, 75h                    ; 0x1a20
        DB 10h, 0e8h, 1ah, 0feh, 0ffh, 46h, 0fch, 92h, 0abh, 0f6h, 46h, 0ffh, 20h, 74h, 02h, 93h                    ; 0x1a30
        DB 0abh, 0e9h, 27h, 0feh, 0e9h, 16h, 02h, 16h, 8dh, 46h, 0f8h, 50h, 16h, 8dh, 46h, 0fah                    ; 0x1a40
        DB 50h, 0b8h, 0ffh, 7fh, 23h, 46h, 0f6h, 50h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 76h                    ; 0x1a50
        DB 06h, 0ffh, 76h, 04h, 0e8h, 71h, 1ch, 83h, 0c4h, 12h, 83h, 7eh, 0f8h, 00h, 7eh, 41h                    ; 0x1a60
        DB 8ah, 46h, 0ffh, 98h, 0a8h, 01h, 75h, 33h, 0e8h, 0d3h, 0fdh, 0ffh, 46h, 0fch, 0f6h, 46h                    ; 0x1a70
        DB 0ffh, 04h, 74h, 05h, 0b8h, 04h, 00h, 0ebh, 0dh, 0f6h, 46h, 0ffh, 08h, 74h, 05h, 0b8h                    ; 0x1a80
        DB 08h, 00h, 0ebh, 02h, 33h, 0c0h, 50h, 0f6h, 46h, 0ffh, 20h, 74h, 03h, 06h, 0ebh, 01h                    ; 0x1a90
        DB 1eh, 57h, 0e8h, 37h, 1ch, 83h, 0c4h, 06h, 0e9h, 0c0h, 0fdh, 0e8h, 32h, 1ch, 0e9h, 0bah                    ; 0x1aa0
        DB 0fdh, 0e8h, 2ch, 1ch, 7ch, 8eh, 0e9h, 0bah, 01h, 0e8h, 00h, 00h, 0e9h, 0bbh, 01h, 0f6h                    ; 0x1ab0
        DB 46h, 0ffh, 01h, 75h, 06h, 0e8h, 86h, 0fdh, 0ffh, 46h, 0fch, 81h, 66h, 0f6h, 0ffh, 7fh                    ; 0x1ac0
        DB 74h, 2eh, 0f6h, 46h, 0ffh, 01h, 75h, 01h, 0aah, 0ffh, 46h, 0fah, 06h, 0ffh, 76h, 0ah                    ; 0x1ad0
        DB 0ffh, 76h, 08h, 0ffh, 56h, 04h, 83h, 0c4h, 04h, 07h, 0bh, 0c0h, 7eh, 12h, 0ah, 0c0h                    ; 0x1ae0
        DB 78h, 09h, 93h, 80h, 0bfh, 0c2h, 44h, 01h, 93h, 7eh, 05h, 0ffh, 4eh, 0f6h, 7fh, 0d2h                    ; 0x1af0
        DB 06h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 50h, 0ffh, 56h, 06h, 83h, 0c4h, 06h, 07h, 0ffh                    ; 0x1b00
        DB 4eh, 0fah, 0f6h, 46h, 0ffh, 01h, 75h, 03h, 0b0h, 00h, 0aah, 0e9h, 4dh, 0fdh, 0f6h, 46h                    ; 0x1b10
        DB 0ffh, 01h, 75h, 03h, 0e8h, 27h, 0fdh, 8bh, 76h, 0f6h, 0bh, 0f6h, 7dh, 03h, 0beh, 01h                    ; 0x1b20
        DB 00h, 74h, 1fh, 0ffh, 46h, 0fah, 06h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 56h, 04h                    ; 0x1b30
        DB 83h, 0c4h, 04h, 07h, 0bh, 0c0h, 7ch, 16h, 0f6h, 46h, 0ffh, 01h, 75h, 01h, 0aah, 4eh                    ; 0x1b40
        DB 7fh, 0e1h, 0f6h, 46h, 0ffh, 01h, 75h, 03h, 0ffh, 46h, 0fch, 0e9h, 0dh, 0fdh, 0e9h, 0fch                    ; 0x1b50
        DB 00h, 06h, 2bh, 0c0h, 0fch, 16h, 07h, 8dh, 7eh, 0d6h, 0b9h, 10h, 00h, 0f3h, 0abh, 07h                    ; 0x1b60
        DB 26h, 0ach, 80h, 66h, 0ffh, 0efh, 3ch, 5eh, 75h, 06h, 80h, 4eh, 0ffh, 10h, 26h, 0ach                    ; 0x1b70
        DB 0b4h, 00h, 8ah, 0d0h, 8bh, 0f8h, 0b1h, 03h, 0d3h, 0efh, 0b9h, 07h, 01h, 22h, 0cah, 0d2h                    ; 0x1b80
        DB 0e5h, 08h, 6bh, 0d6h, 26h, 0ach, 3ch, 00h, 74h, 29h, 3ch, 5dh, 74h, 28h, 3ch, 2dh                    ; 0x1b90
        DB 75h, 0e0h, 26h, 3ah, 14h, 77h, 0dbh, 26h, 80h, 3ch, 5dh, 74h, 0d5h, 26h, 0ach, 2ah                    ; 0x1ba0
        DB 0c2h, 74h, 0e1h, 02h, 0d0h, 0d0h, 0c5h, 83h, 0d7h, 00h, 08h, 6bh, 0d6h, 0feh, 0c8h, 75h                    ; 0x1bb0
        DB 0f4h, 0ebh, 0d1h, 0e9h, 0adh, 00h, 89h, 76h, 0ch, 81h, 66h, 0f6h, 0ffh, 7fh, 8bh, 76h                    ; 0x1bc0
        DB 0f6h, 0f6h, 46h, 0ffh, 01h, 75h, 03h, 0e8h, 74h, 0fch, 4eh, 7ch, 59h, 0ffh, 46h, 0fah                    ; 0x1bd0
        DB 06h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 56h, 04h, 83h, 0c4h, 04h, 07h, 0bh, 0c0h                    ; 0x1be0
        DB 7ch, 59h, 96h, 8bh, 0deh, 0b1h, 03h, 0d3h, 0eeh, 0b9h, 07h, 01h, 22h, 0cbh, 0d2h, 0e5h                    ; 0x1bf0
        DB 84h, 6ah, 0d6h, 96h, 93h, 74h, 08h, 0f6h, 46h, 0ffh, 10h, 74h, 08h, 0ebh, 0fh, 0f6h                    ; 0x1c00
        DB 46h, 0ffh, 10h, 74h, 09h, 0f6h, 46h, 0ffh, 01h, 75h, 0bfh, 0aah, 0ebh, 0bch, 06h, 0ffh                    ; 0x1c10
        DB 76h, 0ah, 0ffh, 76h, 08h, 50h, 0ffh, 56h, 06h, 83h, 0c4h, 06h, 07h, 0ffh, 4eh, 0fah                    ; 0x1c20
        DB 46h, 3bh, 76h, 0f6h, 7dh, 09h, 0f6h, 46h, 0ffh, 01h, 75h, 0ch, 0ffh, 46h, 0fch, 0f6h                    ; 0x1c30
        DB 46h, 0ffh, 01h, 75h, 03h, 0b0h, 00h, 0aah, 0e9h, 20h, 0fch, 46h, 3bh, 76h, 0f6h, 7dh                    ; 0x1c40
        DB 0ch, 0f6h, 46h, 0ffh, 01h, 75h, 06h, 0b0h, 00h, 0aah, 0ffh, 46h, 0fch, 0ffh, 76h, 0ah                    ; 0x1c50
        DB 0ffh, 76h, 08h, 6ah, 0ffh, 0ffh, 56h, 06h, 83h, 0c4h, 06h, 83h, 7eh, 0fch, 01h, 83h                    ; 0x1c60
        DB 5eh, 0fch, 00h, 07h, 8bh, 46h, 0fch, 0e9h, 90h, 00h, 0ffh, 46h, 0fah, 0ffh, 76h, 0ah                    ; 0x1c70
        DB 0ffh, 76h, 08h, 0ffh, 56h, 04h, 83h, 0c4h, 04h, 0bh, 0c0h, 7eh, 13h, 0ah, 0c0h, 78h                    ; 0x1c80
        DB 09h, 93h, 80h, 0bfh, 0c2h, 44h, 01h, 93h, 74h, 0e0h, 59h, 83h, 0c1h, 03h, 0ffh, 0e1h                    ; 0x1c90
        DB 74h, 0f8h, 59h, 0ebh, 0b8h, 2bh, 0d2h, 0b9h, 04h, 00h, 0ffh, 4eh, 0f6h, 7ch, 4ah, 52h                    ; 0x1ca0
        DB 51h, 0ffh, 46h, 0fah, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 56h, 04h, 83h, 0c4h, 04h                    ; 0x1cb0
        DB 59h, 5ah, 0bh, 0c0h, 7eh, 35h, 0feh, 0c9h, 7ch, 31h, 8ah, 0e8h, 80h, 0edh, 30h, 72h                    ; 0x1cc0
        DB 2ah, 80h, 0fdh, 0ah, 72h, 17h, 80h, 0edh, 11h, 72h, 20h, 80h, 0fdh, 06h, 72h, 0ah                    ; 0x1cd0
        DB 80h, 0edh, 20h, 72h, 16h, 80h, 0fdh, 06h, 73h, 11h, 80h, 0c5h, 0ah, 0d1h, 0e2h, 0d1h                    ; 0x1ce0
        DB 0e2h, 0d1h, 0e2h, 0d1h, 0e2h, 02h, 0d5h, 0ebh, 0b1h, 2bh, 0c0h, 80h, 0f9h, 04h, 74h, 06h                    ; 0x1cf0
        DB 59h, 83h, 0c1h, 03h, 0ffh, 0e1h, 59h, 0e9h, 53h, 0ffh, 5fh, 5eh, 0c9h, 0c3h, 73h, 1ch                    ; 0x1d00
        DB 73h, 1ch, 73h, 1ch, 16h, 19h, 1dh, 19h, 23h, 19h, 1eh, 1bh, 68h, 19h, 68h, 19h                    ; 0x1d10
        DB 72h, 19h, 47h, 1ah, 37h, 19h, 43h, 19h, 3dh, 19h, 63h, 19h, 0b9h, 1ah, 61h, 1bh                    ; 0x1d20
        DB 55h, 19h, 6dh, 19h, 0cdh, 19h, 49h, 19h, 4fh, 19h, 8ah, 0c6h, 0e8h, 02h, 00h, 8ah                    ; 0x1d30
        DB 0c2h, 0d4h, 10h, 86h, 0e0h, 0e8h, 02h, 00h, 86h, 0e0h, 04h, 90h, 27h, 14h, 40h, 27h                    ; 0x1d40
        DB 0aah, 0c3h, 55h, 8bh, 0ech, 81h, 0ech, 96h, 00h, 56h, 57h, 0c7h, 46h, 0eeh, 00h, 00h                    ; 0x1d50
        DB 0c7h, 46h, 0ech, 50h, 00h, 0c7h, 46h, 0eah, 00h, 00h, 0ebh, 4ah, 57h, 0b9h, 0ffh, 0ffh                    ; 0x1d60
        DB 32h, 0c0h, 0f2h, 0aeh, 0f7h, 0d1h, 49h, 5fh, 0c3h, 36h, 88h, 05h, 47h, 0feh, 4eh, 0ech                    ; 0x1d70
        DB 75h, 33h, 53h, 51h, 52h, 06h, 8dh, 86h, 6ah, 0ffh, 2bh, 0f8h, 16h, 8dh, 86h, 6ah                    ; 0x1d80
        DB 0ffh, 50h, 57h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 0ffh, 56h, 0eh, 0bh, 0c0h, 75h, 05h                    ; 0x1d90
        DB 0c7h, 46h, 0eah, 01h, 00h, 0c7h, 46h, 0ech, 50h, 00h, 01h, 7eh, 0eeh, 8dh, 0beh, 6ah                    ; 0x1da0
        DB 0ffh, 07h, 5ah, 59h, 5bh, 0c3h, 06h, 0fch, 8dh, 0beh, 6ah, 0ffh, 89h, 7eh, 0fch, 8bh                    ; 0x1db0
        DB 7eh, 0fch, 0c4h, 76h, 06h, 26h, 0ach, 0ah, 0c0h, 74h, 12h, 3ch, 25h, 74h, 11h, 36h                    ; 0x1dc0
        DB 88h, 05h, 47h, 0feh, 4eh, 0ech, 7fh, 0edh, 0e8h, 0a7h, 0ffh, 0ebh, 0e8h, 0e9h, 0e5h, 03h                    ; 0x1dd0
        DB 89h, 76h, 0f0h, 26h, 0ach, 3ch, 25h, 74h, 0e6h, 89h, 7eh, 0fch, 33h, 0c9h, 89h, 4eh                    ; 0x1de0
        DB 0f2h, 0c7h, 46h, 0feh, 20h, 00h, 88h, 4eh, 0f5h, 0c7h, 46h, 0f8h, 0ffh, 0ffh, 0c7h, 46h                    ; 0x1df0
        DB 0f6h, 0ffh, 0ffh, 0ebh, 02h, 26h, 0ach, 32h, 0e4h, 8bh, 0d0h, 8bh, 0d8h, 80h, 0ebh, 20h                    ; 0x1e00
        DB 80h, 0fbh, 60h, 73h, 13h, 8ah, 9fh, 49h, 45h, 83h, 0fbh, 17h, 76h, 03h, 0e9h, 90h                    ; 0x1e10
        DB 03h, 03h, 0dbh, 2eh, 0ffh, 0a7h, 0e3h, 21h, 0e9h, 86h, 03h, 80h, 0fdh, 00h, 77h, 0f8h                    ; 0x1e20
        DB 83h, 4eh, 0feh, 01h, 0ebh, 0cfh, 80h, 0fdh, 00h, 77h, 0edh, 83h, 4eh, 0feh, 02h, 0ebh                    ; 0x1e30
        DB 0c4h, 80h, 0fdh, 00h, 77h, 0e2h, 80h, 7eh, 0f5h, 2bh, 74h, 03h, 88h, 56h, 0f5h, 0ebh                    ; 0x1e40
        DB 0b4h, 83h, 66h, 0feh, 0dfh, 0ebh, 04h, 83h, 4eh, 0feh, 20h, 0b5h, 05h, 0ebh, 0a6h, 80h                    ; 0x1e50
        DB 0fdh, 00h, 77h, 4dh, 0f7h, 46h, 0feh, 02h, 00h, 75h, 29h, 83h, 4eh, 0feh, 08h, 0b5h                    ; 0x1e60
        DB 01h, 0ebh, 92h, 0e9h, 3bh, 03h, 8bh, 7eh, 04h, 36h, 8bh, 05h, 83h, 46h, 04h, 02h                    ; 0x1e70
        DB 80h, 0fdh, 02h, 73h, 12h, 0bh, 0c0h, 79h, 06h, 0f7h, 0d8h, 83h, 4eh, 0feh, 02h, 89h                    ; 0x1e80
        DB 46h, 0f8h, 0b5h, 03h, 0e9h, 6eh, 0ffh, 80h, 0fdh, 04h, 75h, 0d7h, 89h, 46h, 0f6h, 0feh                    ; 0x1e90
        DB 0c5h, 0e9h, 61h, 0ffh, 80h, 0fdh, 04h, 73h, 0cah, 0b5h, 04h, 0ffh, 46h, 0f6h, 0e9h, 54h                    ; 0x1ea0
        DB 0ffh, 92h, 2ch, 30h, 98h, 80h, 0fdh, 02h, 77h, 19h, 0b5h, 02h, 87h, 46h, 0f8h, 0bh                    ; 0x1eb0
        DB 0c0h, 7ch, 0d1h, 0d1h, 0e0h, 8bh, 0d0h, 0d1h, 0e0h, 0d1h, 0e0h, 03h, 0c2h, 01h, 46h, 0f8h                    ; 0x1ec0
        DB 0e9h, 32h, 0ffh, 80h, 0fdh, 04h, 75h, 9bh, 87h, 46h, 0f6h, 0bh, 0c0h, 74h, 0b5h, 0d1h                    ; 0x1ed0
        DB 0e0h, 8bh, 0d0h, 0d1h, 0e0h, 0d1h, 0e0h, 03h, 0c2h, 01h, 46h, 0f6h, 0e9h, 16h, 0ffh, 83h                    ; 0x1ee0
        DB 4eh, 0feh, 10h, 0e9h, 65h, 0ffh, 81h, 4eh, 0feh, 00h, 01h, 83h, 66h, 0feh, 0efh, 0e9h                    ; 0x1ef0
        DB 59h, 0ffh, 0b7h, 08h, 0ebh, 0ah, 0b7h, 0ah, 0ebh, 06h, 0b7h, 10h, 0b3h, 0e9h, 02h, 0dah                    ; 0x1f00
        DB 0c6h, 46h, 0f5h, 00h, 88h, 56h, 0fbh, 33h, 0d2h, 88h, 56h, 0fah, 8bh, 7eh, 04h, 36h                    ; 0x1f10
        DB 8bh, 05h, 0ebh, 10h, 0b7h, 0ah, 0c6h, 46h, 0fah, 01h, 88h, 56h, 0fbh, 8bh, 7eh, 04h                    ; 0x1f20
        DB 36h, 8bh, 05h, 99h, 47h, 47h, 89h, 76h, 06h, 0f7h, 46h, 0feh, 10h, 00h, 74h, 05h                    ; 0x1f30
        DB 36h, 8bh, 15h, 47h, 47h, 89h, 7eh, 04h, 8dh, 7eh, 0bbh, 0bh, 0c0h, 75h, 12h, 0bh                    ; 0x1f40
        DB 0d2h, 75h, 0eh, 83h, 7eh, 0f6h, 00h, 75h, 0ch, 36h, 0c6h, 05h, 00h, 8bh, 0c7h, 0ebh                    ; 0x1f50
        DB 14h, 83h, 4eh, 0feh, 04h, 52h, 50h, 16h, 57h, 8ah, 0c7h, 98h, 50h, 8ah, 46h, 0fah                    ; 0x1f60
        DB 50h, 53h, 0e8h, 0d3h, 13h, 16h, 07h, 8bh, 56h, 0f6h, 0bh, 0d2h, 7dh, 03h, 0e9h, 0f4h                    ; 0x1f70
        DB 00h, 0e9h, 0ffh, 00h, 88h, 56h, 0fbh, 89h, 76h, 06h, 8dh, 7eh, 0bah, 8bh, 5eh, 04h                    ; 0x1f80
        DB 36h, 0ffh, 37h, 43h, 43h, 89h, 5eh, 04h, 0f7h, 46h, 0feh, 20h, 00h, 74h, 10h, 36h                    ; 0x1f90
        DB 8bh, 17h, 43h, 43h, 89h, 5eh, 04h, 16h, 07h, 0e8h, 8eh, 0fdh, 0b0h, 3ah, 0aah, 16h                    ; 0x1fa0
        DB 07h, 5ah, 0e8h, 85h, 0fdh, 36h, 0c6h, 05h, 00h, 0c6h, 46h, 0fah, 00h, 83h, 66h, 0feh                    ; 0x1fb0
        DB 0fbh, 8dh, 4eh, 0bah, 2bh, 0f9h, 87h, 0cfh, 8bh, 56h, 0f6h, 3bh, 0d1h, 7fh, 02h, 8bh                    ; 0x1fc0
        DB 0d1h, 0e9h, 0a1h, 00h, 89h, 76h, 06h, 88h, 56h, 0fbh, 8bh, 7eh, 04h, 36h, 8bh, 05h                    ; 0x1fd0
        DB 83h, 46h, 04h, 02h, 16h, 07h, 8dh, 7eh, 0bbh, 32h, 0e4h, 36h, 89h, 05h, 0b9h, 01h                    ; 0x1fe0
        DB 00h, 0e9h, 0c4h, 00h, 89h, 76h, 06h, 88h, 56h, 0fbh, 8bh, 7eh, 04h, 0f7h, 46h, 0feh                    ; 0x1ff0
        DB 20h, 00h, 75h, 0dh, 36h, 8bh, 3dh, 83h, 46h, 04h, 02h, 1eh, 07h, 0bh, 0ffh, 0ebh                    ; 0x2000
        DB 0bh, 36h, 0c4h, 3dh, 83h, 46h, 04h, 04h, 8ch, 0c0h, 0bh, 0c7h, 75h, 05h, 1eh, 07h                    ; 0x2010
        DB 0bfh, 42h, 45h, 0e8h, 46h, 0fdh, 3bh, 4eh, 0f6h, 76h, 03h, 8bh, 4eh, 0f6h, 0e9h, 87h                    ; 0x2020
        DB 00h, 89h, 76h, 06h, 88h, 56h, 0fbh, 8bh, 7eh, 04h, 8bh, 4eh, 0f6h, 0bh, 0c9h, 7dh                    ; 0x2030
        DB 03h, 0b9h, 06h, 00h, 16h, 57h, 51h, 16h, 8dh, 5eh, 0bbh, 53h, 52h, 0b8h, 01h, 00h                    ; 0x2040
        DB 23h, 46h, 0feh, 50h, 8bh, 46h, 0feh, 0a9h, 00h, 01h, 74h, 09h, 0b8h, 08h, 00h, 83h                    ; 0x2050
        DB 46h, 04h, 0ah, 0ebh, 07h, 83h, 46h, 04h, 08h, 0b8h, 06h, 00h, 50h, 0e8h, 64h, 16h                    ; 0x2060
        DB 16h, 07h, 8dh, 7eh, 0bbh, 0f7h, 46h, 0feh, 08h, 00h, 74h, 18h, 8bh, 56h, 0f8h, 0bh                    ; 0x2070
        DB 0d2h, 7eh, 11h, 0e8h, 0e6h, 0fch, 26h, 80h, 3dh, 2dh, 75h, 01h, 49h, 2bh, 0d1h, 7eh                    ; 0x2080
        DB 03h, 89h, 56h, 0f2h, 26h, 80h, 3dh, 2dh, 74h, 0bh, 8ah, 46h, 0f5h, 0ah, 0c0h, 74h                    ; 0x2090
        DB 14h, 4fh, 26h, 88h, 05h, 83h, 7eh, 0f2h, 00h, 7eh, 0ah, 8bh, 4eh, 0f6h, 0bh, 0c9h                    ; 0x20a0
        DB 7dh, 03h, 0ffh, 4eh, 0f2h, 0e8h, 0b4h, 0fch, 8bh, 0f7h, 8bh, 7eh, 0fch, 8bh, 5eh, 0f8h                    ; 0x20b0
        DB 0b8h, 05h, 00h, 23h, 46h, 0feh, 3dh, 05h, 00h, 75h, 13h, 8ah, 66h, 0fbh, 80h, 0fch                    ; 0x20c0
        DB 6fh, 75h, 0dh, 83h, 7eh, 0f2h, 00h, 7fh, 05h, 0c7h, 46h, 0f2h, 01h, 00h, 0ebh, 1bh                    ; 0x20d0
        DB 80h, 0fch, 78h, 74h, 05h, 80h, 0fch, 58h, 75h, 11h, 83h, 4eh, 0feh, 40h, 4bh, 4bh                    ; 0x20e0
        DB 83h, 6eh, 0f2h, 02h, 7dh, 05h, 0c7h, 46h, 0f2h, 00h, 00h, 03h, 4eh, 0f2h, 0f7h, 46h                    ; 0x20f0
        DB 0feh, 02h, 00h, 75h, 0ch, 0ebh, 06h, 0b0h, 20h, 0e8h, 6dh, 0fch, 4bh, 3bh, 0d9h, 7fh                    ; 0x2100
        DB 0f6h, 0f7h, 46h, 0feh, 40h, 00h, 74h, 0bh, 0b0h, 30h, 0e8h, 5ch, 0fch, 8ah, 46h, 0fbh                    ; 0x2110
        DB 0e8h, 56h, 0fch, 8bh, 56h, 0f2h, 0bh, 0d2h, 7eh, 27h, 2bh, 0cah, 2bh, 0dah, 26h, 8ah                    ; 0x2120
        DB 04h, 3ch, 2dh, 74h, 08h, 3ch, 20h, 74h, 04h, 3ch, 2bh, 75h, 07h, 26h, 0ach, 0e8h                    ; 0x2130
        DB 37h, 0fch, 49h, 4bh, 87h, 0cah, 0e3h, 07h, 0b0h, 30h, 0e8h, 2ch, 0fch, 0e2h, 0f9h, 87h                    ; 0x2140
        DB 0cah, 0e3h, 12h, 2bh, 0d9h, 26h, 0ach, 36h, 88h, 05h, 47h, 0feh, 4eh, 0ech, 7fh, 03h                    ; 0x2150
        DB 0e8h, 1fh, 0fch, 0e2h, 0f0h, 0bh, 0dbh, 7eh, 09h, 8bh, 0cbh, 0b0h, 20h, 0e8h, 09h, 0fch                    ; 0x2160
        DB 0e2h, 0f9h, 0e9h, 4dh, 0fch, 89h, 76h, 06h, 8bh, 7eh, 04h, 0f7h, 46h, 0feh, 20h, 00h                    ; 0x2170
        DB 75h, 0bh, 36h, 8bh, 3dh, 83h, 46h, 04h, 02h, 1eh, 07h, 0ebh, 07h, 36h, 0c4h, 3dh                    ; 0x2180
        DB 83h, 46h, 04h, 04h, 0b8h, 50h, 00h, 2ah, 46h, 0ech, 03h, 46h, 0eeh, 26h, 89h, 05h                    ; 0x2190
        DB 0f7h, 46h, 0feh, 10h, 00h, 74h, 07h, 47h, 47h, 26h, 0c7h, 05h, 00h, 00h, 0e9h, 0eh                    ; 0x21a0
        DB 0fch, 8bh, 76h, 0f0h, 8eh, 46h, 08h, 8bh, 7eh, 0fch, 0b0h, 25h, 0e8h, 0bah, 0fbh, 26h                    ; 0x21b0
        DB 0ach, 0ah, 0c0h, 75h, 0f7h, 80h, 7eh, 0ech, 50h, 7dh, 03h, 0e8h, 0b4h, 0fbh, 07h, 83h                    ; 0x21c0
        DB 7eh, 0eah, 00h, 74h, 05h, 0b8h, 0ffh, 0ffh, 0ebh, 03h, 8bh, 46h, 0eeh, 5fh, 5eh, 0c9h                    ; 0x21d0
        DB 0c2h, 0ch, 00h, 41h, 1eh, 2bh, 1eh, 76h, 1eh, 36h, 1eh, 0a4h, 1eh, 0b1h, 1eh, 0efh                    ; 0x21e0
        DB 1eh, 0f6h, 1eh, 0fbh, 1eh, 5fh, 1eh, 24h, 1fh, 02h, 1fh, 06h, 1fh, 0ah, 1fh, 84h                    ; 0x21f0
        DB 1fh, 31h, 20h, 0d4h, 1fh, 0f4h, 1fh, 75h, 21h, 0b1h, 21h, 0b1h, 21h, 0b1h, 21h, 51h                    ; 0x2200
        DB 1eh, 57h, 1eh, 00h, 45h, 55h, 8bh, 0ech, 83h, 0ech, 02h, 56h, 57h, 8bh, 46h, 06h                    ; 0x2210
        DB 0bh, 46h, 08h, 75h, 08h, 90h, 0eh, 0e8h, 18h, 01h, 0e9h, 0b9h, 00h, 0c4h, 5eh, 06h                    ; 0x2220
        DB 26h, 8bh, 47h, 12h, 3bh, 46h, 06h, 74h, 03h, 0e9h, 0a5h, 00h, 0c4h, 5eh, 06h, 26h                    ; 0x2230
        DB 83h, 3fh, 00h, 7ch, 51h, 26h, 0f6h, 47h, 02h, 08h, 75h, 1bh, 26h, 8bh, 57h, 0eh                    ; 0x2240
        DB 8bh, 46h, 06h, 05h, 05h, 00h, 3bh, 56h, 08h, 74h, 03h, 0e9h, 88h, 00h, 26h, 39h                    ; 0x2250
        DB 47h, 0ch, 74h, 03h, 0e9h, 7fh, 00h, 0c4h, 5eh, 06h, 26h, 0c7h, 07h, 00h, 00h, 26h                    ; 0x2260
        DB 8bh, 57h, 0eh, 8bh, 46h, 06h, 05h, 05h, 00h, 3bh, 56h, 08h, 75h, 68h, 26h, 39h                    ; 0x2270
        DB 47h, 0ch, 75h, 62h, 26h, 8bh, 57h, 0ah, 26h, 8bh, 47h, 08h, 26h, 89h, 57h, 0eh                    ; 0x2280
        DB 26h, 89h, 47h, 0ch, 0ebh, 50h, 0c4h, 5eh, 06h, 26h, 8bh, 47h, 06h, 26h, 03h, 07h                    ; 0x2290
        DB 40h, 89h, 46h, 0feh, 26h, 29h, 07h, 0ffh, 76h, 0feh, 8bh, 5eh, 06h, 26h, 8bh, 57h                    ; 0x22a0
        DB 0ah, 26h, 8bh, 47h, 08h, 26h, 89h, 57h, 0eh, 26h, 89h, 47h, 0ch, 52h, 50h, 26h                    ; 0x22b0
        DB 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 0eah, 09h, 83h, 0c4h, 08h, 3bh, 46h, 0feh                    ; 0x22c0
        DB 74h, 14h, 0c4h, 5eh, 06h, 26h, 0f6h, 47h, 03h, 02h, 75h, 0ah, 26h, 83h, 4fh, 02h                    ; 0x22d0
        DB 10h,0b8h,0ffh,0ffh,0ebh,02h,33h,0c0h,5fh,5eh,0c9h,4dh,0cbh,00h
@Op1_22ee$qnv:
        DB 45h,55h
        DB 8bh, 0ech, 83h, 0ech, 08h, 56h, 57h, 0c7h, 46h, 0f8h, 00h, 00h, 0a1h, 0fch, 43h, 89h                    ; 0x22f0
        DB 46h, 0fah, 8ch, 5eh, 0feh, 0c7h, 46h, 0fch, 14h, 40h, 0ebh, 23h, 0c4h, 5eh, 0fch, 26h                    ; 0x2300
        DB 0f6h, 47h, 02h, 03h, 74h, 15h, 26h, 83h, 3fh, 00h, 74h, 0fh, 0ffh, 76h, 0feh, 53h                    ; 0x2310
        DB 90h, 0eh, 0e8h, 0efh, 0feh, 83h, 0c4h, 04h, 0ffh, 46h, 0f8h, 83h, 46h, 0fch, 14h, 8bh                    ; 0x2320
        DB 46h, 0fah, 0ffh, 4eh, 0fah, 0bh, 0c0h, 75h, 0d3h, 8bh, 46h, 0f8h, 5fh, 5eh, 0c9h, 4dh                    ; 0x2330
        DB 0cbh, 00h, 45h, 55h, 8bh, 0ech, 83h, 0ech, 0ah, 56h, 57h, 0c7h, 46h, 0f8h, 00h, 00h                    ; 0x2340
        DB 0a1h, 0fch, 43h, 89h, 46h, 0fah, 8ch, 5eh, 0feh, 0c7h, 46h, 0fch, 14h, 40h, 0ebh, 58h                    ; 0x2350
        DB 0c4h, 5eh, 0fch, 26h, 83h, 3fh, 00h, 7dh, 4bh, 26h, 8bh, 47h, 06h, 26h, 03h, 07h                    ; 0x2360
        DB 40h, 89h, 46h, 0f6h, 26h, 29h, 07h, 0ffh, 76h, 0f6h, 8bh, 5eh, 0fch, 26h, 8bh, 57h                    ; 0x2370
        DB 0ah, 26h, 8bh, 47h, 08h, 26h, 89h, 57h, 0eh, 26h, 89h, 47h, 0ch, 52h, 50h, 26h                    ; 0x2380
        DB 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 1ah, 09h, 83h, 0c4h, 08h, 3bh, 46h, 0f6h                    ; 0x2390
        DB 74h, 0fh, 0c4h, 5eh, 0fch, 26h, 0f6h, 47h, 03h, 02h, 75h, 05h, 26h, 83h, 4fh, 02h                    ; 0x23a0
        DB 10h, 0ffh, 46h, 0f8h, 83h, 46h, 0fch, 14h, 8bh, 46h, 0fah, 0ffh, 4eh, 0fah, 0bh, 0c0h                    ; 0x23b0
        DB 75h, 9eh, 8bh, 46h, 0f8h, 5fh, 5eh, 0c9h, 4dh, 0cbh, 45h, 55h, 8bh, 0ech, 83h, 0ech                    ; 0x23c0
        DB 02h, 56h, 57h, 8bh, 46h, 06h, 0bh, 46h, 08h, 74h, 15h, 0ffh, 76h, 08h, 0ffh, 76h                    ; 0x23d0
        DB 06h, 90h, 0eh, 0e8h, 6ch, 0ebh, 83h, 0c4h, 04h, 89h, 46h, 0feh, 0bh, 0c0h, 75h, 04h                    ; 0x23e0
        DB 33h, 0c0h, 0ebh, 27h, 0ffh, 76h, 08h, 0ffh, 76h, 06h, 0ffh, 76h, 0feh, 0ffh, 76h, 0ch                    ; 0x23f0
        DB 0ffh, 76h, 0ah, 0e8h, 64h, 04h, 0bh, 0c0h, 74h, 0eh, 0c4h, 5eh, 06h, 03h, 5eh, 0feh                    ; 0x2400
        DB 26h, 8ah, 47h, 0ffh, 0b4h, 00h, 0ebh, 03h, 0b8h, 0ffh, 0ffh, 5fh, 5eh, 0c9h, 4dh, 0cbh                    ; 0x2410
        DB 55h, 8bh, 0ech, 83h, 0ech, 06h, 56h, 57h, 0c4h, 5eh, 04h, 26h, 83h, 3fh, 00h, 7dh                    ; 0x2420
        DB 0ch, 26h, 8bh, 4fh, 06h, 26h, 03h, 0fh, 41h, 8bh, 0c1h, 0ebh, 0dh, 0c4h, 5eh, 04h                    ; 0x2430
        DB 26h, 8bh, 07h, 99h, 33h, 0c2h, 2bh, 0c2h, 8bh, 0c8h, 89h, 46h, 0feh, 0c4h, 5eh, 04h                    ; 0x2440
        DB 26h, 0f6h, 47h, 02h, 40h, 75h, 47h, 0c4h, 5eh, 04h, 26h, 8bh, 57h, 0eh, 26h, 8bh                    ; 0x2450
        DB 47h, 0ch, 89h, 56h, 0fch, 89h, 46h, 0fah, 26h, 83h, 3fh, 00h, 7dh, 29h, 0ebh, 0fh                    ; 0x2460
        DB 0ffh, 4eh, 0fah, 0c4h, 5eh, 0fah, 26h, 80h, 3fh, 0ah, 75h, 03h, 0ffh, 46h, 0feh, 8bh                    ; 0x2470
        DB 0c1h, 49h, 0bh, 0c0h, 75h, 0eah, 0ebh, 16h, 0c4h, 5eh, 0fah, 0ffh, 46h, 0fah, 26h, 80h                    ; 0x2480
        DB 3fh, 0ah, 75h, 03h, 0ffh, 46h, 0feh, 8bh, 0c1h, 49h, 0bh, 0c0h, 75h, 0eah, 8bh, 46h                    ; 0x2490
        DB 0feh, 5fh, 5eh, 0c9h, 0c2h, 04h, 00h, 45h, 55h, 8bh, 0ech, 56h, 57h, 0ffh, 76h, 08h                    ; 0x24a0
        DB 0ffh, 76h, 06h, 90h, 0eh, 0e8h, 5ch, 0fdh, 83h, 0c4h, 04h, 0bh, 0c0h, 74h, 05h, 0b8h                    ; 0x24b0
        DB 0ffh, 0ffh, 0ebh, 66h, 83h, 7eh, 0eh, 01h, 75h, 17h, 0c4h, 5eh, 06h, 26h, 83h, 3fh                    ; 0x24c0
        DB 00h, 7eh, 0eh, 0ffh, 76h, 08h, 53h, 0e8h, 46h, 0ffh, 99h, 29h, 46h, 0ah, 19h, 56h                    ; 0x24d0
        DB 0ch, 0c4h, 5eh, 06h, 26h, 81h, 67h, 02h, 5fh, 0feh, 8bh, 5eh, 06h, 26h, 0c7h, 07h                    ; 0x24e0
        DB 00h, 00h, 26h, 8bh, 57h, 0ah, 26h, 8bh, 47h, 08h, 26h, 89h, 57h, 0eh, 26h, 89h                    ; 0x24f0
        DB 47h, 0ch, 0ffh, 76h, 0eh, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 26h, 8ah, 47h, 04h, 98h                    ; 0x2500
        DB 50h, 90h, 0eh, 0e8h, 0f4h, 0f2h, 83h, 0c4h, 08h, 83h, 0fah, 0ffh, 75h, 0ah, 3dh, 0ffh                    ; 0x2510
        DB 0ffh, 75h, 05h, 0b8h, 0ffh, 0ffh, 0ebh, 02h, 33h, 0c0h, 5fh, 5eh, 5dh, 4dh, 0cbh, 45h                    ; 0x2520
        DB 55h, 8bh, 0ech, 83h, 0ech, 08h, 56h, 57h, 6ah, 01h, 6ah, 00h, 6ah, 00h, 0c4h, 5eh                    ; 0x2530
        DB 06h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 0beh, 0f2h, 83h, 0c4h, 08h, 89h                    ; 0x2540
        DB 56h, 0feh, 89h, 46h, 0fch, 83h, 0fah, 0ffh, 75h, 08h, 3dh, 0ffh, 0ffh, 75h, 03h, 0e9h                    ; 0x2550
        DB 9eh, 00h, 0c4h, 5eh, 06h, 26h, 83h, 3fh, 00h, 7ch, 03h, 0e9h, 82h, 00h, 26h, 8ah                    ; 0x2560
        DB 47h, 04h, 98h, 03h, 0c0h, 8bh, 0d8h, 0f6h, 87h, 0ffh, 43h, 08h, 74h, 60h, 6ah, 02h                    ; 0x2570
        DB 6ah, 00h, 6ah, 00h, 0c4h, 5eh, 06h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h                    ; 0x2580
        DB 78h, 0f2h, 83h, 0c4h, 08h, 89h, 56h, 0fah, 89h, 46h, 0f8h, 83h, 0fah, 0ffh, 75h, 07h                    ; 0x2590
        DB 3dh, 0ffh, 0ffh, 75h, 02h, 0ebh, 5fh, 6ah, 00h, 0ffh, 76h, 0feh, 0ffh, 76h, 0fch, 0c4h                    ; 0x25a0
        DB 5eh, 06h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 4dh, 0f2h, 83h, 0c4h, 08h                    ; 0x25b0
        DB 83h, 0fah, 0ffh, 75h, 0dh, 3dh, 0ffh, 0ffh, 75h, 08h, 0bah, 0ffh, 0ffh, 0b8h, 0ffh, 0ffh                    ; 0x25c0
        DB 0ebh, 34h, 8bh, 56h, 0fah, 8bh, 46h, 0f8h, 89h, 56h, 0feh, 89h, 46h, 0fch, 0ffh, 76h                    ; 0x25d0
        DB 08h, 0ffh, 76h, 06h, 0e8h, 39h, 0feh, 99h, 01h, 46h, 0fch, 11h, 56h, 0feh, 0ebh, 10h                    ; 0x25e0
        DB 0ffh, 76h, 08h, 0ffh, 76h, 06h, 0e8h, 27h, 0feh, 99h, 29h, 46h, 0fch, 19h, 56h, 0feh                    ; 0x25f0
        DB 8bh, 56h, 0feh, 8bh, 46h, 0fch, 5fh, 5eh, 0c9h, 4dh, 0cbh, 00h, 45h, 55h, 8bh, 0ech                    ; 0x2600
        DB 83h, 0ech, 04h, 56h, 57h, 0a1h, 30h, 00h, 3bh, 06h, 6ah, 46h, 7dh, 1eh, 83h, 3eh                    ; 0x2610
        DB 30h, 00h, 00h, 7ch, 17h, 8bh, 1eh, 30h, 00h, 0c1h, 0e3h, 02h, 8bh, 97h, 0ach, 45h                    ; 0x2620
        DB 8bh, 87h, 0aah, 45h, 89h, 56h, 0feh, 89h, 46h, 0fch, 0ebh, 08h, 8ch, 5eh, 0feh, 0c7h                    ; 0x2630
        DB 46h, 0fch, 67h, 48h, 8bh, 46h, 06h, 0bh, 46h, 08h, 74h, 29h, 0c4h, 5eh, 06h, 26h                    ; 0x2640
        DB 80h, 3fh, 00h, 74h, 20h, 1eh, 68h, 3ch, 40h, 0ffh, 76h, 08h, 53h, 90h, 0eh, 0e8h                    ; 0x2650
        DB 68h, 0fdh, 83h, 0c4h, 08h, 1eh, 68h, 3ch, 40h, 1eh, 68h, 75h, 48h, 90h, 0eh, 0e8h                    ; 0x2660
        DB 58h, 0fdh, 83h, 0c4h, 08h, 1eh, 68h, 3ch, 40h, 0ffh, 76h, 0feh, 0ffh, 76h, 0fch, 90h                    ; 0x2670
        DB 0eh, 0e8h, 46h, 0fdh, 83h, 0c4h, 08h, 1eh, 68h, 3ch, 40h, 1eh, 68h, 78h, 48h, 90h                    ; 0x2680
        DB 0eh, 0e8h, 36h, 0fdh, 83h, 0c4h, 08h, 5fh, 5eh, 0c9h, 4dh, 0cbh, 45h, 55h, 8bh, 0ech                    ; 0x2690
        DB 56h, 57h, 0c4h, 5eh, 08h, 26h, 0ffh, 0fh, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 8ah, 46h                    ; 0x26a0
        DB 06h, 98h, 50h, 90h, 0eh, 0e8h, 08h, 00h, 83h, 0c4h, 06h, 5fh, 5eh, 5dh, 4dh, 0cbh                    ; 0x26b0
        DB 45h, 55h, 8bh, 0ech, 56h, 57h, 8ah, 46h, 06h, 0a2h, 0b6h, 50h, 0c4h, 5eh, 08h, 26h                    ; 0x26c0
        DB 83h, 3fh, 0ffh, 7dh, 50h, 26h, 0ffh, 07h, 8bh, 5eh, 08h, 26h, 8bh, 57h, 0eh, 26h                    ; 0x26d0
        DB 8bh, 77h, 0ch, 26h, 0ffh, 47h, 0ch, 0a0h, 0b6h, 50h, 8eh, 0c2h, 26h, 88h, 04h, 0c4h                    ; 0x26e0
        DB 5eh, 08h, 26h, 0f6h, 47h, 02h, 08h, 75h, 03h, 0e9h, 4bh, 01h, 80h, 3eh, 0b6h, 50h                    ; 0x26f0
        DB 0ah, 74h, 0ah, 80h, 3eh, 0b6h, 50h, 0dh, 74h, 03h, 0e9h, 3ah, 01h, 0ffh, 76h, 0ah                    ; 0x2700
        DB 0ffh, 76h, 08h, 90h, 0eh, 0e8h, 0fch, 0fah, 83h, 0c4h, 04h, 0bh, 0c0h, 75h, 03h, 0e9h                    ; 0x2710
        DB 25h, 01h, 0e9h, 1dh, 01h, 0c4h, 5eh, 08h, 26h, 0f6h, 47h, 02h, 90h, 75h, 07h, 26h                    ; 0x2720
        DB 0f6h, 47h, 02h, 02h, 75h, 0bh, 0c4h, 5eh, 08h, 26h, 83h, 4fh, 02h, 10h, 0e9h, 01h                    ; 0x2730
        DB 01h, 0c4h, 5eh, 08h, 26h, 81h, 4fh, 02h, 00h, 01h, 8bh, 5eh, 08h, 26h, 83h, 7fh                    ; 0x2740
        DB 06h, 00h, 74h, 6fh, 26h, 83h, 3fh, 00h, 74h, 13h, 0ffh, 76h, 0ah, 53h, 90h, 0eh                    ; 0x2750
        DB 0e8h, 0b1h, 0fah, 83h, 0c4h, 04h, 0bh, 0c0h, 74h, 03h, 0e9h, 0d5h, 00h, 0c4h, 5eh, 08h                    ; 0x2760
        DB 26h, 8bh, 47h, 06h, 0f7h, 0d8h, 26h, 89h, 07h, 26h, 8bh, 57h, 0eh, 26h, 8bh, 77h                    ; 0x2770
        DB 0ch, 26h, 0ffh, 47h, 0ch, 0a0h, 0b6h, 50h, 8eh, 0c2h, 26h, 88h, 04h, 0c4h, 5eh, 08h                    ; 0x2780
        DB 26h, 0f6h, 47h, 02h, 08h, 75h, 03h, 0e9h, 0adh, 00h, 80h, 3eh, 0b6h, 50h, 0ah, 74h                    ; 0x2790
        DB 0ah, 80h, 3eh, 0b6h, 50h, 0dh, 74h, 03h, 0e9h, 9ch, 00h, 0ffh, 76h, 0ah, 0ffh, 76h                    ; 0x27a0
        DB 08h, 90h, 0eh, 0e8h, 5eh, 0fah, 83h, 0c4h, 04h, 0bh, 0c0h, 75h, 03h, 0e9h, 87h, 00h                    ; 0x27b0
        DB 0e9h, 7fh, 00h, 0c4h, 5eh, 08h, 26h, 8ah, 47h, 04h, 98h, 03h, 0c0h, 8bh, 0d8h, 0f6h                    ; 0x27c0
        DB 87h, 0ffh, 43h, 08h, 74h, 17h, 6ah, 02h, 6ah, 00h, 6ah, 00h, 0c4h, 5eh, 08h, 26h                    ; 0x27d0
        DB 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 20h, 0f0h, 83h, 0c4h, 08h, 80h, 3eh, 0b6h                    ; 0x27e0
        DB 50h, 0ah, 75h, 23h, 0c4h, 5eh, 08h, 26h, 0f6h, 47h, 02h, 40h, 75h, 19h, 6ah, 01h                    ; 0x27f0
        DB 1eh, 68h, 7ah, 48h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 0e1h, 08h, 83h                    ; 0x2800
        DB 0c4h, 08h, 3dh, 01h, 00h, 75h, 1ch, 6ah, 01h, 1eh, 68h, 0b6h, 50h, 0c4h, 5eh, 08h                    ; 0x2810
        DB 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 0c5h, 08h, 83h, 0c4h, 08h, 3dh, 01h                    ; 0x2820
        DB 00h, 74h, 14h, 0c4h, 5eh, 08h, 26h, 0f6h, 47h, 03h, 02h, 75h, 0ah, 26h, 83h, 4fh                    ; 0x2830
        DB 02h, 10h, 0b8h, 0ffh, 0ffh, 0ebh, 05h, 0a0h, 0b6h, 50h, 0b4h, 00h, 5fh, 5eh, 5dh, 4dh                    ; 0x2840
        DB 0cbh, 45h, 55h, 8bh, 0ech, 56h, 57h, 1eh, 68h, 28h, 40h, 0ffh, 76h, 06h, 0eh, 0e8h                    ; 0x2850
        DB 5eh, 0feh, 83h, 0c4h, 06h, 5fh, 5eh, 5dh, 4dh, 0cbh, 55h, 8bh, 0ech, 83h, 0ech, 02h                    ; 0x2860
        DB 56h, 57h, 8bh, 46h, 08h, 89h, 46h, 0feh, 0c4h, 5eh, 04h, 26h, 0f6h, 47h, 02h, 08h                    ; 0x2870
        DB 74h, 2fh, 0ebh, 20h, 0ffh, 76h, 06h, 0ffh, 76h, 04h, 0c4h, 5eh, 0ah, 0ffh, 46h, 0ah                    ; 0x2880
        DB 26h, 8ah, 07h, 98h, 50h, 0eh, 0e8h, 27h, 0feh, 83h, 0c4h, 06h, 3dh, 0ffh, 0ffh, 75h                    ; 0x2890
        DB 03h, 0e9h, 0c3h, 01h, 8bh, 46h, 08h, 0ffh, 4eh, 08h, 0bh, 0c0h, 75h, 0d6h, 0e9h, 0bah                    ; 0x28a0
        DB 01h, 0c4h, 5eh, 04h, 26h, 0f6h, 47h, 02h, 40h, 75h, 03h, 0e9h, 2dh, 01h, 26h, 83h                    ; 0x28b0
        DB 7fh, 06h, 00h, 75h, 03h, 0e9h, 0d5h, 00h, 26h, 8bh, 47h, 06h, 3bh, 46h, 08h, 73h                    ; 0x28c0
        DB 68h, 26h, 83h, 3fh, 00h, 74h, 13h, 0ffh, 76h, 06h, 53h, 90h, 0eh, 0e8h, 34h, 0f9h                    ; 0x28d0
        DB 83h, 0c4h, 04h, 0bh, 0c0h, 74h, 03h, 0e9h, 7dh, 01h, 0c4h, 5eh, 04h, 26h, 8ah, 47h                    ; 0x28e0
        DB 04h, 98h, 03h, 0c0h, 8bh, 0d8h, 0f6h, 87h, 0ffh, 43h, 08h, 74h, 17h, 6ah, 02h, 6ah                    ; 0x28f0
        DB 00h, 6ah, 00h, 0c4h, 5eh, 04h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 0f9h                    ; 0x2900
        DB 0eeh, 83h, 0c4h, 08h, 0ffh, 76h, 08h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 0c4h, 5eh, 04h                    ; 0x2910
        DB 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 0c5h, 07h, 83h, 0c4h, 08h, 3bh, 46h                    ; 0x2920
        DB 08h, 75h, 03h, 0e9h, 35h, 01h, 0e9h, 2eh, 01h, 0c4h, 5eh, 04h, 26h, 8bh, 07h, 03h                    ; 0x2930
        DB 46h, 08h, 7ch, 27h, 26h, 83h, 3fh, 00h, 75h, 0ch, 0b8h, 0ffh, 0ffh, 26h, 2bh, 47h                    ; 0x2940
        DB 06h, 26h, 89h, 07h, 0ebh, 15h, 0ffh, 76h, 06h, 0ffh, 76h, 04h, 90h, 0eh, 0e8h, 0b3h                    ; 0x2950
        DB 0f8h, 83h, 0c4h, 04h, 0bh, 0c0h, 74h, 03h, 0e9h, 0fch, 00h, 0ffh, 76h, 08h, 0ffh, 76h                    ; 0x2960
        DB 0ch, 0ffh, 76h, 0ah, 0c4h, 5eh, 04h, 26h, 0ffh, 77h, 0eh, 26h, 0ffh, 77h, 0ch, 90h                    ; 0x2970
        DB 0eh, 0e8h, 7ch, 0e4h, 83h, 0c4h, 0ah, 0c4h, 5eh, 04h, 26h, 8bh, 07h, 03h, 46h, 08h                    ; 0x2980
        DB 26h, 89h, 07h, 8bh, 46h, 08h, 26h, 01h, 47h, 0ch, 0e9h, 0ceh, 00h, 0c4h, 5eh, 04h                    ; 0x2990
        DB 26h, 8ah, 47h, 04h, 98h, 03h, 0c0h, 8bh, 0d8h, 0f6h, 87h, 0ffh, 43h, 08h, 74h, 17h                    ; 0x29a0
        DB 6ah, 02h, 6ah, 00h, 6ah, 00h, 0c4h, 5eh, 04h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h                    ; 0x29b0
        DB 0eh, 0e8h, 46h, 0eeh, 83h, 0c4h, 08h, 0ffh, 76h, 08h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah                    ; 0x29c0
        DB 0c4h, 5eh, 04h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 12h, 07h, 83h, 0c4h                    ; 0x29d0
        DB 08h, 3bh, 46h, 08h, 75h, 03h, 0e9h, 82h, 00h, 0ebh, 7ch, 0c4h, 5eh, 04h, 26h, 83h                    ; 0x29e0
        DB 7fh, 06h, 00h, 74h, 53h, 0ebh, 45h, 0c4h, 5eh, 04h, 26h, 0ffh, 07h, 7dh, 21h, 8bh                    ; 0x29f0
        DB 5eh, 04h, 26h, 8bh, 57h, 0eh, 26h, 8bh, 77h, 0ch, 26h, 0ffh, 47h, 0ch, 0c4h, 5eh                    ; 0x2a00
        DB 0ah, 0ffh, 46h, 0ah, 26h, 8ah, 07h, 8eh, 0c2h, 26h, 88h, 04h, 0b4h, 00h, 0ebh, 17h                    ; 0x2a10
        DB 0ffh, 76h, 06h, 0ffh, 76h, 04h, 0c4h, 5eh, 0ah, 0ffh, 46h, 0ah, 26h, 8ah, 07h, 50h                    ; 0x2a20
        DB 0eh, 0e8h, 68h, 0fch, 83h, 0c4h, 06h, 3dh, 0ffh, 0ffh, 74h, 2bh, 8bh, 46h, 08h, 0ffh                    ; 0x2a30
        DB 4eh, 08h, 0bh, 0c0h, 75h, 0b1h, 0ebh, 23h, 0ffh, 76h, 08h, 0ffh, 76h, 0ch, 0ffh, 76h                    ; 0x2a40
        DB 0ah, 0c4h, 5eh, 04h, 26h, 8ah, 47h, 04h, 98h, 50h, 90h, 0eh, 0e8h, 55h, 02h, 83h                    ; 0x2a50
        DB 0c4h, 08h, 3bh, 46h, 08h, 74h, 04h, 33h, 0c0h, 0ebh, 03h, 8bh, 46h, 0feh, 5fh, 5eh                    ; 0x2a60
        DB 0c9h, 0c2h, 0ah, 00h, 45h, 55h, 8bh, 0ech, 56h, 57h, 0c4h, 5eh, 06h, 26h, 8bh, 47h                    ; 0x2a70
        DB 12h, 3bh, 46h, 06h, 74h, 03h, 0e9h, 0d9h, 00h, 83h, 7eh, 0eh, 02h, 7eh, 03h, 0e9h                    ; 0x2a80
        DB 0d0h, 00h, 81h, 7eh, 10h, 0ffh, 7fh, 76h, 03h, 0e9h, 0c6h, 00h, 83h, 3eh, 7eh, 48h                    ; 0x2a90
        DB 00h, 75h, 0fh, 81h, 7eh, 06h, 28h, 40h, 75h, 08h, 0c7h, 06h, 7eh, 48h, 01h, 00h                    ; 0x2aa0
        DB 0ebh, 14h, 83h, 3eh, 7ch, 48h, 00h, 75h, 0dh, 81h, 7eh, 06h, 14h, 40h, 75h, 06h                    ; 0x2ab0
        DB 0c7h, 06h, 7ch, 48h, 01h, 00h, 0c4h, 5eh, 06h, 26h, 83h, 3fh, 00h, 74h, 12h, 6ah                    ; 0x2ac0
        DB 01h, 6ah, 00h, 6ah, 00h, 0ffh, 76h, 08h, 53h, 90h, 0eh, 0e8h, 0c9h, 0f9h, 83h, 0c4h                    ; 0x2ad0
        DB 0ah, 0c4h, 5eh, 06h, 26h, 0f6h, 47h, 02h, 04h, 74h, 10h, 26h, 0ffh, 77h, 0ah, 26h                    ; 0x2ae0
        DB 0ffh, 77h, 08h, 90h, 0eh, 0e8h, 0b9h, 1ah, 83h, 0c4h, 04h, 0c4h, 5eh, 06h, 26h, 83h                    ; 0x2af0
        DB 67h, 02h, 0f3h, 8bh, 5eh, 06h, 26h, 0c7h, 47h, 06h, 00h, 00h, 8bh, 56h, 08h, 8bh                    ; 0x2b00
        DB 46h, 06h, 05h, 05h, 00h, 26h, 89h, 57h, 0ah, 26h, 89h, 47h, 08h, 26h, 89h, 57h                    ; 0x2b10
        DB 0eh, 26h, 89h, 47h, 0ch, 83h, 7eh, 0eh, 02h, 74h, 67h, 83h, 7eh, 10h, 00h, 76h                    ; 0x2b20
        DB 61h, 0c7h, 06h, 70h, 4ah                                                                           ; 0x2b30
        DB 00h, 00h                                                                                          ; 0x2b35 st2 OFFSET-additive -> (1,0x2e18) L9 LITERAL (record re-filed on the G2 ledger - the 001-r1 resolved-value-write law)
        DB 0c7h, 06h, 6eh, 4ah                                                                                ; 0x2b37
        DB 0ffh, 0ffh                                                                                          ; 0x2b3b st5 PTR32 -> (1,0x2e18) L9 LITERAL (record re-filed on the G2 ledger; the T7BAB9B st5 armed-slot debt class)
        DB 8bh, 46h, 0ah, 0bh, 46h, 0ch, 75h, 22h, 0ffh, 76h, 10h, 90h, 0eh, 0e8h, 05h, 1ah                    ; 0x2b3d
        DB 59h, 89h, 56h, 0ch, 89h, 46h, 0ah, 0bh, 0c2h, 74h, 0ah, 0c4h, 5eh, 06h, 26h, 83h                    ; 0x2b4d
        DB 4fh, 02h, 04h, 0ebh, 05h, 0b8h, 0ffh, 0ffh, 0ebh, 2dh, 0c4h, 5eh, 06h, 8bh, 56h, 0ch                    ; 0x2b5d
        DB 8bh, 46h, 0ah, 26h, 89h, 57h, 0eh, 26h, 89h, 47h, 0ch, 26h, 89h, 57h, 0ah, 26h                    ; 0x2b6d
        DB 89h, 47h, 08h, 8bh, 46h, 10h, 26h, 89h, 47h, 06h, 83h, 7eh, 0eh, 01h, 75h, 05h                    ; 0x2b7d
        DB 26h, 83h, 4fh, 02h, 08h, 33h, 0c0h, 5fh, 5eh, 5dh, 4dh, 0cbh, 00h, 55h, 8bh, 0ech                    ; 0x2b8d
        DB 56h, 57h, 0ffh, 76h, 08h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 0c4h, 5eh, 04h, 26h, 0ffh                    ; 0x2b9d
        DB 77h, 02h, 26h, 0ffh, 37h, 90h, 0eh, 0e8h, 49h, 0e2h, 83h, 0c4h, 0ah, 8bh, 46h, 08h                    ; 0x2bad
        DB 0c4h, 5eh, 04h, 26h, 01h, 07h, 53h, 06h, 26h, 8eh, 47h, 02h, 8ch, 0c0h, 07h, 5bh                    ; 0x2bbd
        DB 26h, 8bh, 1fh, 8eh, 0c0h, 26h, 0c6h, 07h, 00h, 8bh, 46h, 08h, 5fh, 5eh, 5dh, 0c2h                    ; 0x2bcd
        DB 0ah, 00h                                                                                    ; 0x2bdd
_sprintf LABEL BYTE
@RecFmt$qnvt1usus:
        DB 45h, 55h, 8bh, 0ech, 56h, 57h, 0c4h, 5eh, 06h, 26h, 0c6h, 07h, 00h, 68h                        ; 0x2bdf
        DB 9ah, 2bh, 16h, 8dh, 46h, 06h, 50h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 8dh, 46h, 0eh                    ; 0x2bed
        DB 50h, 0e8h, 51h, 0f1h, 5fh, 5eh, 5dh, 4dh, 0cbh, 45h, 55h, 8bh, 0ech, 56h, 57h, 0c4h                    ; 0x2bfd
        DB 5eh, 06h, 26h, 0c6h, 07h, 00h, 68h, 9ah, 2bh, 16h, 8dh, 46h, 06h, 50h, 0ffh, 76h                    ; 0x2c0d
        DB 0ch, 0ffh, 76h, 0ah, 0ffh, 76h, 0eh, 0e8h, 2bh, 0f1h, 5fh, 5eh, 5dh, 4dh, 0cbh, 55h                    ; 0x2c1d
        DB 8bh, 0ech, 56h, 57h, 0c4h, 5eh, 04h, 26h, 8bh, 57h, 02h, 26h, 8bh, 37h, 26h, 0ffh                    ; 0x2c2d
        DB 07h, 8eh, 0c2h, 26h, 8ah, 14h, 8ah, 0c2h, 0ah, 0c0h, 75h, 05h, 0b8h, 0ffh, 0ffh, 0ebh                    ; 0x2c3d
        DB 04h, 8ah, 0c2h, 0b4h, 00h, 5fh, 5eh, 5dh, 0c3h, 55h, 8bh, 0ech, 56h, 57h, 0c4h, 5eh                    ; 0x2c4d
        DB      006h, 026h, 0FFh, 00Fh, 05Fh, 05Eh, 05Dh, 0C3h  ; 0x2c5d | 0x2c5d
@Op1_2c65$qnv:
_O1_2c65:
@ScanFields$qulnvt2t2t2:
@LookupFmt$qnvlnust3t1:
        DB      045h, 055h, 08Bh, 0ECh, 056h, 057h, 016h, 08Dh  ; 0x2c65
        DB 46h, 0eh, 50h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 16h, 8dh, 46h, 06h, 50h, 68h, 56h                    ; 0x2c6d
        DB 2ch, 68h, 2ch, 2ch, 0e8h, 0b6h, 0ebh, 83h, 0c4h, 10h, 5fh, 5eh, 5dh, 4dh, 0cbh, 45h                    ; 0x2c7d
        DB 55h, 8bh, 0ech, 56h, 57h, 0ffh, 76h, 10h, 0ffh, 76h, 0eh, 0ffh, 76h, 0ch, 0ffh, 76h                    ; 0x2c8d
        DB 0ah, 16h, 8dh, 46h, 06h, 50h, 68h, 56h, 2ch, 68h, 2ch, 2ch, 0e8h, 8eh, 0ebh, 83h                    ; 0x2c9d
        DB 0c4h, 10h, 5fh, 5eh, 5dh, 4dh, 0cbh, 45h, 55h, 8bh, 0ech, 81h, 0ech, 90h, 00h, 56h                    ; 0x2cad
        DB 57h, 8bh, 46h, 06h, 3bh, 06h, 0fch, 43h, 72h, 08h, 6ah, 06h, 0e8h, 0d4h, 0eah, 0e9h                    ; 0x2cbd
        DB 44h, 01h, 8bh, 46h, 0ch, 40h, 3dh, 02h, 00h, 73h, 05h, 33h, 0c0h, 0e9h, 36h, 01h                    ; 0x2ccd
        DB 8bh, 5eh, 06h, 03h, 0dbh, 0f6h, 87h, 0ffh, 43h, 08h, 74h, 11h, 6ah, 02h, 6ah, 00h                    ; 0x2cdd
        DB 6ah, 00h, 0ffh, 76h, 06h, 90h, 0eh, 0e8h, 13h, 0ebh, 83h, 0c4h, 08h, 8bh, 5eh, 06h                    ; 0x2ced
        DB 03h, 0dbh, 0f6h, 87h, 0ffh, 43h, 40h, 75h, 17h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 0ffh                    ; 0x2cfd
        DB 76h, 08h, 0ffh, 76h, 06h, 90h, 0eh, 0e8h, 0d9h, 03h, 83h, 0c4h, 08h, 0e9h, 0f6h, 00h                    ; 0x2d0d
        DB 8bh, 5eh, 06h, 03h, 0dbh, 81h, 0a7h, 0feh, 43h, 0ffh, 0fdh, 8bh, 56h, 0ah, 8bh, 46h                    ; 0x2d1d
        DB 08h, 89h, 56h, 0f4h, 89h, 46h, 0f2h, 8bh, 46h, 0ch, 89h, 46h, 0f8h, 0ebh, 7dh, 0ffh                    ; 0x2d2d
        DB 4eh, 0f8h, 0c4h, 5eh, 0f2h, 0ffh, 46h, 0f2h, 26h, 8ah, 07h, 88h, 46h, 0f7h, 3ch, 0ah                    ; 0x2d3d
        DB 75h, 0ah, 0c4h, 5eh, 0fah, 26h, 0c6h, 07h, 0dh, 0ffh, 46h, 0fah, 0c4h, 5eh, 0fah, 8ah                    ; 0x2d4d
        DB 46h, 0f7h, 26h, 88h, 07h, 0ffh, 46h, 0fah, 8dh, 86h, 70h, 0ffh, 8bh, 56h, 0fah, 33h                    ; 0x2d5d
        DB 0dbh, 2bh, 0d0h, 83h, 0dbh, 00h, 0bh, 0dbh, 7ch, 4ch, 75h, 06h, 81h, 0fah, 80h, 00h                    ; 0x2d6d
        DB 72h, 44h, 8dh, 86h, 70h, 0ffh, 8bh, 56h, 0fah, 33h, 0dbh, 2bh, 0d0h, 83h, 0dbh, 00h                    ; 0x2d7d
        DB 89h, 56h, 0feh, 52h, 16h, 50h, 0ffh, 76h, 06h, 90h, 0eh, 0e8h, 55h, 03h, 83h, 0c4h                    ; 0x2d8d
        DB 08h, 8bh, 0d0h, 3bh, 46h, 0feh, 74h, 14h, 83h, 0fah, 0ffh, 75h, 05h, 0b8h, 0ffh, 0ffh                    ; 0x2d9d
        DB 0ebh, 5fh, 8bh, 46h, 0ch, 2bh, 46h, 0f8h, 03h, 0c2h, 0ebh, 52h, 8dh, 86h, 70h, 0ffh                    ; 0x2dad
        DB 8ch, 56h, 0fch, 89h, 46h, 0fah, 83h, 7eh, 0f8h, 00h, 74h, 03h, 0e9h, 70h, 0ffh, 8dh                    ; 0x2dbd
        DB 86h, 70h, 0ffh, 8bh, 56h, 0fah, 33h, 0dbh, 2bh, 0d0h, 83h, 0dbh, 00h, 89h, 56h, 0feh                    ; 0x2dcd
        DB 8bh, 0c2h, 0bh, 0c0h, 76h, 2dh, 52h, 16h, 8dh, 86h, 70h, 0ffh, 50h, 0ffh, 76h, 06h                    ; 0x2ddd
        DB 90h, 0eh, 0e8h, 0feh, 02h, 83h, 0c4h, 08h, 8bh, 0d0h, 3bh, 46h, 0feh, 74h, 14h, 83h                    ; 0x2ded
        DB 0fah, 0ffh, 75h, 05h, 0b8h, 0ffh, 0ffh, 0ebh, 08h, 8bh, 46h, 0ch, 03h, 0c2h, 2bh, 46h                    ; 0x2dfd
        DB 0feh, 0ebh, 03h, 8bh, 46h, 0ch, 5fh, 5eh, 0c9h, 4dh, 0cbh        ; 0x2e0d
@Op1_2e18$qnv  LABEL   BYTE
        DB 45h, 55h, 8bh, 0ech, 83h                                         ; 0x2e18 (split tail)
        DB 0ech, 06h, 56h, 57h, 0c7h, 46h, 0fah, 00h, 00h, 8ch, 5eh, 0feh, 0c7h, 46h, 0fch, 14h                    ; 0x2e1d
        DB 40h, 0ebh, 23h, 0c4h, 5eh, 0fch, 26h, 0f6h, 47h, 02h, 03h, 74h, 12h, 26h, 83h, 3fh                    ; 0x2e2d
        DB 00h, 7dh, 0ch, 0ffh, 76h, 0feh, 53h, 90h, 0eh, 0e8h, 0cbh, 0f3h, 83h, 0c4h, 04h, 83h                    ; 0x2e3d
        DB 46h, 0fch, 14h, 0ffh, 46h, 0fah, 8bh, 46h, 0fah, 3bh, 06h, 0fch, 43h, 72h, 0d4h, 5fh                    ; 0x2e4d
        DB 5eh, 0c9h, 4dh, 0cbh, 00h, 45h, 55h, 8bh, 0ech, 56h, 57h, 1eh, 8bh, 4eh, 0ch, 0b4h                    ; 0x2e5d
        DB 43h, 8ah, 46h, 0ah, 0c5h, 56h, 06h, 0cdh, 21h, 1fh, 72h, 03h, 91h, 0ebh, 04h, 50h                    ; 0x2e6d
        DB 0e8h, 20h, 0e9h, 5fh, 5eh, 5dh, 4dh, 0cbh, 00h, 45h, 55h, 8bh, 0ech, 56h, 57h, 0b4h                    ; 0x2e7d
        DB 3eh, 8bh, 5eh, 06h, 0cdh, 21h, 72h, 0ch, 03h, 0dbh, 0c7h, 87h, 0feh, 43h, 00h, 00h                    ; 0x2e8d
        DB 33h, 0c0h, 0ebh, 04h, 50h, 0e8h, 0fbh, 0e8h, 5fh, 5eh, 5dh, 4dh, 0cbh, 45h, 55h, 8bh                    ; 0x2e9d
        DB 0ech, 56h, 57h, 0ffh, 76h, 06h, 0eh, 0e8h, 0cfh, 0ffh, 59h, 5fh, 5eh, 5dh, 4dh, 0cbh                    ; 0x2ead
        DB 00h, 55h, 8bh, 0ech, 56h, 57h, 1eh, 8bh, 4eh, 04h, 0b4h, 3ch, 0c5h, 56h, 06h, 0cdh                    ; 0x2ebd
        DB 21h, 1fh, 72h, 02h, 0ebh, 04h, 50h, 0e8h, 0c9h, 0e8h, 5fh, 5eh, 5dh, 0c2h, 06h, 00h                    ; 0x2ecd
        DB 55h, 8bh, 0ech, 56h, 57h, 8bh, 5eh, 04h, 2bh, 0c9h, 2bh, 0d2h, 0b4h, 40h, 0cdh, 21h                    ; 0x2edd
        DB 5fh, 5eh, 5dh, 0c2h, 02h, 00h, 45h, 55h, 8bh, 0ech, 83h, 0ech, 08h, 56h, 57h, 0f7h                    ; 0x2eed
        DB 46h, 0ah, 00h, 0c0h, 75h, 09h, 0a1h, 62h, 44h, 25h, 00h, 0c0h, 09h, 46h, 0ah, 0a1h                    ; 0x2efd
        DB 30h, 00h, 89h, 46h, 0fah, 6ah, 00h, 0ffh, 76h, 08h, 0ffh, 76h, 06h, 90h, 0eh, 0e8h                    ; 0x2f0d
        DB 43h, 0ffh, 83h, 0c4h, 06h, 89h, 46h, 0feh, 83h, 7eh, 0feh, 0ffh, 75h, 0dh, 83h, 3eh                    ; 0x2f1d
        DB 66h, 44h, 02h, 74h, 06h, 0ffh, 36h, 66h, 44h, 0ebh, 58h, 8bh, 46h, 0fah, 0a3h, 30h                    ; 0x2f2d
        DB 00h, 0f6h, 46h, 0bh, 01h, 74h, 76h, 0a1h, 64h, 44h, 21h, 46h, 0ch, 8bh, 46h, 0ch                    ; 0x2f3d
        DB 0a9h, 80h, 01h, 75h, 05h, 6ah, 01h, 0e8h, 49h, 0e8h, 83h, 7eh, 0feh, 0ffh, 75h, 2bh                    ; 0x2f4d
        DB 0f6h, 46h, 0ch, 80h, 74h, 04h, 33h, 0c0h, 0ebh, 03h, 0b8h, 01h, 00h, 89h, 46h, 0feh                    ; 0x2f5d
        DB 0f6h, 46h, 0ah, 0f0h, 74h, 2eh, 0ffh, 76h, 08h, 0ffh, 76h, 06h, 6ah, 00h, 0e8h, 40h                    ; 0x2f6d
        DB 0ffh, 89h, 46h, 0f8h, 0bh, 0c0h, 7dh, 11h, 0e9h, 0f2h, 00h, 0f6h, 46h, 0bh, 04h, 74h                    ; 0x2f7d
        DB 2ch, 6ah, 50h, 0e8h, 0dh, 0e8h, 0e9h, 0e7h, 00h, 0ffh, 76h, 0f8h, 90h, 0eh, 0e8h, 0e8h                    ; 0x2f8d
        DB 0feh, 59h, 0ebh, 19h, 0ffh, 76h, 08h, 0ffh, 76h, 06h, 0ffh, 76h, 0feh, 0e8h, 11h, 0ffh                    ; 0x2f9d
        DB 89h, 46h, 0f8h, 0bh, 0c0h, 7ch, 03h, 0e9h, 81h, 00h, 0e9h, 0c0h, 00h, 0ffh, 76h, 0ah                    ; 0x2fad
        DB 0ffh, 76h, 08h, 0ffh, 76h, 06h, 90h, 0eh, 0e8h, 0bah, 00h, 83h, 0c4h, 06h, 89h, 46h                    ; 0x2fbd
        DB 0f8h, 0bh, 0c0h, 7ch, 66h, 6ah, 00h, 50h, 90h, 0eh, 0e8h, 9eh, 01h, 83h, 0c4h, 04h                    ; 0x2fcd
        DB 89h, 46h, 0fch, 0a8h, 80h, 74h, 24h, 81h, 4eh, 0ah, 00h, 20h, 0f7h, 46h, 0ah, 00h                    ; 0x2fdd
        DB 80h, 74h, 24h, 25h, 0ffh, 00h, 0dh, 20h, 00h, 6ah, 00h, 50h, 6ah, 01h, 0ffh, 76h                    ; 0x2fed
        DB 0f8h, 90h, 0eh, 0e8h, 75h, 01h, 83h, 0c4h, 08h, 0ebh, 0ch, 0f6h, 46h, 0bh, 02h, 74h                    ; 0x2ffd
        DB 06h, 0ffh, 76h, 0f8h, 0e8h, 0c9h, 0feh, 0f6h, 46h, 0feh, 01h, 74h, 1eh, 0f6h, 46h, 0bh                    ; 0x300d
        DB 01h, 74h, 18h, 0f6h, 46h, 0ah, 0f0h, 74h, 12h, 6ah, 01h, 6ah, 01h, 0ffh, 76h, 08h                    ; 0x301d
        DB 0ffh, 76h, 06h, 90h, 0eh, 0e8h, 2dh, 0feh, 83h, 0c4h, 08h, 83h, 7eh, 0f8h, 00h, 7ch                    ; 0x302d
        DB 3ch, 0c7h, 06h, 78h, 4ah                                                                           ; 0x303d
        DB 00h, 00h                                                                                          ; 0x3042 st2 OFFSET-additive -> (1,0x1786) L9 LITERAL (record re-filed on the G2 ledger)
        DB 0c7h, 06h, 76h, 4ah                                                                                ; 0x3044
        DB 0ffh, 0ffh                                                                                          ; 0x3048 st5 PTR32 -> (1,0x1786) L9 LITERAL (record re-filed on the G2 ledger; the T7BAB9B st5 armed-slot debt class)
        DB 0f6h, 46h, 0bh, 03h, 74h, 05h, 0b8h, 00h, 10h, 0ebh, 02h, 33h, 0c0h, 8bh, 56h, 0ah                    ; 0x304a
        DB 81h, 0e2h, 0ffh, 0f8h, 0bh, 0c2h, 50h, 0f6h, 46h, 0feh, 01h, 74h, 04h, 33h, 0c0h, 0ebh                    ; 0x305a
        DB 03h, 0b8h, 00h, 01h, 5ah, 0bh, 0d0h, 8bh, 5eh, 0f8h, 03h, 0dbh, 89h, 97h, 0feh, 43h                    ; 0x306a
        DB 8bh, 46h, 0f8h, 5fh, 5eh, 0c9h, 4dh, 0cbh, 45h, 55h, 8bh, 0ech, 83h, 0ech, 02h, 56h                    ; 0x307a
        DB 57h, 0b0h, 01h, 8bh, 4eh, 0ah, 0f7h, 0c1h, 02h, 00h, 75h, 0ah, 0b0h, 02h, 0f7h, 0c1h                    ; 0x308a
        DB 04h, 00h, 75h, 02h, 0b0h, 00h, 1eh, 0c5h, 56h, 06h, 0b1h, 0f0h, 22h, 4eh, 0ah, 0ah                    ; 0x309a
        DB 0c1h, 0b4h, 3dh, 0cdh, 21h, 1fh, 72h, 1ah, 89h, 46h, 0feh, 8bh, 46h, 0ah, 25h, 0ffh                    ; 0x30aa
        DB 0b8h, 0dh, 00h, 80h, 8bh, 5eh, 0feh, 03h, 0dbh, 89h, 87h, 0feh, 43h, 8bh, 46h, 0feh                    ; 0x30ba
        DB 0ebh, 04h, 50h, 0e8h, 0d0h, 0e6h, 5fh, 5eh, 0c9h, 4dh, 0cbh, 45h, 55h, 8bh, 0ech, 56h                    ; 0x30ca
        DB 57h, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 76h, 06h, 0eh, 0e8h, 9ah, 0ffh, 83h, 0c4h                    ; 0x30da
        DB 06h, 5fh, 5eh, 5dh, 4dh, 0cbh, 45h, 55h, 8bh, 0ech, 56h, 57h, 8bh, 5eh, 06h, 03h                    ; 0x30ea
        DB 0dbh, 0f6h, 87h, 0feh, 43h, 01h, 74h, 04h, 6ah, 05h, 0ebh, 4ch, 0a1h, 84h, 48h, 0bh                    ; 0x30fa
        DB 06h, 86h, 48h, 74h, 22h, 0ffh, 76h, 06h, 90h, 0eh, 0e8h, 0dbh, 0e6h, 59h, 0bh, 0c0h                    ; 0x310a
        DB 74h, 15h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh, 1eh, 84h, 48h, 83h                    ; 0x311a
        DB 0c4h, 06h, 8bh, 46h, 0ch, 0ebh, 24h, 1eh, 0b4h, 40h, 8bh, 5eh, 06h, 8bh, 4eh, 0ch                    ; 0x312a
        DB 0c5h, 56h, 08h, 0cdh, 21h, 1fh, 72h, 0fh, 50h, 8bh, 5eh, 06h, 03h, 0dbh, 81h, 8fh                    ; 0x313a
        DB 0feh, 43h, 00h, 10h, 58h, 0ebh, 04h, 50h, 0e8h, 4bh, 0e6h, 5fh, 5eh, 5dh, 4dh, 0cbh                    ; 0x314a
        DB 45h, 55h, 8bh, 0ech, 56h, 57h, 0ffh, 76h, 0ch, 0ffh, 76h, 0ah, 0ffh, 76h, 08h, 0ffh                    ; 0x315a
        DB 76h, 06h, 0eh, 0e8h, 80h, 0ffh, 83h, 0c4h, 08h, 5fh, 5eh, 5dh, 4dh, 0cbh, 45h, 55h                    ; 0x316a
        DB 8bh, 0ech, 83h, 0ech, 02h, 56h, 57h, 8bh, 5eh, 08h, 83h, 0fbh, 0fh, 77h, 0eh, 03h                    ; 0x317a
        DB 0dbh, 2eh, 0ffh, 0a7h, 0e7h, 31h, 0c7h, 46h, 0feh, 00h, 00h, 0ebh, 05h, 0c7h, 46h, 0feh                    ; 0x318a
        DB 01h, 00h, 83h, 7eh, 0feh, 00h, 74h, 1ah, 8bh, 46h, 0ch, 83h, 3eh, 32h, 00h, 00h                    ; 0x319a
        DB 74h, 0ah, 0fh, 00h, 0e0h, 74h, 05h, 0b8h, 13h, 00h, 0ebh, 28h, 1eh, 8eh, 0d8h, 8bh                    ; 0x31aa
        DB 56h, 0ah, 0b4h, 44h, 8ah, 46h, 08h, 8bh, 5eh, 06h, 8bh, 4eh, 0eh, 0cdh, 21h, 83h                    ; 0x31ba
        DB 7eh, 0feh, 00h, 74h, 01h, 1fh, 72h, 0ch, 83h, 7eh, 08h, 00h, 75h, 04h, 8bh, 0c2h                    ; 0x31ca
        DB 0ebh, 06h, 0ebh, 04h, 50h, 0e8h, 0beh, 0e5h, 5fh, 5eh, 0c9h, 4dh, 0cbh, 90h, 31h, 97h                    ; 0x31da
        DB 31h, 97h, 31h, 97h, 31h, 97h, 31h, 97h, 31h, 90h, 31h, 90h, 31h, 90h, 31h, 90h                    ; 0x31ea
        DB 31h, 90h, 31h, 97h, 31h, 97h, 31h, 97h, 31h, 90h, 31h, 90h, 31h, 00h, 56h, 57h                    ; 0x31fa
        DB 8ch, 0dah, 0b8h, 88h, 48h, 5fh, 5eh, 0cbh                                                            ; 0x320a

_TEXT   ENDS
        END
