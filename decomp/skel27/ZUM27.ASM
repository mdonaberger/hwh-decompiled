; ZUM27.ASM - the ZUnitMethods in-band data stub: 24 B [0x1320,0x1338)
; of the seg-27 band (MAIN16.DLL ord 27). Closes the -25 ZUM hole: the
; target's table [0x131f,0x1338) 25 B sits at an ODD band offset between
; MID12DA's retf (0x131e) and the zone-A block tail (0x1338), so no
; separate contribution can own it whole (word-pad law: contributions
; start even; MAP-proven). The MEI1380 split makes the seam legal:
;
;   MEI1380A.OBJ  [0x10a4,0x131f) 635 B  the GD10A4 seven + MenuId
;   word-pad       0x131f          1 B  TLINK pads MEI-A's odd 635 end;
;                                       the target spends this byte as
;                                       entry[0]'s high seg-half (ff),
;                                       masked by its own s14:11ff
;                                       fixup - union-masked either way
;   ZUM27.OBJ     [0x1320,0x1338) 24 B  THIS stub
;   MEI1380B.OBJ  [0x1338,0x1594) 604 B the Z trio Z1/Z2/Z3
;
; 635 + 1 + 24 + 604 = 1264 = the MEI1380 zone exactly; band = 7739.
; Target table (iso_extract/MAIN16.DLL band [0x131f,0x1338), file
; [0x42f1f,0x42f38)): ff ff 00 00 | 00 00 00 00 | ff ff 00 00 x4 | 00
; = 6 far entries {s14:11ff, NULL, 1105, 115e, 120c, 1221} + trailing
; 00 (gap-tickets 2026-10-21 sec.2.3; director-verified). The five
; target reloc records: stype 3 at soffs 131f (seg 0xE:0x11ff),
; 1327/132b/132f/1333 (seg 0x1B SELF: the four in-band functions).
; Entries [2..5] here are REAL far fixups to MEI1380A publics (PUBDEF
; strings byte-verified from the post-fold OBJ work/PRW4/MEI2);
; entry[0]'s s14:11ff has no public in our link (owner unknown,
; GD10A4.CPP note) - literal fill per the PCM27/G27FT convention, its
; record retires with the data-table census; entry[1] is NULL with no
; record in the target - exact literal bytes stand.
; _ZUnitMethods keeps the C extern's EXTDEF name (_ZUnitMethods -
; underscore + plain variable name, strings-verified in the post-fold
; OBJ); EXT27.CPP's zero-fill definition RETIRES with this stub
; (duplicate-public law; also retires the ZU5_DATA physical, segs 57
; clean). MEI1380A/B reference it exactly as MEI1380.CPP did.
; NAMED static deltas vs target (see src2/target/zum-ticket-2026-10-21.md):
;   (1) byte 0x131f = TLINK pad fill vs target ff - union-masked;
;   (2) entry[0] record absent + the five table-base stamp records
;       (soffs 0x10e5/0x112e/0x1393/0x1465/0x1524) carry 0x1320 vs the
;       target's 0x131f - relocation-level, image bytes equal (stamps
;       render placeholder halves, value lives in the record);
;       runtime &ZUnitMethods[2] = 0x1328 vs 0x1327 (base+1, statically
;       invisible).
        .286
        EXTRN @PoseRecDestroy$qnvus:FAR       ; band 0x1105
        EXTRN @PoseRecSetup$qnvusl:FAR        ; band 0x115e
        EXTRN @PoseRecNoop$qv:FAR             ; band 0x120c
        EXTRN @PoseRecGetMinus1$qv:FAR        ; band 0x1221
SEG27   SEGMENT WORD PUBLIC 'CODE'
        PUBLIC _ZUnitMethods
_ZUnitMethods LABEL BYTE
        DB 0FFh, 0, 0                   ; entry[0] low 3 B: the seg word's
                                        ; low ff + the 0000 off half; the
                                        ; seg word's HIGH ff = the 0x131f
                                        ; pad byte (s14:11ff fill, no
                                        ; record - owner unknown)
        DB 0, 0, 0, 0                   ; entry[1] NULL - no fixup, the
                                        ; target carries none either
        DD FAR PTR @PoseRecDestroy$qnvus   ; entry[2] -> 0x1105
        DD FAR PTR @PoseRecSetup$qnvusl    ; entry[3] -> 0x115e
        DD FAR PTR @PoseRecNoop$qv         ; entry[4] -> 0x120c
        DD FAR PTR @PoseRecGetMinus1$qv     ; entry[5] -> 0x1221
        DB 0                            ; the target's trailing byte
                                        ; (keeps B's start at 0x1338)
        PUBLIC __ZUMEND
__ZUMEND LABEL BYTE                     ; band 0x1338: the table end =
                                        ; MEI1380B's first byte — the
                                        ; POP1AE2 create-packet's
                                        ; template constant pair (the
                                        ; target's 0xffff:0xffff NE
                                        ; relocs resolve HERE); the
                                        ; public carries the mangled
                                        ; spelling POP1AE2.C++ emits
SEG27   ENDS
        END
