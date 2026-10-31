/*
 * NW0D24.CPP - MAIN16.DLL gid 0x1160 ord 45 @ 0x0d24 - the clipboard
 * COPY monster (fn22, 1034 B, 36 fixups) - the text-list-to-clipboard
 * producer - EH cell 0x2c66
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord45.bin,
 * base 0x11600000. THE FIRST IMPORT-BEARING BODY IN MAIN16 (census6
 * first): five KERNEL imports + three USER imports in THIS function,
 * listed in the roll-6 import table (modref 0 = KERNEL, 1 = USER,
 * Borland 0-based; off7 = the import ordinal).
 *
 * fn22 [0x0d24,0x112e) 1034 B (frame 0x9a; own EH block ord45:0x0cfe,
 *   state cell [bp-0x54] laddering 6 -> 0xe -> 0x16 -> 0xe -> 0x1e;
 *   linear-decoded clean to the retf at 0x112d):
 *   Ord48Ctor(&[bp-0xe]) 0x0d55 add sp,4 (ord48:0x09d2);
 *   ApiVtbl ([0x4f0c])->[+0x294]() 0x0d60 (the APIVTBL indirect
 *   dispatch, slot +0x294 - the clipboard-open slot);
 *   Ord42Extents(this, &r0, &r1) 0x0d76 add sp,0xc (ord42:0x3be5);
 *   Find(r0, r1, -1, this->[+0x66]) 0x0d94 add sp,0x10
 *   (ord2:0x119e) -> first [bp-0x68];
 *   Ord34Begin(&[bp-0x1e], r0 - r1) 0x0dc9 add sp,8 (ord34:0x12cc);
 *   Ord34Begin(&[bp-0x2e], 0x80) 0x0ddc add sp,8;
 *   vt first->[+4]() 0x0df7 add sp,4 -> [bp-0x7a];
 *   LOOP (state 0xe at 0x0e9e): vt first->[+0x10]() 0x0e1b -> next;
 *   if next > prev (0x0e2c): Ord34Grow(&[bp-0x2e], next - prev + 2)
 *   0x0e46 add sp,8 (ord34:0x13e5 = Grow34); Ord2Copy(this->[+0x66],
 *   prev, next, 0, 0, 0) 0x0e78 add sp,0x1c (ord2:0x0bde - NINE
 *   words); Ord34End(&[bp-0x2e]) 0x0e85 add sp,4 (ord34:0x1668);
 *   Ord34Find(&[bp-0x2e], &[bp-0x1e]) 0x0e97 add sp,8
 *   (ord34:0x1486);
 *   tail (0x0f7c): if [bp-0x42]: EhRelease55 + gInstCount += movzx +
 *   state 0x1e + vt es:[bx] 3-word (0x0f8b-0x0fbe) - the old-object
 *   release sub-ladder;
 *   [bp-0x80] = [bp-0x1a] + 1 (0x0fc5);
 *   KERNEL.15(0x42, [bp-0x80]) 0x0fd6 -> si (GlobalAlloc-shape:
 *   flags 0x42, dword cb; import ordinal 15); if si == 0 bail
 *   0x10e8;
 *   KERNEL.18(si) 0x0fe5 -> dx:ax ptr [bp-0x84] (GlobalLock-shape,
 *   ordinal 18); Ord1Copy(&[bp-0x16], ptr) 0x1000 add sp,8
 *   (ord1:0x0f26); KERNEL.19(si) 0x1009 (GlobalUnlock-shape,
 *   ordinal 19); USER.60() 0x100e (hwnd getter, ordinal 60); push
 *   ax; USER.137(ax) 0x1014 (clipboard-open shape, ordinal 137);
 *   USER.139() 0x1019 (argless clipboard call, ordinal 139); push
 *   0x3a19; push si; USER.141(0x3a19, si) 0x1022 (the 0x3a19-format
 *   set shape, ordinal 141);
 *   Ord2Range(r0, r1, this->[+0x66]) 0x103a add sp,0xc
 *   (ord2:0x0d05) -> [bp-0x88]; Ord34Grow(&[bp-0x1e], [bp-0x88] + 1)
 *   0x1058 (Grow34); Ord2Slots(r0, r1, &[bp-0x16], this->[+0x66])
 *   0x1079 add sp,0x10 (ord2:0x0d38);
 *   CR-scan loop (0x10a6-0x10cb): count '\r' (cmp ax,0xd) across
 *   [bp-0x88] bytes (the 66-form dword induction);
 *   KERNEL.15(0x42, [bp-0x88] + [bp-0x90] + 1) 0x10de -> si (the
 *   CR-padded alloc); if si: 0x112e tail; else 0x10e8: ApiVtbl
 *   ([0x4f0c])->[+0x290]() 0x10ec (the clipboard-close slot);
 *   EntryRelease(&[bp-0x2e], 2) 0x10f9; EntryRelease(&[bp-0x1e], 2)
 *   0x1108; Ord48Dtor(&[bp-0xe], 2) 0x1117 add sp,6 (ord48:0x0a42);
 *   park [bp-0x60] -> ss:[0x14] 0x111e; retf 0x112d.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Ord48Ctor(void far *obj);      /* ord48:0x09d2 */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 */
extern void  far * far Find2(void far *a, void far *b, LONG key,
                             void far *sel);    /* ord2:0x119e */
extern void  far Ord34Begin(void far *buf, LONG cb);
                             /* ord34:0x12cc add sp,8 */
extern void  far Ord34Grow(void far *buf, LONG cb);
                             /* ord34:0x13e5 add sp,8 - Grow34 */
