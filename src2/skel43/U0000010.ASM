; U0000010.ASM - UNLOCK.EXE ord-42, the 16-B twin-identical DATA island [0x0000,0x0010) (the freebie row; flags 0x0c51, minalloc 16).
; MEASURED (this session): HH16 md5 == UNLOCK md5 == b71437204e91474018263d871ca374e0; ZERO fixups on either side; bytes 00010100 00000001 00010000 00010101. ONE authoring pass serves both EXEs (the 17th identical twin per twin-map's 16-segment law + this one).
; WIRING (documented, NOT applied - CEO routes): TASM /ml /t; SEG42D slots AFTER the ord-41 cells and BEFORE the CWL lib rows in both RSPs (first-appearance law puts it at 42 once the CWL rows retire into the CRT spine; in the current 44-seg skeleton it lands as a NEW seg and DGROUP auto-last moves 44->45 - trajectory step, target shape is nseg 43 with DGROUP at 43). Flags row: target 0x0c51 vs DGROUP 0x0d51 - bit 0x100 is a DEF/link-level lever, same class as the G8 flags row; no OBJ-side lever exists host-side.
; SESSION-19/20 LAW: DB-verbatim + far-call mnemonics only; gated by obj_gate.py --asm (TASM-truth). Ticket 003-task-p2-mass, org run 20261022-2300, lane P2Mass. PARKED UNWIRED.

        .286

; CLASS LAW (005-r1, boot 2026-10-23 00:51): TLINK's predeclared DGROUP
; auto-absorbs CLASS 'DATA' publics - the first boot rendered DGROUP
; 4,750+16=4,766 / 2,644+16=2,660 with no 42nd row. The standalone-data
; family is 'FAR_DATA' (the C0W _FARDATA precedent, the MAP's
; _FARDATA FAR_DATA rows) - not a predeclared-DGROUP class, so SEG42D
; links as its OWN physical at DEF ordinal 42. Bytes untouched.
SEG42D  SEGMENT WORD PUBLIC 'FAR_DATA'

        DB 000h, 001h, 001h, 000h, 000h, 000h, 000h, 001h, 000h, 001h, 000h, 000h, 000h, 001h, 001h, 001h ; 0x0000
; EXTRN demanded: none

SEG42D  ENDS
        END
