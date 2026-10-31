/*
 * DA0000.CPP - HH16.EXE gid 0x1008 ord 2 - the module-utility band
 * (DGROUP node-list + GDI/KERNEL/COMMDLG import wrappers)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * hh16-p1-roll1 (2026-10-21). Byte evidence: census7
 * src2/target/hh16-p1-roll1-census-2026-10-21.txt; NE file off
 * 0x6c00, 6085 B, segment md5 adf5a9de, 182 fixups, 63 real import
 * records (0x0103 class) + 0 FP-patch; ledger-143 len 6085 ==
 * CHECKSUM fns 4220 + runs 1865 (walk-as-measured law).
 *
 * THE HH16 CLASS-1E HEAD LAW (this roll's headline structural datum):
 * HH16 code carries NO MAIN16 class-1 `b8 DGROUP` / class-2
 * `55 45 8b ec` forms. The EXE-side far head is
 *   8c d0 90 45 55 8b ec 1e 8e d8
 *   mov ax,ss; nop; push bp; inc bp; mov bp,sp; push ds; mov ds,ax
 * (SS == DGROUP in the EXE; the "HH16/UNLOCK 100% SS fixup-free"
 * corpus law). Near frames are bare `55 8b ec` (this segment has
 * THREE: 0x075e, 0x0f82, 0x11a4 - all FUN defs). The stack-check
 * prologue tail is `mov ax,imm; lcall ord1:CRT` (the -N law).
 * DGROUP data is reached via RAW ABSOLUTE OFFSETS (ds:/ss: with no
 * relocation): ZERO fixups target DGROUP (ord 43) from any of ords
 * 2-8 - the EXE-side AUTO-DGROUP law.
 *
 * ARTIFACTS (fndump7, 2 rows): fn [0x003d,0x0059) walk-end 0x0059 is
 * the operand of `68 ca 01` push 0x01ca -> TRUE [0x003d,0x00ee) 177 B
 * (run [0x0059,0x00ee) is continuation); fn [0x04cc,0x0577) walk-end
 * 0x0577 is the operand of `68 ca 06` -> TRUE [0x04cc,0x05c6) 250 B
 * (run [0x0577,0x0649) is continuation).
 *
 * DGROUP NODE-LIST LAW (the 0x6d0-stride list): head dword [0x76c],
 * count word [0x770], node key word at +6, node payload word at +2,
 * node stride 0x6d0 (1744 B). The GDI/KERNEL/COMMDLG import calls are
 * the `9a ff ff 00 00` lcall sites (PTR32 fixup at operand+1).
 *
 * UNLOCK twin: ord 2 is NOT in the 16 byte-identical set and NOT in
 * the 4 re-laid set (REBUILD twin_local law; ledger twin_pct 9.33 -
 * UNLOCK's ord 2 is the 179-B stub, REBUILD segment-table row 2).
 *
 * CENSUS SPAN TABLE (census7, walk-as-measured; artifact true ends
 * named inline):
 */
 typedef unsigned char  BYTE;
 typedef unsigned short WORD;
 typedef unsigned long  LONG;

 extern void  far Chk1(WORD cb);          /* ord1 CRT -N stack check */

 extern void  far Ord1Crt0(void);         /* ord1 (lcall mask sites) */
 extern void far * near Ord2NodeByKey(WORD key);   /* 0x11a4 */

 /* ---- fn [0x0000,0x003d)   61B 1E fx  2 fpu 0 of 0
  * GDI:74 wrapper (import fx @0x22): chk(0x8a); push [bp+8],[bp+6],
  * ss, &[bp-0x8c], 0x4000; lcall GDI:74 -> ax; r = ax; ret r != -1.
  * The push 0x4000 + far buffer = the big-buffer create shape. ---- */
 int far Ord2GdiCreate74(void far *arg, WORD arg2)
 {
     WORD r;
     int  buf[0x46];                       /* [bp-0x8c] */
     Chk1(0x8a);                           /* 0x000a mov ax,0x8a */
     /* 0x0012-0x0025: push arg2, arg, ss, buf, 0x4000; lcall GDI:74 */
     r = (WORD)(unsigned long)Ord1Crt0;    /* 0x0026 mov [bp-4],ax */
     return (r != (WORD)-1);               /* 0x0029 cmp -1; ret bool */
 }

 /* ---- fn [0x003d,0x0059) walk [0x003d,0x00ee) 177B TRUE 1E fx 1
  * ARTIFACT (68 ca 01 push-imm swallow; run [0x0059,0x00ee) 149B
  * wholly continuation). Init: chk(0); [0x1c0] = 1; push ds:0x1ca,
  * ds:0x1d2, ds:0x1da, ds:0xba, 0x104, ds:0x1f3; lcall IMPORT
  * (@0x6c fx = GDI:128); then the [0xba] flag gate: if [0xba] then
  * push ds:0xba + cs; call 0x0000 (self-seg fn0); !ax -> [0xba]=0;
  * twice more with ds:0x200 / ds:0x219 loader args (import @0x9a /
  * 0xc5 fx = KERNEL:1); exit push [0x341c]; lcall (@0xe5 fx =
  * KERNEL:92); retf. The string-table init + flag-reset ladder. ---- */
 void far Ord2Init(void)
 {
     Chk1(0);                              /* 0x0047 xor ax,ax */
     *(WORD *)0x1c0 = 1;                   /* 0x004e */
     Ord1Crt0();                           /* 0x006b lcall GDI:128
                              * args ds:0x1ca/0x1d2/0x1da/0xba/0x104/0x1f3 */
     if (*(BYTE *)0xba)                    /* 0x0070 cmp byte 0xba */
         if (!Ord2GdiCreate74((void far *)0xbaL, 0))
             *(BYTE *)0xba = 0;            /* 0x0086 reset */
     /* 0x008b-0x00e1: the same gate twice with KERNEL:1 loaders
      * (ds:0x200 then ds:0x219) - three-strike flag reset ladder */
     /* 0x00e1: push [0x341c]; lcall KERNEL:92; retf */
 }

 /* ---- fn [0x00ee,0x016b)  125B 1E fx  2 ---- fn [0x0177,0x01fa)
  * 131B 1E fx  4 ---- fn [0x01fa,0x0289) 143B 1E fx  8 ----
  * fn [0x0289,0x0417) 398B 1E fx 15 of1 (0f 87 ja @0x2db) ----
  * fn [0x0420,0x0497) 119B 1E fx  5 ---- fn [0x04a8,0x04cc) 36B ----
  * fn [0x04cc,0x0577) walk [0x04cc,0x05c6) 250B TRUE (68 ca 06
  * swallow; run [0x0577,0x0649) continuation) ----
  * fn [0x0649,0x06ba) 113B ---- fn [0x06ba,0x075e) 164B fx 8:
  * the wrapper band (each opens class-1E + chk, imports cited in the
  * census IMPORT line: 0x25b KERNEL:87, 0x269 GDI:52, 0x27b KERNEL:1,
  * 0x2be/0x2ca KERNEL:92, 0x2f3 KERNEL:93, 0x307 GDI:74, 0x31c
  * KERNEL:1, 0x345 GDI:129, 0x34d/0x35b KERNEL:88, 0x383 KERNEL:93,
  * 0x3d0 COMMDLG:1, 0x3e2 KERNEL:92, 0x3fb KERNEL:1, 0x439 KERNEL:60,
  * 0x484 KERNEL:57, 0x4c2 KERNEL:403, 0x60b/0x638 KERNEL:112,
  * 0x72f GDI:166, 0x74e GDI:16x). ---- */

 /* ---- fn [0x075e,0x077b) 29B N fx 2 (FUN_1008_075e; near form
  * 55 8b ec) - the near CRT pair: ax=0; lcall; push [bp+4]; lcall;
  * add sp,2; or/jne; ret 0. ---- */
 WORD near Ord2Near75e(WORD id)
 {
     Ord1Crt0();                           /* 0x0761 xor+lcall */
     /* 0x0768-0x0772: push id; lcall ord1; add sp,2 */
     return 0;                             /* 0x0773 or ax / jne */
 }

 /* ---- fn [0x0780,0x0809) 137B 1E fx  7 ---- fn [0x08b5,0x090e)
  * 89B fx 6 ---- fn [0x0914,0x0965) 81B fx 1 ----
  * fn [0x09c4,0x0a18) 84B fx 2 ---- fn [0x0a9f,0x0ad5) 54B fx 3 ----
  * fn [0x0adb,0x0b97) 188B fx10 ---- fn [0x0b97,0x0bdd) 70B fx 3 ----
  * fn [0x0da1,0x0dcf) 46B ---- fn [0x0e34,0x0e79) 69B fx 3 ----
  * fn [0x0e79,0x0eb7) 62B fx 1 ---- fn [0x0efe,0x0f79) 123B fx 1:
  * the import-wrapper farm (fx sites per census IMPORT line). ---- */

 /* ---- fn [0x0f82,0x0fdb) 89B N fx 2 (FUN_1008_0f82; near form) -
  * node search: chk(8); push si; push [bp+4]; call 0x11a4 -> node
  * (dx:ax); if 0 exit; q = node + 0x12b; loop: push q, args; lcall
  * IMPORT (KERNEL:1-class, add sp,8); !ax -> return q (dx:ax). ---- */
 void far * near Ord2Find128(WORD key, WORD arg2)
 {
     void far *node, *q;
     int i;
     Chk1(8);                              /* 0x0f85 mov ax,8 */
     node = Ord2NodeByKey(key);            /* 0x0f91 call 0x11a4 */
     if (node == 0L)                       /* 0x0f9d cmp dword 0 */
         return 0;
     q = (char far *)node + 0x12b;         /* 0x0fac add dx,0x12b */
     for (i = 0; i < 4; i++) {             /* 0x0fb6 loop */
         /* 0x0fba-0x0fcb: push q, [bp+8], [bp+6]; lcall; add sp,8 */
         if (!0)                           /* 0x0fce or ax */
             return q;                     /* 0x0fd2 -> 0x0fda ret */
     }
     return 0;
 }

 /* ---- fn [0x0ff2,0x1052)  96B 1E fx  2 ---- fn [0x1069,0x10cf)
  * 102B 1E fx  3 ---- fn [0x10e5,0x1108) 35B ----
  * fn [0x1108,0x112a) 34B: wrapper band. ---- */

 /* ---- fn [0x11a4,0x11d1) walk [0x11a4,0x11e4) 45B N fx 1
  * (FUN_1008_11a4; near; walk-end 0x11d1 sits before the miss-exit -
  * the span's own 5d c3 at 0x11d0 bounds the twin walk; the census
  * prints [0x11a4,0x11e4) against the far-end law, the next far
  * terminator) - THE NODE LIST WALK: chk(4); si = key; head = dword
  * [0x76c]; for cx = 0 to [0x770]: if es:[bx+6] == si return node;
  * node += 0x6d0. return 0. ---- */
 void far * near Ord2NodeByKey(WORD key)
 {
     void far *p = *(void far * *)0x76c;   /* 0x11b3 mov eax,[0x76c] */
     WORD cx;
     for (cx = 0; cx < *(WORD *)0x770; cx++, p = (char far *)p + 0x6d0)
     {                                     /* 0x11d7 cmp cx,[0x770] */
         if (*(WORD far *)((char far *)p + 6) == key)
             return p;                     /* 0x11c2 cmp es:[bx+6] */
     }
     return 0L;                            /* 0x11dd xor dx:ax */
 }

 /* ---- fn [0x11e4,0x1208) 36B 1E fx  1 ---- */

 /* ---- fn [0x120e,0x1244) 54B 1E fx 1 (FUN_1008_120e) - node field
  * getter: chk(4); push [bp+6]; call 0x11a4; if node: return
  * es:[bx+2]. ---- */
 WORD far Ord2NodeField2(WORD key)
 {
     void far *node;
     Chk1(4);                              /* 0x1218 mov ax,4 */
     node = Ord2NodeByKey(key);            /* 0x1223 call 0x11a4 */
     if (node == 0L)                       /* 0x122f cmp dword 0 */
         return 0;
     return *(WORD far *)((char far *)node + 2);  /* 0x1239 es:[bx+2] */
 }

 /* ---- fn [0x124d,0x1285)  56B 1E fx  1 ---- fn [0x129a,0x132c)
  * 146B ---- fn [0x1347,0x138c) 69B ---- fn [0x13a3,0x13d7) 52B ----
  * fn [0x13ec,0x145a) 110B ---- fn [0x14a1,0x14e8) 71B ----
  * fn [0x1504,0x153d) 57B ---- fn [0x153e,0x1586) 72B fx 2 ----
  * fn [0x1586,0x15b1) 43B ---- fn [0x15b1,0x15f4) 67B fx 2 ----
  * fn [0x15f4,0x1647) 83B fx 2 ---- fn [0x1647,0x1669) 34B ----
  * fn [0x1669,0x168b) 34B ---- fn [0x168b,0x16ba) 47B ----
  * fn [0x16ba,0x1732) 120B fx 4 ---- fn [0x1732,0x1771) 63B ----
  * fn [0x1771,0x17c5) 84B fx 2: the tail wrapper band (all 1E;
  * per-fn fx per census). ---- */

 /*
  * CENSUS RUN TABLE (unspanned gaps; md5 census7; artifact
  * continuations marked):
  * run [0x0059,0x00ee) 149B fx  4 md5 5bfdd10c  = fn0x003d ARTIFACT
  *                                    continuation (see above)
  * run [0x016b,0x0177)  12B fx  0 md5 597102b1
  * run [0x0417,0x0420)   9B fx  0 md5 86c4ccb8
  * run [0x0497,0x04a8)  17B fx  1 md5 bd4ab019
  * run [0x0577,0x0649) 210B fx  9 md5 c05e9827  = fn0x04cc ARTIFACT
  *                                    continuation (see above)
  * run [0x077b,0x0780)   5B fx  0 md5 2e4d87e0
  * run [0x0809,0x08b5) 172B fx  4 md5 cca6bc36
  * run [0x090e,0x0914)   6B fx  0 md5 ee006b59 =ord3@0x1074
  * run [0x0965,0x09c4)  95B fx  2 md5 00956a94
  * run [0x0a18,0x0a9f) 135B fx  5 md5 2042ea1f
  * run [0x0ad5,0x0adb)   6B fx  0 md5 ee006b59 =ord3@0x1074
  * run [0x0bdd,0x0da1) 452B fx 17 md5 4b7f6ded
  * run [0x0dcf,0x0e34) 101B fx  6 md5 206ed1cb
  * run [0x0eb7,0x0efe)  71B fx  1 md5 e30d68b2
  * run [0x0f79,0x0f82)   9B fx  0 md5 0e5e60ed =ord3@0x0153
  * run [0x0fdb,0x0ff2)  23B fx  0 md5 8f4feaf0
  * run [0x1052,0x1069)  23B fx  0 md5 a442a1da
  * run [0x10cf,0x10e5)  22B fx  0 md5 00801afb
  * run [0x112a,0x11a4) 122B fx  2 md5 3c818a81
  * run [0x11d1,0x11e4)  19B fx  0 md5 e53ad85b
  * run [0x1208,0x120e)   6B fx  0 md5 3b95878d =ord3@0x1a36
  * run [0x1244,0x124d)   9B fx  0 md5 0e5e60ed =ord3@0x0153
  * run [0x1285,0x129a)  21B fx  0 md5 61ac12aa
  * run [0x132c,0x1347)  27B fx  0 md5 9ab4a71a
  * run [0x138c,0x13a3)  23B fx  0 md5 b93aef48
  * run [0x13d7,0x13ec)  21B fx  0 md5 e023a769
  * run [0x145a,0x14a1)  71B fx  1 md5 7e790cec
  * run [0x14e8,0x1504)  28B fx  0 md5 deebcf69
  * run [0x153d,0x153e)   1B fx  0 md5 93b885ad =ord3@0x000c
  *
  * CHECKSUM fns 4220 + runs 1865 = 6085 / 6085   ledger 6085 OK
  * fixup-target histogram: ord1:74 ord2:35 ord22:4 ord25:1 ord33:3
  *   ord38:1 ord4:1 IMPORT:63 (0 FP-patch)
  * modrefs: 0=COMMDLG 1=DDEML 2=GDI 3=KERNEL 4=MMSYSTEM 5=USER
  *   6=WIN87EM
  */
