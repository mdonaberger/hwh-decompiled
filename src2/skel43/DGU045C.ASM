; DGU045C.ASM - skel43 ord-43 (DGROUP) block 14 zone, [0x045c,0x0584) = 296 B of UNLOCK.EXE ord 43, bytes verbatim.
; ticket 005-exe-f2-43 (org run 20261027-1100, lane ExeF2).
; twin shift -1810 vs the HH16 layout (measured sync; byte-verified shared).
; DD carriers (all sites ff ff 00 00 loader cells; TLINK emits the POINTER records; the cand DGDDE sites boot-prove
;   the same-OBJ self-DD emission):
;   site 0x045c -> (43,0x0584)
;   site 0x0464 -> (43,0x0593)
;   site 0x046c -> (43,0x059f)
;   site 0x0474 -> (43,0x05ae)
;   site 0x047c -> (43,0x05ba)
;   site 0x0484 -> (43,0x05c7)
;   site 0x048c -> (43,0x05db)
;   site 0x0494 -> (43,0x05f1)
;   site 0x049c -> (43,0x0607)
;   site 0x04a4 -> (43,0x061d)
;   site 0x04ac -> (43,0x0635)
;   site 0x04b4 -> (43,0x0649)
;   site 0x04bc -> (43,0x0651)
;   site 0x04c4 -> (43,0x066a)
;   site 0x04cc -> (43,0x0678)
;   site 0x04d4 -> (43,0x0686)
;   site 0x04dc -> (43,0x0694)
;   site 0x04e4 -> (43,0x06a4)
;   site 0x04ec -> (43,0x06b8)
;   site 0x04f4 -> (43,0x06d0)
;   site 0x04fc -> (43,0x06dd)
;   site 0x0504 -> (43,0x06e8)
;   site 0x050c -> (43,0x06fb)
;   site 0x0514 -> (43,0x0709)
;   site 0x051c -> (43,0x071b)
;   site 0x0524 -> (43,0x072d)
;   site 0x052c -> (43,0x073f)
;   site 0x0534 -> (43,0x0751)
;   site 0x053c -> (43,0x075a)
;   site 0x0544 -> (43,0x076c)
;   site 0x054c -> (43,0x077c)
;   site 0x0554 -> (43,0x078d)
;   site 0x055c -> (43,0x079f)
;   site 0x0564 -> (43,0x07b0)
;   site 0x056c -> (43,0x07c3)
;   site 0x0574 -> (43,0x07d6)
; ST5 imm-lit DEBT rows: none carry fixup records in ord 43 (all 144/140 records are st3); offset-bearing literals
;   ride DB-verbatim, target-true per binary (EXE DGROUP cutover rebind).
; WIRING (handoff to the EXT43/RSP round; this lane does not wire): DGROUP group order
;   NULL,_DATA[,_FPSEG,_INIT_,_EXIT_],_BSS; slot per the owner-TU map; DEF ordinal 43 = DGROUP auto-last (no DEF edit).
;   Falsifier cells: NOT wired (C0WG.ASM owns the head).
; obj_gate --asm 0-drift vs this binary's iso window.
        .286
        EXTRN   @Op43_0584$qnv:FAR
        EXTRN   @Op43_0593$qnv:FAR
        EXTRN   @Op43_059f$qnv:FAR
        EXTRN   @Op43_05ae$qnv:FAR
        EXTRN   @Op43_05ba$qnv:FAR
        EXTRN   @Op43_05c7$qnv:FAR
        EXTRN   @Op43_05db$qnv:FAR
        EXTRN   @Op43_05f1$qnv:FAR
        EXTRN   @Op43_0607$qnv:FAR
        EXTRN   @Op43_061d$qnv:FAR
        EXTRN   @Op43_0635$qnv:FAR
        EXTRN   @Op43_0649$qnv:FAR
        EXTRN   @Op43_0651$qnv:FAR
        EXTRN   @Op43_066a$qnv:FAR
        EXTRN   @Op43_0678$qnv:FAR
        EXTRN   @Op43_0686$qnv:FAR
        EXTRN   @Op43_0694$qnv:FAR
        EXTRN   @Op43_06a4$qnv:FAR
        EXTRN   @Op43_06b8$qnv:FAR
        EXTRN   @Op43_06d0$qnv:FAR
        EXTRN   @Op43_06dd$qnv:FAR
        EXTRN   @Op43_06e8$qnv:FAR
        EXTRN   @Op43_06fb$qnv:FAR
        EXTRN   @Op43_0709$qnv:FAR
        EXTRN   @Op43_071b$qnv:FAR
        EXTRN   @Op43_072d$qnv:FAR
        EXTRN   @Op43_073f$qnv:FAR
        EXTRN   @Op43_0751$qnv:FAR
        EXTRN   @Op43_075a$qnv:FAR
        EXTRN   @Op43_076c$qnv:FAR
        EXTRN   @Op43_077c$qnv:FAR
        EXTRN   @Op43_078d$qnv:FAR
        EXTRN   @Op43_079f$qnv:FAR
        EXTRN   @Op43_07b0$qnv:FAR
        EXTRN   @Op43_07c3$qnv:FAR
        EXTRN   @Op43_07d6$qnv:FAR
