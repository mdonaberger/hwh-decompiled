/*
 * O53T333C.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 06cC
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 06FB cell's fn3: vendor fn [0x074b,0x081b) (208 B), byte truth
 * src2/skel27/O53_06FB.ASM:55-77.  Tuple -zCSEG53C -zR_DATA (codegen
 * axis stays -3: this fn's dword forms are all 66h-class, no 286
 * add/adc pair - 035 §6 axis law; the -2 TUs in this lane are
 * O53T334A/B/C only).
 *
 * ROWS: st2a0 @0x074c ->57:38cc (prologue).  Q4 PARK @0x07a0 ->53:08d7
 * (additive, expected-MISSING): the corridor renders the vendor's
 * literal `26 c7 47 02 00 00` bytes WITHOUT the fixup (O53T32F
 * precedent, session-43 verdict; the row stays expected-missing,
 * gate-asserted).  Six st3 rows re-render EQUAL: 1:4106 (chkstk,
 * frame 4 = b8 04 00 form), 1:402a, 52:025c, 34:0e42, 34:10a6, and
 * 1:47c9 = the SCOPY@ seat (the C name cannot carry '@'; the EXTDEF
 * is _O1_47c9, alias-minted by the CEO at the exact FSCOPY seat -
 * readout 047 demand list; the iso row tuple (1,0x47c9) is what
 * fixdiff pairs, not the EXTDEF name).
 *
 * THE FRAME LAW (O53T32G f5, boot-proven): a 4-B local at bp-0x6
 * (N+2) forces the vendor's `b8 04 00` chkstk probe; BCC generates
 * the 8d 66 fe 1f 5d 4d cb unwind itself.  BOOT-#1 LAW (fix round,
 * readout 047 §6): an UNreferenced local is ELIDED by BCC -O- (the
 * frame collapsed to the xor form, LEDATA 204/208) - the local MUST
 * be live in C.  The vendor's own frame store (mov eax,[bp+16h] /
 * mov [bp-6],eax) IS the C assign `*(unsigned long *)&O53T_frm =
 * a16;` below, so the reference costs zero vendor bytes.
 *
 * THE EPILOGUE LAW (boot-#4 falsification, readout 057): BCC restores
 * sp in the far epilogue by POPPING word-SCALAR locals (the boot-#4
 * OBJ rendered `59 59 1f 5d 4d cb` = pop cx x2 for the LONG local
 * where iso = `8d 66 fe 1f 5d 4d cb`; the MTC0C6A precedent hit the
 * same pair at frame 4).  The vendor's own frame-2 char-local fn
 * (O53_06FB/O10-family cells: b8 02 00 + 8d 66 fe) proves the lea
 * fires for UNPOPPABLE locals.  The local is therefore a 4-B BYTE
 * ARRAY (never a pop candidate); the assign rides the dword cast so
 * the rendered store stays the vendor's 66-mov pair byte-for-byte.
 *
 * THE SAME-SEG CALL: the vendor's `90 0e e8 rel16` @0x07f9-0x07fd is
 * the TLINK in-place rewrite form (o53_band_gate law: 5 B <-> 5 B,
 * `9a off16 seg16` -> `90 0e e8 rel16`, rel16 target 0x08bf =
 * Op53_08bf in stem 06cF).  The corridor spells it as db literals
 * (zero record plane, image exact); rel16 = 0x00c1 is LAYOUT-COUPLED
 * to stem 06cF seating at [0x08bf,0x08d7) - the RSP-order design
 * guarantee.  The trailing 90 belongs to the vendor's call window.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;        /* the fix-round-2 CC fix: LONG a16 +
                                     * LONG O53T_frm need the type; the
                                     * dword assign is signedness-blind */


extern void far O1_402a(void);      /* 1:402a  (demand: mint at seat) */
extern void far O52_025c(void);     /* 52:025c (pilot-resolved)       */
extern void far O34_0e42(void);     /* 34:0e42 (T2-resolved)          */
extern void far O34_10a6(void);     /* 34:10a6 (T2-resolved)          */
extern void far O1_47c9(void);      /* 1:47c9 = SCOPY@ seat (demand)  */

/*
 * fn3 @0x074b (208 B = 10-B prologue + 8-B frame-4 chkstk + 183-B
 * body + 7-B unwind 8d 66 fe 1f 5d 4d cb).  Alloc-with-fallback ctor:
 * dword null test, FarAlloc(0x4b), dword or-test + LONG jz, 7-word
 * O52_025c call, vt-init stores (es:[bx+2] = 0 Q4 park, es:[bx] =
 * 0x08df literal), 34:0e42/34:10a6 pair, 05 29 00 arg walk, SCOPY@
 * struct copy (cx=0x22), same-seg call to fn6 (Op53_08bf), cwde,
 * dword store, ss counter INC, dx:ax return walk.
 */
