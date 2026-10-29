/*
 * O53T25A.CPP - the fn4 inline-asm VARIANT of O53T25C.CPP (boot-3
 * measured: BCC folds identical constant switch arms under -O AND -O-,
 * while the vendor fn4 carries ten UNMERGED `mov dx,imm / jmp common`
 * arms - the only fold-proof spelling is inline asm, the corridor's
 * ioerror.cas precedent).  BOOT-12: fn3 joins the corridor the same
 * way - the C switch renders dispatch + [epi][table] placement while
 * the arms stay opaque asm (the flat-asm-block fn3 placed its table
 * before the epilogue and carried two stray case9 pushes; A-obj
 * boot-4 walk = 45+17 diffs there).  fn1/fn2 = byte-identical text to
 * O53T25C.CPP (fn1's asm blocks + fn2's C body: A-obj boot-4 walk =
 * 0 diffs across both).  fn4 arms are `mov dx,imm` + explicit
 * `jmp LCOMMON` (BCC computes the short displacements = the vendor
 * eb-chain), the common is `mov ax,dx`, and the fn returns via
 * ax with no C return (the epilogue stays BCC-generated).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;   /* windows.h LONG: signed long (the dword args) */
typedef unsigned long  ULONG;

#define gCnt    (*(ULONG __ss *)0x10)   /* boot-9: the vendor dec = 66 36 ff (SS-prefixed); plain near rendered prefix-free (DS) */
#define DS4C4F  (*(WORD __ds *)0x4c4f)
#define DS4F4E  (*(WORD __ds *)0x4f4e)
#define DS4F50  (*(WORD __ds *)0x4f50)
#define DS4F52  (*(WORD __ds *)0x4f52)

extern void far * far FarAlloc(WORD cb);            /* 1000:402a */
extern void       far FarFree(void far *p);         /* 1000:3f8a */
extern void       far O52_025c(void far *p, LONG z, WORD a, WORD b,
                               LONG c, LONG d);     /* 1034:025c */
extern void       far O52_0325(void far *p, WORD z);/* 1034:0325 (boot-8: the vendor pushes WORD 0 = 6a 00, not a dword) */
extern void       far O50_1657(WORD w4, WORD w3, WORD k, WORD f10);
extern void       far O50_0c38(WORD w3, WORD w2, WORD f10);
extern void       far O50_11e5(WORD w3, WORD w2, WORD f10);
extern void       far O50_1220(WORD w3, WORD w2, WORD f10);
extern void       far O50_125b(WORD w3, WORD w2, WORD f10);
extern void       far O50_12a0(WORD w3, WORD w2, WORD f10);
extern void       far O40_25e6(WORD w2, WORD w1);
extern void       far O40_260d(WORD w2, WORD w1);
extern void far * far O40_0cad(WORD w3, WORD w2, WORD w1);
extern WORD       far O10_0895(void);
extern void far * far O50_1419(WORD w2, WORD w1, void far *r);
extern void       far O53_09a7(void);               /* the vt SEG target */

void far Op53Mode(WORD n);  /* fn4 (void: the return value rides AX via the
                               asm common; fn1 calls it through asm), defined
                               LAST so BCC emits it at 0x047d */

/* THE SEAT STRIP (035 §3.2, T3 wiring): see O53T25C.CPP at the same
 * site - the 1,025-zero _DATA anchor moved OUT to the seat TU
 * O53T25CZ.C [0x38cc,0x3ccd); this variant's _DATA is now 0-LEN
 * (the corridor fold-proof laws of fn3/fn4 untouched). */
/* static char O53T25CZ[1025] = { 0 };  (now in O53T25CZ.C) */

/*
 * fn1 @0x025c (148 B) - alloc-fill ctor: null this -> FarAlloc(0x1b),
 * 10-word call (p as hi,lo, 0L, a, b, c, d), vt pair write
 * (+2 = SEG O53_09a7 with the st2+add SEG fixup, +0 = 0x09af literal),
 * +0x19 = e, Op53Mode(field@0x19) -> cwde -> +0x10 (dword), +0x14 = 0,
 * gCnt -= 1, return p.  gCnt (66 36 ff 06 10 00) = the ss:[0x10]
 * instance counter; the jz on alloc failure shares the tail.
 */
