; DG4F0CBT.ASM - DGROUP G8 BSS-class tail cell: 514-B zero tail of the
; 650-B BSS block [0x4f0c,0x5196) (spec block 38).
; G8-r1 law (measured, 00:29 boot MAP): the 650-B block = PUTC.OBJ's _BSS
; 1 (`static unsigned char c;`) + 1 TLINK pad + ATEXIT.OBJ's _BSS 128
; (_atexittbl) + SUBALLOC.OBJ's _BSS 6 (_SubAllocClientData; the variant
; source now compiles it) + this 514-B cell. All zeros on disk (the BSS
; law); the zTzname1/zTzname2 slots at 0x518e/0x5192 ride inside the zero
; run and are byte-invisible (measured: the only target relocs into the
; tail are the tzname pair, from the future locale/time TU - no G8
; provider is reloc-constrained).
; FIXPAR (ticket 001-task-fixpar, org 20261023-0226): the tzname slots
; are now PUBLICs @Op57_518e$qnv/@Op57_5192$qnv (zero-byte labels; the
; cell span law puts this 514-B contribution at [0x4f94,0x5196), so the
; labels sit at +506/+510 = 0x518e/0x5192) — the DG4E84T DD fixups
; resolve through them to NE (57,0x518e)/(57,0x5192).
; RETIREMENT: retires when the app/RTL BSS-owner TUs compile (rtl-3
; sec.4: "the app/RTL _BSS set"); DG4F0CT retires from the LINK at G8
; (stays compiled for OBJ-truth, the DG41A4T law).
; Start EVEN. TASM /ml /t.
        .286
_BSS    SEGMENT WORD PUBLIC 'BSS'
        DB      506 dup(0)                             ; [0x4f94,0x518e)
@Op57_518e$qnv LABEL BYTE                              ; 0x518e zTzname1
        DB      4 dup(0)
@Op57_5192$qnv LABEL BYTE                              ; 0x5192 zTzname2
        DB      4 dup(0)                               ; ends 0x5196
_BSS    ENDS
DGROUP  GROUP _BSS
        PUBLIC  @Op57_518e$qnv, @Op57_5192$qnv
        END

