/*
 * O48TW9N.C - MAIN16 ord-48 fn9 (THE TWEEN, fpu14) BCC -f rendition.
 * Ticket 004-ord48 (org run 20261023-1902, lane Ord48).  CUTOVER KIT:
 * NOT the landing wiring (the DB cell O48_0624.ASM is); this source is
 * the compiled-member path for 17 of the segment's 20 WIN87EM alg3
 * sites, which must ride REAL -f-compiled code (the emission law -
 * hints only from BCC; probe boot 20261023-1136, live chain ord-1 =
 * 123 records).  The other 3 sites live in fn3 (O48F3N.C).
 *
 * TARGET TRUTH (gid 0x1178 [0x0624,0x080e), 490 B; frame 0x22; the
 * struct field map is documented in O48F3N.C):
 *   prol  b8 ff ff(st2 park) 45 55 8b ec 1e 8e d8; b8 22 00;
 *         9a(st3 seg1:0x4106 F_CHKSTK@); 56 57 (si/di saved)
 *   0x638 this->[0x0f] = w14; this->[0x12](byte) = c16;
 *         this->[0x1b] = *pt1 (dword, 66-form); this->[0x1f] = *pt2;
 *         this->[0x19] = w0a; this->[0x13] = 0L (66-form)
 *   0x684 dx = pt2->y - pt1->y ([2]); dy = pt2->x - pt1->x ([0])
 *   THE FP CHAIN (all 17 alg3 sites inside):
 *     0x695 9b df 46 f4      FWAIT fild ss:[bp-0xc]   -> t1=5
 *     0x699 9b dd 5e f6      FWAIT fstp q [bp-0x0a]   -> t1=5
 *     0x69d 90 9b c4 5e      NOP FWAIT                -> t1=6
 *     0x6ae 9b df 46 f4      FWAIT fild ss:[bp-0xc]   -> t1=5
 *     0x6b2 9b dd 5e ec      FWAIT fstp q [bp-0x14]   -> t1=5
 *     0x6b6 9b dd 46 f6      FWAIT fld  q [bp-0x0a]   -> t1=5
 *     0x6ba 9b dc 4e f6      FWAIT fmul q [bp-0x0a]   -> t1=5
 *     0x6be 9b dd 46 ec      FWAIT fld  q [bp-0x14]   -> t1=5
 *     0x6c2 9b dc 4e ec      FWAIT fmul q [bp-0x14]   -> t1=5
 *     0x6c6 9b de c1         FWAIT faddp              -> t1=5
 *     0x6cc 9b dd 5e d0      FWAIT fstp q [bp-0x30] (the sub sp,8 arg
 *                            slot)                    -> t1=5
 *     0x6d0 90 9b 9a ff      NOP FWAIT                -> t1=6
 *                            9a(st3 seg1:0x0bd8 _sqrt) add sp,8
 *     0x6dd 9b 26 dd 5f 23   FWAIT ES: fstp q [bx+0x23] -> t1=4 FIERQQ
 *                            (this->dist = sqrt(dx*dx + dy*dy))
 *     0x6e2 90 9b c4 5e      NOP FWAIT                -> t1=6
 *     0x6e7 9b 26 dd 47 23   FWAIT ES: fld q [bx+0x23]  -> t1=4
 *     0x6f6 9b df 46 f4      FWAIT fild ss:[bp-0xc]     -> t1=5
 *     0x6fa 9b de f9 9a      FWAIT fdivp                -> t1=5
 *                            9a(st3 seg1:0x0ce7 F_FTOL@)
 *   0x702 this->[0x2d] = ax  (step-count = ftol(dist / this->[0x2b]))
 *   0x709 push this; 9a(st3 SELF seg48:0x080e = fn10 Draw) add sp,4
 *         - HAZARD H4: the dual-flavor same-segment far call (the
 *         target keeps 9a ff ff 00 00; TLINK's L8 rewrite would render
 *         90 0e e8 - the wire28 revert form applies at boot)
 *   0x717 x0 = this->[0x1b]; y0 = this->[0x1d](lo);
 *         flag = this->[0x0e] ? this->[0x19] : 1
 *   0x744 dispatch slot +0x14 (les bx,[0x4f0c]; lcall es:[bx+0x14];
 *         add sp,0xa): args (this->[8/0xa] far, flag, y0, x0)
 *         - the DGROUP dispatch-object method table (st2 (57,0x4f0c))
 *   0x763 this->[0x0e](byte) = 0; for (si = 1; si <= this->[0x2d]; si++)
 *         x_i = this->[0x1d] + (this->[0x21]-this->[0x1d])*si/this->[0x2d]
 *         y_i = this->[0x1b] + (this->[0x1f]-this->[0x1b])*si/this->[0x2d]
 *         (the idiv/cwde 66-form lerp at 0x770..0x7b9)
 *   0x7ba dispatch slot +0x1c: args (this->[8/0xa], x_i, y_i)
 *   0x7e7 dispatch slot +0x2c: args (this->[8/0xa], -1, 0, -1) - the
 *         6a ff / 68 00 00(+OFFSET st3 seg12:0x1dab) / 68 ff ff push
 *         run - HAZARD H2': the seg12 far-constant push (POINTER +
 *         additive OFFSET records)
 *   epi  5f 5e 8d 66 fe 1f 5d 4d cb (RTL8 leave form, si/di restored)
 *
 * HAZARDS: H1 (the -Vs armed mov L9 class, see O48F3N.C); H2' RESOLVED
 * BY PARK 033-converge: the seg12:0x1dab far-constant push parks inside
 * P5 below (the target renders 68 00 00 + 68 ff ff - two 16-bit pushes
 * with the additive OFFSET + POINTER records; BCC rendered a 66 68 imm32
 * o32 push from the literal - the records re-file to G2 per L9);
 * H4 CLOSED 003-iterate, unchanged (the fn10 Draw self-call emit-park);
 * H5 RESOLVED BY PARK 033-converge: the three dispatch sites park the
 * target's exact form (P3/P4'/P5 below: arg pushes + les bx,ds:[0x4f0c]
 * + call far es:[bx+slot] + add sp,N).  MEASURED TARGET FACT (0033):
 * the les/miss sites carry NO relocation records at all (the 0x4f0c
 * displacement is a literal DS-relative constant - the runtime-
 * populated dispatch object), so the parks are byte- AND record-exact;
 * only P5's two far-constant records park (2 G2 rows).  The old
 * extern-mint form (9a + retf thunks) is structurally -9 B vs the
 * target and had no C-expression route (no DGROUP symbol) - the park
 * is the only convergence path.  H5 FP codegen SOLVED 003-iterate
 * (double locals; unchanged).
 *
 * 033-converge LAND-FORM (the 20-B gap, band ledger at target offsets):
 *   C  [0x14,0x28)  the [0x0f]/[0x12] stores (20 B, byte-true 00:24)
 *   PK [0x28,0x39)  P1: *pt1 -> [0x1b] dword copy (17 B; BCC rendered
 *                   the inner pointer first - the target loads the LHS
 *                   pair then push es/les si/pop es for the read; no
 *                   eval-order lever, park verbatim, zero records)
 *   PK [0x39,0x4a)  P2: *pt2 -> [0x1f] (17 B, same class)
 *   C  [0x4a,0x60)  the [0x19]/[0x13] stores (22 B, byte-true 00:24)
 *   C  [0x60,0xe5)  THE FP CHAIN: dx/dy doubles, sqrt, the [0x23]
 *                   store/reload, the [0x2b] fild/fdivp/ftol, the
 *                   [0x2d] direct store (133 B; all 17 alg3 sites,
 *                   REAL -f code, byte-true 00:24 modulo slot
 *                   displacements)
 *   PK [0xe5,0xf3)  H4 Draw park (14 B, unchanged)
 *   C  [0xf3,0x120) x0/y0 loads + the flag ternary (45 B, byte-true
 *                   00:24 modulo slots)
 *   PK [0x120,0x13f) P3: x0/y0/flag pushes + les + call es:[bx+0x14]
 *                   + add sp,0xa (31 B)
 *   C  [0x13f,0x196) the [0x0e] clear + the lerp loop (yi then xi;
 *                   byte-true 00:24 modulo slots)
 *   C  [0x196,0x19f) xp = xi (mov di,[bp-0x22], register var) +
 *                   yp = yi (mov ax,[bp-0x1e]; mov [bp-0x24],ax) (9 B)
 *   PK [0x19f,0x1b9) P4': push di + push [bp-0x24] + les + call
 *                   es:[bx+0x1c] + add sp,8 (26 B)
 *   C  [0x1b9,0x1c3) inc si + the loop condition (10 B)
 *   PK [0x1c3,0x1e1) P5: push -1 / push 0x1dab (st3 x2 -> G2) /
 *                   push 0xffff / les / call es:[bx+0x2c] /
 *                   add sp,0xa (30 B)
 *   C  [0x1e1,0x1ea) epilogue 5f 5e 8d 66 fe 1f 5d 4d cb (9 B)
 *   sum = 490 EXACT.  The push order discovery: the target's Disp1C
 *   call passes (h, y_i, x_i) - x_i pushes LAST (push di) - the kit's
 *   extern declaration order was (h, x, y); the park bytes bake the
 *   target's true order.  xp = register int forces BCC's si/di save
 *   pair (prologue 56 57 + epilogue 5f) with zero extra bytes.
 *
 * SLOT-MAP A/B RESOLVED (02:05 boot, 23 seam bytes -> 0): the boot
 * rendered our TU byte-true in every park and byte-true in dx([bp-0x0a])
 * and the frame (b8 22 00), with exactly three slot classes adrift:
 *   (1) the unnamed fild conversion temp: BCC allocated it BELOW all
 *       named locals ([bp-0x24]) - the target keeps it at [bp-0x0c],
 *       BETWEEN dx and dy (5 diff sites in the FP band);
 *   (2) consequently every named local from dy down sat +2 (dy -0x12
 *       vs -0x14, x0/y0/flag -0x14/-0x16/-0x18 vs -0x16/-0x18/-0x1a,
 *       yi/xi -0x1c/-0x20 vs -0x1e/-0x22, yp -0x22 vs -0x24);
 *   (3) register roles swapped: BCC gave the loop var i the promoted
 *       di (mov di,1 / imul di / inc di / cmp,di) and xp si - the
 *       target runs i in SI and xp in DI.
 * THE FIX (this revision, source-only; the parks stay verbatim):
 *   - a NAMED int cvt declared between dx and dy and used as the
 *     conversion temp in all three int->double conversions (fild reads
 *     it from memory - the store/fild shape is byte-identical to the
 *     unnamed form, only the slot moves to -0x0c, which shifts dy..yp
 *     down 2 into the target slots by the reverse-declaration
 *     allocation BCC proved on the boot: decls (dx,cvt,dy,x0,y0,flag,
 *     yi,xi,yp) -> frame -0x0a/-0x0c/-0x14/-0x16/-0x18/-0x1a/-0x1e/
 *     -0x22/-0x24 = the target map, 0x22 EXACT);
 *   - i declared `register` BEFORE xp: BCC hands si to the first
 *     register var (boot-proven: the lone xp took si), so i->si,
 *     xp->di - matching the target's imul si / mov di,[bp-0x22] and
 *     keeping the prologue 56 57 / epilogue 5f 5e (register-order,
 *     not declaration-order).
 * A/B residual risks (boot gate): (a) `dx = cvt` must render as a
 * direct fild [bp-0x0c] (no ax reload, no second unnamed temp - if a
 * spill re-appears the band grows 3 B and seg_test/objhints catch it;
 * the fallback is emitting the mov+fild pairs verbatim, which would
 * cost the 17 alg3 hints riding those sites - NOT taken unless the
 * boot proves BCC re-spills); (b) the register-var handout order
 * (first-declared -> si) rests on the single-var boot datum + the
 * unchanged 56 57 prologue - a swap would show as imul di again, one
 * decl swap to fix.  DOCUMENTED FALLBACK (unchanged): the house seg-1
 * tuple compiles -O1 (WIN16.MAK, the phase-3/4 proof); -O kept
 * because 30+ bands are boot-proven byte-true under -O.
 *
 * BOOT VERDICT (session-35 build 20261024-0252, lockstep 001-wire36
 * 20261024-0401, .omc/org/20261024-0401/tw9_ab_lockstep.py): risk (a)
 * FIRED - risk (b) HELD (i->si / xp->di rendered; slot map TARGET
 * EXACT: cvt@-0x0c, dy@-0x14, x0/y0/flag@-0x16/-0x18/-0x1a, yi@-0x1e,
 * xi@-0x22).  BCC re-spills at ALL THREE conversions: `mov
 * ax,[bp-0xc] / mov [bp-0x26],ax / fild [bp-0x26]` (3 x +6 B) and the
 * frame grows b8 22 -> b8 24 to hold the unnamed temp [bp-0x26]; TU
 * 508 B, ord-48 = 7,684 = target 7,666 + 18.  THE TARGET'S [bp-0x0c]
 * IS THE UNNAMED CONVERSION TEMP ALLOCATED IN-FRAME between the
 * doubles (site 3 loads self->[0x2b] ADJACENT to its fild - no early
 * named store; one temp reused at all three sites), while the
 * standing tuple (-O -Z-) allocates it BELOW-FRAME at
 * [bp-frame+2] (boot-proven at -0x24 with 8 named locals and at
 * -0x26 with 9).  LEDGERED PERMANENT-WITH-MECHANISM: no reachable
 * lever commands the in-frame placement or the store->fild fold -
 *   named-cvt (this source): re-spill +6/site (THIS BOOT);
 *   unnamed (02:05 form): below-frame temp + the 23-byte slot drift
 *     (session-34 boot);
 *   __emit__ mov+fild parks: REFUSED (would drop the 3 fild alg3
 *     records of the 17 - the emission law);
 *   -Z: suppresses LOADS only (repo-measured class E) - removes the
 *     3-B reload, cannot remove the temp store (predicted floor +9,
 *     frame stays 0x24);
 *   -O1: the si/di ring regression (repo-measured) - breaks the
 *     handout risk (b) just fixed;
 *   -O2/CSE micro-passes: probe-refuted at the RTL windows
 *     (REBUILD 20261023-1236/-0906).
 * Re-open only with a NEW compile-flag datum; the O48Iterate matrix
 * round 1 = `-Z` on S48TW9.RSP (predicted 7,675 / frame 0x24 / all
 * 17 hints hold), round 2 = in-frame-temp investigation.  Until then
 * ord-48 stays the +18 lease at 7,684 with content exact modulo the
 * 3 spill pairs + the frame byte.
 *
 * PREDICTION (boot gate, 033-converge): with -ml -Vs -f -3 -Vf, BCC
 * emits 17 hint rows; the t1 multiset must be {5 x 12, 4 x 2, 6 x 3}
 * at OBJ mpo 0x0071 0x0075 0x0079 0x008a 0x008e 0x0092 0x0096 0x009a
 * 0x009e 0x00a2 0x00a8 0x00ac 0x00b9 0x00be 0x00c3 0x00d2 0x00d6
 * (segment offsets 0x0695..0x06fa with the cell at base 0x0624) - the
 * FP band lengths are slot-independent, so the parks around it hold
 * these offsets exactly.  TU len 490 (SEGDEF); extdefs = _sqrt +
 * F_FTOL@ + F_CHKSTK@ + the 3 FI*RQQ hints (the O48Disp14/1C/2C
 * EXTDEFs drop with the parks).  The odd 490 stays even-count: no
 * TLINK pad; the seg_test len row is the gate.
 * Verify after the boot compile:
 *   python3 src2/tools/o48_objhints.py .vm/work/SKEL27/OBJ/O48TW9N.OBJ
 * RECORD DISPOSITION: ord-48 alg3 17/20 unchanged; two NEW G2 debt rows
 * (P5's st3 additive OFFSET + POINTER at (12,0x1dab)); everything else
 * in the parks is record-free (verified against the target fixup map).
 */

