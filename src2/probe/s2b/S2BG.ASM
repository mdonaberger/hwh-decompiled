; S2BG.ASM - S2B probe, CONTROL cell: E5 (mov ax, DGROUP), CODE position.
; Ticket 004-s2bprobe, round 2.  TASM /ml /t.  Throwaway scaffolding.
;
; ROUND-1 FINDING (why this cell changed): the round-1 control asked
; TLINK for `DW SEG DGROUP` from a DATA segment and the record was
; DROPPED.  Re-derivation on the RECPRB artifacts shows the form2b D9
; attribution was wrong - RECPRBD.OBJ's D9 base16/fd55 row (soff 0x18
; in RBDATA) has NO record in RECPRB.DLL; the `02 04 t2=0` row form2b
; cited at ord5 0x090a belongs to the BCC-family data segment (0x9b4
; long), not the TASM cell.  The law both boots prove: base16 fixups
; render additive only from CODE positions; DATA-position base16 drops.
;
; E5 is therefore the IN-TREE ANCHOR FORM, code position (the landing
; law: C0DG.ASM `__GetDGROUP` = `mov ax, DGROUP`; CASTTU EMITTED st2
; DGROUP x8; 12 anchors live in every link-A boot): must render
; (02 04) alg0 add=1 t2=0000 img 00 00, t1 = DGROUP's ordinal.  Owns
; its own cell so no construct rejection can kill run validity.  The
; leading 90 pin distinguishes RB2TG from RB2TM in the map-less
; content fallback (b8 00 00 alone is E2's head).

        .286

; zero-length DGROUP member + group def (the kit's BCC-TU form; makes
; DGROUP a group symbol for the mov without adding a physical segment)
_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

RB2TG   SEGMENT WORD USE16 PUBLIC 'CODE'
        ASSUME  cs:RB2TG

        nop                                   ; 0x0000 (fallback pin)
E5:     mov     ax, DGROUP                    ; b8 00 00, site 0x0002

RB2TG   ENDS
        END
