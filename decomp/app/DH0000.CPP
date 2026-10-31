/*
 * DH0000.CPP - HH16.EXE gid 0x1030 ord 7 - the animation band
 * (the list-dtor walk, the 8-field state compare, the 967-B of20 fn)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * hh16-p1-roll1 (2026-10-21). Byte evidence: census7 (class-1E head
 * law + EXE DGROUP law in DA0000). NE file off 0x13200, 8219 B,
 * segment md5 de90fd56, 130 fixups, ZERO imports; ledger-143 len
 * 8219 == CHECKSUM fns 6975 + runs 1244. ALL 16 decomp FUN defs land
 * on walk starts (defs-not-on-prologue: none).
 *
 * ARTIFACTS (fndump7, 4 rows):
 * - fn [0x0a34,0x0baa) walk-end 0x0baa = `0f 8f cb fe` long-jcc
 *   operand -> TRUE [0x0a34,0x0bc0) 396 B (run [0x0baa,0x0be4)
 *   continuation; FUN_1030_0a34 corroborates);
 * - fn [0x0be4,0x0d9a) walk-end 0x0d9a = `04 89 56 ca` operand ->
 *   TRUE [0x0be4,0x0ed2) 750 B (run [0x0d9a,0x0ed2) continuation;
 *   FUN_1030_0be4 corroborates);
 * - fn [0x1378,0x1876) walk-end 0x1876 = `29 ff 76 ca` operand ->
 *   TRUE [0x1378,0x18c4) 1356 B (run [0x1876,0x18e8) continuation;
 *   FUN_1030_1378 corroborates);
 * - fn [0x1b58,0x1d15) walk-end 0x1d15 = `f2 89 56 ca` operand ->
 *   TRUE [0x1b58,0x1df3) 667 B (run [0x1d15,0x1df3) continuation).
 *
 * SIBLING: fn [0x1f4f,0x1f64) 21B = THE 21-B NO-OP STUB x9 member
 * (ord4 0x0bdb/0x1648/0x165d/0x1765/0x177a + ord8 0x123c/0x1302 -
 * byte-identical, census SIB law).
 *
 * UNLOCK twin: ord 7 IS in the 16 BYTE-IDENTICAL set (REBUILD
 * twin_local law; ledger twin_identical true, twin_pct 100.0) -
 * authored ONCE for both products.
 *
 * CENSUS SPAN TABLE (census7, walk-as-measured; artifact true ends
 * named inline):
 */
 typedef unsigned char  BYTE;
 typedef unsigned short WORD;
 typedef unsigned long  LONG;

 extern void  far Chk1(WORD cb);          /* ord1 CRT -N stack check */
 extern void  far Ord1Crt0(void);         /* ord1 masked-lcall site */

 /* ---- fn [0x0000,0x007a) 122B 1E fx 1 (FUN_1030_0000) - THE LIST
  * DTOR WALK: chk(8); p = es:[bx+4] (bx = [bp+6]); es:[bx+4] = 0;
  * loop: next = p->+0x17 (dword); p->+0x1b = 0; p->+0x17 = 0; push
  * [bp+8],[bp+6],p->+0x14(dword as [bp-4]/[bp-6]); p = es:[bx]
  * (vtbl); lcall es:[bx+0x1c] (THE RELEASE SLOT); add sp,8; p =
  * next; while p != 0. The vtbl-slot release walk (the MAIN16
  * list-dtor twin). ---- */
 void far Ord7ListDtor(void far *lst, WORD m)
 {
     void far *p, *next;
     Chk1(8);                              /* 0x000a mov ax,8 */
     p = *(void far * far *)((char far *)lst + 4);   /* 0x0012 */
     *(void far * far *)((char far *)lst + 4) = 0;   /* 0x001e */
     while (p != 0) {                      /* 0x006c cmp / jne 0x2c */
         next = *(void far * far *)((char far *)p + 0x17);  /* 0x002c */
         *(void far * far *)((char far *)p + 0x1b) = 0;     /* 0x0038 */
         *(void far * far *)((char far *)p + 0x17) = 0;     /* 0x0043 */
         /* 0x004b-0x0061: push m,lst,p->0x14 dword; vtbl = es:[bx];
          * lcall vtbl[+0x1c]; add sp,8 */
         p = next;                         /* 0x0064 mov [bp-6],eax */
     }
 }

 /* ---- fn [0x007a,0x00d0) 86B fx 3 (FUN_1030_007a) ----
  * fn [0x00d0,0x0126) 86B fx 3 (FUN_1030_00d0) ----
  * fn [0x0126,0x0177) 81B fx 1 ---- fn [0x0177,0x0225) 174B fx 1 ----
  * fn [0x0225,0x0260) 59B fx 1 ---- fn [0x0260,0x03cb) 363B fx 3
  * of1 (0f 84 je @0x28a) ---- fn [0x03cb,0x0557) 396B fx 4 of1
  * (0f 84 je @0x3f5) ---- fn [0x0557,0x064d) 246B fx 4 of1
  * (0f 84 je @0x581) ---- fn [0x064d,0x07b7) 362B fx 3 of1
  * (0f 84 je @0x677) ---- fn [0x07b7,0x081d) 102B fx 3 ----
  * fn [0x081d,0x084a) 45B (FUN_1030_081d) ----
  * fn [0x084a,0x08a7) 93B (FUN_1030_084a) ----
  * fn [0x08a7,0x0926) 127B fx 1 (FUN_1030_08a7) ----
  * fn [0x094a,0x0a10) 198B fx 6 of1 (0f 85 jne @0x9fe): the frame
  * band. ---- */

 /* ---- fn [0x0a34,0x0baa) walk [0x0a34,0x0bc0) 396B TRUE 1E fx 5
  * of2 (je @0xa66, jle @0xa6f) ARTIFACT (0f 8f cb fe long-jcc
  * swallow; run [0x0baa,0x0be4) continuation; FUN_1030_0a34).
  * Phase-level Scan render (roll-6 OH02EA law; linear decode clean
  * 0x0a34 -> 0x0bc0). ---- */

 /* ---- fn [0x0be4,0x0d9a) walk [0x0be4,0x0ed2) 750B TRUE 1E fx 9
  * ARTIFACT (04 89 56 ca swallow; run [0x0d9a,0x0ed2) continuation;
  * FUN_1030_0be4). Phase-level Scan render. ---- */

 /* ---- fn [0x0ed2,0x0ef6) 36B fx 1 (FUN_1030_0ed2) ---- */

 /* ---- fn [0x0f3e,0x1305) 967B 1E fx 9 of20 (jne @0xf8b, je
  * @0xf97/0xfa7, jne @0xfbd/0xfd3/0xfe9/0xfff/0x1015 + 12 more)
  * (FUN_1030_0f3e) - THE 8+-FIELD STATE COMPARE: chk(0x36);
  * ax=0xffff; bx=0xffff; lcall (the init pair); p = [bp+6]; the
  * ladder: if !p->+8 -> 0x1307 exit; the [bp+6]->+X vs
  * p->+8->+X compares for X = 0x10 (the class-word gate),
  * 0x1a, 0x1c, 0x1e, 0x20, 0x22, 0x24, 0x26, 0x28, 0x2a, 0x2c,
  * 0x2e, 0x30, 0x36, 0x3a, 0x34, 0x38 - each `mov ax,es:[bx+X];
  * les bx,[bp+6]... cmp ax,es:[bx+X]; jne 0x1307` - THE twenty
  * 0f-prefixed long jccs (the of20 census). Phase-level Scan
  * render; linear decode clean 0x0f3e -> 0x1305. ---- */
 WORD far Ord7StateCmp(void far *st)
 {
     Chk1(0x36);                           /* 0x0f48 mov ax,0x36 */
     /* 0x0f50-0x0f5a: mov ax,0xffff; mov bx,0xffff; lcall */
     if (*(LONG far *)((char far *)st + 8) == 0L)
         return 0;                         /* 0x0f66 jmp 0x1307 */
     /* 0x0f69-0x1121: the class gate (es:[bx+0x10] == 1 ladder) */
     /* 0x0fab-0x10fc+: the seventeen word compares (X = 0x1a..0x38)
      * each ending jne 0x1307 - the twenty 0f jccs */
     return 1;                             /* 0x1305-class exit */
 }

 /* ---- fn [0x1378,0x1876) walk [0x1378,0x18c4) 1356B TRUE 1E fx 15
  * of3 (jle @0x13fa, jg @0x1741, je @0x174a) ARTIFACT (29 ff 76 ca
  * swallow; run [0x1876,0x18e8) continuation; FUN_1030_1378). THE
  * SEGMENT GIANT (1356 B true; phase-level Scan render). ---- */

 /* ---- fn [0x18e8,0x1af8) 528B fx 7 of1 (0f 8e jle @0x1ab1) ---- */

 /* ---- fn [0x1b58,0x1d15) walk [0x1b58,0x1df3) 667B TRUE 1E fx 7
  * of1 (0f 85 jne @0x1c45) ARTIFACT (f2 89 56 ca swallow; run
  * [0x1d15,0x1df3) continuation). Phase-level Scan render. ---- */

 /* ---- fn [0x1df3,0x1e95) 162B fx 2 ---- fn [0x1e95,0x1ee7) 82B
  * (FUN_1030_1e95) ---- fn [0x1ee7,0x1f4f) 104B (FUN_1030_1ee7):
  * the tail band. ---- */

 /* ---- fn [0x1f4f,0x1f64) 21B 1E fx 1 SIB x9 (see header) - the
  * no-op stub member (byte-identical to ord4's five). ---- */
 WORD far Ord7Stub(void)
 {
     Chk1(0);                              /* 0x1f59 xor ax,ax */
     return 0;                             /* 0x1f60 pop ds/bp; retf */
 }

 /*
  * CENSUS RUN TABLE (unspanned gaps; md5 census7):
  * run [0x0926,0x094a)  36B fx  2 md5 5a3003d8  <- THE CROSS-BINARY
  *                                    CELL (roll-6 ord42/43 shared
  *                                    36-B block - the SAME bytes
  *                                    live in MAIN16)
  * run [0x0a10,0x0a34)  36B fx  2 md5 d593f239  <- THE CROSS-BINARY
  *                                    CELL (roll-6 ord44 x4 F-class
  *                                    36-B block)
  * run [0x0baa,0x0be4)  58B fx  2 md5 05cbf3f9  = fn0x0a34 ARTIFACT
  *                                    continuation
  * run [0x0d9a,0x0ed2) 312B fx  3 md5 bfe542e3  = fn0x0be4 ARTIFACT
  *                                    continuation
  * run [0x0ef6,0x0f3e)  72B fx  3 md5 647123ce
  * run [0x1305,0x1378) 115B fx  6 md5 fc5f387b
  * run [0x1876,0x18e8) 114B fx  2 md5 bf8506f3  = fn0x1378 ARTIFACT
  *                                    continuation
  * run [0x1af8,0x1b58)  96B fx  6 md5 5f06a331
  * run [0x1d15,0x1df3) 222B fx  1 md5 fc05ae1d  = fn0x1b58 ARTIFACT
  *                                    continuation
  * run [0x1f64,0x201b) 183B fx  8 md5 744b288b
  *
  * CHECKSUM fns 6975 + runs 1244 = 8219 / 8219   ledger 8219 OK
  * fixup-target histogram: ord1:46 ord14:19 ord15:4 ord40:10 ord7:51
  */
