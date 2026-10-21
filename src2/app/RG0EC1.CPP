/*
 * RG0EC1.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0ec1 - RefArrayGetWord
 * RG0F0E.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0f0e - RefArrayGetWord2
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * RG0EC1 bytes 0ec1-0f0d (77 B), decomp FUN_10b8_0ec1
 * (main16_raw.c:16788). The GUARDED form of the fetch family: the
 * count test (0ed2-0ede: les bx,[bp+6]; mov eax,es:[bx+4];
 * cmp eax,[bp+0xa]; ja ok) - count <= idx -> the assert (ds:0x1d34,
 * 0ee0-0ee9) AND A 0:0 RETURN (xor dx,dx; xor ax,ax @ 0eec-0eee, retf
 * @ 0ef3 - unlike FetchAt, which falls through). The ok path: data =
 * *(far far *)(list+8) (les bx,[bp+6]; les bx,es:[bx+8] @ 0ef4-0ef7);
 * the 4-byte stride is taken on the INDEX WORD (mov ax,[bp+0xa];
 * shl ax,2; add bx,ax @ 0efb-0f01) and the entry is DEREF'D as a far
 * VALUE: dx = es:[bx+2], ax = es:[bx] (0f03-0f07) - the far ptr stored
 * in the slot is RETURNED (dx:ax).
 *
 * RG0F0E bytes 0f0e-0f5a (77 B in-span; the walk reserves [0f0e,0f6b)
 * = 93 B - the tail 0f5b-0f6a holds the next function's prologue
 * slack; decomp FUN_10b8_0f0e main16_raw.c:16811): byte-identical
 * shape, msg 0x1d4f (0f2e-0f36).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern char far arrayBadIdxMsg[];   /* s_Bad_index_for_RefArrayBase_11c0_1d34 */
extern char far arrayBadIdxMsg2[];  /* s_Bad_index_for_RefArrayBase_11c0_1d4f */
extern void far arrayAssert(char far *msg);
                             /* 0ee4/0f31: (ds,off); add sp,4 */

void far * far RefArrayGetWord(void far *list, LONG idx)
{
    /* CHK(0): 33 c0 @ 0ecb */
    if (*(unsigned long far *)((char far *)list + 4) <= (unsigned long)idx) {
        arrayAssert(arrayBadIdxMsg);               /* 0ee0-0ee9 */
        return (void far *)0L;                     /* 0eec-0eee */
    }
    {
        WORD far *data;
        data = *(WORD far * far *)((char far *)list + 8);
                             /* 0ef4-0ef7: the double les */
        return *(void far * far *)((char far *)data + ((WORD)idx << 2));
                             /* 0efb-0f07: shl ax,2; add bx,ax;
                              * dx = es:[bx+2]; ax = es:[bx] */
    }
}