void far Op53New(LONG p, WORD a, WORD b, LONG c, LONG d, WORD e)
{
    if (p == 0L) {
        /* boot-4 measured: BCC's C cleanup for a consumed-result call
         * renders `pop cx` under every flag row; the vendor = `add
         * sp,2`.  The whole vendor sequence as one asm block - bytes
         * exact by construction (6a 1b / 9a + fixup / 83 c4 02 / 89 56
         * 08 / 89 46 06 / 0b c2 / 74 58).  Boot-5: BC++ inline asm
         * cannot see C goto-labels, so the vendor jz is emitted as its
         * literal bytes `db 074h,058h` - the displacement is the
         * measured vendor byte (band 0x2a -> +0x58 = the tail dec at
         * 0x84), position-correct because every preceding byte is
         * vendor-exact.  Boot-6: `push word ptr 27` parses as a MEMORY
         * push (ff 36 1b 00, the +2) and BC++ canonicalizes or ax,dx
         * to 09 d0 - both are literal db bytes below.  Boot-7 law: NO
         * `;` comments inside BC++ inline-asm blocks - the `;` is a
         * statement separator and the prose tokenizes as instructions
         * (Undefined symbol 'd0'/'form'); explanations live in C
         * comments outside the braces. */
        asm {
            db 06ah, 01bh
            call far ptr FarAlloc
            add  sp,2
            mov  [bp+8],dx
            mov  [bp+6],ax
            db 00bh, 0c2h
            db 074h, 058h
        }
    }
    O52_025c((void far *)p, 0L, a, b, c, d);
    *(void far * far *)((char far *)p) = &O53_09a7;   /* vt: seg fixup(st2+add) + off -> 0x09af at link */
    /* the +0x19 store, the Op53Mode call, the cwde and the +0x10 dword
     * store as literal bytes: boot-8 measured BCC's cleanup for the
     * call after the asm block = pop cx (1 B) vs the vendor add sp,2,
     * and the WORD return was reloaded from a stack slot - the block
     * owns the whole region byte-exactly (c4 5e 06 / 8b 46 16 / 26 89
     * 47 19 / c4 5e 06 / 26 ff 77 19 / 9a + fixup / 83 c4 02 / 66 98 /
     * c4 5e 06 / 66 26 89 47 10). */
    asm {
        db 0c4h, 05eh, 006h
        db 08bh, 046h, 016h
        db 026h, 089h, 047h, 019h
        db 0c4h, 05eh, 006h
        db 026h, 0ffh, 077h, 019h
        call far ptr Op53Mode
        db 083h, 0c4h, 002h
        db 066h, 098h
        db 0c4h, 05eh, 006h
        db 066h, 026h, 089h, 047h, 010h
    }
    *(BYTE far *)((char far *)p + 0x14) = 0;
LTAIL:
    /* the tail as literal bytes: boot-10 measured the C dec as
     * prefix-free (`66 ff 0e 10 00` - the __ss cast is ignored by
     * BC++) vs the vendor SS-prefixed `66 36 ff 06 10 00`, and the C
     * return grew a `jmp +0` to the shared epilog (eb 00).  VOID fn +
     * asm tail = both dead; the far result rides dx:ax and the BCC
     * epilog (1f 5d 4d cb) follows.  BOOT-11 decode: the vendor fn1
     * counter op = ff /0 = INC (the ctor counts UP; fn2's = ff /1
     * DEC). */
    asm {
        db 066h, 036h, 0ffh, 006h, 010h, 000h
        db 08bh, 056h, 008h
        db 08bh, 046h, 006h
    }
}

/*
 * fn2 @0x02f0 (89 B) - release: register flag = f (push si), gCnt -= 1,
 * WORD-only null test on FP_OFF(p) (83 7e 06 00), the same vt pair
 * write, O52_0325(p, 0L), FarFree(p) iff flag & 1 (test si,1; the jz
 * shares the pop-si epilogue, skipping the add sp,4).
 */
extern "C" void far Op53Free(void far *p, WORD f)   /* 063 §4 fork: the PUBDEF becomes _Op53Free at 53:02f0 (iso-true; T33GRG's DD @0x09af binds it) */
{
    register WORD flag = f;

    asm { db 066h, 036h, 0ffh, 00eh, 010h, 000h }   /* gCnt -= 1: ff /1 = DEC (boot-11: fn1 = ff 06 INC, fn2 = ff 0e DEC) */
    if (p != 0L) {                   /* the vendor test = the DWORD form 66 83 7e 06 00 (boot-11 decode; the earlier WORD-test reading was a cell-row-slice error) */
        *(void far * far *)((char far *)p) = &O53_09a7;   /* vt: seg fixup(st2+add) + off -> 0x09af at link */
        O52_0325(p, 0);
        if (flag & 1)
            FarFree(p);
    }
}

