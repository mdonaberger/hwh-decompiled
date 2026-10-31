; U0791B91.ASM - UNLOCK.EXE ord-26 cell [0x0791,0x0b91) (1024 B of 7084; seg 26 gid 0x10c8, census band).
; NEAR TWIN (measured this session): fixup tables identical (17/17); data differs at TWO per-binary immediate sites ([0x013c,0x013e) H=08 1f U=f4 17; [0x0160,0x0162) same pair) - H bodies from HH16 bytes, U bodies from UNLOCK bytes (twin-delta law).
; Segment census: 10 fns (1E-class) 5,562 B + 2 runs 1,522 B = 7,084 checksum-true (both binaries, identical span tables); 17 fixups by-tgt 1:10 37:2 IMP:5; by-stype st3 12 / st5 5; 12 far-call sites; IMP:5 = st5 DDEML imm-lits (parked RAW/DEBT, drags NO IMPORT.LIB rows).
; zone md5 971d3d24526ea9e2648018d607627cf9 fixups 0 span 1024 B
; DEBT CLASSES: st3 -> (1,*) CRT scaffold; (37,0x0e33) neighbor provider (already minted); st5 IMPORT#2:113 x5 DDEML imm-lits (target-true, parked per the import-debt convention; re-bind at the EXE import wiring window).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG26C group in both EXE RSPs target-offset order (splits S43PB2H around the band); BYTE SEGDEF at the 0x0791 start; mints 0.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 004-exe-opens, org run 20261024-0109, lane ExeOpens. PARKED UNWIRED.

        .286

SEG26C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG26C

        DB 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 018h, 066h, 0c1h, 0fah, 008h, 066h, 081h ; 0x0791
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h ; 0x07a0
        DB 026h, 08bh, 057h, 018h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h ; 0x07b0
        DB 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 018h, 066h, 0c1h ; 0x07c0
        DB 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h ; 0x07d0
        DB 026h, 089h, 047h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 01ch, 066h, 025h, 0ffh, 000h ; 0x07e0
        DB 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 01ch, 066h, 0c1h ; 0x07f0
        DB 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h ; 0x0800
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 01ch, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh ; 0x0810
        DB 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh ; 0x0820
        DB 057h, 01ch, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h ; 0x0830
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 01ch, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 020h ; 0x0840
        DB 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh ; 0x0850
        DB 057h, 020h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h ; 0x0860
        DB 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 020h, 066h, 0c1h, 0fah, 010h ; 0x0870
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; 0x0880
        DB 0f0h, 066h, 026h, 08bh, 057h, 020h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0890
        DB 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 020h, 0c4h, 05eh, 0f0h, 066h ; 0x08a0
        DB 026h, 08bh, 047h, 024h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh ; 0x08b0
        DB 0f0h, 066h, 026h, 08bh, 057h, 024h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x08c0
        DB 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 024h ; 0x08d0
        DB 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h ; 0x08e0
        DB 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 024h, 066h, 0c1h, 0fah, 018h, 066h, 081h ; 0x08f0
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 024h ; 0x0900
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 02ah, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h ; 0x0910
        DB 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 02ah, 066h, 0c1h, 0fah, 008h, 066h, 081h ; 0x0920
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h ; 0x0930
        DB 026h, 08bh, 057h, 02ah, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h ; 0x0940
        DB 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 02ah, 066h, 0c1h ; 0x0950
        DB 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h ; 0x0960
        DB 026h, 089h, 047h, 02ah, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 038h, 066h, 025h, 0ffh, 000h ; 0x0970
        DB 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 038h, 066h, 0c1h ; 0x0980
        DB 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h ; 0x0990
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 038h, 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh ; 0x09a0
        DB 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh ; 0x09b0
        DB 057h, 038h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h ; 0x09c0
        DB 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 038h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 03ch ; 0x09d0
        DB 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh ; 0x09e0
        DB 057h, 03ch, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h ; 0x09f0
        DB 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 03ch, 066h, 0c1h, 0fah, 010h ; 0x0a00
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; 0x0a10
        DB 0f0h, 066h, 026h, 08bh, 057h, 03ch, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0a20
        DB 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 03ch, 0c4h, 05eh, 0f0h, 066h ; 0x0a30
        DB 026h, 08bh, 047h, 040h, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh ; 0x0a40
        DB 0f0h, 066h, 026h, 08bh, 057h, 040h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0a50
        DB 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 040h ; 0x0a60
        DB 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h ; 0x0a70
        DB 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 040h, 066h, 0c1h, 0fah, 018h, 066h, 081h ; 0x0a80
        DB 0e2h, 0ffh, 000h, 000h, 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 040h ; 0x0a90
        DB 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 044h, 025h, 0ffh, 000h, 0c1h, 0e0h, 008h, 0c4h, 05eh, 0f0h ; 0x0aa0
        DB 026h, 08bh, 057h, 044h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh, 0c2h, 0c4h, 05eh, 0f0h ; 0x0ab0
        DB 026h, 089h, 047h, 044h, 0c4h, 05eh, 0f0h, 026h, 08bh, 047h, 046h, 025h, 0ffh, 000h, 0c1h, 0e0h ; 0x0ac0
        DB 008h, 0c4h, 05eh, 0f0h, 026h, 08bh, 057h, 046h, 0c1h, 0fah, 008h, 081h, 0e2h, 0ffh, 000h, 00bh ; 0x0ad0
        DB 0c2h, 0c4h, 05eh, 0f0h, 026h, 089h, 047h, 046h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 047h, 048h ; 0x0ae0
        DB 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh ; 0x0af0
        DB 057h, 048h, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h ; 0x0b00
        DB 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 048h, 066h, 0c1h, 0fah, 010h ; 0x0b10
        DB 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h, 00bh, 0c2h, 0c4h, 05eh ; 0x0b20
        DB 0f0h, 066h, 026h, 08bh, 057h, 048h, 066h, 0c1h, 0fah, 018h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0b30
        DB 000h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 089h, 047h, 048h, 0c4h, 05eh, 0f0h, 066h ; 0x0b40
        DB 026h, 08bh, 047h, 04ch, 066h, 025h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e0h, 018h, 0c4h, 05eh ; 0x0b50
        DB 0f0h, 066h, 026h, 08bh, 057h, 04ch, 066h, 0c1h, 0fah, 008h, 066h, 081h, 0e2h, 0ffh, 000h, 000h ; 0x0b60
        DB 000h, 066h, 0c1h, 0e2h, 010h, 066h, 00bh, 0c2h, 0c4h, 05eh, 0f0h, 066h, 026h, 08bh, 057h, 04ch ; 0x0b70
        DB 066h, 0c1h, 0fah, 010h, 066h, 081h, 0e2h, 0ffh, 000h, 000h, 000h, 066h, 0c1h, 0e2h, 008h, 066h ; 0x0b80
        DB 00bh                                        ; 0x0b90

SEG26C  ENDS
        END
