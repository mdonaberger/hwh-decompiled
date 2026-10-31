/*
 * O53T32G.C - MAIN16.DLL ord-53 band-ladder TU-G (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder T2).  Code TU for
 * the 19B9 cell's f5+f6: fn5 [0x1a2e,0x1b51) (291 B) + fn6
 * [0x1b51,0x1b66) (21 B), byte truth src2/skel27/O53_19B9.ASM.
 * -zCSEG53C -zR_DATA, DGROUP _DATA 0-LEN (both prologue rows resolve
 * to the shared Times seat 0x3cfc - the tranche-1 seat law).  Two
 * fns in one TU = the tranche-1 C pattern (fn3+fn4, source order =
 * stream order, no inter-fn padding).
 *
 * ROWS: st2a0 @0x1a2f ->57:3cfc + st2a0 @0x1b52 ->57:3cfc (the two
 * -WD prologue imms); the f5 pair st2a0 @0x1a42 ->53:16ea + st5
 * @0x1a45 ->53:1a20 (&O53TI_q2, TU-I's run3 record - see O53T32I.C).
 * The nine st3 call rows re-render EQUAL.  f6 carries no further
 * rows.
 *
 * THE CHKSTK LAW (readout 024): f5's vendor head `b8 3c 00 9a
 * [DD->1:4106]` = the -WD F_CHKSTK@ call at frame 0x3c; f6's `33 c0
 * 9a [DD->1:4106]` = the same call at frame 0.  BCC generates BOTH.
 * The closed spelling = ONE 60-B struct O53T_frm placed at bp-0x3e
 * (F = 60 = 0x3c, the exact local-byte sum), whose flag field at
 * +0x1a IS the vendor's in-frame store site [bp-0x24] (0x3e-0x24 =
 * 0x1a), converted to real C (`O53T_frm.flag = 6;` -> `c7 46 dc 06
 * 00`, the vendor-proven BCC encoding).  Every other in-frame site
 * ([bp-0x3e..bp-0x30], dx:ax register stores, les loads) stays a
 * db-literal: BCC renders it byte-exactly because every preceding
 * byte is vendor-exact.  f6 keeps NO locals (xor-form chkstk + the
 * frame-0 epilogue 1f 5d 4d cb, the tranche-1 fn4 law).
 *
 * THE SI LAW (T2-new, as O53T32F): f5 pushes/pops SI around its
 * pair + `mov ax,si` tail, all body literals; the `58 5e` (pop ax;
 * pop si) sits at the end of the last asm block before BCC's
 * generated `8d 66 fe 1f 5d 4d cb`.
 *
 * BC++ INLINE-ASM LAWS (CEO broadcast #4): no `;` comment lines
 * inside blocks; the 6a-push form = literal `db 06ah,imm`; db pairs
 * where canonicalization would drift the vendor bytes (or ax,dx ->
 * 09 d0 etc. never arises here - the vendor forms are already
 * canonical).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_16ea_rec[];     /* pair off-half target  53:16ea */
extern BYTE far O53TI_q2[12];       /* pair seg-slot target  53:1a20
                                       (TU-I's O53TI_q2)             */
extern void far O55_0000(void);     /* 55:0 */
extern void far O34_0e42(void);     /* 34:e42 */
extern void far O34_10a6(void);     /* 34:10a6 */
extern void far O42_3df9(void);     /* 42:3df9 */
extern void far O7_04db(void);      /* 7:4db */
extern void far O7_0520(void);      /* 7:520 */
extern void far O34_0f3c(void);     /* 34:f3c */

/*
 * fn5 @0x1a2e (291 B = 10-B prologue + 8-B F_CHKSTK@ at frame 0x3c +
 * 266-B body + 7-B unwind 8d 66 fe 1f 5d 4d cb).  TITLE writer
 * template instance 5.  The 60-B frame struct forces the frame (the
 * CHKSTK LAW above); its flag field IS the vendor's [bp-0x24] store.
 */
