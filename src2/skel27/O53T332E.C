/*
 * O53T332E.C - MAIN16.DLL ord-53 band-ladder TU 2E (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_04D4).  Code
 * TU for vendor fn [0x0617,0x06a2) (139 B), byte truth
 * src2/skel27/O53_04D4.ASM:77-92.  Compiled via the CMPWIN8 window,
 * tuple -N -3 -zCSEG53C -zR_DATA.  All-opaque body (the vt site is
 * the PARKED Q4 class here, no C far-const form needed) - default
 * -3 axis.
 *
 * STRUCTURAL LAW: the alloc-fill ctor twin of TU 2A with the Q4
 * park (readout 035 sec.1/4.2): the vendor's es:[bx+2] imm at
 * 0x0669 is a LITERAL `26 c7 47 02 00 00` with NO fixup - the
 * additive OFFSET row the vendor carried there (st2 add=1 ->53:08e7)
 * is the PARKED Q4 class (session-43 verdict), expected-missing,
 * gate-asserted absent.  es:[bx] = 0x8ef vendor literal.
 *
 * THE CHKSTK LAW: vendor head `33 c0 9a [DD->1:4106]` = the -WD
 * F_CHKSTK@ call at frame 0; BCC generates it.  NO C locals: the
 * epilogue is the frame-0 form 1f 5d 4d cb.
 *
 * ROWS: st2a0 @0x0618 ->57:38cc (prologue); st3 rows (1:4106
 * chkstk, 1:402a alloc, 52:025c 10-word call) re-render EQUAL; Q4
 * 0x0669 expected-missing (park, literal bytes).
 *
 * THE CROSS-CELL NEAR-CALL: the vendor near-call @0x0680 (90 0e e8
 * aa 00) targets 53:0x072f = cell O53_06FB's fn2 (OUTSIDE this
 * tranche's lane) - this OBJ far-calls the public Op53_072f (the
 * 06FB stem's C fn or the CEO mint; readout 046 demand list);
 * TLINK renders the same-seg 9a -> 0e e8 rewrite (T32B law).  The
 * rel16 = 0xaa is position-exact once cells [0,0x685) tile exactly.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
/* THE .C PROTOTYPE LAW (CMPWIN8 boot-1, CEO fix round): dword args spell
 * as WORD pairs at the vendor's [bp+n] slots (p_lo @0x6, p_hi @0x8,
 * a8 @0xa, aa @0xc, ae_lo @0xe, ae_hi @0x10, a12_lo @0x12, a12_hi
 * @0x14).  The prototype is byte-inert; the asm db-literal stream is
 * the emission contract.  All-opaque body: no far-typed arg needed. */


extern void far O1_402a(void);      /* 1:402a (the alloc class) */
extern void far O52_025c(void);     /* 52:25c (the 10-word init call) */
extern void far Op53_072f(WORD p_lo, WORD p_hi);
                                    /* 53:072f - cell 06FB fn2 (the
                                       same-seg rewrite target)     */

void far Op53_0617(WORD p_lo, WORD p_hi, WORD a8, WORD aa, WORD ac,
                   WORD ae_lo, WORD ae_hi, WORD a12_lo, WORD a12_hi)
{
    asm {
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 075h, 014h                         /* jne +0x14           */
        db 06ah, 01bh                         /* push 0x1b (6a form) */
        call far ptr O1_402a
        db 083h, 0c4h, 002h
        db 089h, 056h, 008h                   /* mov [bp+8],dx       */
        db 089h, 046h, 006h                   /* mov [bp+6],ax       */
        db 00bh, 0c2h                         /* or ax,dx (vendor)   */
        db 074h, 04fh                         /* jz +0x4f (gCnt INC) */
        db 066h, 0ffh, 076h, 012h             /* push dword [bp+12]  */
        db 066h, 0ffh, 076h, 00eh             /* push dword [bp+e]   */
        db 0ffh, 076h, 00ch
        db 0ffh, 076h, 00ah
        db 066h, 06ah, 000h                   /* push dword 0        */
        db 0ffh, 076h, 008h
        db 0ffh, 076h, 006h
        call far ptr O52_025c
        db 083h, 0c4h, 014h
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 026h, 0c7h, 047h, 002h, 000h, 000h /* es:[bx+2] = 0 (the
                                                 Q4 0x0669 park:
                                                 literal, no fixup)  */
        db 026h, 0c7h, 007h, 0efh, 008h       /* es:[bx] = 0x8ef     */
        db 0c4h, 05eh, 006h
        db 08bh, 046h, 016h                   /* ax = [bp+0x16]      */
        db 026h, 089h, 047h, 019h             /* es:[bx+0x19] = ax   */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 0ffh, 076h, 006h                   /* push [bp+6]         */
        db 090h                               /* vendor pad          */
        call far ptr Op53_072f                /* 9a -> same-seg 0e e8 */
        db 083h, 0c4h, 004h
        db 066h, 098h                         /* cwde                */
        db 0c4h, 05eh, 006h
        db 066h, 026h, 089h, 047h, 010h       /* es:[bx+0x10] = eax  */
        db 066h, 036h, 0ffh, 006h, 010h, 000h /* ss: INC dword 0x10
                                                 (ctor op ff /0)     */
        db 08bh, 056h, 008h                   /* dx=[bp+8]           */
        db 08bh, 046h, 006h                   /* ax=[bp+6]           */
    }
}
