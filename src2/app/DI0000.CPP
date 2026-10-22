/*
 * DI0000.CPP - HH16.EXE gid 0x1038 ord 8 - the window/clipboard band
 * (the KERNEL/GDI clipboard farm + the 312-B fx62 pointer-table run)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * hh16-p1-roll1 (2026-10-21). Byte evidence: census7 (class-1E head
 * law + EXE DGROUP law in DA0000). NE file off 0x15800, 8151 B,
 * segment md5 e3e0658e, 235 fixups, 19 real imports (all 0x0103:
 * KERNEL 60/137/138/139/140/141/142/193, GDI 15/18/19/20); ledger-143
 * len 8151 == CHECKSUM fns 7010 + runs 1141. ALL 12 decomp FUN defs
 * land on walk starts (defs-not-on-prologue: none).
 *
 * THE IMPORT FARM LAW (fn [0x1317,0x149e)): the KERNEL 60/137/138/
 * 139/141/142 shapes are the roll-6 ord45 clipboard sextet replayed
 * on KERNEL (roll-6 read USER 60/137/138/139/141/142 with the same
 * argless-hwnd-getter/open/close/fetch/set shapes) + GDI 15/18/19/20
 * + the `push 0x42; push dword; lcall GDI:15` alloc-shape variant
 * (roll-6's ord45 KERNEL-15 shape with the GDI modref). Name
 * identifications beyond the ordinal decode are [INFERENCE].
 *
 * SIBLINGS (byte-identical, census SIB law): 77-B pair 0x0695/0x07ce;
 * 81-B pair 0x0bd9/0x0d49; 43-B pair 0x0f3d/0x0f94; 48-B pair
 * 0x109b/0x1173; the 21-B no-op stubs 0x123c/0x1302 (the x9 family
 * with ord4/ord7); 1-B filler 93b885ad x3 (=ord2@0x000c).
 *
 * UNLOCK twin: ord 8 NOT in the 16 byte-identical / 4 re-laid sets
 * (twin_pct 99.39 - same code, reloc-difference only).
 *
 * CENSUS SPAN TABLE (census7, walk-as-measured):
 */
 typedef unsigned char  BYTE;
 typedef unsigned short WORD;
 typedef unsigned long  LONG;

 extern void  far Chk1(WORD cb);          /* ord1 CRT -N stack check */
 extern void  far Ord1Crt0(void);         /* ord1 masked-lcall site */

 /* ---- fn [0x0000,0x0035) 53B 1E fx 1 (FUN_1038_0000) - the ctor:
  * chk(0); es:[bx] = 0; es:[bx+2] = 0L; es:[bx+6] = 0L (bx =
  * [bp+6]). The 10-B-header object clear. ---- */
 void far Ord8Ctor(void far *obj)
 {
     Chk1(0);                              /* 0x000a xor ax,ax */
     *(WORD far *)((char far *)obj) = 0;         /* 0x0014 */
     *(LONG far *)((char far *)obj + 2) = 0L;    /* 0x001c */
     *(LONG far *)((char far *)obj + 6) = 0L;    /* 0x0028 */
 }

 /* ---- fn [0x0035,0x0066) 49B 1E fx 2 (FUN_1038_0035) - the named
  * launcher: chk(0); push ds:0x11ea (the window-name cell); push cs;
  * call 0x0000; add sp,4 (ctor-with-name); push [bp+0xa],[bp+8],
  * [bp+6]; lcall IMPORT. ---- */
 void far Ord8Launch(WORD a, WORD b, WORD c)
 {
     Chk1(0);                              /* 0x003f */
     /* 0x0046-0x004e: push ds:0x11ea; push cs; call 0x0000; sp fix */
     /* 0x0051-0x005f: push c,b,a; lcall IMPORT; add sp,6 */
 }

 /* ---- fn [0x0066,0x00a9) 67B 1E fx 3 (FUN_1038_0066) - the
  * count-pass launcher: chk(0); push ds:0x11ea, [bp+0xe],[bp+0xc];
  * cx = 0xb; lcall; push [bp+0xa],[bp+8],[bp+6]; lcall; add sp,6;
  * push ds:0x11ea; push cs; call 0x0000; add sp,4. The
  * begin-paint/set-count/end-paint sandwich (cx = 0xb = 11 items).
  * ---- */
 void far Ord8Counted(WORD a, WORD b, WORD c, WORD d, WORD e)
 {
     Chk1(0);                              /* 0x0070 */
     WORD cx = 0xb;                        /* 0x0081 mov cx,0xb */
     /* 0x0077-0x0088: push ds:0x11ea, e, d; lcall (cx count) */
     /* 0x0089-0x0096: push c,b,a; lcall; add sp,6 */
     /* 0x009a-0x00a2: push ds:0x11ea; push cs; call 0x0000 */
 }

 /* ---- fn [0x00a9,0x00cf) 38B fx 1 ---- fn [0x00d0,0x0105) 53B
  * (FUN_1038_00d0) ---- fn [0x0105,0x0131) 44B (FUN_1038_0105) ----
  * fn [0x0131,0x0167) 54B fx 2 (FUN_1038_0131) ----
  * fn [0x0167,0x01d7) 112B fx 4 (FUN_1038_0167) ----
  * fn [0x01d7,0x01fd) 38B (FUN_1038_01d7) ----
  * fn [0x01fd,0x022a) 45B fx 2 (FUN_1038_01fd) ----
  * fn [0x022a,0x0252) 40B (FUN_1038_022a) ----
  * fn [0x0252,0x0289) 55B fx 2 ---- fn [0x0289,0x02b2) 41B
  * (FUN_1038_0289) ---- fn [0x02b2,0x02df) 45B fx 2 ----
  * fn [0x02df,0x0323) 68B (FUN_1038_02df) ----
  * fn [0x0323,0x0352) 47B (FUN_1038_0323) ----
  * fn [0x0352,0x03b8) 102B fx 4 ---- fn [0x03b8,0x03da) 34B ----
  * fn [0x03da,0x0428) 78B fx 2 ---- fn [0x0428,0x0486) 94B fx 2 ----
  * fn [0x0486,0x0501) 123B fx 2 ---- fn [0x0501,0x0581) 128B fx 2 ----
  * fn [0x0581,0x0610) 143B fx 3 ---- fn [0x0610,0x0695) 133B fx 2:
  * the setter band. ---- */

 /* ---- fn [0x0695,0x06e2) 77B 1E fx 2 SIB[ord8@0x07ce] ----
  * fn [0x072a,0x07ce) 164B fx 2 ---- fn [0x07ce,0x081b) 77B
  * SIB[ord8@0x0695]: the 77-B literal pair (the RP0667 law). ----
  * fn [0x0862,0x08a9) 71B fx 2 ---- fn [0x08eb,0x0944) 89B fx 2 ----
  * fn [0x0997,0x0a26) 143B fx 2 ---- fn [0x0a26,0x0aa1) 123B fx 2:
  * the mid band. ---- */

 /* ---- fn [0x0bd9,0x0c2a) 81B 1E fx 3 SIB[ord8@0x0d49] ----
  * fn [0x0cb2,0x0d09) 87B fx 3 ---- fn [0x0d49,0x0d9a) 81B
  * SIB[ord8@0x0bd9]: the 81-B literal pair. ----
  * fn [0x0dd4,0x0e01) 45B fx 2 ---- fn [0x0e01,0x0e43) 66B fx 2 ----
  * fn [0x0e43,0x0ea1) 94B fx 2 ---- fn [0x0ea1,0x0f03) 98B fx 2 ----
  * fn [0x0f03,0x0f3d) 58B fx 2 ---- fn [0x0f3d,0x0f68) 43B
  * SIB[ord8@0x0f94] ---- fn [0x0f68,0x0f94) 44B fx 2 ----
  * fn [0x0f94,0x0fbf) 43B SIB[ord8@0x0f3d] ----
  * fn [0x0fbf,0x1029) 106B fx 2 ---- fn [0x109b,0x10cb) 48B
  * SIB[ord8@0x1173] ---- fn [0x10cb,0x1173) 168B fx 6 ----
  * fn [0x1173,0x11a3) 48B SIB[ord8@0x109b]: the literal pairs. ----
  * fn [0x11a4,0x11d7) 51B fx 1 ---- fn [0x11d7,0x120d) 54B fx 2 ----
  * fn [0x120d,0x1224) 23B fx 1 ---- fn [0x1224,0x123c) 24B fx 1 ----
  * fn [0x123c,0x1251) 21B SIB x9 (the no-op stub) ----
  * fn [0x1251,0x1295) 68B fx 2 ---- fn [0x1295,0x12d4) 63B fx 2 ----
  * fn [0x12d4,0x1301) 45B fx 2 ---- fn [0x1302,0x1317) 21B SIB x9
  * (the no-op stub) ---- fn [0x1317,0x1343) 26B fx 3 (the import
  * farm head - see the render below) ---- fn [0x1343,0x135f) 28B
  * fx 2 ---- */

 /* ---- fn [0x135f,0x139b) 60B 1E fx 5 - the clipboard opens:
  * chk(8); lcall KERNEL:60 (the argless hwnd getter, fx @0x1372);
  * push ax; lcall KERNEL:137 (the open, fx @0x1378); push 1; lcall
  * KERNEL:142 (fx @0x1380); si = ax; !si -> close path: lcall
  * KERNEL:138 (fx @0x138b); xor dx:ax; return. ---- */
 WORD far Ord8ClipOpen(void)
 {
     WORD si;
     Chk1(8);                              /* 0x1369 mov ax,8 */
     /* 0x1372: lcall KERNEL:60; 0x1378: push ax; lcall KERNEL:137;
      * 0x137f: push 1; lcall KERNEL:142; si = ax */
     if (si == 0) {                        /* 0x1386 or si */
         /* 0x138a: lcall KERNEL:138 (the close) */
         return 0;                         /* 0x138f xor dx:ax */
     }
     /* 0x139b: push si; lcall KERNEL:139 (fetch, fx @0x139d GDI:20
      * per census); return handle pair */
     return si;
 }

 /* ---- fn [0x13ee,0x1435) 71B 1E fx 3 - the GDI alloc: chk(8);
  * push [bp+0xc],[bp+0xa]; lcall (fx @0x1407); the 386 pack (shl
  * eax,0x10; shrd eax,edx,0x10) -> dword [bp-6]; push 0x42; push
  * dword; lcall GDI:15 (fx @0x1423 - THE push-0x42 ALLOC SHAPE);
  * si = ax; !si -> return. ---- */
 WORD far Ord8GdiAlloc(WORD a, WORD b, void far *p)
 {
     WORD si;
     LONG h;
     Chk1(8);                              /* 0x13f8 mov ax,8 */
     /* 0x1401-0x1415: push b,a; lcall; shl/shrd pack -> h */
     /* 0x141c-0x1426: push 0x42; push h; lcall GDI:15; si = ax */
     if (si == 0)                          /* 0x1429 or si */
         return 0;                         /* 0x142b jne 0x1435 */
     /* 0x1435-0x1456: push si; lcall (fx @0x1437 GDI:18); push
      * es:[bx+2],[bx] ([bp+0xa]); push [bp-8],[bp-0xa]; lcall (fx
      * @0x145b GDI:19); add sp,8 */
     /* 0x1459-0x147c: push si; lcall KERNEL:60 (fx @0x1460); lcall
      * (fx @0x1466 KERNEL:137); push ax; lcall (fx @0x146b
      * KERNEL:139); push 1; push si; lcall (fx @0x1473 KERNEL:141);
      * lcall (fx @0x1478 KERNEL:138); return */
     return si;
 }

 /* ---- fn [0x1484,0x149e) 26B 1E fx 1 - the flag reset: chk(0);
  * byte [0x572e] = 0. ---- */
 void far Ord8FlagReset(void)
 {
     Chk1(0);                              /* 0x148e */
     *(BYTE *)0x572e = 0;                  /* 0x1495 mov byte,[0x572e] */
 }

 /* ---- fn [0x149e,0x170a) 620B 1E fx 8 - the window-proc monster
  * (phase-level Scan render, roll-6 OH02EA law; linear decode clean
  * 0x149e -> 0x170a). ---- */

 /* ---- fn [0x170a,0x1733) 41B fx 1 ---- fn [0x1733,0x1884) 337B
  * fx 4 of4 (jl @0x174c, jge @0x175c, jle @0x1778, je @0x1792) ----
  * fn [0x1884,0x18fc) 120B fx 1 ---- fn [0x18fc,0x1d91) 1173B fx 5
  * of5 (jne @0x1a12/0x1a1a, je @0x1aee, jg @0x1c92, je @0x1ce4) -
  * THE SEGMENT GIANT (1173 B; phase-level Scan render) ----
  * fn [0x1d91,0x1e5b) 202B fx 3 of1 (0f 84 je @0x1dd3) ----
  * fn [0x1e5b,0x1ea7) 76B fx 1 ---- fn [0x1ea7,0x1f2b) 132B fx 2 ----
  * fn [0x1f2b,0x1fd7) 172B fx 2: the tail band. ---- */

 /*
  * CENSUS RUN TABLE (unspanned gaps; md5 census7):
  * run [0x00cf,0x00d0)   1B fx  0 md5 93b885ad =ord2@0x000c
  * run [0x06e2,0x072a)  72B fx  0 md5 707fe544
  * run [0x081b,0x0862)  71B fx  0 md5 c29e3267
  * run [0x08a9,0x08eb)  66B fx  0 md5 8f4566d5
  * run [0x0944,0x0997)  83B fx  0 md5 ceeb24be
  * run [0x0aa1,0x0bd9) 312B fx 62 md5 4e5ed131  <- THE fx62
  *                                    POINTER-TABLE RUN (the
  *                                    segment's relocation farm)
  * run [0x0c2a,0x0cb2) 136B fx  4 md5 14005900
  * run [0x0d09,0x0d49)  64B fx  2 md5 58cdb133
  * run [0x0d9a,0x0dd4)  58B fx  1 md5 e9e5a9ab
  * run [0x1029,0x109b) 114B fx  3 md5 35a02c32
  * run [0x11a3,0x11a4)   1B fx  0 md5 93b885ad =ord2@0x000c
  * run [0x1301,0x1302)   1B fx  0 md5 93b885ad =ord2@0x000c
  * run [0x139b,0x13ee)  83B fx  6 md5 fa6477fa
  * run [0x1435,0x1484)  79B fx  8 md5 4becf9f3
  *
  * CHECKSUM fns 7010 + runs 1141 = 8151 / 8151   ledger 8151 OK
  * fixup-target histogram: ord1:82 ord10:6 ord11:1 ord17:2 ord19:6
  *   ord20:1 ord21:2 ord22:4 ord25:4 ord36:10 ord37:11 ord8:38
  *   ord9:49 IMPORT:19
  * modrefs: 0=COMMDLG 1=DDEML 2=GDI 3=KERNEL 4=MMSYSTEM 5=USER
  *   6=WIN87EM
  */