void far Op53_074b(WORD a6, WORD a8, WORD aa, WORD ac, WORD ae,
                   WORD a10, WORD a12, WORD a14, LONG a16)
{
    BYTE O53T_frm[4];               /* 4 B -> bp-0x6 (the frame law);
                                     * LIVE in C (boot-#1 law): BCC
                                     * elides an UNreferenced local.
                                     * ARRAY, not LONG (boot-#4 epi-
                                     * logue law): a word-SCALAR local
                                     * is POPPED in the epilogue (59 59
                                     * where iso = 8d 66 fe); an array
                                     * is unpoppable -> BCC emits the
                                     * vendor's lea sp,[bp-2] unwind.
                                     * The vendor's own frame store IS
                                     * the C assign below */

    asm {
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 075h, 016h                         /* jnz +0x16           */
        db 06ah, 04bh                         /* push 0x4b           */
        call far ptr O1_402a                  /* 9a + st3 (1:402a)   */
        db 083h, 0c4h, 002h                   /* add sp,2            */
        db 089h, 056h, 008h                   /* mov [bp+8],dx       */
        db 089h, 046h, 006h                   /* mov [bp+6],ax       */
        db 00bh, 0c2h                         /* or ax,dx            */
        db 00fh, 084h, 08eh, 000h             /* jz +0x8e (386 form) */
        db 066h, 0ffh, 076h, 012h             /* push dword [bp+12h] */
        db 066h, 0ffh, 076h, 00eh             /* push dword [bp+0eh] */
        db 0ffh, 076h, 00ch                   /* push [bp+0ch]       */
        db 0ffh, 076h, 00ah                   /* push [bp+0ah]       */
        db 066h, 06ah, 000h                   /* push dword 0        */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 0ffh, 076h, 006h                   /* push [bp+6]         */
        call far ptr O52_025c                 /* 9a + st3 (52:025c)  */
        db 083h, 0c4h, 014h                   /* add sp,0x14         */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 026h, 0c7h, 047h, 002h, 000h, 000h /* es:[bx+2]=0 Q4 PARK */
        db 026h, 0c7h, 007h, 0dfh, 008h       /* es:[bx]=0x08df      */
        db 066h, 06ah, 000h                   /* push dword 0        */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
        db 005h, 019h, 000h                   /* add ax,0x19         */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 050h                               /* push ax             */
        call far ptr O34_0e42                 /* 9a + st3 (34:0e42)  */
        db 083h, 0c4h, 008h                   /* add sp,8            */
    }
    *(unsigned long *)&O53T_frm = a16;        /* 66 8b 46 16 (mov eax,
                           [bp+16h]) + 66 89 46 fa (mov [bp-6],eax)
                           - the vendor's frame store as real C; the
                           dword cast keeps the 66-mov pair the LONG
                           local boot-rendered (same store op, the
                           array only changes the epilogue species) */
    asm {
        db 0c4h, 05eh, 0fah                   /* les bx,[bp-6]       */
        db 026h, 0ffh, 077h, 00ah             /* push es:[bx+0ah]    */
        db 026h, 0ffh, 077h, 008h             /* push es:[bx+8]      */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
        db 005h, 019h, 000h                   /* add ax,0x19         */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 050h                               /* push ax             */
        call far ptr O34_10a6                 /* 9a + st3 (34:10a6)  */
        db 083h, 0c4h, 008h                   /* add sp,8            */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
        db 005h, 029h, 000h                   /* add ax,0x29         */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 050h                               /* push ax             */
        db 0ffh, 076h, 01ch                   /* push [bp+1ch]       */
        db 0ffh, 076h, 01ah                   /* push [bp+1ah]       */
        db 0b9h, 022h, 000h                   /* mov cx,0x22         */
        call far ptr O1_47c9                  /* 9a + st3 (1:47c9)   */
        db 090h                               /* the call-window pad */
        db 00eh, 0e8h, 0c1h, 000h             /* same-seg -> Op53_08bf*/
        db 066h, 098h                         /* cwde                */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 066h, 026h, 089h, 047h, 010h       /* mov es:[bx+10h],eax */
        db 066h, 036h, 0ffh, 006h, 010h, 000h /* inc dword ss:[0x10] */
        db 08bh, 056h, 008h                   /* mov dx,[bp+8]       */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
    }
}
