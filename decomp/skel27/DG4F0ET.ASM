; DG4F0ET.ASM - the atexit.c _BSS twin: `char __atexittbl[128]` (the
; atexit function-pointer table) in the _BSS class block. [0x4f0e,0x4f8e)
; = 128 B of MAIN16.DLL ord 57, zeros (029-corridor-fix, org run
; 20261023-2124, 2026-10-23).
;
; WHY (the 029 law, see T48B8AT.ASM/DG4A6CT.ASM): EXIT.OBJ EXTDEFs
; __atexittbl; unwiring the vendor ATEXIT member removes the only
; provider - this cell restores it without dragging the member's _DATA
; out of its corridor home.
;
; BSS-ORDER LEDGER (corrects the G8 note, measured from the target's own
; operand at ord-1 0x48dd): the TARGET renders __atexittbl at DGROUP
; 0x50c6 = BSS+186 - i.e. the vendor's BSS block is [186 B][atexit 128
; @0x50c6,0x5146][80 B], NOT atexit-first as the G8 128+6+516 sum
; assumed. Under the 029 wiring this cell lands [0x4f0e,0x4f8e)
; (PUTC._BSS 1 B @0x4f0c + WORD pad): block order PUTC 1 / atexit 128 /
; SUBALLOC 6 / DG4F0CBT 514 closes 0x5196 EXACT (650 = the 0x28a law).
; The BSS interior is disk-zeros in every arrangement (image-neutral);
; the resolved __atexittbl value flows only into SEG53C's parked EXIT
; code (unobserved by the gates). The 0x50c6-exact home is deferred to
; the seg-53 landing ticket (it would need a 186-B BSS predecessor cell;
; zero gate value today).
;
; SHAPE NOTE: `128 dup(000h)` is INITIALIZED zeros (TASM emits LEDATA;
; the vendor member emitted an uninitialized SEGDEF-only _BSS). Image
; identical - the block is disk-zeros either way; record-layer debt +1
; LEDATA (the L9 law).
;
; WIRING (spec for lane 002): S27CUT-A.RSP corridor line - insert
; DG4F0ET.OBJ next to DG4A6CT.OBJ (before EXIT.OBJ). TASM /ml /t.
        .286
_BSS    SEGMENT WORD PUBLIC 'BSS'
        PUBLIC  __atexittbl
__atexittbl LABEL BYTE
        DB      128 dup(000h)
_BSS    ENDS
DGROUP  GROUP _BSS
        END