void far Op53_1a2e(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
                   WORD a10)
{
    struct {                        /* 60 B -> bp-0x3e..bp-0x03 */
        char pad0[26];              /* +0x00 bp-0x3e                     */
        WORD flag;                  /* +0x1a bp-0x24 (c7 46 dc site)     */
        char pad2[32];              /* +0x1c bp-0x22                     */
    } O53T_frm;

    asm {
        db 056h                               /* push si            */
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_16ea_rec                       /* st2a0 ->53:16ea    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53TI_q2                           /* st5    ->53:1a20   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 */
    asm {
        db 066h, 06ah, 000h                   /* push dword 0       */
        db 016h, 08dh, 046h, 0eeh, 050h       /* push ss;lea;push   */
        call far ptr O34_0e42
        db 083h, 0c4h, 008h
        db 0c4h, 01eh, 04ch, 04fh             /* les bx,[0x4f4c]    */
        db 026h, 08bh, 047h, 014h             /* es: ax=[bx+0x14]   */
        db 03dh, 001h, 000h                   /* cmp ax,1           */
        db 074h, 05ah                         /* jz +0x5a           */
        db 03dh, 002h, 000h                   /* cmp ax,2           */
        db 074h, 003h                         /* jz +3              */
        db 0e9h, 084h, 000h                   /* jmp +0x84          */
        db 0ffh, 036h, 052h, 04fh             /* push [0x4f52]      */
        db 0ffh, 036h, 050h, 04fh             /* push [0x4f50]      */
        call far ptr O42_3df9                 /* 9a + st3 (42:3df9) */
        db 083h, 0c4h, 004h
        db 089h, 056h, 0c8h                   /* [bp-0x38] = dx     */
        db 089h, 046h, 0c6h                   /* [bp-0x3a] = ax     */
        db 066h, 083h, 07eh, 0c6h, 000h       /* cmp dword [bp-0x3a],0 */
        db 074h, 030h                         /* jz +0x30           */
        db 08bh, 046h, 0c8h                   /* ax = [bp-0x38]     */
        db 08bh, 056h, 0c6h                   /* dx = [bp-0x3a]     */
        db 083h, 0c2h, 044h                   /* add dx,0x44        */
        db 089h, 046h, 0c4h                   /* [bp-0x3c] = ax     */
        db 089h, 056h, 0c2h                   /* [bp-0x3e] = dx     */
        db 0c4h, 05eh, 0c2h                   /* les bx,[bp-0x3e]   */
        db 026h, 0ffh, 077h, 00ah             /* es: push [bx+0xa]  */
        db 026h, 0ffh, 077h, 008h             /* es: push [bx+8]    */
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_10a6                 /* 9a + st3 (34:10a6) */
        db 083h, 0c4h, 008h
        db 0c4h, 05eh, 0c6h                   /* les bx,[bp-0x3a]   */
        db 026h, 08bh, 077h, 054h             /* es: si=[bx+0x54]   */
        db 0ebh, 003h                         /* jmp +3             */
        db 0beh, 004h, 000h                   /* mov si,4           */
        db 0ebh, 034h                         /* jmp +0x34          */
        db 0a1h, 08eh, 02ch                   /* ax = [0x2c8e]      */
        db 08bh, 016h, 08ch, 02ch             /* dx = [0x2c8c]      */
        db 083h, 0c2h, 01ch                   /* add dx,0x1c        */
        db 089h, 046h, 0ceh                   /* [bp-0x32] = ax     */
        db 089h, 056h, 0cch                   /* [bp-0x34] = dx     */
        db 0c4h, 05eh, 0cch                   /* les bx,[bp-0x34]   */
        db 026h, 0ffh, 077h, 00ah
        db 026h, 0ffh, 077h, 008h
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_10a6                 /* 9a + st3 (34:10a6) */
        db 083h, 0c4h, 008h
        db 0c4h, 01eh, 08ch, 02ch             /* les bx,[0x2c8c]    */
        db 026h, 08bh, 077h, 02ch             /* es: si=[bx+0x2c]   */
        db 0ebh, 002h                         /* jmp +2             */
        db 0ebh, 000h                         /* jmp +0             */
        db 08bh, 0c6h                         /* mov ax,si          */
        db 099h                               /* cwd                */
        db 02bh, 0c2h                         /* sub ax,dx          */
        db 0d1h, 0f8h                         /* sar ax,1           */
        db 089h, 046h, 0cah                   /* [bp-0x36] = ax     */
        db 016h, 08dh, 046h, 0eeh, 050h
        db 06ah, 003h                         /* push 3 (6a form)   */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O7_04db                  /* 9a + st3 (7:4db)   */
        db 083h, 0c4h, 00ah
        db 0ffh, 076h, 0cah                   /* push [bp-0x36]     */
        db 06ah, 004h                         /* push 4             */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O7_0520                  /* 9a + st3 (7:520)   */
        db 083h, 0c4h, 008h
        db 0b8h, 001h, 000h                   /* mov ax,1           */
        db 050h                               /* push ax            */
        db 06ah, 002h                         /* push 2             */
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:f3c)  */
        db 083h, 0c4h, 006h
        db 08bh, 046h, 0d0h                   /* ax = [bp-0x30]     */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax  */
        db 058h, 05eh                         /* pop ax; pop si     */
    }
}

/*
 * fn6 @0x1b51 (21 B = 10-B prologue + 7-B frame-0 F_CHKSTK@ call
 * `33 c0 9a` + 4-B unwind 1f 5d 4d cb).  The EMPTY C function: no
 * locals, no body - BCC renders the -WD frame machinery around a
 * zero-byte body (the tranche-1 fn4 frame-0 laws, minus fn4's body).
 */
void far Op53_1b51(void)
{
}
