; XPERR27.ASM - the PERROR.OBJ DGROUP-side twin (Q5 tranche A,
; ticket 002-m16-q5-vacate, org run 20261027-1100). The
; PERROR SEG53C side retires: every SEG53C public measured
; zero live demand (readout 002-m16-q5-vacate D2, re-run
; 20261027 pre-edit, rc in 003-m16-q5-wiring). The DGROUP
; sides below are the vendor's byte-for-byte (LEDATA-verbatim,
; fixup sites are linker-supplied); the RSP slot is kept, so
; the ord-57 DGROUP image and every later instance stay put.
; The EXTDEF set is the vendor's, kept verbatim per D3
; (demand-surface parity). _BSS stays un-initialized (no
; LEDATA), exactly like the vendor. TASM /ml /t.
        .286
        EXTRN   __streams:FAR
; 100-mintaudit: EXTRN _fputs DELETED (unreferenced; CWL-pull class)
        EXTRN   _errno:FAR
_DATA	SEGMENT WORD PUBLIC 'DATA'
__sys_errlist:
        DD      FAR PTR xd0c2
        DD      FAR PTR xd0ca
        DD      FAR PTR xd0e2
        DD      FAR PTR xd0fc
        DD      FAR PTR xd10b
        DD      FAR PTR xd11f
        DD      FAR PTR xd131
        DD      FAR PTR xd141
        DD      FAR PTR xd156
        DD      FAR PTR xd168
        DD      FAR PTR xd185
        DD      FAR PTR xd199
        DD      FAR PTR xd1a8
        DD      FAR PTR xd1bc
        DD      FAR PTR xd1c9
        DD      FAR PTR xd1ca
        DD      FAR PTR xd1d9
        DD      FAR PTR xd1ff
        DD      FAR PTR xd20f
        DD      FAR PTR xd21d
        DD      FAR PTR xd22e
        DD      FAR PTR xd23f
        DD      FAR PTR xd251
        DD      FAR PTR xd263
        DD      FAR PTR xd264
        DD      FAR PTR xd265
        DD      FAR PTR xd266
        DD      FAR PTR xd267
        DD      FAR PTR xd268
        DD      FAR PTR xd269
        DD      FAR PTR xd26a
        DD      FAR PTR xd26b
        DD      FAR PTR xd26c
        DD      FAR PTR xd26d
        DD      FAR PTR xd27b
        DD      FAR PTR xd28c
        DD      FAR PTR xd2a0
        DD      FAR PTR xd2b2
        DD      FAR PTR xd2b3
        DD      FAR PTR xd2b4
        DD      FAR PTR xd2b5
        DD      FAR PTR xd2b6
        DD      FAR PTR xd2b7
        DD      FAR PTR xd2b8
        DD      FAR PTR xd2b9
        DD      FAR PTR xd2ba
        DD      FAR PTR xd2bb
        DD      FAR PTR xd2bc
__sys_nerr:
        DB      030h, 000h
xd0c2:
        DB      045h, 072h, 072h, 06Fh, 072h, 020h, 030h, 000h
xd0ca:
        DB      049h, 06Eh, 076h, 061h, 06Ch, 069h, 064h, 020h, 066h, 075h, 06Eh, 063h, 074h, 069h, 06Fh, 06Eh
        DB      020h, 06Eh, 075h, 06Dh, 062h, 065h, 072h, 000h
xd0e2:
        DB      04Eh, 06Fh, 020h, 073h, 075h, 063h, 068h, 020h, 066h, 069h, 06Ch, 065h, 020h, 06Fh, 072h, 020h
        DB      064h, 069h, 072h, 065h, 063h, 074h, 06Fh, 072h, 079h, 000h
xd0fc:
        DB      050h, 061h, 074h, 068h, 020h, 06Eh, 06Fh, 074h, 020h, 066h, 06Fh, 075h, 06Eh, 064h, 000h
xd10b:
        DB      054h, 06Fh, 06Fh, 020h, 06Dh, 061h, 06Eh, 079h, 020h, 06Fh, 070h, 065h, 06Eh, 020h, 066h, 069h
        DB      06Ch, 065h, 073h, 000h
xd11f:
        DB      050h, 065h, 072h, 06Dh, 069h, 073h, 073h, 069h, 06Fh, 06Eh, 020h, 064h, 065h, 06Eh, 069h, 065h
        DB      064h, 000h
xd131:
        DB      042h, 061h, 064h, 020h, 066h, 069h, 06Ch, 065h, 020h, 06Eh, 075h, 06Dh, 062h, 065h, 072h, 000h
xd141:
        DB      04Dh, 065h, 06Dh, 06Fh, 072h, 079h, 020h, 061h, 072h, 065h, 06Eh, 061h, 020h, 074h, 072h, 061h
        DB      073h, 068h, 065h, 064h, 000h
xd156:
        DB      04Eh, 06Fh, 074h, 020h, 065h, 06Eh, 06Fh, 075h, 067h, 068h, 020h, 06Dh, 065h, 06Dh, 06Fh, 072h
        DB      079h, 000h
