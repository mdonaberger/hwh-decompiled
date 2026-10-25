; MEIFUSE.ASM - the MEI/ZUM fuse cell (g1-shaves 2026-10-22, ticket 003):
; the WHOLE PoseRec TU zone, [0x10a4,0x1338) = 660 B of MAIN16.DLL seg 27
; (gid 0x10d0) as ONE contribution - 635 B code (8 fns) + the 25-B
; _ZUnitMethods table tail. Replaces BCC MEI1380A.OBJ (632 B) + the
; ZUM27.ASM stub (24 B) at their S27CUT-A slots: content -4 -> +4, and
; the row closes raw-exact (the 7 in-code ladder classes retire).
;
; THE MERGE LAW (far-statics per GA025CT, ZUM27.ASM's own header): the
; target's table [0x131f,0x1338) 25 B sits at an ODD band offset - no
; separate contribution can own it whole (word-pad law: contributions
; start even). The 1994 form is ONE 660-B contribution: the odd-ended
; code (635) carries the table as its tail, landing entry[0] at the
; odd 0x131f naturally. The cand split (632 BCC + 24 stub) was the
; workaround; the fuse restores the target's physics and folds the
; table's SELF fixups in-module (they point at THIS TU's publics).
;
; THE -4 DECOMPOSITION (cand 632+24 vs 635+25):
;   code -3: pop-cx x3 (add sp,2 / lea-sp tails, -1 each), the or->cmp
;     re-test (+3), the ss-drop (-1), the xor si,si insert (+2), the
;     fused dword push (-2), the arg-order swap (0) - ladder classes;
;   table -1: the stub's 24 B vs 25 - the seam-byte/pad economics the
;     fuse retires (entry[0]'s ff ff rides in-table again).
;
; FUNCTIONS (target spans):
;   @PoseRecCreate$qnv        [0x10a4,0x1105)  97 B   FarAlloc(0x20)+
;                                           Init7b+stamps+dec-tally?? no:
;                                           inc tally + 0xffff init
;   @PoseRecDestroy$qnvus     [0x1105,0x115e)  89 B   dec tally + stamps
;                                           + Cleanup7b + si&1 FarFree
;   @PoseRecSetup$qnvusl      [0x115e,0x120c) 174 B   Set7/Get7 x2/Pair7/
;                                           ListAppendStr/Warn29/Done7
;   @PoseRecNoop$qv           [0x120c,0x1221)  21 B   head+chkstk only
;   @PoseRecGetMinus1$qv      [0x1221,0x123c)  27 B   returns dx:ax=-1
;   @PoseRecCount$qv          [0x123c,0x12ae) 114 B   the Fetch/Call727
;                                           loop (double xor di,di)
;   @PoseRecDrop8$qus         [0x12ae,0x12da)  44 B   RefArrayDrop7 via
;                                           the [0x4f44/0x4f46] statics
;   @MenuId$qn13MenuEntryNode [0x12da,0x131f)  69 B   the /100 *1000 imul
;   _ZUnitMethods             [0x131f,0x1338)  25 B   6 far entries + 00
;
; FIXUP AUTHORING (37 target records):
;   EMITTED (34): st2 DGROUP x8 (0x10a5/0x1106/0x115f/0x120d/0x1222/
;     0x123d/0x12af/0x12db, the `mov ax,DGROUP` loaders); st3 x22:
;     F_CHKSTK@ x8 (seg1:0x4106), @FarAlloc$qus (0x10bf -> seg1:0x402a),
;     @PoseInit7b$qnv (0x10d7 -> seg7:0xca8), @PoseCleanup7b$qnvus
;     (0x113e -> seg7:0xd36), @PoseSet7$qnvuslus (0x1188 -> seg7:0xdcf),
;     @PoseGet7$qnv x2 (0x1196/0x11a4 -> seg7:0xe5e - SAME target twice),
;     @PosePair7$qnv (0x11b9 -> seg7:0xf37), @PoseDone7$qnv (0x1200 ->
;     seg7:0xda3), @ListAppendStr$qnvl (0x11cd -> seg34:0x10a6),
;     @Warn29$qnv (0x11f2 -> seg29:0x1963), @RefArrayFetch$qnvl
;     (0x126d -> seg24:0xec1), @RefArrayCall727$qnvusl (0x128a ->
;     seg24:0x727 - the name IS the address), @RefArrayDrop7$qnvususus
;     (0x12cf -> seg24:0x7a5), @FarFree$qnv (0x1152 -> seg1:0x3f8a);
;     DD FAR PTR x4 - the table SELF entries (0x1327/0x132b/0x132f/
;     0x1333 -> this TU's own publics; the DT27 loc=3 POINTER law).
;   LITERAL-DEBT (3, G2 ledger): the two table-base stamps (0x10e5/
;     0x112e, st2 OFFSET t2=0x131f add=1, img 0000 - the additive class;
;     the renders keep the target's offset-half literal 1327h, records
;     re-book BCC->TASM-literal per the GA025CT pose-stamp precedent,
;     additive ledger unchanged at 15); entry[0]'s far-data POINTER
;     (0x131f -> seg14:0x11ff, owner unknown - verbatim FF FF 00 00 per
;     the ZUM27.ASM convention, retires at the data-table census).
;   LITERALS (no records, target bytes): push 1F94h (the _GD_WARNSTR
;     DGROUP offset, Setup), push [0x5074]/[0x5076]/[0x4f44]/[0x4f46]
;     (the RefArray statics), mov ax,0FFFFh/mov dx,0FFFFh (GetMinus1).
; PUBLICS: the BCC MEI1380A.OBJ PUBDEF spellings verbatim (PoseRec
;     family + @MenuId$qn13MenuEntryNode) PLUS the retired stub's
;     _ZUnitMethods / __ZUMEND (POP1AE2's create-packet references
;     __ZUMEND by its mangled spelling; MEI1380T's zone head is 0x1338
;     = __ZUMEND, and MCD1968T/MA18B2T now import MEIBBLK from
;     MEI1380T.ASM - unchanged).
        .386

        EXTRN   F_CHKSTK@:FAR
        EXTRN   @FarAlloc$qus:FAR
        EXTRN   @FarFree$qnv:FAR
        EXTRN   @PoseInit7b$qnv:FAR
        EXTRN   @PoseCleanup7b$qnvus:FAR
        EXTRN   @PoseSet7$qnvuslus:FAR
        EXTRN   @PoseGet7$qnv:FAR
        EXTRN   @PosePair7$qnv:FAR
        EXTRN   @PoseDone7$qnv:FAR
        EXTRN   @ListAppendStr$qnvl:FAR
        EXTRN   @Warn29$qnv:FAR
        EXTRN   @RefArrayFetch$qnvl:FAR
        EXTRN   @RefArrayCall727$qnvusl:FAR
        EXTRN   @RefArrayDrop7$qnvususus:FAR

_DATA   SEGMENT WORD PUBLIC 'DATA'
_DATA   ENDS
DGROUP  GROUP _DATA

SEG27   SEGMENT WORD USE16 PUBLIC 'CODE'
        PUBLIC  @PoseRecCreate$qnv
        PUBLIC  @PoseRecDestroy$qnvus
        PUBLIC  @PoseRecSetup$qnvusl
        PUBLIC  @PoseRecNoop$qv
        PUBLIC  @PoseRecGetMinus1$qv
        PUBLIC  @PoseRecCount$qv
        PUBLIC  @PoseRecDrop8$qus
        PUBLIC  @MenuId$qn13MenuEntryNode
        PUBLIC  _ZUnitMethods
        PUBLIC  __ZUMEND
        ASSUME  cs:SEG27

; ===== [0x10a4,0x1105) @PoseRecCreate (97 B) =====
@PoseRecCreate$qnv:
        mov     ax, DGROUP             ; 0x10a4 b8 +st2@0x10a5
        inc     bp                     ; 0x10a7
        push    bp                     ; 0x10a8
        mov     bp, sp                 ; 0x10a9
        push    ds                     ; 0x10ab
        mov     ds, ax                 ; 0x10ac
        xor     ax, ax                 ; 0x10ae (frame 0)
        call    FAR PTR F_CHKSTK@      ; 0x10b0 9a +st3@0x10b1
        cmp     dword ptr [bp+6], 0    ; 0x10b5 66 83 7e 06 00
        jne     PRCALLOC               ; 0x10ba 75 14
        push    20h                    ; 0x10bc 6a 20
        call    FAR PTR @FarAlloc$qus  ; 0x10be 9a +st3@0x10bf
        add     sp, 2                  ; 0x10c3 (NOT pop cx)
        mov     word ptr [bp+8], dx    ; 0x10c6
        mov     word ptr [bp+6], ax    ; 0x10c9
        or      ax, dx                 ; 0x10cc (NOT cmp re-test)
        je      PRCOUT                 ; 0x10ce 74 25
PRCALLOC:
        push    word ptr [bp+8]        ; 0x10d0
        push    word ptr [bp+6]        ; 0x10d3
        call    FAR PTR @PoseInit7b$qnv ; 0x10d6 9a +st3@0x10d7
        add     sp, 4                  ; 0x10db
        les     bx, [bp+6]             ; 0x10de
        mov     word ptr es:[bx+2], 0  ; 0x10e1 26 c7 47 02 00 00
                                        ; (stamp A cell: img 00 00, the
                                        ; st2 marker parks to G2)
        mov     word ptr es:[bx], 1327h ; 0x10e7 26 c7 07 27 13 (lit)
        les     bx, [bp+6]             ; 0x10ec
        mov     word ptr es:[bx+1Eh], 0FFFFh ; 0x10ef 26 c7 47 1e ff ff
PRCOUT:
        inc     dword ptr ss:[0010h]   ; 0x10f5 66 36 ff 06 10 00
        mov     dx, word ptr [bp+8]    ; 0x10fb
        mov     ax, word ptr [bp+6]    ; 0x10fe
        pop     ds                     ; 0x1101
        pop     bp                     ; 0x1102
        dec     bp                     ; 0x1103
        retf                           ; 0x1104 cb

; ===== [0x1105,0x115e) @PoseRecDestroy (89 B) =====
@PoseRecDestroy$qnvus:
        mov     ax, DGROUP             ; 0x1105 b8 +st2@0x1106
        inc     bp                     ; 0x1108
        push    bp                     ; 0x1109
        mov     bp, sp                 ; 0x110a
        push    ds                     ; 0x110c
        mov     ds, ax                 ; 0x110d
        xor     ax, ax                 ; 0x110f
        call    FAR PTR F_CHKSTK@      ; 0x1111 9a +st3@0x1112
        push    si                     ; 0x1116
        mov     si, word ptr [bp+0Ah]  ; 0x1117 (the si-cache form)
        dec     dword ptr ss:[0010h]   ; 0x111a 66 36 ff 0e 10 00
        cmp     dword ptr [bp+6], 0    ; 0x1120 66 83 7e 06 00
        je      PRDOUT                 ; 0x1125 74 32
        les     bx, [bp+6]             ; 0x1127
        mov     word ptr es:[bx+2], 0  ; 0x112a (stamp B cell: img 00 00)
        mov     word ptr es:[bx], 1327h ; 0x1130 26 c7 07 27 13 (lit)
        push    0                      ; 0x1135 6a 00
        push    word ptr [bp+8]        ; 0x1137
        push    word ptr [bp+6]        ; 0x113a
        call    FAR PTR @PoseCleanup7b$qnvus ; 0x113d 9a +st3@0x113e
        add     sp, 6                  ; 0x1142
        test    si, 1                  ; 0x1145 f7 c6 01 00
        je      PRDOUT                 ; 0x1149 74 0e
        push    word ptr [bp+8]        ; 0x114b
        push    word ptr [bp+6]        ; 0x114e
        call    FAR PTR @FarFree$qnv   ; 0x1151 9a +st3@0x1152
        add     sp, 4                  ; 0x1156
PRDOUT:
        pop     si                     ; 0x1159
        pop     ds                     ; 0x115a
        pop     bp                     ; 0x115b
        dec     bp                     ; 0x115c
        retf                           ; 0x115d cb

; ===== [0x115e,0x120c) @PoseRecSetup (174 B) =====
@PoseRecSetup$qnvusl:
        mov     ax, DGROUP             ; 0x115e b8 +st2@0x115f
        inc     bp                     ; 0x1161
        push    bp                     ; 0x1162
        mov     bp, sp                 ; 0x1163
        push    ds                     ; 0x1165
        mov     ds, ax                 ; 0x1166
        xor     ax, ax                 ; 0x1168
        call    FAR PTR F_CHKSTK@      ; 0x116a 9a +st3@0x116b
        push    si                     ; 0x116f
        mov     si, word ptr [bp+0Ah]  ; 0x1170
        les     bx, [bp+6]             ; 0x1173
        mov     word ptr es:[bx+8], si ; 0x1176 26 89 77 08
        push    0                      ; 0x117a 6a 00
        push    dword ptr [bp+0Ch]     ; 0x117c 66 ff 76 0c
        push    si                     ; 0x1180
        push    word ptr [bp+8]        ; 0x1181
        push    word ptr [bp+6]        ; 0x1184
        call    FAR PTR @PoseSet7$qnvuslus ; 0x1187 9a +st3@0x1188
        add     sp, 0Ch                ; 0x118c
        push    word ptr [bp+8]        ; 0x118f
        push    word ptr [bp+6]        ; 0x1192
        call    FAR PTR @PoseGet7$qnv  ; 0x1195 9a +st3@0x1196
        add     sp, 4                  ; 0x119a
        push    word ptr [bp+8]        ; 0x119d
        push    word ptr [bp+6]        ; 0x11a0
        call    FAR PTR @PoseGet7$qnv  ; 0x11a3 9a +st3@0x11a4 (2nd Get)
        add     sp, 4                  ; 0x11a8
        les     bx, [bp+6]             ; 0x11ab
        mov     word ptr es:[bx+1Eh], ax ; 0x11ae 26 89 47 1e
        push    word ptr [bp+8]        ; 0x11b2
        push    word ptr [bp+6]        ; 0x11b5
        call    FAR PTR @PosePair7$qnv ; 0x11b8 9a +st3@0x11b9
        add     sp, 4                  ; 0x11bd
        push    dx                     ; 0x11c0
        push    ax                     ; 0x11c1
        mov     ax, word ptr [bp+6]    ; 0x11c2
        add     ax, 0Eh                ; 0x11c5 05 0e 00
        push    word ptr [bp+8]        ; 0x11c8
        push    ax                     ; 0x11cb
        call    FAR PTR @ListAppendStr$qnvl ; 0x11cc 9a +st3@0x11cd
        add     sp, 8                  ; 0x11d1
        les     bx, [bp+6]             ; 0x11d4
        mov     ax, word ptr es:[bx+8] ; 0x11d7 26 8b 47 08
        mov     bx, 64h                ; 0x11db bb 64 00
        cwd                            ; 0x11de 99 (cwd not cdq: under .386 USE16 TASM renders cdq as 66 99 (+1 B); cwd = bare 99 — the session-15 +2 fix)
        idiv    bx                     ; 0x11df f7 fb
        les     bx, [bp+6]             ; 0x11e1
        mov     ax, word ptr es:[bx+1Eh] ; 0x11e4 26 8b 47 1e
        dec     ax                     ; 0x11e8 48
        cmp     dx, ax                 ; 0x11e9 3b d0
        je      PRSWARN                ; 0x11eb 74 0c
        push    ds                     ; 0x11ed 1e
        push    1F94h                  ; 0x11ee 68 94 1f (lit: DGROUP
                                        ; _GD_WARNSTR offset)
        call    FAR PTR @Warn29$qnv    ; 0x11f1 9a +st3@0x11f2
        add     sp, 4                  ; 0x11f6
PRSWARN:
        push    word ptr [bp+8]        ; 0x11f9
        push    word ptr [bp+6]        ; 0x11fc
        call    FAR PTR @PoseDone7$qnv ; 0x11ff 9a +st3@0x1200
        add     sp, 4                  ; 0x1204
        pop     si                     ; 0x1207
        pop     ds                     ; 0x1208
        pop     bp                     ; 0x1209
        dec     bp                     ; 0x120a
        retf                           ; 0x120b cb

; ===== [0x120c,0x1221) @PoseRecNoop (21 B) =====
@PoseRecNoop$qv:
        mov     ax, DGROUP             ; 0x120c b8 +st2@0x120d
        inc     bp                     ; 0x120f
        push    bp                     ; 0x1210
        mov     bp, sp                 ; 0x1211
        push    ds                     ; 0x1213
        mov     ds, ax                 ; 0x1214
        xor     ax, ax                 ; 0x1216
        call    FAR PTR F_CHKSTK@      ; 0x1218 9a +st3@0x1219
        pop     ds                     ; 0x121d
        pop     bp                     ; 0x121e
        dec     bp                     ; 0x121f
        retf                           ; 0x1220 cb

; ===== [0x1221,0x123c) @PoseRecGetMinus1 (27 B) =====
@PoseRecGetMinus1$qv:
        mov     ax, DGROUP             ; 0x1221 b8 +st2@0x1222
        inc     bp                     ; 0x1224
        push    bp                     ; 0x1225
        mov     bp, sp                 ; 0x1226
        push    ds                     ; 0x1228
        mov     ds, ax                 ; 0x1229
        xor     ax, ax                 ; 0x122b
        call    FAR PTR F_CHKSTK@      ; 0x122d 9a +st3@0x122e
        mov     dx, 0FFFFh             ; 0x1232 ba ff ff
        mov     ax, 0FFFFh             ; 0x1235 b8 ff ff
        pop     ds                     ; 0x1238
        pop     bp                     ; 0x1239
        dec     bp                     ; 0x123a
        retf                           ; 0x123b cb

; ===== [0x123c,0x12ae) @PoseRecCount (114 B) =====
@PoseRecCount$qv:
        mov     ax, DGROUP             ; 0x123c b8 +st2@0x123d
        inc     bp                     ; 0x123f
        push    bp                     ; 0x1240
        mov     bp, sp                 ; 0x1241
        push    ds                     ; 0x1243
        mov     ds, ax                 ; 0x1244
        mov     ax, 4                  ; 0x1246 (frame 4)
        call    FAR PTR F_CHKSTK@      ; 0x1249 9a +st3@0x124a
        push    si                     ; 0x124e
        push    di                     ; 0x124f
        xor     di, di                 ; 0x1250
        xor     si, si                 ; 0x1252
        xor     di, di                 ; 0x1254 (the double store)
        jmp     PRCCOND                ; 0x1256 eb 3c
PRCLOOP:
        movsx   eax, si                ; 0x1258 66 0f bf c6
        mov     dword ptr [bp-6], eax  ; 0x125c 66 89 46 fa
        push    dword ptr [bp-6]       ; 0x1260 66 ff 76 fa
        push    word ptr ds:[05076h]   ; 0x1264 ff 36 76 50 (lit)
        push    word ptr ds:[05074h]   ; 0x1268 ff 36 74 50 (lit)
        call    FAR PTR @RefArrayFetch$qnvl ; 0x126c 9a +st3@0x126d
        add     sp, 8                  ; 0x1271
        mov     bx, ax                 ; 0x1274
        mov     es, dx                 ; 0x1276
        push    word ptr es:[bx+2]     ; 0x1278 26 ff 77 02
        push    word ptr es:[bx]       ; 0x127c 26 ff 37
        push    8                      ; 0x127f 6a 08
        push    word ptr ds:[04F46h]   ; 0x1281 ff 36 46 4f (lit)
        push    word ptr ds:[04F44h]   ; 0x1285 ff 36 44 4f (lit)
        call    FAR PTR @RefArrayCall727$qnvusl ; 0x1289 9a +st3@0x128a
        add     sp, 0Ah                ; 0x128e
        mov     di, ax                 ; 0x1291
        inc     si                     ; 0x1293 46
PRCCOND:
        movsx   eax, si                ; 0x1294 66 0f bf c6
        les     bx, ds:[05074h]        ; 0x1298 c4 1e 74 50 (lit)
        cmp     eax, dword ptr es:[bx+4] ; 0x129c 66 26 3b 47 04
        jb      PRCLOOP                ; 0x12a1 72 b5
        mov     ax, di                 ; 0x12a3
        pop     di                     ; 0x12a5
        pop     si                     ; 0x12a6
        lea     sp, [bp-2]             ; 0x12a7
        pop     ds                     ; 0x12aa
        pop     bp                     ; 0x12ab
        dec     bp                     ; 0x12ac
        retf                           ; 0x12ad cb

; ===== [0x12ae,0x12da) @PoseRecDrop8 (44 B) =====
@PoseRecDrop8$qus:
        mov     ax, DGROUP             ; 0x12ae b8 +st2@0x12af
        inc     bp                     ; 0x12b1
        push    bp                     ; 0x12b2
        mov     bp, sp                 ; 0x12b3
        push    ds                     ; 0x12b5
        mov     ds, ax                 ; 0x12b6
        xor     ax, ax                 ; 0x12b8
        call    FAR PTR F_CHKSTK@      ; 0x12ba 9a +st3@0x12bb
        push    0                      ; 0x12bf 6a 00
        push    8                      ; 0x12c1 6a 08
        push    word ptr [bp+6]        ; 0x12c3
        push    word ptr ds:[04F46h]   ; 0x12c6 ff 36 46 4f (lit)
        push    word ptr ds:[04F44h]   ; 0x12ca ff 36 44 4f (lit)
        call    FAR PTR @RefArrayDrop7$qnvususus ; 0x12ce 9a +st3@0x12cf
        add     sp, 0Ah                ; 0x12d3
        pop     ds                     ; 0x12d6
        pop     bp                     ; 0x12d7
        dec     bp                     ; 0x12d8
        retf                           ; 0x12d9 cb

; ===== [0x12da,0x131f) @MenuId (69 B) =====
@MenuId$qn13MenuEntryNode:
        mov     ax, DGROUP             ; 0x12da b8 +st2@0x12db
        inc     bp                     ; 0x12dd
        push    bp                     ; 0x12de
        mov     bp, sp                 ; 0x12df
        push    ds                     ; 0x12e1
        mov     ds, ax                 ; 0x12e2
        mov     ax, 4                  ; 0x12e4 (frame 4)
        call    FAR PTR F_CHKSTK@      ; 0x12e7 9a +st3@0x12e8
        les     bx, [bp+6]             ; 0x12ec
        mov     ax, word ptr es:[bx+8] ; 0x12ef 26 8b 47 08
        mov     bx, 64h                ; 0x12f3 bb 64 00
        cwd                            ; 0x12f6 99 (same encoding law as 0x11de)
        idiv    bx                     ; 0x12f7 f7 fb
        mov     word ptr [bp-4], ax    ; 0x12f9
        mov     ax, word ptr [bp-4]    ; 0x12fc
        imul    ax, ax, 3E8h           ; 0x12ff 69 c0 e8 03
        les     bx, [bp+6]             ; 0x1303
        mov     dx, word ptr es:[bx+1Eh] ; 0x1306 26 8b 57 1e
        imul    dx, dx, 64h            ; 0x130a 6b d2 64
        add     ax, dx                 ; 0x130d 03 c2
        add     ax, 6                  ; 0x130f 05 06 00
        mov     word ptr [bp-6], ax    ; 0x1312
        mov     ax, word ptr [bp-6]    ; 0x1315
        lea     sp, [bp-2]             ; 0x1318
        pop     ds                     ; 0x131b
        pop     bp                     ; 0x131c
        dec     bp                     ; 0x131d
        retf                           ; 0x131e cb

; ===== [0x131f,0x1338) _ZUnitMethods (25 B, the table tail) =====
_ZUnitMethods LABEL BYTE
        DB 0FFh,0FFh,000h,000h         ; 0x131f entry[0] -> seg14:0x11ff
                                        ; (owner unknown; st3 verbatim,
                                        ; record parks at G2 - the
                                        ; ZUM27.ASM convention)
        DB 4 dup(000h)                 ; 0x1323 entry[1] NULL (the
                                        ; target carries no record)
        DD FAR PTR @PoseRecDestroy$qnvus ; 0x1327 -> 0x1105
        DD FAR PTR @PoseRecSetup$qnvusl   ; 0x132b -> 0x115e
        DD FAR PTR @PoseRecNoop$qv        ; 0x132f -> 0x120c
        DD FAR PTR @PoseRecGetMinus1$qv   ; 0x1333 -> 0x1221
        DB 000h                        ; 0x1337 the target's tail byte
__ZUMEND LABEL BYTE                    ; 0x1338 = MEI1380T's zone head
                                        ; (POP1AE2's template constant
                                        ; pair resolves here)

SEG27   ENDS
        END
