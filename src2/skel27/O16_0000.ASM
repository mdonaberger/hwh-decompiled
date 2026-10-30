; O16_0000.ASM - MAIN16.DLL ord-16 cell [0x0000,0x012b) (299 B of 3503; seg 16 gid 0x1078, fns 0-1 + runs [0x00cd,0x012b) (94 B)).
; Segment md5 415b63988e4571d15bf77133385af2f9. SINGLE-BINARY (MAIN16.DLL only).
; zone fixups 16: st2 x2, st2+add x2, st3 x12; far-call sites 0.
; DEBT CLASSES: ALL PARKED RAW (image law L9; the G2 record ledger re-binds). The
; segment carries ZERO alg3 WIN87EM sites and ZERO import records (manifest:
; internal-only census reconciled vs segments-manifest.json).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG16C block in
; S27CUT-A/B.RSP directly after the ord-48 block (after O48_1C38.OBJ+, before
; T50TRIO.OBJ); SEG27A.ASM's SEG16C stub byte retires (empty SEGDEF retained).
; WORD SEGDEF (start 0x0000 even).
; GATED by obj_gate.py --asm (TASM-truth). Ticket 004-wave-w1b, org run 20261023-2124, lane WaveW1b.
; MINTS 004-st3-mint (fn=2, data=1, record-demand asserted):
;   @Op16_0000$qnv@0x0000, @Op16_0059$qnv@0x0059, @Op16_00e1$qnv@0x00e1


        .286

        EXTRN   @Op1_3f8a$qnv:FAR
        EXTRN   @Op1_402a$qnv:FAR
        EXTRN   @Op1_4106$qnv:FAR
        EXTRN   @Op51_00be$qnv:FAR
        EXTRN   @Op51_0122$qnv:FAR
        EXTRN   @Op16_012b$qnv:FAR
        EXTRN   @Op1_4862$qnv:FAR
        EXTRN   @Op6_1beb$qnv:FAR

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ASSUME  cs:SEG16C

        PUBLIC  @Op16_0000$qnv, @Op16_0059$qnv, @Op16_00e1$qnv, @Op16_00cd$qnv

@Op16_0000$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh, 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h           ; 0x0000 | st2@ (57,0x087e) park @0x0001
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x000c st3@ (1,0x4106) EMITTED
        DB 056h, 08bh, 076h, 00ah, 066h, 036h, 0ffh, 00eh, 010h, 000h, 066h, 083h, 07eh, 006h; 0x0011
        DB 000h, 074h, 032h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x001f | st2@ (16,0x00cd) park @0x0029
        DB 007h, 0d5h, 000h, 06ah, 000h, 0ffh, 076h, 008h, 0ffh, 076h, 006h                  ; 0x002d
        CALL   FAR PTR @Op51_0122$qnv                                                        ; 0x0038 st3@ (51,0x122) EMITTED
        DB 083h, 0c4h, 006h, 0f7h, 0c6h, 001h, 000h, 074h, 00eh, 0ffh, 076h, 008h, 0ffh, 076h; 0x003d
        DB 006h                                                                              ; 0x004b
        CALL   FAR PTR @Op1_3f8a$qnv                                                         ; 0x004c st3@ (1,0x3f8a) EMITTED
        DB 083h, 0c4h, 004h, 05eh, 01fh, 05dh, 04dh, 0cbh                                   ; 0x0051
@Op16_0059$qnv:
        DB 0b8h, 0ffh, 0ffh, 045h, 055h, 08bh                                               ; 0x0059 | st2@ (57,0x087e) park @0x005a
        DB 0ech, 01eh, 08eh, 0d8h, 033h, 0c0h                                                ; 0x005f
        CALL   FAR PTR @Op1_4106$qnv                                                         ; 0x0065 st3@ (1,0x4106) EMITTED
        DB 066h, 083h, 07eh, 006h, 000h, 075h, 014h, 06ah, 010h                              ; 0x006a
        CALL   FAR PTR @Op1_402a$qnv                                                         ; 0x0073 st3@ (1,0x402a) EMITTED
        DB 083h, 0c4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00bh, 0c2h, 074h, 038h, 066h; 0x0078
        DB 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h                              ; 0x0086
        CALL   FAR PTR @Op51_00be$qnv                                                        ; 0x008f st3@ (51,0xbe) EMITTED
        DB 083h, 0c4h, 008h, 0c4h, 05eh, 006h, 026h, 0c7h, 047h, 002h, 000h, 000h, 026h, 0c7h; 0x0094 | st2@ (16,0x00cd) park @0x009e
        DB 007h, 0d5h, 000h, 0c4h, 05eh, 006h, 066h, 08bh, 046h, 00ah, 066h, 026h, 089h, 047h; 0x00a2
        DB 008h, 0c4h, 05eh, 006h, 066h, 026h, 0c7h, 047h, 004h, 000h, 000h, 000h, 000h, 066h; 0x00b0
        DB 036h, 0ffh, 006h, 010h, 000h, 08bh, 056h, 008h, 08bh, 046h, 006h, 01fh, 05dh, 04dh; 0x00be
        DB 0cbh                                                                             ; 0x00cc
; MINTS TQ4Ledger16 (dev2 tail-of-queue, ord-16 additive home @0x00cd - the
; run start, zero image bytes, the 104 sec-2 edit class):
@Op16_00cd$qnv:
        DD     FAR PTR @Op16_00e1$qnv                                                       ; 0x00cd st3@ (16,0xe1) EMITTED
        DB 000h, 000h, 000h, 000h                                                           ; 0x00d1
        DD     FAR PTR @Op16_0000$qnv                                                       ; 0x00d5 st3@ (16,0x0) EMITTED
        DD     FAR PTR @Op1_4862$qnv                                                        ; 0x00d9 st3@ (1,0x4862) EMITTED
        DD     FAR PTR @Op16_012b$qnv                                                       ; 0x00dd st3@ (16,0x12b) EMITTED
@Op16_00e1$qnv:
        DB 010h, 000h, 003h, 000h, 026h, 000h, 000h, 000h, 077h, 010h, 036h, 000h, 042h, 000h; 0x00e1
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 005h, 000h; 0x00ef
        DB 005h, 000h                                                                       ; 0x00fd
        DD     FAR PTR @Op16_0000$qnv                                                       ; 0x00ff st3@ (16,0x0) EMITTED
        DB 005h, 000h, 046h, 000h, 044h, 079h, 06eh, 056h, 061h, 06ch, 041h, 072h, 072h, 061h; 0x0103
        DB 079h, 042h, 061h, 073h, 065h, 000h                                               ; 0x0111
        DD     FAR PTR @Op6_1beb$qnv                                                        ; 0x0117 st3@ (6,0x1beb) EMITTED
        DB 000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h; 0x011b
        DB 000h, 000h                                                                       ; 0x0129

SEG16C  ENDS
        END