/*
 * fn3 @0x0349 (288 B + the 20-B cs table at 0x0469) - dispatch:
 * switch (field@0x19 - 1), ten cases, default -> epilogue.  Arm source
 * order 0,1,2,3,4,7,8,5,6,9; arms 0/1 share the push-f10 + call tail
 * (the eb 09 over the push-0).  case9 is the nested far-call arg:
 * O50_1419(w, w, O40_0cad(w, w, (WORD)O10_0895())) - the vendor bytes
 * leak one word of the inner call's arg temp (add sp,4 after the inner,
 * add sp,0xa after the outer).
 *
 * BOOT-12 RESTRUCTURE (readout 023-bccpilot-4): the fn3 body was one
 * flat asm block - which pinned the cs jump table INSIDE the block, so
 * BCC emitted it BEFORE the epilogue (A-obj boot-4: table at band
 * 0x211, vendor 0x20d; 45 walk diffs) and case9 carried two stray arg
 * pushes the vendor does not have (+8 B: the vendor calls O10_0895
 * FIRST - CDECL evaluates the innermost arg first).  The fn4 pattern
 * fixes both at once: the C switch owns the dispatch AND the table
 * placement (BCC seats the table AFTER the epilogue = the vendor
 * order [epi][tbl]; C-obj and CO-obj both measured so), while the
 * arms stay opaque asm so neither the constant-arm fold (-O boot-3)
 * nor the per-arm cleanup cross-jump (boot-4: fires under -O AND -O-;
 * it is what cost the C-obj its -22 B) can touch them.  Every
 * displacement byte below is the vendor's measured literal -
 * position-exact because fn1/fn2 are vendor-exact above, seating fn3
 * at band 0xed = seg 0x349, so e9/eb targets land on the vendor's own
 * epilogue chain (arm1 e9 ce 00 -> 0x209, the eb 00 -> retf).
 */
extern "C" void far Op53Switch(void far *p)         /* 063 §4 fork: the PUBDEF becomes _Op53Switch at 53:0349 (iso-true; T33GRG's DD @0x09b3 binds it) */
{
    switch (*(WORD far *)((char far *)p + 0x19) - 1) {
    case 0:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 06ah, 001h
            db 0ebh, 009h
        }
    case 1:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 06ah, 000h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_1657
            db 083h, 0c4h, 008h
            db 0e9h, 0ceh, 000h
        }
    case 2:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_0c38
            db 083h, 0c4h, 006h
            db 0e9h, 0b4h, 000h
        }
    case 3:
        asm {
            db 0ffh, 036h, 052h, 04fh
            db 0ffh, 036h, 050h, 04fh
            call far ptr O40_25e6
            db 083h, 0c4h, 004h
            db 0e9h, 0a1h, 000h
        }
    case 4:
        asm {
            db 0ffh, 036h, 052h, 04fh
            db 0ffh, 036h, 050h, 04fh
            call far ptr O40_260d
            db 083h, 0c4h, 004h
            db 0e9h, 08eh, 000h
        }
    case 7:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_11e5
            db 083h, 0c4h, 006h
            db 0ebh, 075h
        }
    case 8:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_1220
            db 083h, 0c4h, 006h
            db 0ebh, 05ch
        }
    case 5:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_125b
            db 083h, 0c4h, 006h
            db 0ebh, 043h
        }
    case 6:
        asm {
            db 0c4h, 05eh, 006h
            db 026h, 0ffh, 077h, 010h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_12a0
            db 083h, 0c4h, 006h
            db 0ebh, 02ah
        }
    case 9:
        asm {
            call far ptr O10_0895
            db 050h
            db 0ffh, 036h, 052h, 04fh
            db 0ffh, 036h, 050h, 04fh
            call far ptr O40_0cad
            db 083h, 0c4h, 004h
            db 052h
            db 050h
            db 0ffh, 036h, 04eh, 04fh
            db 0ffh, 036h, 04ch, 04fh
            call far ptr O50_1419
            db 083h, 0c4h, 00ah
            db 0ebh, 000h
        }
    }
}

/*
 * fn4 @0x047d (87 B, defined last) - near-called from Op53New only
 * (push-cs/call-near after TLINK's same-seg rewrite).  Ten DISTINCT
 * arms in source order 0,1,2,3,4,7,8,5,6,9 (the vendor arm chain is
 * unmerged); dx values from the fn4 jump table [0x04d4,0x04e8):
 * case->dx = 0:3 1:3 2:3 3:0 4:0 5:2 6:2 7:3 8:3 9:2.  The default
 * (ja 0x4ce) returns whatever dx holds at entry.
 */
void far Op53Mode(WORD n)
{
    switch (n - 1) {
    case 0: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 1: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 2: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 3: asm { db 033h, 0d2h
                  jmp LCOMMON }
    case 4: asm { db 033h, 0d2h
                  jmp LCOMMON }
    case 7: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 8: asm { db 0bah, 003h, 000h
                  jmp LCOMMON }
    case 5: asm { db 0bah, 002h, 000h
                  jmp LCOMMON }
    case 6: asm { db 0bah, 002h, 000h
                  jmp LCOMMON }
    case 9: asm { db 0bah, 002h, 000h
                  db 0ebh, 000h }    /* BOOT-12: the vendor's last arm
                                      carries its own jmp +0 to the
                                      common (ba 02 00 eb 00) - the
                                      A-obj boot-4 walk missed it and
                                      every arm's jmp LCOMMON came out
                                      -2 (eb 29.. vs vendor eb 2b..);
                                      BCC recomputes all of them once
                                      this byte exists. */
    }
LCOMMON:
    asm { db 08bh, 0c2h }    /* mov ax,dx: the arms write the real DX and
                                the common copies it to AX - no C variable
                                (boot-8: a declared WORD dx lands in a
                                stack slot and the return reads garbage) */
}
