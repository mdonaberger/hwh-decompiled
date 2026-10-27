/*
 * O53T32C.C - MAIN16.DLL ord-53 band-ladder TU-C (ticket
 * 009-m16-ladder, run 20261027-1100, lane BccLadder).  Code TU for
 * vendor piece M-code3: fn3 [0x18c3,0x1946) (131 B) + fn4
 * [0x1946,0x19b9) (115 B), byte truth src2/skel27/O53_1732.ASM.
 * -zCSEG53C -zR_DATA, DGROUP _DATA 0-LEN (both prologue rows resolve
 * to the shared Times seat 0x3cfc).
 *
 * ROWS: st2a0 @0x18c4 ->57:3cfc + st2a0 @0x1947 ->57:3cfc (the two
 * -WD prologue imms); the f3 pair st2a0 @0x18d6 ->53:16ea + st5
 * @0x18d9 ->53:18ad (&O53T2_q4, TU-B's data-half record - see
 * O53T32E.C).  The four far-call rows re-render EQUAL (st3).  The
 * f3 near-call @0x1906 (iso 0e e8 28 fe) targets the vendor's
 * SHARED SUBLABEL inside fn2 at 53:0x1832 (fn2+0x2e, the
 * push-ss/lea block before fn2's O34_0e42 call - a mid-fn label,
 * not a fn entry): this OBJ emits 9a + 4-B POINTER fixup to the
 * stub EXTDEF O53_1832 (the m16tail-mint class public at that
 * offset, CEO wiring round) and TLINK renders the same-seg rewrite.
 * fn4's es:[bx+2] word keeps the vendor's literal 00 00 bytes: the
 * additive OFFSET row the vendor carried there @0x1990 ->53:1cbb is
 * the PARKED Q4 class (session-43 verdict) - expected-missing, the
 * gate asserts it stays absent.  fn4's 0b c2 and jz are db-pairs
 * (broadcast #4 canonicalization law); the 0x74 0x37 displacement
 * is position-exact because every preceding byte is vendor-exact.
 *
 * THE CHKSTK LAW (boot-2/3 gates, readout 024; same as O53T32A):
 * fn3's vendor head `b8 2e 00 9a [DD->1:4106]` = the -WD F_CHKSTK@
 * call at frame 0x2e; fn4's `33 c0 9a [DD->1:4106]` = the same call
 * at frame 0 (iso-wide: F_CHKSTK@ resolves to 1:4106; 17 mov-ax
 * sites + 17 `8d 66 fe` epilogues; xor form + no lea at frame 0; -N
 * does not suppress).  BCC generates BOTH.  Boot-3 falsified the
 * unreferenced pad spellings (BCC drops unreferenced locals even
 * volatile): fn3 now forces the frame with the ONE 46-B struct
 * O53T_frm placed at bp-0x30, whose flag/lvar fields ARE the
 * vendor's c7 46 dc / 83 46 ea+83 56 ec sites, converted to real C.
 * fn4 keeps NO locals: BCC renders the xor-form chkstk and the
 * no-locals epilogue 1f 5d 4d cb the vendor carries.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern char far O53_16ea_rec[];     /* pair off-half target  53:16ea */
extern BYTE far O53T2_q4[12];       /* pair seg-slot target  53:18ad
                                       (TU-B data-half's O53T2_q4)  */
extern void far O1_402a(void);      /* 1:402a (fn4's alloc-class) */
extern void far O55_0000(void);     /* 55:0 */
extern void far O34_0e42(void);     /* 34:e42 */
extern void far O34_0f3c(void);     /* 34:f3c */
extern void far O7_025c(void);      /* 7:25c */
extern void far O53_1832(void);     /* the fn2+0x2e shared sublabel
                                       (m16tail-mint stub public)  */

/*
 * fn3 @0x18c3 (131 B = 10-B prologue + 8-B F_CHKSTK@ + body + 8-B
 * unwind 8d 66 fe 1f 5d 4d cb; +1 B pre-TLINK for the same-seg call).
 * TITLE writer template instance 3.  The volatile pad forces the
 * 0x2e frame (see the CHKSTK LAW above).
 */