_DATA   SEGMENT WORD PUBLIC 'DATA'
        DD      FAR PTR @Op43_0584$qnv                 ; 0x045c -> (43,0x0584) EMITTED
        DB 001h, 000h, 000h, 000h                      ; 0x0460
        DD      FAR PTR @Op43_0593$qnv                 ; 0x0464 -> (43,0x0593) EMITTED
        DB 002h, 000h, 000h, 000h                      ; 0x0468
        DD      FAR PTR @Op43_059f$qnv                 ; 0x046c -> (43,0x059f) EMITTED
        DB 003h, 000h, 000h, 000h                      ; 0x0470
        DD      FAR PTR @Op43_05ae$qnv                 ; 0x0474 -> (43,0x05ae) EMITTED
        DB 004h, 000h, 000h, 000h                      ; 0x0478
        DD      FAR PTR @Op43_05ba$qnv                 ; 0x047c -> (43,0x05ba) EMITTED
        DB 005h, 000h, 000h, 000h                      ; 0x0480
        DD      FAR PTR @Op43_05c7$qnv                 ; 0x0484 -> (43,0x05c7) EMITTED
        DB 006h, 000h, 000h, 000h                      ; 0x0488
        DD      FAR PTR @Op43_05db$qnv                 ; 0x048c -> (43,0x05db) EMITTED
        DB 007h, 000h, 000h, 000h                      ; 0x0490
        DD      FAR PTR @Op43_05f1$qnv                 ; 0x0494 -> (43,0x05f1) EMITTED
        DB 008h, 000h, 000h, 000h                      ; 0x0498
        DD      FAR PTR @Op43_0607$qnv                 ; 0x049c -> (43,0x0607) EMITTED
        DB 009h, 000h, 000h, 000h                      ; 0x04a0
        DD      FAR PTR @Op43_061d$qnv                 ; 0x04a4 -> (43,0x061d) EMITTED
        DB 00ah, 000h, 000h, 000h                      ; 0x04a8
        DD      FAR PTR @Op43_0635$qnv                 ; 0x04ac -> (43,0x0635) EMITTED
        DB 00bh, 000h, 000h, 000h                      ; 0x04b0
        DD      FAR PTR @Op43_0649$qnv                 ; 0x04b4 -> (43,0x0649) EMITTED
        DB 00ch, 000h, 000h, 000h                      ; 0x04b8
        DD      FAR PTR @Op43_0651$qnv                 ; 0x04bc -> (43,0x0651) EMITTED
        DB 000h, 010h, 000h, 000h                      ; 0x04c0
        DD      FAR PTR @Op43_066a$qnv                 ; 0x04c4 -> (43,0x066a) EMITTED
        DB 001h, 010h, 000h, 000h                      ; 0x04c8
        DD      FAR PTR @Op43_0678$qnv                 ; 0x04cc -> (43,0x0678) EMITTED
        DB 002h, 010h, 000h, 000h                      ; 0x04d0
        DD      FAR PTR @Op43_0686$qnv                 ; 0x04d4 -> (43,0x0686) EMITTED
        DB 003h, 010h, 000h, 000h                      ; 0x04d8
        DD      FAR PTR @Op43_0694$qnv                 ; 0x04dc -> (43,0x0694) EMITTED
        DB 004h, 010h, 000h, 000h                      ; 0x04e0
        DD      FAR PTR @Op43_06a4$qnv                 ; 0x04e4 -> (43,0x06a4) EMITTED
        DB 005h, 010h, 000h, 000h                      ; 0x04e8
        DD      FAR PTR @Op43_06b8$qnv                 ; 0x04ec -> (43,0x06b8) EMITTED
        DB 006h, 010h, 000h, 000h                      ; 0x04f0
        DD      FAR PTR @Op43_06d0$qnv                 ; 0x04f4 -> (43,0x06d0) EMITTED
        DB 007h, 010h, 000h, 000h                      ; 0x04f8
        DD      FAR PTR @Op43_06dd$qnv                 ; 0x04fc -> (43,0x06dd) EMITTED
        DB 008h, 010h, 000h, 000h                      ; 0x0500
        DD      FAR PTR @Op43_06e8$qnv                 ; 0x0504 -> (43,0x06e8) EMITTED
        DB 009h, 010h, 000h, 000h                      ; 0x0508
        DD      FAR PTR @Op43_06fb$qnv                 ; 0x050c -> (43,0x06fb) EMITTED
        DB 00ah, 010h, 000h, 000h                      ; 0x0510
        DD      FAR PTR @Op43_0709$qnv                 ; 0x0514 -> (43,0x0709) EMITTED
        DB 00bh, 010h, 000h, 000h                      ; 0x0518
        DD      FAR PTR @Op43_071b$qnv                 ; 0x051c -> (43,0x071b) EMITTED
        DB 00ch, 010h, 000h, 000h                      ; 0x0520
        DD      FAR PTR @Op43_072d$qnv                 ; 0x0524 -> (43,0x072d) EMITTED
        DB 000h, 020h, 000h, 000h                      ; 0x0528
        DD      FAR PTR @Op43_073f$qnv                 ; 0x052c -> (43,0x073f) EMITTED
        DB 001h, 020h, 000h, 000h                      ; 0x0530
        DD      FAR PTR @Op43_0751$qnv                 ; 0x0534 -> (43,0x0751) EMITTED
        DB 002h, 020h, 000h, 000h                      ; 0x0538
        DD      FAR PTR @Op43_075a$qnv                 ; 0x053c -> (43,0x075a) EMITTED
        DB 000h, 030h, 000h, 000h                      ; 0x0540
        DD      FAR PTR @Op43_076c$qnv                 ; 0x0544 -> (43,0x076c) EMITTED
        DB 001h, 030h, 000h, 000h                      ; 0x0548
        DD      FAR PTR @Op43_077c$qnv                 ; 0x054c -> (43,0x077c) EMITTED
        DB 002h, 030h, 000h, 000h                      ; 0x0550
        DD      FAR PTR @Op43_078d$qnv                 ; 0x0554 -> (43,0x078d) EMITTED
        DB 003h, 030h, 000h, 000h                      ; 0x0558
        DD      FAR PTR @Op43_079f$qnv                 ; 0x055c -> (43,0x079f) EMITTED
        DB 000h, 040h, 000h, 000h                      ; 0x0560
        DD      FAR PTR @Op43_07b0$qnv                 ; 0x0564 -> (43,0x07b0) EMITTED
        DB 001h, 040h, 000h, 000h                      ; 0x0568
        DD      FAR PTR @Op43_07c3$qnv                 ; 0x056c -> (43,0x07c3) EMITTED
        DB 000h, 050h, 000h, 000h                      ; 0x0570
        DD      FAR PTR @Op43_07d6$qnv                 ; 0x0574 -> (43,0x07d6) EMITTED
        DB 000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h ; 0x0578
        DB 001h, 000h, 000h, 000h                      ; 0x0580
_DATA   ENDS
DGROUP  GROUP _DATA
        END