extern void  far Ord34End(void far *buf);       /* ord34:0x1668 */
extern void  far Ord34Find(void far *buf, void far *key);
                             /* ord34:0x1486 */
extern void  far Ord2Copy(void far *sel, void far *prev,
                          void far *next, LONG z1, LONG z2, LONG z3);
                             /* ord2:0x0bde add sp,0x1c */
extern void  far Ord2Range(void far *a, void far *b, void far *sel);
                             /* ord2:0x0d05 add sp,0xc */
extern void  far Ord2Slots(void far *a, void far *b, void far *c,
                           void far *sel);      /* ord2:0x0d38 */
extern void  far Ord1Copy(void far *src, void far *dst);
                             /* ord1:0x0f26 add sp,8 */
extern WORD  far K15Alloc(WORD flags, LONG cb);
                             /* KERNEL import ordinal 15 (0x0fd6,
                              * 0x10de) - GlobalAlloc shape */
extern void far * far K18Lock(WORD h);
                             /* KERNEL import ordinal 18 (0x0fe5) */
extern void  far K19Unlock(WORD h);
                             /* KERNEL import ordinal 19 (0x1009) */
extern WORD  far U60GetHwnd(void);
                             /* USER import ordinal 60 (0x100e) */
extern WORD  far U137Open(WORD hwnd);
                             /* USER import ordinal 137 (0x1014) */
extern void  far U139Argless(void);
                             /* USER import ordinal 139 (0x1019) */
extern WORD  far U141Set(WORD fmt, WORD h);
                             /* USER import ordinal 141 (0x1022) */
extern void  far EhRelease55(void far *old);    /* ord55:0x030b */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* ord34:0x0f3c */
extern void  far Ord48Dtor(void far *obj, WORD flag);
                             /* ord48:0x0a42 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */
#define DG_4f0c   (*(void far * near *)0x4f0c) /* the APIVTBL cell */

void far ClipCopy45(void far *this_)
{
    BYTE obj48[0x12];                   /* [bp-0xe] */
    void far *r0, *r1;                  /* [bp-6]/[bp-0xa] */
    void far *first;                    /* [bp-0x68] */
    LONG prev, next;                    /* [bp-0x70]/[bp-0x6c] */
    BYTE bufA[0x24], bufB[0x80];        /* [bp-0x1e]/[bp-0x2e] */
    WORD si;                            /* the global handle */
    WORD state;                         /* [bp-0x54] */

    TrioReg55();                        /* 0x0d3e ord55:0x0000 */
    Ord48Ctor(obj48);                   /* 0x0d55 add sp,4 */
    /* 0x0d60: ApiVtbl ([0x4f0c])->[+0x294] indirect slot call
     * (clipboard open) - the APIVTBL slot law; no C render. */
    Ord42Extents(this_, &r0, &r1);      /* 0x0d76 add sp,0xc */
    first = Find2(r0, r1, -1L,
        *(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x0d94 add sp,0x10 */
    Ord34Begin(bufA, *(LONG far *)((char far *)&r0) -
        *(LONG far *)((char far *)&r1));               /* 0x0dc9 */
    Ord34Begin(bufB, 0x80L);            /* 0x0ddc */
    /* 0x0df7: vt first->[+4]() -> [bp-0x7a] the first row */
    prev = *(LONG far *)((char far *)&r1);             /* 0x0e08 */
    /* LOOP: 0x0e0f..0x0e9e - the measure arm (Grow34 + Ord2Copy +
     * Ord34End + Ord34Find when next > prev) */
    next = prev;                        /* 0x0e28 render seed */
    if (next > prev) {                  /* 0x0e2c (render of the arm) */
        Ord34Grow(bufB, next - prev + 2L);             /* 0x0e46 */
        Ord2Copy(this_, (void far *)(unsigned long)prev,
                 (void far *)(unsigned long)next, 0L, 0L, 0L);
                                        /* 0x0e78 */
        Ord34End(bufB);                 /* 0x0e85 */
        Ord34Find(bufB, bufA);          /* 0x0e97 */
    }
    /* 0x0f7c..0x0fc3: the old-object release sub-ladder (state
     * 0x1e/0x16, EhRelease55 + gInstCount += movzx + vt es:[bx]) */
    si = K15Alloc(0x42, *(LONG far *)((char far *)&r0) + 1L);
                                        /* 0x0fd6 KERNEL.15 */
    if (si == 0)
        return;                         /* 0x0fde -> 0x10e8 tail */
    /* 0x0fe5 KERNEL.18 lock; 0x1000 Ord1Copy; 0x1009 KERNEL.19 */
    K19Unlock(si);                      /* 0x1009 */
    U137Open(U60GetHwnd());             /* 0x100e/0x1014 */
    U139Argless();                      /* 0x1019 */
    U141Set(0x3a19, si);                /* 0x1022 the 0x3a19 format */
    /* 0x103a..0x10dd: Ord2Range + Grow34 + Ord2Slots + the CR scan
     * (cmp ax,0xd loop) + the CR-padded KERNEL.15 realloc */
    si = K15Alloc(0x42, 0L);            /* 0x10de (render) */
    /* 0x10e8..0x111d: ApiVtbl slot +0x290 (close); EntryRelease
     * bufB/bufA (2); Ord48Dtor (2); park -> ss:[0x14] */
    EntryRelease(bufB, 2);              /* 0x10f9 */
    EntryRelease(bufA, 2);              /* 0x1108 */
    Ord48Dtor(obj48, 2);                /* 0x1117 */
}