xd168:
        DB      049h, 06Eh, 076h, 061h, 06Ch, 069h, 064h, 020h, 06Dh, 065h, 06Dh, 06Fh, 072h, 079h, 020h, 062h
        DB      06Ch, 06Fh, 063h, 06Bh, 020h, 061h, 064h, 064h, 072h, 065h, 073h, 073h, 000h
xd185:
        DB      049h, 06Eh, 076h, 061h, 06Ch, 069h, 064h, 020h, 065h, 06Eh, 076h, 069h, 072h, 06Fh, 06Eh, 06Dh
        DB      065h, 06Eh, 074h, 000h
xd199:
        DB      049h, 06Eh, 076h, 061h, 06Ch, 069h, 064h, 020h, 066h, 06Fh, 072h, 06Dh, 061h, 074h, 000h
xd1a8:
        DB      049h, 06Eh, 076h, 061h, 06Ch, 069h, 064h, 020h, 061h, 063h, 063h, 065h, 073h, 073h, 020h, 063h
        DB      06Fh, 064h, 065h, 000h
xd1bc:
        DB      049h, 06Eh, 076h, 061h, 06Ch, 069h, 064h, 020h, 064h, 061h, 074h, 061h, 000h
xd1c9:
        DB      000h
xd1ca:
        DB      04Eh, 06Fh, 020h, 073h, 075h, 063h, 068h, 020h, 064h, 065h, 076h, 069h, 063h, 065h, 000h
xd1d9:
        DB      041h, 074h, 074h, 065h, 06Dh, 070h, 074h, 065h, 064h, 020h, 074h, 06Fh, 020h, 072h, 065h, 06Dh
        DB      06Fh, 076h, 065h, 020h, 063h, 075h, 072h, 072h, 065h, 06Eh, 074h, 020h, 064h, 069h, 072h, 065h
        DB      063h, 074h, 06Fh, 072h, 079h, 000h
xd1ff:
        DB      04Eh, 06Fh, 074h, 020h, 073h, 061h, 06Dh, 065h, 020h, 064h, 065h, 076h, 069h, 063h, 065h, 000h
xd20f:
        DB      04Eh, 06Fh, 020h, 06Dh, 06Fh, 072h, 065h, 020h, 066h, 069h, 06Ch, 065h, 073h, 000h
xd21d:
        DB      049h, 06Eh, 076h, 061h, 06Ch, 069h, 064h, 020h, 061h, 072h, 067h, 075h, 06Dh, 065h, 06Eh, 074h
        DB      000h
xd22e:
        DB      041h, 072h, 067h, 020h, 06Ch, 069h, 073h, 074h, 020h, 074h, 06Fh, 06Fh, 020h, 062h, 069h, 067h
        DB      000h
xd23f:
        DB      045h, 078h, 065h, 063h, 020h, 066h, 06Fh, 072h, 06Dh, 061h, 074h, 020h, 065h, 072h, 072h, 06Fh
        DB      072h, 000h
xd251:
        DB      043h, 072h, 06Fh, 073h, 073h, 02Dh, 064h, 065h, 076h, 069h, 063h, 065h, 020h, 06Ch, 069h, 06Eh
        DB      06Bh, 000h
xd263:
        DB      000h
xd264:
        DB      000h
xd265:
        DB      000h
xd266:
        DB      000h
xd267:
        DB      000h
xd268:
        DB      000h
xd269:
        DB      000h
xd26a:
        DB      000h
xd26b:
        DB      000h
xd26c:
        DB      000h
xd26d:
        DB      04Dh, 061h, 074h, 068h, 020h, 061h, 072h, 067h, 075h, 06Dh, 065h, 06Eh, 074h, 000h
xd27b:
        DB      052h, 065h, 073h, 075h, 06Ch, 074h, 020h, 074h, 06Fh, 06Fh, 020h, 06Ch, 061h, 072h, 067h, 065h
        DB      000h
xd28c:
        DB      046h, 069h, 06Ch, 065h, 020h, 061h, 06Ch, 072h, 065h, 061h, 064h, 079h, 020h, 065h, 078h, 069h
        DB      073h, 074h, 073h, 000h
xd2a0:
        DB      050h, 06Fh, 073h, 073h, 069h, 062h, 06Ch, 065h, 020h, 064h, 065h, 061h, 064h, 06Ch, 06Fh, 063h
        DB      06Bh, 000h
xd2b2:
        DB      000h
xd2b3:
        DB      000h
xd2b4:
        DB      000h
xd2b5:
        DB      000h
xd2b6:
        DB      000h
xd2b7:
        DB      000h
xd2b8:
        DB      000h
xd2b9:
        DB      000h
xd2ba:
        DB      000h
xd2bb:
        DB      000h
xd2bc:
        DB      000h, 055h, 06Eh, 06Bh, 06Eh, 06Fh, 077h, 06Eh, 020h, 065h, 072h, 072h, 06Fh, 072h, 000h, 03Ah
        DB      020h, 000h, 00Ah, 000h
_DATA	ENDS
DGROUP	GROUP _DATA
        PUBLIC  __sys_errlist, __sys_nerr
        END
