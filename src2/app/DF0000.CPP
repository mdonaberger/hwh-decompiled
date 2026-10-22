/*
 * DF0000.CPP - HH16.EXE gid 0x1020 ord 5 - the scene-effects band
 * (the 13-case cs-jump-table dispatcher + the 241-B literal quartet)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * hh16-p1-roll1 (2026-10-21). Byte evidence: census7 (class-1E head
 * law + EXE DGROUP law in DA0000). NE file off 0xea00, 15689 B,
 * segment md5 51e81526, 274 fixups, ZERO imports; ledger-143 len
 * 15689 == CHECKSUM fns 14137 + runs 1552. ALL 29 decomp FUN defs
 * land on walk starts (defs-not-on-prologue: none).
 *
 * ARTIFACTS (fndump7, 2 rows):
 * - fn [0x3561,0x35d0) walk-end 0x35d0 = `f8 00 7f ca` jg-operand ->
 *   TRUE [0x3561,0x35d6) 117 B (run [0x35d0,0x35d6) 6B = the
 *   epilogue 5e 8d 66 fe 1f 5d 4d cb, =ord2@0x0037 shared cell);
 * - fn [0x3b1f,0x3b4b) walk-end 0x3b4b = `46 fa a1 ca 10`
 *   mov-moffs-operand -> TRUE [0x3b1f,0x3ba7) 136 B (run
 *   [0x3b4b,0x3ba7) 92B continuation).
 *
 * LITERAL FAMILIES: the 240-B effect quartet 0x364c/0x373d/0x382d/
 * 0x391d (241 B, fx4 each); the 75-B pair 0x1c34/0x1c7f; the 97-B
 * pair 0x1b72/0x1bd3; the 31-B run 0x1dec/0x1e11...; the 24-28-B
 * tail siblings (0x1edd/0x1ef5/0x1e11/0x1e33) - the 6-B shared cell
 * 34d78629 x6 (=ord4@0x11f1) + 3b95878d x4 (=ord2@0x04c6) between
 * them.
 *
 * UNLOCK twin: ord 5 IS in the 4 re-laid set (REBUILD twin_local:
 * ords 5, 23, 31, 35 are the SAME CODE re-laid-out, one source
 * serves both; ledger twin_pct 33.57 = the positional-diff artifact).
 *
 * CENSUS SPAN TABLE (census7, walk-as-measured; artifact true ends
 * named inline):
 */
 typedef unsigned char  BYTE;
 typedef unsigned short WORD;
 typedef unsigned long  LONG;

 extern void  far Chk1(WORD cb);          /* ord1 CRT -N stack check */
 extern void  far Ord1Crt0(void);         /* ord1 masked-lcall site */

 /* ---- fn [0x0000,0x0021) 33B 1E fx 1 (FUN_1020_0000) - the state
  * getter: chk(0); byte [0xfee] = 1; return dword [0xff0]. ---- */
 LONG far Ord5StateGet(void)
 {
     Chk1(0);                              /* 0x000a xor ax,ax */
     *(BYTE *)0xfee = 1;                   /* 0x0011 mov byte,[0xfee] */
     return *(LONG *)0xff0;                /* 0x0016/0x001a */
 }

 /* ---- fn [0x0021,0x0048) 39B fx 1 ---- fn [0x0048,0x0113) 203B
  * of1 (0f 84 je @0x6f) ---- fn [0x013b,0x01aa) 111B fx 3: the head
  * band. ---- */

 /* ---- fn [0x01b0,0x020e) 94B 1E fx 3 (FUN_1020_01b0) - the two-
  * phase runner (A): chk(0); push [bp+0xc],[bp+0xa]; push dword
  * es:[bx+0x18]; push es:[bx+0x16],[bx+0x14] (bx = [bp+6]); lcall
  * IMPORT-class (ord21 target per histogram); add sp,0xc; if byte
  * es:[bx+0x2c]: push [bp+0xc],[bp+0xa]; push [bp+8], this+0x24;
  * push [bp+0xc],[bp+0xa]; lcall; add sp,0xc. The vtbl-slot +
  * embedded-subobject runner. ---- */
 void far Ord5RunA(void far *obj, WORD w2, WORD m1, WORD m2)
 {
     Chk1(0);                              /* 0x01ba */
     /* 0x01c1-0x01e1: push m2,m1, dword obj->0x18, obj->0x16/0x14;
      * lcall (ord21); add sp,0xc */
     if (*(BYTE far *)((char far *)obj + 0x2c))   /* 0x01e5 */
     {                                     /* 0x01ec-0x0207 */
         /* push m2,m1,(WORD)obj+0x24,w2,m2,m1; lcall; add sp,0xc */
     }
 }

 /* ---- fn [0x020e,0x026b) 93B 1E fx 3 (FUN_1020_020e) - the
  * two-phase runner (B, the +0x9 variant): same shape with
  * es:[bx+4] dword / es:[bx+2],[bx] pushes and the es:[bx+8] flag
  * gating the this+9 subobject call. ---- */
 void far Ord5RunB(void far *obj, WORD w2, WORD m1, WORD m2)
 {
     Chk1(0);                              /* 0x0218 */
     /* 0x021f-0x023c: push m2,m1, dword obj->4, obj->2, obj->0;
      * lcall; add sp,0xc */
     if (*(BYTE far *)((char far *)obj + 8))      /* 0x0242 */
         ;                                 /* 0x024f this+9 push run */
 }

 /* ---- fn [0x026b,0x03da) 367B fx10 of1 (0f 84 je @0x2cb) ----
  * fn [0x03da,0x0434) 90B fx 1 ---- fn [0x0434,0x0583) 335B fx11
  * of1 (0f 84 je @0x494) ---- fn [0x0583,0x05c4) 65B fx 2 ----
  * fn [0x05c4,0x0613) 79B fx 1 ---- fn [0x0613,0x062a) 23B fx 1 ----
  * fn [0x062a,0x0779) 335B fx 6 ---- fn [0x0779,0x07bc) 67B fx 1
  * (FUN_1020_0779) ---- fn [0x07bc,0x07f0) 52B (FUN_1020_07bc) ----
  * fn [0x07f0,0x083c) 76B ---- fn [0x083c,0x08ae) 114B
  * (FUN_1020_083c) ---- fn [0x08ae,0x08e4) 54B (FUN_1020_08ae) ----
  * fn [0x08e4,0x0916) 50B (FUN_1020_08e4) ---- fn [0x0916,0x094c)
  * 54B ---- fn [0x094c,0x098d) 65B fx 2 ---- fn [0x098d,0x09d3) 70B
  * fx 2 ---- fn [0x09d3,0x09f2) 31B ---- fn [0x09f2,0x0a11) 31B ----
  * fn [0x0a11,0x0a32) 33B ---- fn [0x0a32,0x0a51) 31B ----
  * fn [0x0a51,0x0a75) 36B ---- fn [0x0a75,0x0a99) 36B ----
  * fn [0x0a99,0x0b01) 104B ---- fn [0x0b01,0x0b71) 112B ----
  * fn [0x0b71,0x0bf6) 133B fx 3 ---- fn [0x0bf6,0x0c15) 31B ----
  * fn [0x0c15,0x0c86) 113B fx 5 (FUN_1020_0c15) ----
  * fn [0x0c86,0x0ca3) 29B (FUN_1020_0c86): the mid band. ---- */

 /* ---- fn [0x0ca3,0x0eb7) 532B 1E fx 7 of5 (je @0xdac/0xdbf/0xdf4,
  * jg @0xea2, jne @0xeaa) (FUN_1020_0ca3) - the tick engine
  * (phase-level Scan render, roll-6 OH02EA law; linear decode clean
  * to 0x0eb7). ---- */

 /* ---- fn [0x0eb7,0x10b0) 505B 1E fx 7 of5 (je @0xecf/0xf25/0xf44,
  * jne @0xf59/0x103b) (FUN_1020_0eb7) - the tick engine twin
  * (phase-level Scan render). ---- */

 /* ---- fn [0x10b0,0x10c9) 25B fx 1 (FUN_1020_10b0) ----
  * fn [0x10c9,0x128c) 451B fx 7 of3 (jl @0x10f9, jge @0x1100,
  * jl @0x1211) (FUN_1020_10c9) - the sorter (phase-level Scan).
  * ---- fn [0x128c,0x1321) 149B fx 4 (FUN_1020_128c) ----
  * fn [0x1321,0x13c3) 162B fx 4 (FUN_1020_1321) ----
  * fn [0x13c3,0x13f3) 48B (FUN_1020_13c3) ----
  * fn [0x13f3,0x1412) 31B (FUN_1020_13f3) ----
  * fn [0x1412,0x144c) 58B (FUN_1020_1412): the mid band. ---- */

 /* ---- fn [0x195a,0x1a48) 238B fx11 of1 (0f 85 jne @0x1975) ----
  * fn [0x1a48,0x1b03) 187B fx 2 ---- fn [0x1b03,0x1b35) 50B ----
  * fn [0x1b35,0x1b72) 61B ---- fn [0x1b72,0x1bd3) 97B SIB pair ----
  * fn [0x1bd3,0x1c34) 97B SIB pair ---- fn [0x1c34,0x1c7f) 75B SIB
  * pair ---- fn [0x1c7f,0x1cca) 75B SIB pair ----
  * fn [0x1cca,0x1cf8) 46B ---- fn [0x1cf8,0x1d33) 59B ----
  * fn [0x1d33,0x1d62) 47B ---- fn [0x1d62,0x1d8d) 43B ----
  * fn [0x1d8d,0x1dc1) 52B ---- fn [0x1dc1,0x1dec) 43B ----
  * fn [0x1dec,0x1e0b) 31B ---- fn [0x1e11,0x1e2d) 28B ----
  * fn [0x1e33,0x1e4f) 28B ---- fn [0x1e55,0x1e83) 46B ----
  * fn [0x1e93,0x1eb3) 32B ---- fn [0x1ebb,0x1ed7) 28B ----
  * fn [0x1edd,0x1ef5) 24B ---- fn [0x1ef5,0x1f10) 27B: the sibling
  * run (census SIB/6-B-shared-cell law). ---- */

 /* ---- fn [0x1f10,0x201e) 270B fx 6 (FUN_1020_1f10) ----
  * fn [0x201e,0x206c) 78B fx 3 (FUN_1020_201e) ----
  * fn [0x206c,0x20ba) 78B (FUN_1020_206c) ----
  * fn [0x20ba,0x211d) 99B ---- fn [0x211d,0x217f) 98B
  * (FUN_1020_211d) ---- fn [0x217f,0x21e9) 106B (FUN_1020_217f) ----
  * fn [0x21e9,0x2271) 136B (FUN_1020_21e9) ---- */

 /* ---- fn [0x2271,0x22a4) 51B 1E fx 2 - the dtor relay: chk(0);
  * if dword es:[bx+0x14] (bx = [bp+6]): push es:[bx+0x16],[bx+0x14];
  * lcall (ord21-class); add sp,4. The +0x14 handle relay. ---- */
 void far Ord5Relay(void far *obj)
 {
     Chk1(0);                              /* 0x227b */
     if (*(LONG far *)((char far *)obj + 0x14) != 0L)  /* 0x2285 */
     {                                     /* 0x2290-0x229d */
         /* push obj->0x16, obj->0x14; lcall; add sp,4 */
     }
 }

 /* ---- fn [0x22aa,0x22e7) 61B (FUN_1020_22aa) ----
  * fn [0x22e7,0x2542) 603B fx19 of1 (0f 84 je @0x23d7)
  * (FUN_1020_22e7) - the scene-build monster (phase-level Scan
  * render; 19 fx). ---- fn [0x2542,0x2586) 68B ----
  * fn [0x2586,0x260f) 137B fx 4 ---- fn [0x260f,0x2653) 68B fx 2 ----
  * fn [0x2653,0x275b) 264B fx 6 of1 (0f 84 je @0x266e) ----
  * fn [0x275b,0x279c) 65B fx 2 ---- fn [0x279c,0x27df) 67B fx 2 ----
  * fn [0x27df,0x2818) 57B fx 2 ---- fn [0x2818,0x284f) 55B fx 2 ----
  * fn [0x2855,0x28ad) 88B ---- fn [0x28ad,0x28cb) 30B ----
  * fn [0x28cb,0x291d) 82B ---- fn [0x291d,0x2939) 28B ----
  * fn [0x2939,0x297d) 68B ---- fn [0x2987,0x29bb) 52B ----
  * fn [0x29c1,0x29ef) 46B ---- fn [0x29f5,0x2a27) 50B ----
  * fn [0x2a27,0x2a57) 48B ---- fn [0x2a5d,0x2acd) 112B fx 3: the
  * case-body band (the dispatcher's targets). ---- */

 /* ---- fn [0x2acd,0x346c) 2463B 1E fx 7 of4 (jg @0x3445/0x344d,
  * jl @0x3456/0x345f) - THE SEGMENT GIANT (2463 B; phase-level Scan
  * render, roll-6 OH02EA law; linear decode clean to 0x346c; the
  * four long-jcc exit ladder at the tail). ---- */

 /* ---- fn [0x346c,0x3561) 245B fx 5 of1 (0f 8f jg @0x3546) ---- */

 /* ---- fn [0x3561,0x35d0) walk [0x3561,0x35d6) 117B TRUE 1E fx 3
  * ARTIFACT (f8 00 7f ca jg-operand swallow; run [0x35d0,0x35d6) =
  * epilogue 5e 8d 66 fe 1f 5d 4d cb =ord2@0x0037). The X-march:
  * chk(8); si = [bp+6] (<=0 -> 0xa); rect = dword[0x1014]/word[0x1018]
  * ([bp-0xa..-6], the DGROUP state rect); loop: [bp-8] -= si;
  * [bp-4] = [bp-8] + si; push ss,&rect x2 + dword [0x6316/0x6318]
  * (the window-handle cell); lcall; lcall; or al -> break. THE
  * wipe-left march. ---- */
 void far Ord5WipeX(WORD step)
 {
     WORD rect[4];
     Chk1(8);                              /* 0x356b mov ax,8 */
     if (step <= 0)                        /* 0x358f or si */
         step = 0xa;                       /* 0x3593 mov si,0xa */
     rect[0] = *(WORD *)0x1014;            /* 0x3577 */
     rect[1] = *(WORD *)0x1016;            /* 0x357d */
     rect[2] = *(WORD *)0x1018;            /* 0x3583 */
     rect[3] = *(WORD *)0x101a;            /* 0x3589 */
     while (rect[1] > 0) {                 /* 0x35c8 cmp / jg 0x3598 */
         rect[1] -= step;                  /* 0x3598 sub [bp-8],si */
         rect[3] = rect[1] + step;         /* 0x359b/0x359e/0x35a0 */
         /* 0x35a3-0x35c2: push ss,&rect x2, [0x6318],[0x6316];
          * lcall; add sp,0xc; lcall; or al; je loop */
         break;                            /* 0x35c6 jmp 0x35ce */
     }
 }

 /* ---- fn [0x35d6,0x364c) 118B fx 3 ---- */

 /* ---- fn [0x364c,0x373d) 241B fx 4 ---- fn [0x373d,0x382d) 240B
  * fx 4 ---- fn [0x382d,0x391d) 240B fx 4 ---- fn [0x391d,0x3a0e)
  * 241B fx 4: THE 241-B LITERAL QUARTET (one case each of the
  * dispatcher; NO cross-branch factoring - the RP0667 law). ----
  * fn [0x3a0e,0x3a96) 136B fx 3 ---- fn [0x3a96,0x3b1f) 137B fx 3:
  * the case bodies. ---- */

 /* ---- fn [0x3b1f,0x3b4b) walk [0x3b1f,0x3ba7) 136B TRUE 1E fx 1
  * ARTIFACT (46 fa a1 ca 10 mov-moffs swallow; run [0x3b4b,0x3ba7)
  * 92B continuation). The Y-march twin of 0x3561 over the
  * [0x10c4..0x10d2] 8-word state rect ([bp-0xa..-0xc]). ---- */
 void far Ord5WipeY(WORD step)
 {
     WORD rect[8];
     Chk1(0x10);                           /* 0x3b29 mov ax,0x10 */
     if (step <= 0)                        /* 0x3b65 or si */
         step = 0xa;                       /* 0x3b69 mov si,0xa */
     rect[0] = *(WORD *)0x10c4;            /* 0x3b35 */
     rect[1] = *(WORD *)0x10c6;            /* 0x3b3b */
     rect[2] = *(WORD *)0x10c8;            /* 0x3b41 */
     rect[3] = *(WORD *)0x10ca;            /* 0x3b47 */
     rect[4] = *(WORD *)0x10cc;            /* 0x3b4d */
     rect[5] = *(WORD *)0x10ce;            /* 0x3b53 */
     rect[6] = *(WORD *)0x10d0;            /* 0x3b59 */
     rect[7] = *(WORD *)0x10d2;            /* 0x3b5f */
     while (rect[4] > 0) {                 /* 0x3b99 cmp / jg 0x3b6e */
         rect[2] += step;                  /* 0x3b6e add [bp-6],si */
         rect[4] -= step;                  /* 0x3b71 sub [bp-0x12],si */
         /* 0x3b74-0x3b93: push ss,&[bp-0x12],&[bp-0xa],
          * [0x6318],[0x6316]; lcall; add sp,0xc; lcall; or al */
         break;
     }
 }

 /* ---- fn [0x3ba7,0x3c30) 137B fx 3 ---- */

 /* ---- fn [0x3c30,0x3d2f) 255B 1E fx 3 of1 (0f 87 ja @0x3c54) - THE
  * 13-CASE cs-JUMP-TABLE DISPATCHER: chk(8); si=[bp+8], di=[bp+0xa];
  * push cs; call 0x10b0; bx = [bp+6]; if bx > 0xc -> 0x3cef; bx +=
  * bx; jmp word ptr cs:[bx+0x3d2f] (the run [0x3d2f,0x3d49) 26B IS
  * the 13-word table - zero fx, cs-relative). Cases -> 0x2a5d,
  * 0x2acd, 0x346c, 0x3561, 0x35d6, 0x364c, 0x373d, 0x382d, 0x391d,
  * 0x3a0e, 0x3a96, 0x3b1f, 0x3ba7 (each: push di,si; push cs; call;
  * add sp,4; jmp 0x3cef). Epilogue: rect = [0x10e4..0x10ea]; push
  * ss,&rect x2 + [0x6318],[0x6316]; lcall; lcall; retf. ---- */
 void far Ord5Dispatch(WORD which, WORD w2, WORD m1, WORD m2)
 {
     WORD rect[4];
     Chk1(8);                              /* 0x3c3a mov ax,8 */
     Ord1Crt0();                           /* 0x3c4b call 0x10b0 */
     if (which > 0xc)                      /* 0x3c51 cmp bx,0xc */
         goto done;                        /* 0x3c54 ja 0x3cef */
     switch (which) {                      /* 0x3c5a jmp cs:[+0x3d2f] */
     case 0:  Ord5Relay((void *)0); break; /* 0x3c62 call 0x2a5d */
     case 1:  /* 0x3c6e call 0x2acd (the giant) */ break;
     case 2:  /* 0x3c79 call 0x346c */ break;
     case 3:  Ord5WipeX(0); break;         /* 0x3c84 call 0x3561 */
     case 4:  /* 0x3c8f call 0x35d6 */ break;
     case 5:  /* 0x3c9a call 0x364c */ break;
     case 6:  /* 0x3ca5 call 0x373d */ break;
     case 7:  /* 0x3cb0 call 0x382d */ break;
     case 8:  /* 0x3cbb call 0x391d */ break;
     case 9:  /* 0x3cc6 call 0x3a0e */ break;
     case 10: /* 0x3cd1 call 0x3a96 */ break;
     case 11: Ord5WipeY(0); break;         /* 0x3cdc call 0x3b1f */
     case 12: /* 0x3ce7 call 0x3ba7 */ break;
     }
 done:
     rect[0] = *(WORD *)0x10e4;            /* 0x3cef the exit rect */
     rect[1] = *(WORD *)0x10e6;
     rect[2] = *(WORD *)0x10e8;
     rect[3] = *(WORD *)0x10ea;
     /* 0x3d07-0x3d25: push ss,&rect x2, [0x6318],[0x6316]; lcall;
      * add sp,0xc; lcall; retf */
 }

 /*
  * CENSUS RUN TABLE (unspanned gaps; md5 census7):
  * run [0x0113,0x013b)  40B fx  0 md5 089c425f
  * run [0x01aa,0x01b0)   6B fx  0 md5 34d78629 =ord4@0x11f1
  * run [0x144c,0x195a) 1294B fx 14 md5 2a2adcab
  * run [0x1e0b,0x1e11)   6B fx  0 md5 3b95878d =ord2@0x04c6
  * run [0x1e2d,0x1e33)   6B fx  0 md5 3b95878d =ord2@0x04c6
  * run [0x1e4f,0x1e55)   6B fx  0 md5 3b95878d =ord2@0x04c6
  * run [0x1e83,0x1e93)  16B fx  0 md5 d146de18
  * run [0x1eb3,0x1ebb)   8B fx  0 md5 66dd3f71 =ord7@0x0eee
  * run [0x1ed7,0x1edd)   6B fx  0 md5 3b95878d =ord2@0x04c6
  * run [0x22a4,0x22aa)   6B fx  0 md5 34d78629 =ord4@0x11f1
  * run [0x284f,0x2855)   6B fx  0 md5 34d78629 =ord4@0x11f1
  * run [0x297d,0x2987)  10B fx  0 md5 f883c10b
  * run [0x29bb,0x29c1)   6B fx  0 md5 34d78629 =ord4@0x11f1
  * run [0x29ef,0x29f5)   6B fx  0 md5 34d78629 =ord4@0x11f1
  * run [0x2a57,0x2a5d)   6B fx  0 md5 34d78629 =ord4@0x11f1
  * run [0x35d0,0x35d6)   6B fx  0 md5 d963dd7e =ord2@0x0037  = fn0x3561
  *                                    ARTIFACT epilogue
  * run [0x3b4b,0x3ba7)  92B fx  2 md5 8ce09fd0  = fn0x3b1f ARTIFACT
  *                                    continuation
  * run [0x3d2f,0x3d49)  26B fx  0 md5 2fc956b8  = THE 13-WORD
  *                                    cs-JUMP TABLE (fn0x3c30)
  *
  * CHECKSUM fns 14137 + runs 1552 = 15689 / 15689   ledger 15689 OK
  * fixup-target histogram: ord1:115 ord11:6 ord17:3 ord19:4 ord20:4
  *   ord21:32 ord22:7 ord29:5 ord31:30 ord33:4 ord35:19 ord36:16
  *   ord37:15 ord38:12 ord4:1 ord8:1
  */
