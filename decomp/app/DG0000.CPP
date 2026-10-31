/*
 * DG0000.CPP - HH16.EXE gid 0x1028 ord 6 - the MMSYSTEM band
 * (the 5-case MCI dispatcher; 248 B, the roll's smallest segment)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * hh16-p1-roll1 (2026-10-21). Byte evidence: census7 (class-1E head
 * law + EXE DGROUP law in DA0000). NE file off 0x13000, 248 B,
 * segment md5 ad9e8e12, 11 fixups, 3 real imports (KERNEL:118,
 * GDI:36, KERNEL:116 - all 0x0103); ledger-143 len 248 == CHECKSUM
 * fns 232 + runs 16. Both decomp FUN defs (0x006d, 0x00b9) land on
 * walk starts (defs-not-on-prologue: none).
 *
 * UNLOCK twin: ord 6 NOT in the 16 byte-identical / 4 re-laid sets
 * (twin_pct 92.16).
 *
 * CENSUS SPAN TABLE (census7, walk-as-measured):
 */
 typedef unsigned char  BYTE;
 typedef unsigned short WORD;
 typedef unsigned long  LONG;

 extern void  far Chk1(WORD cb);          /* ord1 CRT -N stack check */
 extern void  far Ord1Crt0(void);         /* ord1 masked-lcall site */

 /* ---- fn [0x0000,0x003d) 61B 1E fx 4 - the MCI-opener: chk(0); if
  * ![0x11d8]: push ds:0x11da (the device-name string); lcall
  * (KERNEL:116-class); [0x11d8] = ax (the device-id singleton);
  * lcall; push ax; push [0x11d8]; push [bp+6]; push 0L; lcall
  * (KERNEL:118-class). The mciSendString-opener shape. ---- */
 void far Ord6Open(WORD op)
 {
     Chk1(0);                              /* 0x000a xor ax,ax */
     if (*(WORD *)0x11d8 == 0) {           /* 0x0011 cmp [0x11d8] */
         /* 0x0018-0x0021: push ds:0x11da; lcall; [0x11d8] = ax */
     }
     /* 0x0024-0x0038: lcall; push ax; push [0x11d8]; push op; push
      * 0L; lcall KERNEL:118 */
 }

 /* ---- fn [0x003d,0x006d) 48B 1E fx 2 - the callback register:
  * chk(0); push [bp+8],[bp+6]; push ds:0x570e (the callback cell);
  * lcall (GDI:36-class); add sp,8; push 0; push cs; call 0x0000;
  * add sp,2. ---- */
 void far Ord6Register(WORD a, WORD b)
 {
     Chk1(0);                              /* 0x0047 */
     /* 0x004e-0x0066: push b,a,ds:0x570e; lcall GDI:36; add sp,8;
      * push 0; push cs; call 0x0000; add sp,2 */
 }

 /* ---- fn [0x006d,0x00af) 66B 1E fx 4 (FUN_1028_006d) - THE 5-CASE
  * MCI DISPATCHER: chk(0); bx = [bp+6]; if bx > 4 -> 0xab; bx += bx;
  * jmp word ptr cs:[bx+0xaf] (the run [0x00af,0x00b9) 10B IS the
  * 5-word table, zero fx, cs-relative). Case 0: push ds:0x570e;
  * lcall; add sp,4; case 1: lcall; case 3: lcall; case 4: lcall
  * (imports KERNEL:118/GDI:36/KERNEL:116 mixed per census); cases
  * 2 -> bare. 0xab: pop ds; retf. ---- */
 void far Ord6Mci(WORD which)
 {
     Chk1(0);                              /* 0x0077 */
     if (which > 4)                        /* 0x0081 cmp bx,4 */
         return;                           /* 0x0084 ja 0xab */
     switch (which) {                      /* 0x0088 jmp cs:[+0xaf] */
     case 0: /* 0x008d-0x0098: push ds:0x570e; lcall; add sp,4 */
         break;
     case 1: /* 0x009b: lcall */ break;
     case 2: /* 0x00a2: bare */ break;
     case 3: /* 0x00a4: lcall */ break;
     case 4: /* 0x00a9: bare */ break;
     }
 }

 /* ---- fn [0x00b9,0x00f2) 57B 1E fx 1 (FUN_1028_00b9) - the MCI
  * notify filter: chk(0); if ![0x11d8] return FALSE; if es:[bx+2]
  * (bx = [bp+6]) != [0x11d8] return FALSE; push cs; call 0x006d
  * with es:[bx+4]; add sp,2; return TRUE. ---- */
 WORD far Ord6Notify(void far *msg)
 {
     Chk1(0);                              /* 0x00c3 */
     if (*(WORD *)0x11d8 == 0)             /* 0x00ca cmp [0x11d8] */
         return 0;                         /* 0x00cf je 0xf2 */
     if (*(WORD far *)((char far *)msg + 2) != *(WORD *)0x11d8)
         return 0;                         /* 0x00d8 cmp / jne 0xf2 */
     Ord6Mci(*(WORD far *)((char far *)msg + 4));  /* 0x00e6 call 0x6d */
     return 1;                             /* 0x00ec mov al,1 */
 }

 /*
  * CENSUS RUN TABLE (unspanned gaps; md5 census7):
  * run [0x00af,0x00b9) 10B fx  0 md5 6050075f  = fn0x006d's 5-WORD
  *                                    cs-JUMP TABLE (cs-relative,
  *                                    zero fx)
  * run [0x00f2,0x00f8)  6B fx  0 md5 34d78629 =ord4@0x11f1 (the
  *                                    shared 6-B cell)
  *
  * CHECKSUM fns 232 + runs 16 = 248 / 248   ledger 248 OK
  * fixup-target histogram: ord1:5 ord23:3 IMPORT:3
  * modrefs: 0=COMMDLG 1=DDEML 2=GDI 3=KERNEL 4=MMSYSTEM 5=USER
  *   6=WIN87EM
  */
