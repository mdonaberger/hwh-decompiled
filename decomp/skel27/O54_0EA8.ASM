; O54_0EA8.ASM - MAIN16.DLL ord-54 cell [0x0ea8,0x0f71) (201 B of 3953; seg 54 gid 0x11a8, fns 30-32; carries the two INBOUND ANCHOR fns @0x0eeb/0x0f2e (11 parked records from LANDED ords 26/27/28/48) - mints @Op54_0eeb$qnv/@Op54_0f2e$qnv; EXT27A/AV/AM scaffold rows retire at wiring).
; Segment md5 cbe3357550aa33e9e0d55de1fbb574c9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 9: st2 x3, st3 x6; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; PUBLICS (offset-pinned, the @Op<seg>_<hex4>$ law): @Op54_0eeb$qnv@0x0eeb, @Op54_0f2e$qnv@0x0f2e.
; The landed ord-26/28 consumers (TU1724/TB9BCC6) bind these through the
; EXT27A/AV/AM inert scaffolds today - the scaffold rows retire when this
; cell set wires (the G2 re-bind; spelling exact, /ml case-sensitive).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG54C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27B.ASM's SEG54C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0ea8 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 092-mintall16 (fn=0, data=2; the 114-name carrier-vacate mint, iso-true):
;   @ErrBox54$qnvt1@0x43 (iso-true 0036:0eeb)
;   @errFmt1$qnv@0x43 (iso-true 0036:0eeb)

        .286

        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR

SEG54C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG54C

        PUBLIC  @Op54_0eeb$qnv, _O54_0eeb
        PUBLIC  @Op54_0f2e$qnv, _O54_0f2e
        PUBLIC  @ErrBox54$qnvt1
        PUBLIC  @errFmt1$qnv

        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0ea8 | st2@ (57,0x3d04) park @0x0ea9
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0eb4 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 001h                              ; 0x0eb9
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0ec2 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 00dh, 0ffh; 0x0ec7
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 022h, 0feh, 083h, 0c4h, 004h, 08bh, 056h; 0x0ed5
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0ee3
@Op54_0eeb$qnv:
_O54_0eeb:
@errFmt1$qnv:
@ErrBox54$qnvt1:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0eeb | st2@ (57,0x3d04) park @0x0eec
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0ef7 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 001h                              ; 0x0efc
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0f05 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 00dh, 0ffh; 0x0f0a
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 0dfh, 0fdh, 083h, 0c4h, 004h, 08bh, 056h; 0x0f18
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0f26
@Op54_0f2e$qnv:
_O54_0f2e:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h            ; 0x0f2e | st2@ (57,0x3d04) park @0x0f2f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0f3a st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 001h                              ; 0x0f3f
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0f48 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 00dh, 0ffh; 0x0f4d
        DB 076h, 008h, 0ffh, 076h, 006h, 00eh, 0e8h, 09ch, 0fdh, 083h, 0c4h, 004h, 08bh, 056h; 0x0f5b
        DB 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh, 0cbh                                    ; 0x0f69

SEG54C  ENDS
        END