void far Op53Title3(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
                    WORD a10)
{
    struct {                        /* 46 B -> bp-0x30..bp-0x03 */
        WORD pad0[6];               /* +0x00 bp-0x30 (the 8b 46 d0 read) */
        WORD flag;                  /* +0x0c bp-0x24 (c7 46 dc sites)    */
        WORD pad1[6];               /* +0x0e bp-0x22                     */
        long lvar;                  /* +0x1a bp-0x16 (83 46 ea / 83 56 ec) */
        char pad2[16];              /* +0x1e bp-0x0a                     */
    } O53T_frm;

    asm {
        db 0b8h                               /* pair               */
        dw O53_16ea_rec                       /* st2a0 ->53:16ea    */
        db 0bbh
        dw O53T2_q4                           /* st5    ->53:18ad   */
        call far ptr O55_0000
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 */
    asm {
        db 0ffh, 076h, 010h, 0ffh, 076h, 00eh /* push [bp+10],[bp+e] */
        db 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0e42
        db 083h, 0c4h, 008h
        db 052h, 050h
        db 0ffh, 076h, 00ch, 0ffh, 076h, 00ah
        db 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O53_1832                 /* 9a -> same-seg 0e e8 */
        db 083h, 0c4h, 00ch                   /* vendor add sp,0xc    */
        db 08bh, 056h, 008h, 08bh, 046h, 006h /* dx=[bp+8],ax=[bp+6] */
    }
    O53T_frm.flag = 0x0e;                     /* c7 46 dc 0e 00 */
    asm {
        db 052h, 050h, 06ah, 002h, 016h, 08dh, 046h, 0eeh, 050h
        call far ptr O34_0f3c
        db 083h, 0c4h, 006h
    }
    O53T_frm.flag = 6;                        /* c7 46 dc 06 00 (f3!) */
    O53T_frm.lvar += 4;                       /* 83 46 ea 04 / 83 56 ec 00 */
    asm {
        db 08bh, 046h, 0d0h                   /* ax = [bp-0x30]       */
        db 036h, 0a3h, 014h, 000h             /* ss: mov [0x14],ax    */
        db 058h, 05ah                         /* pop ax; pop dx       */
    }
}

/*
 * fn4 @0x1946 (115 B).  The ctor: BCC's own frame-0 F_CHKSTK@ call
 * renders the vendor head `33 c0 9a [DD->1:4106]` (CHKSTK LAW above
 * - do NOT author it); null-this -> O1_402a(0x16) (6a 16 = literal
 * db push-imm), or ax,dx / jz tail (db pairs; the 0x74 0x37
 * displacement lands on the gCnt dec exactly), the O7_025c init
 * call, the three les/es:mov inits ([bx]=0x1cc3 is the literal
 * vendor word - its additive row is the parked Q4), gCnt -= 1,
 * return dx:ax in [bp+8],[bp+6].  No locals: the epilogue is BCC's
 * no-locals form 1f 5d 4d cb.
 */
void far Op53Ctor3(WORD a6, WORD a8)
{
    asm {
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 075h, 014h                         /* jne +0x14           */
        db 06ah, 016h                         /* push 0x16 (6a form) */
        call far ptr O1_402a
        db 083h, 0c4h, 002h
        db 089h, 056h, 008h                   /* mov [bp+8],dx       */
        db 089h, 046h, 006h                   /* mov [bp+6],ax       */
        db 00bh, 0c2h                         /* or ax,dx (vendor)   */
        db 074h, 037h                         /* jz +0x37 (gCnt)     */
        db 06ah, 0ffh, 06ah, 002h, 06ah, 001h /* push -1,2,1         */
        db 0ffh, 076h, 00ah, 0ffh, 076h, 008h, 0ffh, 076h, 006h
        call far ptr O7_025c
        db 083h, 0c4h, 00ch
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 026h, 0c7h, 047h, 002h, 000h, 000h /* es:[bx+2] = 0       */
        db 026h, 0c7h, 007h, 0c3h, 01ch       /* es:[bx] = 0x1cc3    */
        db 0c4h, 05eh, 006h
        db 026h, 0c7h, 047h, 006h, 00eh, 000h /* es:[bx+6] = 0xe     */
        db 0c4h, 05eh, 006h
        db 026h, 0c7h, 047h, 008h, 00dh, 000h /* es:[bx+8] = 0xd     */
        db 066h, 036h, 0ffh, 006h, 010h, 000h /* ss: INC dword 0x10
                                                 (the ctor op, ff /0 -
                                                 boot-11 law: inc in ctor,
                                                 dec in dtor; vendor
                                                 ff 06 transcribed) */
        db 08bh, 056h, 008h, 08bh, 046h, 006h /* dx=[bp+8],ax=[bp+6] */
    }
}
