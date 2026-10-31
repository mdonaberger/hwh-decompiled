/*
 * O53T32H.C - MAIN16.DLL ord-53 band-ladder TU-H (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder T2).  Code TU for
 * the 19B9 cell's f7: vendor fn [0x1b8c,0x1cb1) (293 B), byte truth
 * src2/skel27/O53_19B9.ASM.  -zCSEG53C -zR_DATA, DGROUP _DATA 0-LEN
 * (the prologue row resolves to the shared Times seat 0x3cfc).
 *
 * ROWS: st2a0 @0x1b8d ->57:3cfc (the -WD prologue imm); the pair
 * st2a0 @0x1ba0 ->53:16ea + st5 @0x1ba3 ->53:1b7e (&O53TJ_q3, TU-J's
 * run4 record - see O53T32J.C).  The nine st3 call rows re-render
 * EQUAL.
 *
 * THE CHKSTK LAW (readout 024): f7's vendor head `b8 3e 00 9a
 * [DD->1:4106]` = the -WD F_CHKSTK@ call at frame 0x3e.  BCC
 * generates it.  The closed spelling = ONE 62-B struct O53T_frm
 * placed at bp-0x40 (F = 62 = 0x3e), whose flag field at +0x0c IS
 * the vendor's in-frame store site [bp-0x34] (0x40-0x34 = 0x0c),
 * converted to real C (`O53T_frm.flag = 6;` -> `c7 46 cc 06 00`).
 * The struct base read `8b 46 c0` ([bp-0x40]), the lea targets
 * [bp-0x22], the dword cmp [bp-0x0e], and every register store stay
 * db-literals (position-exact because every preceding byte is
 * vendor-exact).
 *
 * THE SI LAW (T2-new, as O53T32F): `56` push si is the first body
 * literal, `5e` pop si the last (before BCC's generated `8d 66 fe
 * 1f 5d 4d cb`).
 *
 * THE CS-JUMP LAW: f7's switch dispatch `2e ff a7 b1 1c` (cs: jmp
 * [0x1cb1]) targets the K TU's literal head table - image law L9
 * (parked raw, no fixup); the table itself lives in O53T32K.C as
 * 10 literal bytes.  The `0f 85 85 00` (386-class jz rel16) stays a
 * literal db row (the vendor hand-carried the 386 form; the tuple's
 * -2 affects codegen of C constructs only, not db literals).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_16ea_rec[];     /* pair off-half target  53:16ea */
extern BYTE far O53TJ_q3[12];       /* pair seg-slot target  53:1b7e
                                       (TU-J's O53TJ_q3)             */
extern void far O55_0000(void);     /* 55:0 */
extern void far O7_0635(void);      /* 7:635 */
extern void far O34_0e42(void);     /* 34:e42 */
extern void far O34_1790(void);     /* 34:1790 */
extern void far O7_06ab(void);      /* 7:6ab */
extern void far O42_3205(void);     /* 42:3205 */
extern void far O43_08ce(void);     /* 43:8ce */
extern void far O34_0f3c(void);     /* 34:f3c */

/*
 * fn7 @0x1b8c (293 B = 10-B prologue + 8-B F_CHKSTK@ at frame 0x3e +
 * 268-B body + 7-B unwind 8d 66 fe 1f 5d 4d cb).  The mode writer:
 * null/count guard, three init far calls, the 6-way switch (the cs:
 * jump through the K table), the two es-arg far calls.
 */
