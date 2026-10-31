/*
 * O53T332A.C - MAIN16.DLL ord-53 band-ladder TU 2A (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_04D4).  Code
 * TU for vendor fn [0x04e8,0x0572) (138 B), byte truth
 * src2/skel27/O53_04D4.ASM:38-55.  Compiled via the CMPWIN8 window,
 * tuple -N -3 -zCSEG53C -zR_DATA (0-len _DATA anchor class; the
 * prologue row resolves to the ZC1 seat 0x38cc).  NO C long
 * arithmetic: the vendor's dword ops are literal 66-prefixed asm
 * rows, so the default -3 axis holds (no 286 add/adc pair).
 *
 * THE CHKSTK LAW (readout 024, T32F/T32C-fn4 law): the vendor head
 * `33 c0 9a [DD->1:4106]` = the -WD F_CHKSTK@ call at frame 0 (xor
 * form).  BCC generates it - do NOT author it.  NO C locals: the
 * epilogue is BCC's frame-0 form 1f 5d 4d cb.
 *
 * ROWS: st2a0 @0x04e9 ->57:38cc (prologue, LEDATA 0x01); the st3
 * rows (1:4106 chkstk, 1:402a alloc, 52:025c 10-word call)
 * re-render EQUAL; THE st2+add SURVIVAL ROW @0x053a ->53:0947
 * (readout 035 sec.1 "Emitted rows that must SURVIVE"): the vt
 * store's SEG half, closed by the pilot's PROVEN C far-const
 * assignment (boot-2 vt-store law: BCC renders c4 5e 06 / 26 c7 47
 * 02 <SEG fixup> / 26 c7 07 <off literal>).  The off-half literal
 * 0x094f is inside the vendor store bytes.
 *
 * THE SAME-SEG CALL: the vendor near-call @0x054b (90 0e e8 af 00)
 * targets fn4' (stem 2D, Op53_05ff) - the TLINK same-seg 9a -> 0e
 * e8 rewrite class (T32B cross-TU precedent); the leading 90 is a
 * vendor byte, authored as a literal db.  The 5-B window is
 * form-checked by the gate (no -1 B drift here: the OBJ's 90+9a+4 =
 * 6 B pre-TLINK, 5 B post-TLINK = the iso span).
 *
 * THE Q4 LAW (none in this fn): the es:[bx+2] site IS wired here
 * (the 053a row); the twin Q4 parks live in stems 2E/2F.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
/* THE .C PROTOTYPE LAW (CMPWIN8 boot-1, CEO fix round): the C front end
 * (.C extension) rejects multi-arg typedef-long prototypes (2A/2B/2E/2F
 * FAIL CC "50: ) expected"); dword args spell as WORD pairs at the
 * vendor's [bp+n] slots (the prototype is byte-inert; the asm db-literal
 * stream is the emission contract).  The store-owner exception keeps p
 * as a 4-B far-pointer arg (void far *) — the vt store's st2+add render
 * (les bx,[bp+6] + C far-const store) requires a far-typed source; a
 * WORD pair cannot produce the species (dw SYM = st2a0, MK_FP =
 * materializing).  [FORK-P], readout 046 §compile-fix. */


extern void far O1_402a(void);      /* 1:402a (the alloc class) */
extern void far O52_025c(void);     /* 52:25c (the 10-word init call) */
extern void far Op53_05ff(void);    /* stem 2D fn4' (same-seg rewrite) */
extern void far O53_0947(void);     /* the vt SEG target (53:0947) */

/*
 * fn @0x04e8 (138 B = 10-B -WD prologue + 7-B frame-0 F_CHKSTK@ +
 * 117-B body + 4-B unwind 1f 5d 4d cb).  The alloc-fill ctor twin
 * of the pilot's Op53New (0x025c) with the wired vt SEG half.
 * Arg slots ([bp+6..0x15]) match the vendor's LONG/WORD layout
 * exactly: p=void far* @0x6, a8 @0xa, aa @0xc, ae_lo @0xe, ae_hi
 * @0x10, a12_lo @0x12, a12_hi @0x14.
 */
void far Op53_04e8(void far *p, WORD a8, WORD aa, WORD ac,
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
        db 074h, 04eh                         /* jz +0x4e (gCnt INC) */
        db 066h, 0ffh, 076h, 012h             /* push dword [bp+12]  */
        db 066h, 0ffh, 076h, 00eh             /* push dword [bp+e]   */
        db 0ffh, 076h, 00ch
        db 0ffh, 076h, 00ah
        db 066h, 06ah, 000h                   /* push dword 0        */
        db 0ffh, 076h, 008h
        db 0ffh, 076h, 006h
        call far ptr O52_025c
        db 083h, 0c4h, 014h
    }
    *(void far * far *)((char far *)p) = &O53_0947;
    /* vt: c4 5e 06 / 26 c7 47 02 (st2+add @0x053a ->53:0947) /
     * 26 c7 07 4f 09 (the off-half vendor literal 0x094f). */
    asm {
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 08bh, 046h, 016h                   /* ax = [bp+0x16]      */
        db 026h, 089h, 047h, 019h             /* es:[bx+0x19] = ax   */
        db 090h                               /* vendor pad          */
        call far ptr Op53_05ff                /* 9a -> same-seg 0e e8 */
        db 066h, 098h                         /* cwde                */
        db 0c4h, 05eh, 006h
        db 066h, 026h, 089h, 047h, 010h       /* es:[bx+0x10] = eax  */
    }
    *(BYTE far *)((char far *)p + 0x14) = 1;  /* c4 5e 06 / 26 c6 47 14 01 */
    asm {
        db 066h, 036h, 0ffh, 006h, 010h, 000h /* ss: INC dword 0x10
                                                 (ctor op ff /0; vendor
                                                 bytes transcribed)  */
        db 08bh, 056h, 008h                   /* dx=[bp+8]           */
        db 08bh, 046h, 006h                   /* ax=[bp+6]           */
    }
}
