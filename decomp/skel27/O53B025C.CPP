/*
 * O53B025C.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_025C = seg-53 [0x025c,0x04d4), 632 B (pilot; readout
 * 003-m16-bcc-pilot, org 20261029-0900).  Replaces the TASM cell
 * O53_025C.OBJ same-slot in S27CUT-A.RSP: the cell carries the iso
 * bytes but CANNOT emit the band's 4 missing OFFSET a0->57:38cc rows
 * (S2A TU-only law); BCC -WD emits the `mov ax,DGROUP` prologue row
 * itself per far fn (TU48 boot law), so this TU closes those 4 rows
 * while byte-matching the band.
 *
 * FOUR far fns (band-relative starts 0x000/0x094/0x0ed/0x221; the
 * band's prologues @0x25d/0x2f1/0x34a/0x47e = the 4 missing rows):
 *   fn1  0x25c (local) - chkstk; alloc-on-zero via Op1_402a;
 *        7-word call 52:025c; S53 init (the w2 store = the tied a1
 *        additive row via `seg Op53_09a7`); near-synthesized far call
 *        to fn4; long return of the handle.
 *   fn2  0x2f0 - chkstk; si=arg; DGROUP dword dec; S53 init;
 *        calls 52:0325 (3 words) + 1:3f8a (2 words, si&1).
 *   fn3  0x349 - chkstk; switch on S53.w19-1, 10 cases, the 10-word
 *        jump table INSIDE the band @0x469 (BCC emits it after the
 *        fn's retf - probe-proven, P3A).
 *   fn4  0x47d - chkstk; switch on arg-1 -> dx; its 10-word table
 *        lives in the NEXT band @0x4d4 (literal cs:[bx+0x4d4] disp;
 *        the next band's TU owns those bytes).
 *
 * BYTE-LAW PROVENANCE (all probe-verified, readout 003):
 *   - prologue/epilogue: BCC -WD auto (`B8+fix/45/55/8BEC/1E/8ED8`
 *     ... `1F 5D 4D CB`), TU48 law.
 *   - chkstk: `33 C0` + `9A` to @Op1_4106$qnv, hand-emitted (-N-).
 *   - 386-form (66-prefix) instructions: BASM rejects the mnemonics
 *     - all emitted as db byte lists.
 *   - TASM/BASM encode `xor r,r` as 31-form and `add bx,bx` as 01-form;
 *     the vendor uses 33-form/03-form - db lists.
 *   - fn1/fn2/fn4 = full asm blocks (byte-deterministic); fn3 = C
 *     switch (compiler dispatch + tail-merge + post-retf table) with
 *     __emit__ case bodies and a goto join for the 1657 pair.
 *   - push-cs/near-call = BCC's own same-TU far-call form (probe:
 *     E8 rel16 to the static far fn4).
 *
 * NAME LAW: BCC C++ mangles far void() to @Name$qv; the corridor's
 * decompiler-label strings are @Name$qnv.  ext53fix.py renames the
 * EXTDEF strings post-compile (FIXUPPs carry EXTDEF indices, so the
 * rename is byte-safe and TLINK-neutral).  fn1/fn4 stay static.  fn2/
 * fn3 are non-static (the 004 public escape): O53_06FB's st3 rows
 * DD FAR PTR @Op53_02f0$qnv/@Op53_0349$qnv need those publics at
 * 0x2f0/0x349 or TLINK leaves the rows zero with no records; BCC
 * cannot spell $qnv, so ext53fix renames the TU's real PUBDEFs
 * (@fn2$quli/@fn3$qul) to the corridor spellings (--pub map).  The
 * ticket's TASM-declarer ALIAS form is falsified: TASM 4.1 has no
 * ALIAS directive (9-spelling probe, readout 004).
 */

struct S53 {                    /* the handle record (band field map) */
    int   w0;                   /* +0x00 */
    int   w2;                   /* +0x02 */
    char  p04[0x0c];            /* +0x04..0x0f */
    union { long l10; struct { int w10, w12; } lw; } u10;   /* +0x10 */
    char  c14;                  /* +0x14 */
    char  p15[4];               /* +0x15..0x18 */
    int   w19;                  /* +0x19 */
};

/* far void() decls -> EXTDEF @Name$qv (renamed to $qnv post-compile) */
void far Op1_4106(void);
void far Op1_402a(void);
void far Op1_3f8a(void);
void far Op52_025c(void);
void far Op52_0325(void);
void far Op40_0cad(void);
void far Op40_25e6(void);
void far Op40_260d(void);
void far Op50_0c38(void);
void far Op50_11e5(void);
void far Op50_1220(void);
void far Op50_125b(void);
void far Op50_12a0(void);
void far Op50_1419(void);
void far Op50_1657(void);
void far Op10_0895(void);
void far Op53_09a7(void);       /* the a1-fold target (seg 53:0x9a7) */

typedef void (far *F0p)(void);
typedef void (far *F2p)(int, int);

static void far fn4(int w);     /* fwd: fn1's near-synthesized call */

