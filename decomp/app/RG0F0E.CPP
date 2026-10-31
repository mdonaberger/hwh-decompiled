/*
 * RG0F0E.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0f0e - RefArrayGetWord2
 * RG0F0E.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0f0e - RefArrayGetWord2
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * RG0F0E bytes 0f0e-0f5a (77 B in-span; the census walk reserves
 * [0f0e,0f6b) = 93 B - the tail holds the next prologue slack), decomp
 * FUN_10b8_0f0e (main16_raw.c:16811). The GUARDED form of the fetch family: the
 * shape is byte-identical to RefArrayGetWord (RG0EC1): the count test
 * (0f1f-0f2b), the assert (ds:0x1d4f, 0f2d-0f36) AND A 0:0 RETURN
 * (0f39-0f3d, retf @ 0f40), the double-les data load (0f41-0f44), the
 * index-word stride (0f48-0f4e), and the far-VALUE deref return
 * (0f50-0f54).
 *
 * RG0F0E bytes 0f0e-0f5a (77 B in-span; the walk reserves [0f0e,0f6b)
 * = 93 B - the tail 0f5b-0f6a holds the next function's prologue
 * slack; decomp FUN_10b8_0f0e main16_raw.c:16811): byte-identical
 * shape, msg 0x1d4f (0f2e-0f36).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern char far arrayBadIdxMsg2[];  /* s_Bad_index_for_RefArrayBase_11c0_1d4f */
extern void far arrayAssert(char far *msg);
                             /* 0ee4/0f31: (ds,off); add sp,4 */

void far * far RefArrayGetWord2(void far *list, LONG idx)
{
    /* CHK(0): 33 c0 @ 0f18 */
    if (*(unsigned long far *)((char far *)list + 4) <= (unsigned long)idx) {
        arrayAssert(arrayBadIdxMsg2);              /* 0f2d-0f36 */
        return (void far *)0L;                     /* 0f39-0f3b */
    }
    {
        WORD far *data;
        data = *(WORD far * far *)((char far *)list + 8);
                             /* 0f41-0f44: the double les */
        return *(void far * far *)((char far *)data + ((WORD)idx << 2));
                             /* 0f48-0f54: shl ax,2; add bx,ax;
                              * dx = es:[bx+2]; ax = es:[bx] */
    }
}
