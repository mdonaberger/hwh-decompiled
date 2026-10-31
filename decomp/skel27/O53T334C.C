/*
 * O53T334C.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 0AcB
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 0A00 cell's fn2: vendor fn [0x0ad2,0x0b55) (131 B), byte truth
 * src2/skel27/O53_0A00.ASM:67-88.  Tuple -zCSEG53C -zR_DATA.
 *
 * THE CODEGEN AXIS [FORK, -2]: vendor 286-class add/adc pair
 * `83 46 ea 04 / 83 56 ec 00` @0x0b39 (see O53T334A).
 *
 * ROWS: st2a0 @0x0ad3 ->57:38cc (prologue).  O @0x0ae5 ->53:09b8 +
 * P @0x0ae8 ->53:0abc (the `b8 imm / bb imm` dyad, dw-pair law,
 * O53T32G).  Four st3 rows re-render EQUAL (1:4106 chkstk + 55:0 +
 * 34:0e42 + 34:0f3c).
 *
 * THE SAME-SEG CALL [FORK, layout-coupled literal]: the vendor's
 * `0e e8 rel16` @0x0b15-0x0b18 (push cs; call near - NO 90 pad, the
 * 4-B form, unlike 06cC's rewritten 5-B window) targets fn 0a00 =
 * stem 334A.  Spelled as db literals (zero record plane, image
 * exact); rel16 = 0xfee7 (0x0b19 - 0x119 = 0x0a00) is LAYOUT-COUPLED
 * to stem 334A seating at [0x0a00,0x0a96).  A BASM `call near ptr`
 * was rejected: TLINK would emit a cand OFFSET record at 0x0b17
 * where the iso has NONE (cand-only hard-law risk).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O55_0000(void);     /* 55:0    (T2-resolved) */
extern void far O34_0e42(void);     /* 34:0e42 (T2-resolved) */
extern void far O34_0f3c(void);     /* 34:0f3c (T2-resolved) */

extern char far O53_09b8[];         /* the O-row dyad target  (333G) */
extern char far O53_0abc[];         /* the P-row dyad target  (334B) */

/*
 * fn2 @0x0ad2 (131 B = 10-B prologue + 8-B chkstk(frame 0x2e) +
 * 109-B body + 4-B unwind).  TITLE writer instance: far-ctx
 * (ax = 53:09b8, bx = 53:0abc), 55:0 open, flag phases 6/0e/6,
 * 34:0e42/34:0f3c calls, the same-seg rel16 call to Op53_0a00, the
 * add/adc pair, ss:[0x14] store.
 */
void far Op53_0ad2(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
                   WORD a10)
{
    struct {                        /* 46 B -> bp-0x30..bp-0x03 */
        char pad0[12];              /* +0x0c = the flag site    */
        WORD flag;
        char pad2[32];
    } O53T_frm;

    asm {
        db 0b8h                               /* mov ax,imm (dyad)   */
        dw O53_09b8                           /* st2a0 ->53:09b8     */
        db 0bbh                               /* mov bx,imm (dyad)   */
        dw O53_0abc                           /* st5    ->53:0abc    */
        call far ptr O55_0000                 /* 9a + st3 (55:0)     */
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 */
    asm {
        db 0ffh, 076h, 010h                   /* push [bp+10h]       */
        db 0ffh, 076h, 00eh                   /* push [bp+0eh]       */
        db 0ffh, 076h, 00ch                   /* push [bp+0ch]       */
        db 0ffh, 076h, 00ah                   /* push [bp+0ah]       */
        db 016h, 08dh, 046h, 0eeh             /* push ss; lea [bp-12h]*/
        db 050h                               /* push ax             */
        call far ptr O34_0e42                 /* 9a + st3 (34:0e42)  */
        db 083h, 0c4h, 008h                   /* add sp,8            */
        db 052h, 050h                         /* push dx; push ax    */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 0ffh, 076h, 006h                   /* push [bp+6]         */
        db 00eh, 0e8h, 0e7h, 0feh             /* same-seg -> Op53_0a00*/
        db 083h, 0c4h, 00ch                   /* add sp,0xc          */
        db 08bh, 056h, 008h                   /* mov dx,[bp+8]       */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
    }
    O53T_frm.flag = 0x0e;                     /* c7 46 dc 0e 00 */
    asm {
        db 052h, 050h                         /* push dx; push ax    */
        db 06ah, 002h                         /* push 2              */
        db 016h, 08dh, 046h, 0eeh
        db 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c)  */
        db 083h, 0c4h, 006h                   /* add sp,6            */
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 */
    asm {
        db 083h, 046h, 0eah, 004h             /* add word [bp-16h],4 */
        db 083h, 056h, 0ech, 000h             /* adc word [bp-14h],0 */
        db 08bh, 046h, 0d0h                   /* mov ax,[bp-30h]     */
        db 036h, 0a3h, 014h, 000h             /* mov ss:[0x14],ax    */
        db 058h, 05ah                         /* pop ax; pop dx      */
    }
}
