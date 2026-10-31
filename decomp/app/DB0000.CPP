/*
 * DB0000.CPP - HH16.EXE gid 0x1010 ord 3 - the GDI/DDEML import band
 * (245 real imports + 39 WIN87EM FP-patches; the FPU tween fn)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * hh16-p1-roll1 (2026-10-21). Byte evidence: census7 (see DA0000 for
 * the class-1E head law + the EXE-side DGROUP law). NE file off
 * 0x8a00, 11255 B, segment md5 8d06bad7, 359 fixups; ledger-143 len
 * 11255 == CHECKSUM fns 5558 + runs 5697. ZERO decomp FUN defs (the
 * whole segment was decomp-skipped: the pure import band) - yet the
 * walk lands ALL 54 spans on class-1E heads (defs-not-on-prologue:
 * none by construction, zero-unclassified achieved).
 *
 * THE FP-PATCH IMPORT CLASS (the roll-7 ord48 law, HH16 form): 39
 * records flg = 0x0705 (f1797 - the EXACT roll-7 value), word6 = 0,
 * word4 = WIN87EM ordinal 2 (x37) / 3 (x2); every site is the `9b`
 * FWAIT / `90` NOP byte inside the FPU code - the WIN87EM
 * dynamic-80x87 dispatch patches (WIN87EM = modref 6, SITED). Sites:
 * 9 in the FPU-helper run [0x26ed,0x2817) (0x2752/0x2759/0x275d/
 * 0x2766/0x276a/0x277f/0x2789/0x278d/0x2790) + 30 in fn [0x285b,
 * 0x2a09) (0x2882/0x288f/0x2893/0x28a2/0x28a6/0x28a9/0x28ad/0x28b9/
 * 0x28c7/0x28cb/0x28da/0x28de/0x28e1/0x28e6/0x2919/0x291d/0x2921/
 * 0x293b/0x293f/0x2943/0x2956/0x2963/0x2967/0x296b/0x296e/0x2981/
 * 0x298e/0x2992/0x2996/0x2999).
 * REAL imports here: 245 (flg 0x0103 x238 + 0x0105 x7).
 * THE BYTE-CLASS IMPORT ROW: 7 records flg = 0x0105 (flags&3 = 1,
 * BYTE span), GDI:113, sited at `b9 ff ff` (mov cx,0xffff) operands
 * ahead of `d3 e0`/`d3 e3` shl (sites 0x1c58/0x1c69/0x1d07/0x1e00/
 * 0x1e62/0x1f10/0x1f7b) - the GDI-segment-byte probe class
 * (shape-cited; name [INFERENCE] not asserted).
 *
 * ARTIFACT (fndump7, 1 row): fn [0x2a09,0x2a25) walk-end 0x2a25 is
 * the operand of `16 8d 46 ca 50 9a` -> TRUE [0x2a09,0x2a88) 127 B
 * (run [0x2a25,0x2a91) is continuation).
 *
 * UNLOCK twin: ord 3 NOT in the 16 byte-identical / 4 re-laid sets
 * (twin_pct 98.75 - same code, reloc-difference only per the
 * no-variant-zones law).
 *
 * CENSUS SPAN TABLE (census7, walk-as-measured):
 */
 typedef unsigned char  BYTE;
 typedef unsigned short WORD;
 typedef unsigned long  LONG;

 extern void  far Chk1(WORD cb);          /* ord1 CRT -N stack check */
 extern void  far Ord1Crt0(void);         /* ord1 masked-lcall site */

 /* ---- fn [0x0000,0x0052) 82B 1E fx 4 - the DIB-section opener:
  * chk(8); si = [bp+6]; push si,0L,1; lcall IMPORT (GDI:84-class);
  * -> dx:ax = [bp-6]; push si,0L,2; lcall -> [bp-0xa]; push si,
  * dword [bp-6], 0; lcall; return the second pair (dx:ax). The
  * CreateDIBitmap/palette-pair shape (GDI:84 x3 per census line
  * 0x1d/0x2e/0x40). ---- */
 LONG far Ord3DibPair(WORD id)
 {
     LONG a, b;
     Chk1(8);                              /* 0x000a mov ax,8 */
     /* 0x0016-0x0026: push id,0L,1; lcall GDI:84; a = dx:ax */
     /* 0x0027-0x0037: push id,0L,2; lcall GDI:84; b = dx:ax */
     /* 0x0038-0x0043: push id,a,0; lcall (import fx @0x3f?) */
     return b;                             /* 0x0044 mov dx:ax */
 }

 /* ---- fn [0x0052,0x0096)  68B 1E fx  2 ---- fn [0x0096,0x0153)
  * 189B fx 8 ---- fn [0x0219,0x0251) 56B fx 1 ----
  * fn [0x033a,0x0368) 46B fx 2 ---- fn [0x0461,0x0494) 51B fx 1 ----
  * fn [0x0627,0x0664) 61B fx 2 ---- fn [0x07c5,0x08be) 249B fx 2 ----
  * fn [0x08f2,0x0923) 49B ---- fn [0x0923,0x0961) 62B ----
  * fn [0x0972,0x09b0) 62B ---- fn [0x09c1,0x09f1) 48B ----
  * fn [0x0a0d,0x0a46) 57B ---- fn [0x0a9a,0x0b35) 155B fx 4 of1
  * (0f 84 je @0xb02) ---- fn [0x0c5f,0x0cbe) 95B fx 4 ----
  * fn [0x0d23,0x0e6e) 331B fx10 ---- fn [0x1027,0x107a) 83B fx 4 ----
  * fn [0x107a,0x10cf) 85B fx 3 ---- fn [0x1130,0x124a) 282B fx 8 ----
  * fn [0x125f,0x12ed) 142B fx 3 ---- fn [0x1503,0x155d) 90B fx 1 ----
  * fn [0x1730,0x17a0) 112B fx 7 ---- fn [0x17c8,0x1895) 205B fx10 ----
  * fn [0x1895,0x18bc) 39B ---- fn [0x1a1d,0x1a3c) 31B fx 2 ----
  * fn [0x1a3c,0x1aa2) 102B fx 4 ---- fn [0x1c2f,0x1c82) 83B fx 3 ----
  * fn [0x1c82,0x1cd0) 78B fx 4 ---- fn [0x1ea6,0x1ef7) 81B fx 2 ----
  * fn [0x1f2a,0x1fae) 132B fx 4 ---- fn [0x1fbe,0x201f) 97B fx 1:
  * the import-wrapper farm (DDEML 45/51/52/53/69/80 + KERNEL 1/28/
  * 32/33/75 + GDI 58/88 per the census IMPORT line; every fn opens
  * class-1E + chk + the `9a ff ff 00 00` lcall sites). ---- */

 /* ---- fn [0x015c,0x020e) 178B 1E fx 5 SIB[ord3@0x027d] - the
  * mode-switch transform: chk(0x10); si = [bp+6]; switch [bp+8]:
  * case 1 -> lcall, push &[bp-0xa] twice, jmp 0x1f5; case 2 ->
  * lcall; split [bp-0xa..-4] into [bp-0xe]/[bp-0xc] +
  * [bp-0x12]/[bp-0x10]; two lcalls; recombine into [bp-0xa..-4];
  * push &[bp-0xa]; fall through 0x1f5: nop; push cs; call 0x0219;
  * add sp,4; di = ax. The byte-identical twin at 0x027d. ---- */
 WORD far Ord3Transform(WORD id, WORD mode)
 {
     WORD di;
     WORD v[4];                            /* [bp-0xa..-4] */
     Chk1(0x10);                           /* 0x0166 */
     switch (mode) {                       /* 0x017c cmp 1 / cmp 2 */
     case 1:
         /* 0x018b-0x019b: push id; push &[v]; lcall; push &[v] */
         break;
     case 2:
         /* 0x019f-0x01f4: lcall; split/recombine; push &[v] */
         break;
     default:
         return 0;                         /* 0x0203 xor ax */
     }
     di = Ord3DibPair(0);                  /* 0x01f6 push cs; call 0x219 */
     return di;                            /* 0x01fd mov di,ax */
 }

 /* ---- fn [0x027d,0x032f) 178B 1E fx 5 SIB[ord3@0x015c] - the
  * byte-identical twin (see 0x015c). ---- */

 /* ---- fn [0x201f,0x2046) 39B 1E fx 1 SIB[ord3@0x2092] ----
  * fn [0x2092,0x20b9) 39B SIB[ord3@0x201f] - the 39-B literal pair.
  * ---- fn [0x2108,0x2139) 49B ---- fn [0x2167,0x219e) 55B ----
  * fn [0x219e,0x21d6) 56B ---- fn [0x21d6,0x2280) 170B ---- fn [0x2280,0x232d) 173B fx 4 ----
  * fn [0x2338,0x2360) 40B fx 2 SIB[ord3@0x255c] ----
  * fn [0x2360,0x2390) 48B ---- fn [0x255c,0x2584) 40B
  * SIB[ord3@0x2338] ---- fn [0x2584,0x25e7) 99B fx 6 ----
  * fn [0x25e7,0x2677) 144B fx11 ---- fn [0x2680,0x26c9) 73B fx 3 ----
  * fn [0x26c9,0x26ed) 36B ---- fn [0x2817,0x285b) 68B fx 1: the
  * wrapper tail. ---- */

 /* ---- fn [0x285b,0x2a09) 430B 1E fx38 fpu28 of2 (0f 84 je @0x2874,
  * 0f 85 jne @0x2909) - THE FPU TWEEN FN (HH16's x87 segment; all 28
  * FPU instructions). chk(0x24); if [bp+0x12]: r0 = es:[bx+4] (bx =
  * [bp+8]); fild r0; r1 = es:[bx+0]; fild r1; fsubp; num =
  * dword es:[bx+4] (bx = [bp+0x14]); fild dword; fdivp -> [bp-0x12]
  * (fstp qword). Same for y: es:[bx+6] - es:[bx+2], dword es:[bx+8]
  * -> [bp-0x1a]. Then: push ss,&[bp-0xa]; args [bp+0xa/8/0xe/0xc];
  * lcall IMPORT; push ss,&[bp-0xa]; lcall; !ax -> 0x29ff (si=0 path
  * on 9). dx = [bp-0xa] - es:[bx]; fild; fdiv [bp-0x12]; fadd
  * dword [0xb19]; lcall -> [bp-0x26]; same y -> [bp-0x24]; the two
  * fild/fdiv/fadd/faddp chains -> [bp-0x22]/[bp-0x20]; then the
  * 9-push BlockTransfer (args + the four word-diffs + [bp+0x1a/
  * 0x18/0x16/0x14] + 0 + dword [bp+0x1c]); lcall IMPORT; or/jne ->
  * 0x29ff; else si = 9; 0x29ff: return si. EVERY fild/fadd/fdivp
  * site carries a WIN87EM FP-patch (the 9b/90 bytes). ---- */
 WORD far Ord3FpuTween(void far *obj, WORD w2, void far *dims, WORD w6,
                       WORD mode, WORD m2, void far *box, LONG extra)
 {
     int r0, r1, x, y;
     long num;
     WORD si = 0, a, b, c, d;              /* [bp-0x26..-0x20] */
     Chk1(0x24);                           /* 0x2865 mov ax,0x24 */
     if (mode == 0)                        /* 0x2870 cmp [bp+0x12] */
         return 0;                         /* 0x2874 je 0x29ff */
     /* 0x2878-0x28ac: the x-scale: fild/fild/fsubp/fild dword/fdivp/
      * fstp qword [bp-0x12] (FP-patches at every 9b) */
     /* 0x28af-0x28e4: the y-scale -> [bp-0x1a] */
     /* 0x28e5-0x2906: push ss,&local; 4 args; lcall; push ss,&local;
      * lcall; the import pair */
     if (!0)                               /* 0x2907 or ax */
         return 9;                         /* 0x29ff via 0x2909 jne */
     /* 0x290d-0x29a4: the four fild/fdiv/fadd dword [0xb19]/lcall
      * chains -> a,b,c,d (KERNEL-FP lcall @0x2926/0x2948/0x2973/
      * 0x299e class) */
     /* 0x29a6-0x29f7: the 9-word push + lcall IMPORT */
     return si;                            /* 0x29ff mov ax,si */
 }

 /* ---- fn [0x2a09,0x2a25) walk [0x2a09,0x2a88) 127B TRUE 1E fx 1
  * ARTIFACT (16 8d 46 ca 50 9a swallow; run [0x2a25,0x2a91) 108B
  * wholly continuation). chk(0x34); memset(&[bp-0x36], 0, 0x34)
  * (push 0x34,0,ss,&local; lcall); [bp-0x36] = 0x34 (dword, the
  * struct-size tag); [bp-0x32] = 0; [bp-0x30] = [0xb62]; [bp-0x2e]
  * = [0xb64]; dword [bp-0x2a] = 0x40102 | 0xc; [bp-0x24] = 0;
  * [bp-0x26] = 0; [bp-0x22] = 0; [bp-0x20] = 0xfffe; push
  * ss,&[bp-0x36]; lcall IMPORT; !ax -> exit; else [0xb62] =
  * [bp-0x30]; [0xb64] = [bp-0x2e]; return [bp-0x2c]. The DEVMODE/
  * capsule struct fill (the 0x34 = 52-B DEVMODE shape, DGROUP cells
  * 0xb62/0xb64 the device state pair). ---- */
 WORD far Ord3Devmode(void)
 {
     struct { WORD size; WORD pad; WORD w[3]; LONG flags; WORD r[6]; } m;
     Chk1(0x34);                           /* 0x2a13 mov ax,0x34 */
     /* 0x2a1b-0x2a28: memset(&m, 0, 0x34) via lcall */
     m.size = 0x34;                        /* 0x2a2c mov dword [bp-0x36] */
     m.w[0] = *(WORD *)0xb62;              /* 0x2a39 mov ax,[0xb62] */
     m.w[1] = *(WORD *)0xb64;              /* 0x2a3f mov ax,[0xb64] */
     m.flags = 0x40102L | 0xcL;            /* 0x2a45/0x2a4d */
     /* 0x2a64-0x2a6d: push ss,&m; lcall IMPORT */
     if (!0)                               /* 0x2a6e or ax */
         return 0;                         /* 0x2a70 je 0x2a88 */
     *(WORD *)0xb62 = m.w[0];              /* 0x2a72/0x2a75 */
     *(WORD *)0xb64 = m.w[1];              /* 0x2a78/0x2a7b */
     return m.r[0];                        /* 0x2a7e mov ax,[bp-0x2c] */
 }

 /* ---- fn [0x2a91,0x2aa9) 24B fx 1 ---- fn [0x2aa9,0x2b10) 103B
  * fx 5 ---- fn [0x2b10,0x2b8b) 123B fx 5 ---- fn [0x2bb9,0x2bf7)
  * 62B fx 3: the tail band. ---- */

 /*
  * CENSUS RUN TABLE (unspanned gaps; md5 census7; =ord tags are the
  * cross-segment shared cells; FP-patch rows marked):
  * run [0x0153,0x015c)   9B fx  0 md5 0e5e60ed =ord2@0x0034
  * run [0x020e,0x0219)  11B fx  0 md5 76cc564f
  * run [0x0251,0x027d)  44B fx  2 md5 3547a22f
  * run [0x032f,0x033a)  11B fx  0 md5 76cc564f
  * run [0x0368,0x0461) 249B fx 10 md5 bc50fd32
  * run [0x0494,0x0627) 403B fx  8 md5 80a56f20
  * run [0x0664,0x07c5) 353B fx 11 md5 bd83b424
  * run [0x08be,0x08f2)  52B fx  2 md5 2a019e7b
  * run [0x0961,0x0972)  17B fx  0 md5 11c2188b
  * run [0x09b0,0x09c1)  17B fx  0 md5 3500ce48
  * run [0x09f1,0x0a0d)  28B fx  0 md5 3978f178
  * run [0x0a46,0x0a9a)  84B fx  0 md5 cff949f3
  * run [0x0b35,0x0c5f) 298B fx  7 md5 9f6aa93a
  * run [0x0cbe,0x0d23) 101B fx  6 md5 2a4dbe6a
  * run [0x0e6e,0x1027) 441B fx 20 md5 66c2e8d1
  * run [0x10cf,0x1130)  97B fx  6 md5 1b26718b
  * run [0x124a,0x125f)  21B fx  1 md5 b4ad56cf
  * run [0x12ed,0x1503) 534B fx 16 md5 5c122211
  * run [0x155d,0x1730) 467B fx 13 md5 09db9a3f
  * run [0x17a0,0x17c8)  40B fx  2 md5 b2693d35
  * run [0x18bc,0x1a1d) 353B fx  6 md5 2edb7cda
  * run [0x1aa2,0x1c2f) 397B fx 10 md5 30d46122
  * run [0x1cd0,0x1ea6) 470B fx  9 md5 9e219f82
  * run [0x1ef7,0x1f2a)  51B fx  1 md5 0b756d56
  * run [0x1fae,0x1fbe)  16B fx  0 md5 bd0485ae
  * run [0x2046,0x2092)  76B fx  0 md5 939728f6
  * run [0x20b9,0x2108)  79B fx  0 md5 929397c6
  * run [0x2139,0x2167)  46B fx  0 md5 d1d0e743
  * run [0x232d,0x2338)  11B fx  0 md5 70e3142b =ord4@0x007e
  * run [0x2390,0x255c) 460B fx 10 md5 166aa9d0
  * run [0x2677,0x2680)   9B fx  0 md5 0e5e60ed =ord2@0x0034
  * run [0x26ed,0x2817) 298B fx 14 md5 31f6c9f3  <- carries 9
  *                                    WIN87EM FP-patch sites (the
  *                                    frameless FPU-helper block)
  * run [0x2a25,0x2a91) 108B fx  2 md5 b0eacd7f  = fn0x2a09 ARTIFACT
  *                                    continuation
  * run [0x2b8b,0x2bb9)  46B fx  1 md5 66926e04
  *
  * CHECKSUM fns 5558 + runs 5697 = 11255 / 11255   ledger 11255 OK
  * x87 TOTAL fpu 28 (this segment only)  of-prefixed 3
  * fixup-target histogram: ord1:70 ord21:1 ord3:4 IMPORT:284
  *   (= 245 real + 39 FP-patch)
  * modrefs: 0=COMMDLG 1=DDEML 2=GDI 3=KERNEL 4=MMSYSTEM 5=USER
  *   6=WIN87EM
  */