void far Op53_1b8c(WORD a6, WORD a8)
{
    struct {                        /* 62 B -> bp-0x40..bp-0x03 */
        WORD pad0[6];               /* +0x00 bp-0x40 (the 8b 46 c0 read) */
        WORD flag;                  /* +0x0c bp-0x34 (c7 46 cc site)     */
        char pad1[48];              /* +0x0e bp-0x32 (covers bp-0x22,
                                       the lea target, and bp-0x0e,
                                       the dword cmp)                     */
    } O53T_frm;

    asm {
        db 056h                               /* push si            */
        db 0b8h                               /* mov ax,imm (pair)  */
        dw O53_16ea_rec                       /* st2a0 ->53:16ea    */
        db 0bbh                               /* mov bx,imm (pair)  */
        dw O53TJ_q3                           /* st5    ->53:1b7e   */
        call far ptr O55_0000                 /* 9a + st3 (55:0)    */
        db 0beh, 004h, 000h                   /* mov si,4           */
    }
    O53T_frm.flag = 6;                        /* c7 46 cc 06 00 */
    asm {
        db 06ah, 003h                         /* push 3 (6a form)   */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O7_0635                  /* 9a + st3 (7:635)   */
        db 083h, 0c4h, 00ah
        db 066h, 06ah, 000h                   /* push dword 0       */
        db 016h, 08dh, 046h, 0deh, 050h       /* lea ax,[bp-0x22]   */
        call far ptr O34_0e42
        db 083h, 0c4h, 008h
        db 016h, 08dh, 046h, 0deh, 050h
        db 06ah, 00ah                         /* push 0xa           */
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_1790                 /* 9a + st3 (34:1790) */
        db 083h, 0c4h, 00ah
        db 066h, 083h, 07eh, 0f2h, 000h       /* cmp dword [bp-0x0e],0 */
        db 075h, 005h                         /* jne +5             */
        db 0b8h, 001h, 000h                   /* mov ax,1           */
        db 0ebh, 002h                         /* jmp +2             */
        db 033h, 0c0h                         /* xor ax,ax          */
        db 00ah, 0c0h                         /* or al,al           */
        db 00fh, 085h, 085h, 000h             /* je +0x85 (386 form) */
        db 06ah, 001h                         /* push 1             */
        db 06ah, 004h                         /* push 4             */
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O7_06ab                  /* 9a + st3 (7:6ab)   */
        db 083h, 0c4h, 008h
        db 048h                               /* dec ax             */
        db 08bh, 0d8h                         /* mov bx,ax          */
        db 083h, 0fbh, 004h                   /* cmp bx,4           */
        db 077h, 020h                         /* ja +0x20           */
        db 003h, 0dbh                         /* add bx,bx          */
        db 02eh, 0ffh, 0a7h, 0b1h, 01ch       /* cs: jmp [0x1cb1]   */
        db 0beh, 002h, 000h, 0ebh, 019h       /* case arms: mov si,n */
        db 0beh, 004h, 000h, 0ebh, 014h
        db 0beh, 006h, 000h, 0ebh, 00fh
        db 0beh, 008h, 000h, 0ebh, 00ah
        db 0beh, 00ah, 000h, 0ebh, 005h
        db 0beh, 004h, 000h, 0ebh, 000h
        db 0c4h, 01eh, 04ch, 04fh             /* les bx,[0x4f4c]    */
        db 026h, 08bh, 047h, 014h             /* es: ax=[bx+0x14]   */
        db 03dh, 001h, 000h                   /* cmp ax,1           */
        db 074h, 01fh                         /* jz +0x1f           */
        db 03dh, 002h, 000h                   /* cmp ax,2           */
        db 074h, 002h                         /* jz +2              */
        db 0ebh, 030h                         /* jmp +0x30          */
        db 056h                               /* push si            */
        db 016h, 08dh, 046h, 0eeh, 050h
        db 0ffh, 036h, 052h, 04fh             /* push [0x4f52]      */
        db 0ffh, 036h, 050h, 04fh             /* push [0x4f50]      */
        call far ptr O42_3205                 /* 9a + st3 (42:3205) */
        db 083h, 0c4h, 00ah
        db 0ebh, 01ah                         /* jmp +0x1a          */
        db 056h                               /* push si            */
        db 016h, 08dh, 046h, 0eeh, 050h
        db 0ffh, 036h, 052h, 04fh
        db 0ffh, 036h, 050h, 04fh
        call far ptr O43_08ce                 /* 9a + st3 (43:8ce)  */
        db 083h, 0c4h, 00ah
        db 0ebh, 002h                         /* jmp +2             */
        db 0ebh, 000h                         /* jmp +0             */
        db 06ah, 002h                         /* push 2             */
        db 016h, 08dh, 046h, 0deh, 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:f3c)  */
        db 083h, 0c4h, 006h
        db 06ah, 002h                         /* push 2             */
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0f3c                 /* 9a + st3 (34:f3c)  */
        db 083h, 0c4h, 006h
        db 08bh, 046h, 0c0h                   /* ax = [bp-0x40]     */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax  */
        db 05eh                               /* pop si             */
    }
}
