; CGPADU.ASM - UNLOCK.EXE ord-1 _TEXT INITCB pad [0x0000,0x000c) (12 B; the
;         CodeGuard CGINITCB init-head pad zone, DB-VERBATIM from this
;         side's own iso seg-1 [0,0xc): eb 0a "CGINITCB" b8 00).
; SPLIT LAW (ticket 005-seg1-split, org run 20261029-1700, lane Seg1Split):
;         the head 12 B move OUT of C0WU.ASM (420 -> 408) into this pad
;         module so the skel43 link model matches the campaign order
;         table exactly (src2/target/seg1-order.txt: INITCB [0x0000,
;         0x000c) + C0W [0x000c,0x01a4); pad_check seam 12 + 408 = 420).
;         Links FIRST in seg-1 order, BEFORE C0WU.OBJ (both RSPs).
; TWIN LAW: the 12 head bytes are IDENTICAL H<->U (measured this session:
;         HH16 == UNLOCK eb 0a 43 47 49 4e 49 54 43 42 b8 00) - one
;         authoring pass, two per-side files (CGPADH from HH16, CGPADU
;         from UNLOCK) per the C0WH/C0WU twin-cell law.
; FIXUPS: NONE - zero publics, zero EXTRNs, zero fixup records (the iso
;         seg-1 record census starts at 0x13, inside C0W's zone).  The
;         ENTRY (026): CGINIT = the link's MODEND start-address carrier; the
;         iso entry is 1:0x0000 = this jmp byte.  Exactly ONE carrier
;         per link: C0WH/C0WU are bare END (026).
; ALIGNMENT: SEGDEF BYTE PUBLIC 'CODE' - matches C0W's own SEGDEF law
;         (C0WH header, SEGMENT BYTE first-definer paragraph).  No
;         DGROUP rows: the NULL/_DATA scaffold stays C0WH/C0WU's alone.
; Gates: obj_gate --asm 0-drift [0x0000,0x000c) vs the iso slice; TASM
;         /ml /t; pad_check INITCB seam (12 B -> C0W starts 0x000c).
;         Ticket 005-seg1-split, org run 20261029-1700, lane Seg1Split.

        .286

_TEXT   SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:_TEXT

CGINIT:
        DB 0ebh, 00ah, 043h, 047h, 049h, 04eh, 049h, 054h, 043h, 042h, 0b8h, 000h ; 0x0000

_TEXT   ENDS

        END     CGINIT
