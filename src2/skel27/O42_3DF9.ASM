; O42_3DF9.ASM - MAIN16.DLL ord-42 cell [0x3df9,0x3ece) (213 B of 16078; seg 42 gid 0x1148, fn [0x3df9,0x3ebc) + tail run [0x3ebc,0x3ece) - BYTE at the odd seam, segment total 16078 even).
; Segment md5 62447501f0557f7e607cf599e60804f1. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 6: st2 x1, st3 x5; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; MINT x2 (the landed-EMITTED law; the w4c ord-29 two-mint
; precedent; the 003-w4c sec.5 pre-authorization CONFIRMED
; this lane's live EXTRN sweep):
;   @Op42_3b4b$qnvt1ul  x1: T349A64 (EXTRN line 200; the
;       EMITTED `call FAR PTR @Op42_3b4b$qnvt1ul` row at
;       line 405)
;   @Op42_3ebc$qnv  x1 (the flags-DD mint, 001-wirew4d): provides
;       the same-seg DD slot conversion at O42_15AB @0x17e7 - the
;       flags law's +1 emitted record (seg flag 0x1c50 -> 0x1d50);
;       zero cross-seg DD candidates exist in the chain (census
;       truth), and same-seg data DD is probe+boot-proven byte-
;       true (recprobe ord2/ord5; the session-36 boot).
; The demanding row is the EMITTED CALL FAR PTR st3 record
; ((42,0x3b4b)) from wired ord 26 at source offset 0x9cf
; (the operand of the 0x9A opcode at 0x9ce; generator
; re-verified the record from the NE fixup table -- the
; landed set's ONLY row into (42,0x3b4b)).  The offset is
; a census6 fn start (generator-asserted).  The name binds
; today to the inert retf scaffold trio in EXT27AM.ASM
; (PUBLIC/label/DB lines 370-372); the landing MINTS the
; real offset-pinned PUBLIC and the EXT27AM trio retires
; at wiring, name-matched, ATOMIC -- duplicate-public
; fatal otherwise.  EXT27AM.OBJ is LINK-A ONLY (S27CUT-A.RSP
; line 187; no link-B row) -- link B untouched.  The
; demanding EMITTED row re-resolves from the inert
; scaffold to REAL ord-42 code (consuming bytes untouched;
; only the provider side re-binds).
; WIRING (documented, NOT applied - CEO routes; lane WireW4c owns
; the wire files): TASM /ml /t; the SEG40C block then the SEG42C
; block as the wave-W4D group AFTER the wave-W4C group (uniform
; cost-rank order: ord 40 rank 43, then ord 42 rank 45; after the
; W1/W2/W3A/W3B/W3C/W3D/W3E/W4A/W4B/W4C groups - all between the
; wave-W1B block at O54_0EA8.OBJ+ and T50TRIO.OBJ in
; S27CUT-A.RSP); LINK A ONLY; SEG27B.ASM's SEG40C stub byte (lines
; 100-102) AND SEG42C stub byte (lines 111-113) retire (empty
; SEGDEFs retained - the stub-byte retirement law; the SEG41C/
; SEG43C blocks in the same file are the in-file precedent).  The
; pre-flight found NO PQ0E6E-class partial carrier for either
; segment - zero -zCSEG40C/-zCSEG42C tokens exist; nothing else
; to pull from any RSP tail.  See src2/target/w4d-manifest.md for
; the full choreography, the per-ord DD-flags note, census
; reconciliation, and the hub verdicts.
; BYTE SEGDEF (start 0x3df9 ODD - the odd-start law).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 003-w4d, org run 20261024-0800, lane W4d.

        .286

        PUBLIC  @Op42_3df9$qnv
SEG42C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG42C

        PUBLIC  _O42_3df9                   ; T32MINT T2 re-home mint (readout 102): iso-true 42:0x3df9 = base 0x3df9 + idx 0x0 (cell base; iso demand record 53:0x1a8f)
_O42_3df9:
@Op42_3df9$qnv:
        DB      0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h, 0B8h, 012h, 000h, 09Ah  ; 0x3df9 | 0x3df9 | st2@ (57,0x2a6e) park @0x3dfa
        DB 0ffh, 0ffh, 000h, 000h, 066h, 0c7h, 046h, 0ech, 000h, 000h, 000h, 000h, 016h, 08dh ; 0x3e07 | st3@ (1,0x4106) park @0x3e07
        DB 046h, 0f6h, 050h, 016h, 08dh, 046h, 0fah, 050h, 0c4h, 05eh, 006h, 026h, 0ffh, 077h ; 0x3e15
        DB 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 00ch, 066h ; 0x3e23 | st3@ (2,0x0ec1) park @0x3e29
        DB 08bh, 046h, 0fah, 066h, 040h, 066h, 03bh, 046h, 0f6h, 075h, 073h, 066h, 06ah, 000h ; 0x3e31
        DB 066h, 06ah, 000h, 066h, 06ah, 000h, 066h, 08bh, 046h, 0fah, 066h, 040h, 066h, 050h ; 0x3e3f
        DB 066h, 0ffh, 076h, 0fah, 016h, 08dh, 046h, 0f0h, 050h, 0c4h, 05eh, 006h, 026h, 0ffh ; 0x3e4d
        DB 077h, 068h, 026h, 0ffh, 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 01ch ; 0x3e5b | st3@ (2,0x0bde) park @0x3e62
        DB 08ah, 046h, 0f0h, 098h, 03dh, 0fah, 0ffh, 075h, 03dh, 066h, 06ah, 000h, 066h, 06ah ; 0x3e69
        DB 0ffh, 066h, 0ffh, 076h, 0fah, 0c4h, 05eh, 006h, 026h, 0ffh, 077h, 068h, 026h, 0ffh ; 0x3e77
        DB 077h, 066h, 09ah, 0ffh, 0ffh, 000h, 000h, 083h, 0c4h, 010h, 089h, 056h, 0f4h, 089h ; 0x3e85 | st3@ (2,0x1165) park @0x3e88
        DB 046h, 0f2h, 066h, 083h, 07eh, 0f2h, 000h, 074h, 013h, 0c4h, 05eh, 0f2h, 066h, 026h ; 0x3e93
        DB 083h, 07fh, 004h, 009h, 075h, 008h, 066h, 08bh, 046h, 0f2h, 066h, 089h, 046h, 0ech ; 0x3ea1
        DB 08bh, 056h, 0eeh, 08bh, 046h, 0ech, 08dh, 066h, 0feh, 01fh, 05dh, 04dh, 0cbh ; 0x3eaf
        ; FLAGS-DD MINT (001-wirew4d, org 20261024-0900): the offset-pinned
        ; public at 0x3ebc (census6 fn start, the 18-B tail run) provides
        ; the same-seg DD slot conversion at O42_15AB @0x17e7 (the flags
        ; law +1 emitted record; same-seg data DD probe+boot-proven
        ; byte-true - recprobe ord2/ord5).
        PUBLIC  @Op42_3ebc$qnv
@Op42_3ebc$qnv:
        DB 004h, 000h, 090h, 020h, 00ah, 000h, 0ffh, 0ffh, 000h, 000h, 054h, 06fh, 06bh, 065h ; 0x3ebc | st3@ (8,0x2394) park @0x3ec2
        DB 06eh, 020h, 02ah, 000h                          ; 0x3eca

SEG42C  ENDS
        END
