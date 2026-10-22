; SEG27B.ASM - trailing scaffold segments SEG28C..SEG56C (29 placeholders).
; PLACED AFTER the band so DGROUP lands last (auto seg = final ordinal).
; SCAFFOLD: never called; retires as the real MAIN16 ords are authored.
; pq0e6e-farm 2026-10-22: SEG27B.OBJ JOINS the link (ord-50 landing) and
; two cushion bytes retire per the SEG27AO empty-SEGDEF law (the real
; module lands; the empty SEGDEF keeps the physical as the merge anchor):
;   SEG28C - FD07BA.OBJ + SEG28PAD.OBJ own it (986 + 2 = the held 988
;     content; realized 1010 with the far*-descriptor class); an intact
;     cushion byte here would append behind the landing (1011).
;   SEG50C - PQ0E6E.OBJ owns it (the CMPWIN5 literal-arms render,
;     5,011 B _TEXT at census slice 4,788 = the +223 over-side row);
;     an intact cushion byte would make SEG50C 5,012.
        .286

SEG28C  SEGMENT WORD PUBLIC 'CODE'
                                        ; the stub byte RETIRES - FD07BA
                                        ; + SEG28PAD are the landing
SEG28C  ENDS

SEG29C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG29C  ENDS

SEG30C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG30C  ENDS

SEG31C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG31C  ENDS

SEG32C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG32C  ENDS

SEG33C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG33C  ENDS

SEG34C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG34C  ENDS

SEG35C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG35C  ENDS

SEG36C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG36C  ENDS

SEG37C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG37C  ENDS

SEG38C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG38C  ENDS

SEG39C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG39C  ENDS

SEG40C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG40C  ENDS

SEG41C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG41C  ENDS

SEG42C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG42C  ENDS

SEG43C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG43C  ENDS

SEG44C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG44C  ENDS

SEG45C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG45C  ENDS

SEG46C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG46C  ENDS

SEG47C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG47C  ENDS

SEG48C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG48C  ENDS

SEG49C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG49C  ENDS

SEG50C  SEGMENT WORD PUBLIC 'CODE'
                                        ; the stub byte RETIRES - PQ0E6E
                                        ; (ord 50, gid 0x1188) is the
                                        ; landing; SEG50C = its 5,011 B
SEG50C  ENDS

SEG51C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG51C  ENDS

SEG52C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG52C  ENDS

SEG53C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG53C  ENDS

SEG54C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG54C  ENDS

SEG55C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG55C  ENDS

SEG56C  SEGMENT WORD PUBLIC 'CODE'
        DB 0CBh
SEG56C  ENDS

        END
