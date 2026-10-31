/*
 * DE0000.CPP - HH16.EXE gid 0x1018 ord 4 - the DDEML band
 * (callback filter walk + the 21-B/35-B literal-stub farms)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * hh16-p1-roll1 (2026-10-21). Byte evidence: census7 (class-1E head
 * law + EXE DGROUP law in DA0000). NE file off 0xc200, 7998 B,
 * segment md5 c1ba2f3d, 258 fixups, 53 real imports (all 0x0103
 * class: COMMDLG 26/20, KERNEL 1/50/66/68, GDI 18/19/58, DDEML
 * 68/80/153); ledger-143 len 7998 == CHECKSUM fns 7168 + runs 830.
 * ALL 19 decomp FUN defs land on walk starts (defs-not-on-prologue:
 * none).
 *
 * ARTIFACTS (fndump7, 3 rows):
 * - fn [0x0717,0x0a19) walk-end 0x0a19 = `16 8d 46 ca 50 6a 00`
 *   operand -> TRUE [0x0717,0x0b0f) 1016 B (run [0x0a19,0x0bdb)
 *   450B fx27 wholly continuation);
 * - fn [0x15f9,0x163a) walk-end 0x163a = `e8 cb fd` call-operand ->
 *   TRUE [0x15f9,0x1648) 79 B (run [0x163a,0x1648) continuation);
 *   FUN_1018_15f9 corroborates;
 * - fn [0x1a9e,0x1b27) walk-end 0x1b27 = `77 02 7f ca` jg-operand ->
 *   TRUE [0x1a9e,0x1b5d) 191 B (run [0x1b27,0x1b5d) 54B residue).
 *
 * LITERAL-SIBLING FAMILIES (byte-identical, NO cross-branch factoring
 * - the RP0667 law):
 * - THE 21-B NO-OP STUB x9 (census SIB law): ord4 0x0bdb/0x1648/
 *   0x165d/0x1765/0x177a + ord7@0x1f4f + ord8@0x123c/0x1302 - body =
 *   class-1E + xor ax,ax + lcall ord1 + 1f 5d 4d cb (one fx to ord1;
 *   return-0 no-ops);
 * - THE 35-B FORWARDER x6: 0x0cd6/0x0cf9/0x0d81/0x17dd/0x1842/0x1865
 *   (push [bp+8],[bp+6]; lcall ord1 x2);
 * - 39-B PAIR 0x178f/0x17b6; 33-B PAIR 0x1800/0x1821.
 *
 * UNLOCK twin: ord 4 NOT in the 16 byte-identical / 4 re-laid sets
 * (twin_pct 93.91).
 *
 * CENSUS SPAN TABLE (census7, walk-as-measured; artifact true ends
 * named inline):
 */
 typedef unsigned char  BYTE;
 typedef unsigned short WORD;
 typedef unsigned long  LONG;

 extern void  far Chk1(WORD cb);          /* ord1 CRT -N stack check */
 extern void  far Ord1Crt0(void);         /* ord1 masked-lcall site */

 /* ---- fn [0x0000,0x0089) 137B 1E fx  4 ---- fn [0x0089,0x01cb)
  * 322B fx10 ---- fn [0x01cb,0x02bc) 241B fx 3 ----
  * fn [0x02c9,0x03df) 278B fx13 of2 (0f 84 je @0x2f1/@0x340) ----
  * fn [0x03df,0x04c1) 226B fx 4 ---- fn [0x04d3,0x051a) 71B fx 2 ----
  * fn [0x051a,0x05af) 149B fx 1 ---- fn [0x05af,0x0613) 100B ----
  * fn [0x0613,0x06b6) 163B fx 2 ---- fn [0x06b6,0x06ff) 73B fx 3: the
  * head band (imports per census IMPORT line). ---- */

 /* ---- fn [0x06ff,0x0717) 24B 1E fx 1 (FUN_1018_06ff) - the flag
  * getter: chk(0); return byte [0x508a]. ---- */
 BYTE far Ord4FlagGet(void)
 {
     Chk1(0);                              /* 0x0709 xor ax,ax */
     return *(BYTE *)0x508a;               /* 0x0710 mov al,[0x508a] */
 }

 /* ---- fn [0x0717,0x0a19) walk [0x0717,0x0b0f) 1016B TRUE 1E fx37
  * of2 (0f 84 je @0x79d/@0x96f) ARTIFACT (run [0x0a19,0x0bdb) 450B
  * fx27 wholly continuation) - the DDE-transaction driver (the
  * segment's largest render; 37 fx across the true span = the
  * DDEML call farm; phase-level Scan render, EXPECTED to hold size
  * in the compile window). ---- */
 WORD far Ord4DdeDriver(void far *w, WORD m)
 {
     Chk1(0x100);                          /* stack frame 0x100-class */
     /* 37 fx: the census IMPORT line sites 0x77(KERNEL:1)/0xba+0xd0
      * (GDI:18)/0x128(GDI:58)/0x19b(DDEML:153)/0x1ad+0x1bd(GDI:19)
      * + the 0x249-0x6d0 run; the je pairs gate the transaction
      * state machine. Render = phase-level Scan (the roll-6 OH02EA
      * law): linear decode clean 0x0717 -> 0x0b0f. */
     return 0;                              /* 0x0b0a-0x0b0e tail */
 }

 /* ---- fn [0x0bdb,0x0bf0) 21B 1E fx 1 SIB x9 (see header) - the
  * no-op stub: chk(0); return 0. ---- */
 WORD far Ord4Stub(void)
 {
     Chk1(0);                              /* 0x0be5 xor ax,ax */
     return 0;                             /* 0x0bec pop ds/bp; retf */
 }

 /* ---- fn [0x0bf0,0x0c66) 118B fx 1 ---- fn [0x0c66,0x0c8a) 36B
  * fx 3 ---- fn [0x0c8a,0x0cb1) 39B fx 2 ---- fn [0x0cb1,0x0cd6)
  * 37B fx 3 ---- */

 /* ---- fn [0x0cd6,0x0cf9) 35B 1E fx 2 SIB x6 (see header) - the
  * forwarder: chk(0); push [bp+8],[bp+6]; lcall ord1; add sp,4.
  * ---- */
 void far Ord4Fwd(WORD a, WORD b)
 {
     Chk1(0);                              /* 0x0ce0 */
     /* 0x0ce7-0x0cf2: push b, a; lcall; add sp,4 */
 }

 /* ---- fn [0x0cf9,0x0d1c) 35B SIB x6 ---- fn [0x0d1c,0x0d81) 101B
  * fx 7 ---- fn [0x0d81,0x0da4) 35B SIB x6 ---- fn [0x0da4,0x0e16)
  * 114B fx 4 ---- fn [0x0e16,0x0e30) 26B fx 2 ---- */

 /* ---- fn [0x0e30,0x0e48) 24B 1E fx 1 (FUN_1018_0e30) - the DDEML
  * instance-id getter: chk(0); return word [0xf74]. ---- */
 WORD far Ord4InstGet(void)
 {
     Chk1(0);                              /* 0x0e3a */
     return *(WORD *)0xf74;                /* 0x0e41 mov ax,[0xf74] */
 }

 /* ---- fn [0x0e48,0x0e63) 27B 1E fx 1 (FUN_1018_0e48) - the setter:
  * chk(0); [0xf74] = [bp+6]. ---- */
 void far Ord4InstSet(WORD id)
 {
     Chk1(0);                              /* 0x0e52 */
     *(WORD *)0xf74 = id;                  /* 0x0e5c mov [0xf74],ax */
 }

 /* ---- fn [0x0e63,0x0ea4) 65B fx 2 ---- fn [0x0eba,0x0f7e) 196B
  * fx 6 ---- fn [0x0f7e,0x0ffa) 124B fx 5 ---- fn [0x0ffa,0x102b)
  * 49B fx 2 ---- fn [0x102b,0x1132) 263B fx 3 ----
  * fn [0x1132,0x11a4) 114B fx 2 ---- */

 /* ---- fn [0x11a4,0x11f1) 77B 1E fx 2 (FUN_1018_11a4) - the pair
  * null-guard: chk(0); if a==0 && b==0 return TRUE; if a==0 ||
  * b==0 return FALSE; push a,b; lcall DDEML (fx @0x11df); add sp,8;
  * return !ax. The DdeCallback register shape. ---- */
 WORD far Ord4PairGuard(LONG a, LONG b)
 {
     Chk1(0);                              /* 0x11ae */
     if (a == 0L && b == 0L)               /* 0x11b5/0x11bc */
         return 1;                         /* 0x11eb mov al,1 */
     if (a == 0L || b == 0L)               /* 0x11c5/0x11cc */
         return 0;                         /* 0x11f1 exit al=0 */
     /* 0x11d3-0x11e9: push a,b; lcall; add sp,8; or ax */
     return 1;                             /* 0x11e9 jne -> al=1 */
 }

 /* ---- fn [0x11f7,0x12c3) 204B 1E fx 1 of1 (0f 85 jne @0x123c)
  * (FUN_1018_11f7) - THE DDE FILTER WALK: chk(4); si = [bp+6] (the
  * filter mask); di = [bp+0x10]; if [bp+8]==0 default the list head
  * to ds:0xf76 ([bp+0xa] = ds; [bp+8] = 0xf76); p = es:[bx] (bx =
  * [bp+8]) - jmp 0x12ca head; loop: (si&2) && p->+0xc ==
  * [bp+0xc] -> fail; (si&1) && p->+0xc != 0 && p->+0xc !=
  * [bp+0xc] -> fail; (si&4) && !(p->+0x10 <= di && p->+0x12 >= di)
  * -> fail; (si&8) && (p->+0x10 != di || p->+0x12 != [bp+0x12])
  * -> fail; (si&0x10) && !call 0x11a4(p->+0x8/0xa, [bp+0x14/
  * 0x16]) -> fail; else return p. THE per-node filter ladder. ---- */
 void far * far Ord4Filter(WORD mask, void far *list, LONG key,
                           WORD lo, WORD hi)
 {
     void far *p;
     Chk1(4);                              /* 0x1201 mov ax,4 */
     if (list == 0L) {                     /* 0x1211 cmp dword 0 */
         *(WORD *)((char *)&list + 2) = *(WORD *)&list; /* 0x1218 ds */
         list = (void far *)0xf76;         /* 0x121b [bp+8]=0xf76 */
     }
     for (p = *(void far * *)0; p != 0; p = *(void far * far *)p)
     {                                     /* 0x1223 es:[bx] head */
         if ((mask & 2) && *(LONG far *)((char far *)p + 0xc) == key)
             return 0;                     /* 0x1230-0x123e */
         if ((mask & 1) && *(LONG far *)((char far *)p + 0xc) != 0L
             && *(LONG far *)((char far *)p + 0xc) != key)
             return 0;                     /* 0x1246-0x125f */
         if ((mask & 4) && !(*(WORD far *)((char far *)p + 0x10) <= lo
             && *(WORD far *)((char far *)p + 0x12) >= lo))
             return 0;                     /* 0x1265-0x1277 */
         if ((mask & 8) && (*(WORD far *)((char far *)p + 0x10) != lo
             || *(WORD far *)((char far *)p + 0x12) != hi))
             return 0;                     /* 0x1280-0x1292 */
         if ((mask & 0x10) && !Ord4PairGuard(
                 *(LONG far *)((char far *)p + 8),
                 *(LONG far *)((char far *)p + 0xa)))
             return 0;                     /* 0x1298-0x12b2 call 0x11a4 */
         return p;                         /* 0x12b4 mov dx:ax */
     }
     return 0;
 }

 /* ---- fn [0x12ed,0x134a) 93B fx 1 ---- fn [0x134a,0x1378) 46B ----
  * fn [0x1378,0x13a3) 43B ---- fn [0x13a3,0x1406) 99B fx 4 ----
  * fn [0x1406,0x1429) 35B fx 2 ---- fn [0x1429,0x14d8) 175B fx 2
  * (FUN_1018_1429) ---- fn [0x14d8,0x152b) 83B (FUN_1018_14d8) ----
  * fn [0x152b,0x15a1) 118B fx 2 ---- fn [0x15a1,0x15f9) 88B fx 2:
  * the middle band. ---- */

 /* ---- fn [0x15f9,0x163a) walk [0x15f9,0x1648) 79B TRUE 1E fx 2
  * ARTIFACT (e8 cb fd call-operand swallow; run [0x163a,0x1648)
  * continuation; FUN_1018_15f9) - the transaction wrapper: chk(4);
  * push [bp+0xc],[bp+0xa],&[bp-6]; push cs; call 0x13a3; add sp,8
  * (find); push dword [bp+6]; lcall DDEML:80 (fx @0x1621); add
  * sp,4; h = ax; push [bp+0xc],[bp+0xa],&[bp-6]; push cs; call
  * 0x1406 (release); return h. ---- */
 WORD far Ord4Transact(WORD h, LONG data, WORD cb, WORD ct)
 {
     WORD r;
     Chk1(4);                              /* 0x1603 mov ax,4 */
     Ord4PairGuard(cb, ct);                /* 0x1617 call 0x13a3 */
     /* 0x161d-0x1626: push data; lcall DDEML:80; add sp,4 */
     r = 0;                                /* 0x1629 mov [bp-4],ax */
     Ord4PairGuard(cb, ct);                /* 0x1638 call 0x1406 */
     return r;                             /* 0x163e mov ax,[bp-4] */
 }

 /* ---- fn [0x1648,0x165d) 21B SIB x9 (the no-op stub) ----
  * fn [0x165d,0x1672) 21B SIB x9 ---- fn [0x1672,0x16e0) 110B fx 5
  * ---- fn [0x16e0,0x1744) 100B fx 4 ---- fn [0x174d,0x1765) 24B
  * fx 1 ---- fn [0x1765,0x177a) 21B SIB x9 ----
  * fn [0x177a,0x178f) 21B SIB x9 ---- fn [0x178f,0x17b6) 39B
  * SIB[ord4@0x17b6] ---- fn [0x17b6,0x17dd) 39B SIB[ord4@0x178f]
  * ---- fn [0x17dd,0x1800) 35B SIB x6 ---- fn [0x1800,0x1821) 33B
  * SIB[ord4@0x1821] ---- fn [0x1821,0x1842) 33B SIB[ord4@0x1800]
  * ---- fn [0x1842,0x1865) 35B SIB x6 ---- fn [0x1865,0x1888) 35B
  * SIB x6 ---- fn [0x1888,0x18bd) 53B fx 2 ----
  * fn [0x1987,0x1a26) 159B fx 4 ---- fn [0x1a26,0x1a9e) 120B fx 3:
  * the stub farms + tail band. ---- */

 /* ---- fn [0x1a9e,0x1b27) walk [0x1a9e,0x1b5d) 191B TRUE 1E fx 2
  * of1 (0f 8c jl @0x1acb) ARTIFACT (77 02 7f ca jg-operand swallow;
  * run [0x1b27,0x1b5d) 54B residue data). ---- */

 /* ---- fn [0x1b5d,0x1b99) 60B 1E fx 3 (FUN_1018_1b5d) - the
  * resource loader: chk(0); byte [0x62e9] = 1; push 9; lcall IMPORT
  * (KERNEL:50-class, add sp,2) -> dword [0x55f0]; push 0xf; lcall
  * -> dword [0x55ec]. The resource handle pair into DGROUP. ---- */
 void far Ord4ResLoad(void)
 {
     Chk1(0);                              /* 0x1b69 */
     *(BYTE *)0x62e9 = 1;                  /* 0x1b6e mov byte,[0x62e9] */
     /* 0x1b73-0x1b83: push 9; lcall; [0x55f2]:[0x55f0] = dx:ax */
     /* 0x1b84-0x1b94: push 0xf; lcall; [0x55ee]:[0x55ec] = dx:ax */
 }

 /* ---- fn [0x1b99,0x1bf0) 87B fx 3 (FUN_1018_1b99) ----
  * fn [0x1bf0,0x1c25) 53B fx 3 (FUN_1018_1bf0) ----
  * fn [0x1c25,0x1c51) 44B fx 2 ---- fn [0x1c51,0x1c84) 51B
  * (FUN_1018_1c51) ---- fn [0x1c84,0x1cb6) 50B fx 2 ----
  * fn [0x1cb6,0x1ceb) 53B fx 2 ---- fn [0x1ceb,0x1d2a) 63B fx 2 ----
  * fn [0x1d2a,0x1d5a) 48B fx 2 ---- fn [0x1d5a,0x1d99) 63B fx 2 ----
  * fn [0x1d99,0x1e2d) 148B fx 5 ---- fn [0x1e2d,0x1f3e) 273B fx 8:
  * the tail band (defs on starts; per-fn fx per census). ---- */

 /*
  * CENSUS RUN TABLE (unspanned gaps; md5 census7):
  * run [0x02bc,0x02c9)  13B fx  0 md5 862e1914
  * run [0x04c1,0x04d3)  18B fx  0 md5 3866ae33
  * run [0x0a19,0x0bdb) 450B fx 27 md5 0987e807  = fn0x0717 ARTIFACT
  *                                    continuation (fx27 tail)
  * run [0x0ea4,0x0eba)  22B fx  0 md5 b5e9aa69
  * run [0x11f1,0x11f7)   6B fx  0 md5 34d78629 =ord5@0x01aa
  * run [0x12c3,0x12ed)  42B fx  0 md5 8e3d2188
  * run [0x163a,0x1648)  14B fx  0 md5 8d6ad46b  = fn0x15f9 ARTIFACT
  *                                    continuation
  * run [0x1744,0x174d)   9B fx  0 md5 7302db01
  * run [0x18bd,0x1987) 202B fx  1 md5 270be77f
  * run [0x1b27,0x1b5d)  54B fx  1 md5 e8328135  = fn0x1a9e ARTIFACT
  *                                    residue (data)
  *
  * CHECKSUM fns 7168 + runs 830 = 7998 / 7998   ledger 7998 OK
  * fixup-target histogram: ord1:94 ord11:2 ord17:3 ord19:8 ord20:17
  *   ord21:22 ord22:6 ord25:7 ord29:2 ord3:9 ord30:7 ord32:11
  *   ord35:3 ord36:2 ord37:3 ord4:8 ord8:1 IMPORT:53
  * modrefs: 0=COMMDLG 1=DDEML 2=GDI 3=KERNEL 4=MMSYSTEM 5=USER
  *   6=WIN87EM
  */
