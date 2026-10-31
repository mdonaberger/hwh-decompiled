; SEG27A.ASM - leading scaffold segments SEG02C..SEG25C (24 placeholders).
; Ordinal cushion for the seg-27 link: boot-4 MAP law - the pre-band
; contributes ONE physical segment (the merged _TEXT: C0DL + EXT27
; -zC_TEXT + SKELD16 -zC_TEXT + EXT27A; the -zC_TEXT SKELD merge
; removed the phase-C second physical) - so 25 leading stubs (24 here
; + SEG26C in SEG27AO) put the band at ord 27 with DGROUP last at 57,
; once the six lib-pull stubs keep CWL's _TEXTB/_TEXTC out (§7).
; SCAFFOLD: each segment is one never-called retf byte; retires as the
; real MAIN16 ords are authored (Phase D).
        .286

SEG02C  SEGMENT BYTE PUBLIC 'CODE'
                                        ; the stub byte RETIRES - the
                                        ; ord-2 cell set is the landing
                                        ; (seg-2 wiring 20261023, ticket
                                        ; 002-wire-compose: 12 DB-verbatim
                                        ; cells, 7,799 EXACT, ord 2, gid
                                        ; 0x1008; the LIBMAIN/__WEP/
                                        ; _SCRIPTMAIN publics land in
                                        ; the cells per the parked plan;
                                        ; an intact cushion byte would append
                                        ; past the landing = 7,800)
                                        ; BYTE, not the TASM WORD default
                                        ; (001-compose31, org 20261023-2328,
                                        ; the pad law v2 - TLINK extends the
                                        ; running length to a declaring
                                        ; module's alignment EVEN AT ZERO
                                        ; CONTRIBUTION: this empty WORD stub
                                        ; processed after S2TAIL's odd 7,799
                                        ; close rendered the 23:26 ord-2 +1
                                        ; = the trailing 00 at [7,799])
SEG02C  ENDS

SEG03C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG03C stub byte RETIRED (w1-compose, org 20261023-2235): the O3 cell
        ; owns the segment now - the SEG48C law (empty SEGDEF retained,
        ; the real cell is the sole contributor)
SEG03C  ENDS

SEG04C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG04C stub byte RETIRED (001-wirew4, org 20261024-0705): the O4
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 11,791 B landing = 11,792)
SEG04C  ENDS

SEG05C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG05C stub byte RETIRED (w1-compose, org 20261023-2235): the O5 cell
        ; owns the segment now - the SEG48C law (empty SEGDEF retained,
        ; the real cell is the sole contributor)
SEG05C  ENDS

SEG06C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG06C stub byte RETIRED (001-converge33, org 20261024-0109): the
        ; O6 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 7,219 B landing = 7,220)
SEG06C  ENDS

SEG07C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG07C stub byte RETIRED (001-converge33, org 20261024-0109): the
        ; O7 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 6,316 B landing = 6,317)
SEG07C  ENDS

SEG08C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG08C stub byte RETIRED (001-wirew4, org 20261024-0705): the O8
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 9,192 B landing = 9,193)
SEG08C  ENDS

SEG09C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG09C stub byte RETIRED (001-converge32, org 20261024-0025): the
        ; O9 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 6,003 B landing = 6,004)
SEG09C  ENDS

SEG10C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG10C stub byte RETIRED (001-compose31, org 20261023-2328): the
        ; O10 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 5,666 B landing = 5,667)
SEG10C  ENDS

SEG11C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG11C stub byte RETIRED (001-wirew4, org 20261024-0705): the O11
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 10,840 B landing = 10,841)
SEG11C  ENDS

SEG12C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG12C stub byte RETIRED (001-wire36, org 20261024-0401): the O12
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 8,139 B landing = 8,140)
SEG12C  ENDS

SEG13C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG13C stub byte RETIRED (001-atomic35, org 20261024-0252): the O13
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 7,355 B landing = 7,356)
SEG13C  ENDS

SEG14C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG14C stub byte RETIRED (001-wire36, org 20261024-0401): the O14
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 7,953 B landing = 7,954)
SEG14C  ENDS

SEG15C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG15C stub byte RETIRED (001-wire36, org 20261024-0401): the O15
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 8,028 B landing = 8,029)
SEG15C  ENDS

SEG16C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG16C stub byte RETIRED (w1-compose, org 20261023-2235): the O22 cell
        ; owns the segment now - the SEG48C law (empty SEGDEF retained,
        ; the real cell is the sole contributor)
SEG16C  ENDS

SEG17C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG17C stub byte RETIRED (001-wirew4, org 20261024-0705): the O17
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 10,040 B landing = 10,041)
SEG17C  ENDS

SEG18C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG18C stub byte RETIRED (001-atomic35, org 20261024-0252): the O18
        ; cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 7,962 B landing = 7,963)
SEG18C  ENDS

SEG19C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG19C stub byte RETIRED (001-converge33, org 20261024-0109): the
        ; O19 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 6,169 B landing = 6,170)
SEG19C  ENDS

SEG20C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG20C stub byte RETIRED (006-wirefix, org 20261024-0401): the
        ; O20 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 7,893 B landing = 7,894)
SEG20C  ENDS

SEG21C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG21C stub byte RETIRED (006-wirefix, org 20261024-0401): the
        ; O21 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 7,044 B landing = 7,045)
SEG21C  ENDS

SEG22C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG22C stub byte RETIRED (w1-compose, org 20261023-2235): the O34 cell
        ; owns the segment now - the SEG48C law (empty SEGDEF retained,
        ; the real cell is the sole contributor)
SEG22C  ENDS

SEG23C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG23C stub byte RETIRED (001-converge32, org 20261024-0025): the
        ; O23 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 6,552 B landing = 6,553)
SEG23C  ENDS

SEG24C  SEGMENT WORD PUBLIC 'CODE'
                                        ; the stub byte RETIRES - the
                                        ; ord-24 cell set is the landing
                                        ; (batch-3 wiring 20261023, ticket
                                        ; 002-task-wire-m16: 5 DB-verbatim
                                        ; cells, 3,947 EXACT, ord 24, gid
                                        ; 0x10b8; the hub PUBLICs land in
                                        ; the cells per the parked plan;
                                        ; an intact cushion byte would
                                        ; prepend ahead of the landing
                                        ; = 3,948)
SEG24C  ENDS

SEG25C  SEGMENT WORD PUBLIC 'CODE'
        ; SEG25C stub byte RETIRED (001-converge32, org 20261024-0025): the
        ; O25 cell set owns the segment now - the SEG48C law (empty SEGDEF
        ; retained, the real cells are the sole contributors; an intact
        ; cushion byte would prepend ahead of the 6,788 B landing = 6,789)
SEG25C  ENDS

        END
