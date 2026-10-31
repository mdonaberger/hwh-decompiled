/*
 * O48F3N.C - MAIN16 ord-48 fn3 (the 0x2f tween ctor) BCC -f rendition.
 * Ticket 004-ord48 (org run 20261023-1902, lane Ord48).  CUTOVER KIT:
 * NOT the landing wiring (the DB cell O48_025C.ASM is); this source is
 * the compiled-member path for the ctor's 3 WIN87EM alg3 sites, which
 * must ride REAL -f-compiled code (the emission law - hints only from
 * BCC; probe boot 20261023-1136, live chain ord-1 = 123 records).
 *
 * TARGET TRUTH (gid 0x1178 [0x025c,0x0308), 172 B; segment md5
 * edbe61ec8b5740150a29b9dca6e0fc7b; records /tmp/o48/O48_recs.json):
 *   prol  b8 ff ff (st2 OFFSET 57:+0x2cc8 park) 45 55 8b ec 1e 8e d8
 *         33 c0 9a(st3 seg1:0x4106 F_CHKSTK@) - the -Vs __loadds far
 *         frame, zero-frame stack check
 *   0x275 if (!this) this = new(0x2f); if (!this) return 0 (je 0x2f6
 *         tail).  033-converge LAND-FORM: the whole null branch is
 *         EMIT-PARKED byte-true - BCC 4.52 cleans the cdecl arg with
 *         `pop cx` (1 B) in every source shape tried (22:33, 00:24),
 *         while the target renders `add sp,2` (3 B); no cleanup lever
 *         exists, so the 20-byte run parks verbatim:
 *           6a 2f | 9a ff ff 00 00 (O48New, st3 seg1:0x402a) |
 *           83 c4 02 | 89 56 08 | 89 46 06 | 0b c2 | 74 66
 *         (the [bp+8]/[bp+6] param stores are convention-fixed; the
 *         74 66 je rides the C fall-through lengths - see PREDICTION).
 *         The st3 (1,0x402a) record re-files to G2 per L9 (H2-class;
 *         the O48New EXTDEF drops from the TU).  The 66-form null test
 *         STAYS C (byte-true at 00:24); its jne displacement self-
 *         adjusts to 0x14 over the 20-byte park.
 *   0x290 Ord12Pair(this, [bp+0xa], [bp+0xc], [bp+0xe], [bp+0x10])
 *         6-word cdecl16far call (st3 seg12:0x1c58)  - HAZARD H2
 *   0x2a6 les bx,[bp+6]; this->[2] = 0x09c2 (26 c7 47 02 + st2 OFFSET
 *         SELF 0x9c2 img 0000 @0x2ad - the far-vtable form)
 *         033-converge LAND-FORM: the vt PAIR parks byte-true with ONE
 *         les (c4 5e 06 | 26 c7 47 02 00 00 | 26 c7 07 ca 09, 14 B) -
 *         BCC 4.52 re-les'd before the [0] store in EVERY shape tried
 *         (22:33 two statements, 00:24 comma expression): the shared-les
 *         form has no source lever at -O.  17 B of C-rendered pair is
 *         replaced by the 14-B park (the -3 of the convergence).  The
 *         st2 (48,0x9c2) record re-files to G2 per L9 (the O48Vt EXTDEF
 *         drops; the cell mint at 0x9c2 stands for the linker).
 *   0x2af this->[0] = 0x09ca (26 c7 07 ca 09 literal)
 *   0x2b5 les bx,[bp+6](tail 5e 06); this->[0x13] = 0L (66-form);
 *   0x2c0 this->[0x17] = 0 (word); 0x2c9 this->[0x1d] = si([bp+0xe]);
 *   0x2d0 this->[0x1b] = di([bp+0x10])
 *   0x2da 9b d9 ee        FWAIT fldz            -> alg3 t1=5 FIDRQQ
 *   0x2dd 9b 26 dd 5f 23  FWAIT ES: fstp q [bx+0x23] -> alg3 t1=4 FIERQQ
 *   0x2e2 90 9b           NOP FWAIT             -> alg3 t1=6 FIWRQQ
 *   0x2e7 this->[0x2b] = 0x14 (20); 0x2ed this->[0x2d] = 0
 *   0x2f6 ++(*(long far *)(ss:0x10)) 66 36 ff 06 10 00 - the -Vs
 *         ss-prefixed DGROUP counter (HAZARD H3: the shared symbol)
 *   tail  mov dx,[bp+8]; mov ax,[bp+6]; pop di; pop si; pop ds; pop bp;
 *         dec bp; retf  (returns this dx:ax)
 *
 * THE TWEEN STRUCT (measured field map, both fns; 0x2f bytes, far):
 *   +0x00 int   vt_lo (0x09ca literal)     +0x02 int   vt_hi (0x09c2
 *         via OFFSET self record - the far-vtable class)
 *   +0x08/0x0a  far handle (read by fn9's dispatch pushes)
 *   +0x0e byte  cleared 0 by fn9 pre-loop   +0x0f int (fn9 param w0x14)
 *   +0x12 byte  mode (fn9 param c0x16; the flag TEST reads THIS byte -
 *         cell truth 26 80 7f 12; the 003-iterate kit fix)
 *   +0x13 long  0                          +0x17 int   0
 *   +0x19 int   (fn9 param w0a)
 *   +0x1b int/long: fn3 di; fn9 dword pt1 (the x lerp anchor)
 *   +0x1d int: fn3 si; fn9 dword pt2 lo / the y lerp anchor
 *   +0x1f dword (fn9 pt2)                  +0x21 int  (the y lerp delta)
 *   +0x23 double dist (fldz/fstp here; fn9 re-stores + reloads it)
 *   +0x2b int step-interval (ctor 20)      +0x2d int step-count (fn9)
 *
 * HAZARDS (033-converge disposition):
 *   H1 the -Vs armed mov rides C with its live extdef record (byte-true
 *      and record-true at 00:24; site (1,2) both sides).
 *   H2 RESOLVED BY PARK: the O48New call+cleanup parks (above).  The
 *      Ord12Pair far call STAYS REAL C (byte-true at 00:24; its st3
 *      (12,0x1c58) record rides the extdef - the _Ord12Pair provider
 *      mint is already linked).
 *   H3 unchanged: the increment is emit-parked (66 36 ff 06 10 00,
 *      byte-true, no EXTDEF); the st2 (57,0x10) record stays G2 debt.
 *
 * PREDICTION (boot gate, 033-converge): TU 172 EXACT.  Band ledger
 * (target offsets; every C band is byte-true at the 00:24 boot, every
 * park is literal):
 *   C  [0x00,0x20)  prologue + si/di loads + 66-form null test (31 B;
 *                   the jne renders 75 14 over the 20-B park)
 *   PK [0x20,0x34)  park1a: the null branch (20 B, add sp,2 form)
 *   C  [0x34,0x4a)  Ord12Pair pushes + call + add sp,0xc (22 B)
 *   PK [0x4a,0x58)  parkvt: ONE les + the vt pair (14 B)
 *   C  [0x58,0x7e)  the [0x13]/[0x17]/[0x1d]/[0x1b] stores (38 B)
 *   C  [0x7e,0x88)  the FP trio: 9b d9 ee | 9b 26 dd 5f 23 | 90 9b
 *                   (10 B - REAL -f code: hints FIDRQQ/FIERQQ/FIWRQQ)
 *   C  [0x88,0x9a)  the [0x2b]/[0x2d] stores (18 B)
 *   PK [0x9a,0xa0)  inc ss:[0x10] (6 B, H3 park, unchanged)
 *   C  [0xa0,0xac)  return tail (12 B)
 *   sum = 172; the park1a je displacement 74 66 spans
 *   22+14+38+10+18 = 102 = 0x66 exactly (all six bands fixed-length).
 * Verify after the boot compile:
 *   python3 src2/tools/o48_objhints.py .vm/work/SKEL27/OBJ/O48F3N.OBJ
 * expect: hints=3 by-ext {FIDRQQ:1, FIERQQ:1, FIWRQQ:1} at mpo
 * 0x007e/0x0081/0x0086, TU len 172 (SEGDEF), extdefs = _Ord12Pair +
 * F_CHKSTK@ + the 3 FI*RQQ hints only (_O48New/_O48Vt drop with their
 * parks).
 * RECORD DISPOSITION: ord-48 alg3 3/20 unchanged; two NEW G2 debt rows
 * (the parked st3 (1,0x402a) + st2 (48,0x9c2)), ledgered in the readout.
 */