/* ---------------------------------------------------------------- FN1
 * vendor 0x25c..0x2ef.  long h(arg-reused), int A/B/E, long C/D args.
 */
static unsigned long far fn1(unsigned long h, int A, int B, long C, long D, int E)
{
    asm {
        db 033h, 0C0h                        /* xor ax,ax (33-form)     */
        call far ptr Op1_4106                /* chkstk                  */
        db 066h, 083h, 07Eh, 006h, 000h      /* cmp dword [bp+6],0      */
        jnz Lhave1
        push 01Bh                            /* 6A 1B                   */
        call far ptr Op1_402a                /* alloc(27): long in dx:ax*/
        add sp, 2
        mov [bp+8], dx                       /* h = alloc result        */
        mov [bp+6], ax
        db 00Bh, 0C2h                        /* or ax,dx                */
        jz Ltail1
Lhave1:
        db 066h, 0FFh, 076h, 012h            /* push dword [bp+12]      */
        db 066h, 0FFh, 076h, 00Eh            /* push dword [bp+0e]      */
        push word ptr [bp+0Ch]
        push word ptr [bp+0Ah]
        db 066h, 06Ah, 000h                  /* push dword 0            */
        push word ptr [bp+8]
        push word ptr [bp+6]
        call far ptr Op52_025c               /* the 7-word init call    */
        add sp, 14h
        db 0C4h, 05Eh, 006h                  /* les bx,[bp+6]           */
        mov word ptr es:[bx+2], seg Op53_09a7    /* the a1 additive row */
        mov word ptr es:[bx], 09AFh
        db 0C4h, 05Eh, 006h
        mov ax, [bp+16h]
        mov word ptr es:[bx+19h], ax
        db 0C4h, 05Eh, 006h
        push word ptr es:[bx+19h]
        db 090h                              /* the vendor nop          */
        push cs
        call near ptr fn4                    /* same-TU far call synth  */
        add sp, 2
        db 066h, 098h                        /* cwde                    */
        db 0C4h, 05Eh, 006h
        db 066h, 026h, 089h, 047h, 010h      /* mov es:[bx+10h],eax     */
        db 0C4h, 05Eh, 006h
        mov byte ptr es:[bx+14h], 0
Ltail1:
        db 066h, 036h, 0FFh, 006h, 010h, 000h    /* inc dword ss:[10h]  */
    }
    return h;                                /* mov dx,[bp+8]/mov ax,[bp+6] */
}

/* ---------------------------------------------------------------- FN2
 * vendor 0x2f0..0x348 (the @Op53_02f0 slot).  NON-STATIC: the corridor
 * public escape (readout 004) - BCC emits PUBDEF @fn2$quli at 0x94
 * (= seg 0x2f0), renamed to @Op53_02f0$qnv by the ext53fix --pub map.
 */
void far fn2(unsigned long h, int f)
{
    register int x;

    __emit__(0x33, 0xC0);                    /* xor ax,ax (33-form)     */
    (*(F0p)Op1_4106)();                      /* chkstk: clean 9A        */
    x = f;                                   /* the compiler allocates x
                                                to SI and saves/restores
                                                it here (push si / mov
                                                si,[bp+0Ah] ... pop si) */
    asm {
        db 066h, 036h, 0FFh, 00Eh, 010h, 000h    /* dec dword ss:[10h]  */
        db 066h, 083h, 07Eh, 006h, 000h      /* cmp dword [bp+6],0      */
        jz Lexit2
        db 0C4h, 05Eh, 006h                  /* les bx,[bp+6]           */
        mov word ptr es:[bx+2], seg Op53_09a7    /* the a1 additive row */
        mov word ptr es:[bx], 09AFh
        push 0
        push word ptr [bp+8]
        push word ptr [bp+6]
        call far ptr Op52_0325
        add sp, 6
    }
    if (x & 1)
        (*(F2p)Op1_3f8a)(*(unsigned *)&h, *((unsigned *)&h + 1));
Lexit2:
    ;
}

/* ---------------------------------------------------------------- FN3
 * vendor 0x349..0x468 + jump table 0x469..0x47c.  The switch/dispatch/
 * table = compiler-generated (probe P3A: exact vendor shape, table
 * after the retf); case bodies = explicit bytes.  NON-STATIC: the
 * corridor public escape - BCC emits PUBDEF @fn3$qul at 0xed (= seg
 * 0x349), renamed to @Op53_0349$qnv by the ext53fix --pub map.
 *
 * CASE-ORDER LAW (readout 004, boot #23-proven): BCC lays case bodies in
 * SOURCE order but indexes the 10 table words by CASE VALUE, so the
 * vendor's permuted dispatch is authored by the source order 7,8,5,6
 * with the extern bindings rebinding with their blocks: case7 -> the
 * 11e5-call body, case8 -> 1220, case5 -> 125b, case6 -> 12a0 (iso
 * record rows 0x3e7->50:11e5, 0x400->50:1220, 0x419->50:125b,
 * 0x432->50:12a0; the iso table maps case5->0x409 etc., so the byte
 * lists at those addresses carry exactly those calls).
 */