typedef int far *FPI;
typedef long far *FPL;
typedef double far *FPD;

typedef struct PT { int x, y; } PT;

/* the DGROUP dispatch object (method table at DGROUP:0x4f0c) is
 * runtime-populated; the three dispatch calls PARK the target's exact
 * bytes since 033-converge (the sites carry no relocation records at
 * all - see the doc block) - no externs remain for them. */

extern double far sqrt(double v);   /* EXTDEF _sqrt = 0001:0BD8 exact */

void far O48TW9(void far *self, int w0a, PT far *pt1,
                             PT far *pt2, int w14, char c16)
{
    double dx;
    int cvt;                /* the fild conversion temp - the target keeps
                             * it at [bp-0x0c], BETWEEN dx and dy (the
                             * 02:05 boot A/B: BCC allocates its unnamed
                             * conversion temp BELOW all named locals, so
                             * the named form is the only lever for the
                             * slot); fild reads it from memory, byte-
                             * identical shape to the unnamed-temp form */
    double dy;
    int x0, y0, flag;
    long yi, xi;            /* target allocation order: yi above xi */
    int yp;                 /* y_i arg slot ([bp-0x24]); pushed by P4' */
    register int i;         /* loop var - target renders it in SI
                             * (mov si,1 / imul si / inc si / cmp,si);
                             * declared BEFORE xp so BCC hands out its
                             * register slots in declaration order */
    register int xp;        /* x_i arg in di: forces BCC's 56/57 save pair */

    *(int far *)((char far *)self + 0x0f) = w14;
    *(char far *)((char far *)self + 0x12) = c16;
    /* P1 (033-converge): this->[0x1b] = *pt1, the target's LHS-first
     * form - les bx,[bp+6] | push es | les si,[bp+0xc] | mov eax,es:[si]
     * | pop es | mov es:[bx+0x1b],eax.  BCC rendered the RHS pointer
     * first (no eval-order lever); the park is verbatim, zero records
     * (verified against the target fixup map). */
    __emit__(0xC4, 0x5E, 0x06, 0x06, 0xC4, 0x76, 0x0C,
             0x66, 0x26, 0x8B, 0x04, 0x07, 0x66, 0x26, 0x89, 0x47, 0x1B);
    /* P2: this->[0x1f] = *pt2 (same class, pt2 at [bp+0x10]). */
    __emit__(0xC4, 0x5E, 0x06, 0x06, 0xC4, 0x76, 0x10,
             0x66, 0x26, 0x8B, 0x04, 0x07, 0x66, 0x26, 0x89, 0x47, 0x1F);
    *(int far *)((char far *)self + 0x19) = w0a;
    *(long far *)((char far *)self + 0x13) = 0L;

    cvt = pt2->y - pt1->y;  /* fild int-temp; fstp q dx-slot - REAL -f */
    dx = cvt;               /* the conversion filds cvt from memory: the
                             * target's mov [bp-0x0c],ax / fild form */
    cvt = pt2->x - pt1->x;
    dy = cvt;
    *(FPD)((char far *)self + 0x23) = sqrt(dx * dx + dy * dy);
    cvt = *(int far *)((char far *)self + 0x2b);
    *(int far *)((char far *)self + 0x2d) =
        (int)(*(FPD)((char far *)self + 0x23)
              / (double)cvt);

    /* H4: fn10 Draw self-call, emit-parked byte-true (003-iterate,
     * unchanged; the st3 (48,0x080e) record stays G2 - L9). */
    __emit__(0xFF, 0x76, 0x08, 0xFF, 0x76, 0x06,
             0x9A, 0xFF, 0xFF, 0x00, 0x00, 0x83, 0xC4, 0x04);

    x0 = *(int far *)((char far *)self + 0x1b);
    y0 = *(int far *)((char far *)self + 0x1d);
    flag = *(char far *)((char far *)self + 0x12)
               ? *(int far *)((char far *)self + 0x19) : 1;
    /* P3 (033-converge): dispatch slot +0x14 - the target's exact run:
     * push x0([bp-0x16]) push y0([bp-0x18]) push flag([bp-0x1a]) |
     * les bx,[bp+6] | push es:[bx+0xa] push es:[bx+8] |
     * les bx,ds:[0x4f0c] | call far es:[bx+0x14] | add sp,0xa.
     * SLOT-MAP A/B: ea/e8/e6 are the target's x0/y0/flag displacements
     * (see the doc block).  The call passes (h, flag, y0, x0). */
    __emit__(0xFF, 0x76, 0xEA, 0xFF, 0x76, 0xE8, 0xFF, 0x76, 0xE6,
             0xC4, 0x5E, 0x06,
             0x26, 0xFF, 0x77, 0x0A, 0x26, 0xFF, 0x77, 0x08,
             0xC4, 0x1E, 0x0C, 0x4F, 0x26, 0xFF, 0x5F, 0x14,
             0x83, 0xC4, 0x0A);
    *(char far *)((char far *)self + 0x0e) = 0;

    for (i = 1; i <= *(int far *)((char far *)self + 0x2d); i++) {
        yi = *(int far *)((char far *)self + 0x1d)
           + (*(int far *)((char far *)self + 0x21)
              - *(int far *)((char far *)self + 0x1d)) * i
             / *(int far *)((char far *)self + 0x2d);
        xi = *(int far *)((char far *)self + 0x1b)
           + (*(int far *)((char far *)self + 0x1f)
              - *(int far *)((char far *)self + 0x1b)) * i
             / *(int far *)((char far *)self + 0x2d);
        /* the target's arg materialization: xp = xi renders
         * mov di,[bp-0x22] (register var); yp = yi renders
         * mov ax,[bp-0x1e] / mov [bp-0x24],ax.  The call passes
         * (h, y_i, x_i) - push di LAST-pushed-argument order: di (x_i)
         * pushes first.  P4' parks the pushes + dispatch slot +0x1c;
         * SLOT-MAP A/B: dc is the target's yp displacement. */
        xp = xi;
        yp = yi;
        __emit__(0x57, 0xFF, 0x76, 0xDC,
                 0xC4, 0x5E, 0x06,
                 0x26, 0xFF, 0x77, 0x0A, 0x26, 0xFF, 0x77, 0x08,
                 0xC4, 0x1E, 0x0C, 0x4F, 0x26, 0xFF, 0x5F, 0x1C,
                 0x83, 0xC4, 0x08);
    }
    /* P5 (033-converge): dispatch slot +0x2c, after the loop - the
     * target's exact run: push -1 | push 0x1dab offset (68 00 00, the
     * st3 additive OFFSET + POINTER records -> G2, H2') | push 0xffff
     * segment | les bx,ds:[0x4f0c] | call far es:[bx+0x2c] |
     * add sp,0xa.  BCC rendered a 66 68 imm32 o32 push from the C
     * literal - no two-push lever; park verbatim. */
    __emit__(0x6A, 0xFF, 0x68, 0x00, 0x00, 0x68, 0xFF, 0xFF,
             0xC4, 0x5E, 0x06,
             0x26, 0xFF, 0x77, 0x0A, 0x26, 0xFF, 0x77, 0x08,
             0xC4, 0x1E, 0x0C, 0x4F, 0x26, 0xFF, 0x5F, 0x2C,
             0x83, 0xC4, 0x0A);
}