typedef int far *FPI;
typedef long far *FPL;
typedef double far *FPD;

/* H3 (002-o48-cutover re-verification): the DGROUP ss:[0x10] instance
 * counter has NO resolvable public in the current link (the DGROUP
 * corridor is a raw-0 DB cell set; a mint there is a DGROUP-lane
 * property).  The increment is therefore emit-parked byte-true:
 * __emit__(66 36 ff 06 10 00) = inc dword ss:[0x10] - no EXTDEF, no
 * DGROUP demand, image byte-exact; the target's st2 OFFSET (57,0x10)
 * record at 0x2f6 stays G2 debt (L9: image outranks records). */
/* ord-7's New (seg1:0x402a) and the class vtable (seg48:0x09c2): both
 * parks are LITERAL since 033-converge (the null-branch park + the vt
 * park below) - no externs remain for them; their link records re-file
 * to the G2 debt ledger per L9 (image outranks records). */
extern void        far Ord12Pair(void far *self, int wa,
                                              int wb, int si_arg, int di_arg);

void far * far O48F3(void far *self, int w0a, int w0c,
                                  int w0e, int w10)
{
    int si, di;

    si = w0e;
    di = w10;
    if ((long)self == 0L) {
        /* park1a (033-converge): the target's null branch byte-true -
         * push 0x2f; call far seg1:0x402a (st3 -> G2); add sp,2 (the
         * BCC pop-cx cleanup has no source lever); store dx:ax to the
         * convention-fixed [bp+8]/[bp+6] self slots; or ax,dx; je +0x66
         * (into the inc-park at 0x9a: the counter increments on BOTH
         * paths - cell truth).  The C jne above skips exactly 20 B. */
        __emit__(0x6A, 0x2F, 0x9A, 0xFF, 0xFF, 0x00, 0x00,
                 0x83, 0xC4, 0x02, 0x89, 0x56, 0x08, 0x89, 0x46, 0x06,
                 0x0B, 0xC2, 0x74, 0x66);
    }
    Ord12Pair(self, w0a, w0c, si, di);       /* H2: seg12:0x1c58, REAL C */
    /* parkvt (033-converge): the target renders ONE les for the vt
     * pair; BCC 4.52 re-les's in every source shape tried (22:33
     * statements, 00:24 comma) - no shared-les lever at -O.  14 B
     * verbatim; the st2 (48,0x9c2) OFFSET record re-files to G2 (L9). */
    __emit__(0xC4, 0x5E, 0x06,
             0x26, 0xC7, 0x47, 0x02, 0x00, 0x00,
             0x26, 0xC7, 0x07, 0xCA, 0x09);
    *(long far *)((char far *)self + 0x13) = 0L;
    *(int far  *)((char far *)self + 0x17) = 0;
    *(int far  *)((char far *)self + 0x1d) = si;
    *(int far  *)((char far *)self + 0x1b) = di;
    *(FPD)((char far *)self + 0x23) = 0.0;   /* the 3 FP sites */
    *(int far  *)((char far *)self + 0x2b) = 20;
    *(int far  *)((char far *)self + 0x2d) = 0;
    __emit__(0x66, 0x36, 0xFF, 0x06, 0x10, 0x00); /* inc ss:[0x10], H3 */
    return self;
}