void far fn3(unsigned long h)
{
    asm {
        db 033h, 0C0h
        call far ptr Op1_4106
    }
    switch (((S53 far *)h)->w19 - 1) {
    case 0:
        asm {
            db 0C4h, 05Eh, 006h                  /* les bx,[bp+6]       */
            db 026h, 0FFh, 077h, 010h            /* push es:[bx+10h]    */
            db 06Ah, 001h                        /* push 1              */
            jmp Ljoin1657
        }
    case 1:
        asm {
            db 0C4h, 05Eh, 006h
            db 026h, 0FFh, 077h, 010h
            db 06Ah, 000h                        /* push 0 - falls thru */
        }
    Ljoin1657:
        asm {
            db 0FFh, 036h, 04Eh, 04Fh            /* push ds:[4F4Eh]     */
            db 0FFh, 036h, 04Ch, 04Fh            /* push ds:[4F4Ch]     */
            call far ptr Op50_1657
            add sp, 8
            jmp Ldone3
        }
    case 2:
        asm {
            db 0C4h, 05Eh, 006h
            db 026h, 0FFh, 077h, 010h
            db 0FFh, 036h, 04Eh, 04Fh
            db 0FFh, 036h, 04Ch, 04Fh
            call far ptr Op50_0c38
            add sp, 6
            jmp Ldone3
        }
    case 3:
        asm {
            db 0FFh, 036h, 052h, 04Fh            /* push ds:[4F52h]     */
            db 0FFh, 036h, 050h, 04Fh            /* push ds:[4F50h]     */
            call far ptr Op40_25e6
            add sp, 4
            jmp Ldone3
        }
    case 4:
        asm {
            db 0FFh, 036h, 052h, 04Fh
            db 0FFh, 036h, 050h, 04Fh
            call far ptr Op40_260d
            add sp, 4
            jmp Ldone3
        }
    case 7:
        asm {
            db 0C4h, 05Eh, 006h
            db 026h, 0FFh, 077h, 010h
            db 0FFh, 036h, 04Eh, 04Fh
            db 0FFh, 036h, 04Ch, 04Fh
            call far ptr Op50_11e5
            add sp, 6
            jmp Ldone3
        }
    case 8:
        asm {
            db 0C4h, 05Eh, 006h
            db 026h, 0FFh, 077h, 010h
            db 0FFh, 036h, 04Eh, 04Fh
            db 0FFh, 036h, 04Ch, 04Fh
            call far ptr Op50_1220
            add sp, 6
            jmp Ldone3
        }
    case 5:
        asm {
            db 0C4h, 05Eh, 006h
            db 026h, 0FFh, 077h, 010h
            db 0FFh, 036h, 04Eh, 04Fh
            db 0FFh, 036h, 04Ch, 04Fh
            call far ptr Op50_125b
            add sp, 6
            jmp Ldone3
        }
    case 6:
        asm {
            db 0C4h, 05Eh, 006h
            db 026h, 0FFh, 077h, 010h
            db 0FFh, 036h, 04Eh, 04Fh
            db 0FFh, 036h, 04Ch, 04Fh
            call far ptr Op50_12a0
            add sp, 6
            jmp Ldone3
        }
    case 9:
        asm {
            call far ptr Op10_0895
            push ax
            db 0FFh, 036h, 052h, 04Fh
            db 0FFh, 036h, 050h, 04Fh
            call far ptr Op40_0cad
            add sp, 4
            push dx
            push ax
            db 0FFh, 036h, 04Eh, 04Fh
            db 0FFh, 036h, 04Ch, 04Fh
            call far ptr Op50_1419
            add sp, 0Ah
            jmp Ldone3
        }
    Ldone3:                                      /* exit pinned after case 9 */
        ;
    }
}

/* ---------------------------------------------------------------- FN4
 * vendor 0x47d..0x4d3.  Table = NEXT band @0x4d4 (literal disp).
 */
static void far fn4(int w)
{
    asm {
        db 033h, 0C0h
        call far ptr Op1_4106
        mov bx, [bp+6]
        dec bx
        cmp bx, 9
        ja Ldflt4
        db 003h, 0DBh                        /* add bx,bx (03-form)     */
        jmp word ptr cs:[bx+0x4D4]           /* table = next band       */
        mov dx, 3
        jmp short Lx4
        mov dx, 3
        jmp short Lx4
        mov dx, 3
        jmp short Lx4
        db 033h, 0D2h                        /* xor dx,dx (33-form)     */
        jmp short Lx4
        db 033h, 0D2h
        jmp short Lx4
        mov dx, 3
        jmp short Lx4
        mov dx, 3
        jmp short Lx4
        mov dx, 2
        jmp short Lx4
        mov dx, 2
        jmp short Lx4
        mov dx, 2
        jmp short Lx4
Ldflt4:
Lx4:
        db 08Bh, 0C2h                        /* mov ax,dx               */
    }
}
