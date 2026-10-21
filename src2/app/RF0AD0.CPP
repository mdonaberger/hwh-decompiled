/*
 * RF0AD0.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0ad0 - RefArrayFetchAt16
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin, capstone CS_MODE_16, base 0x10b80000.
 *
 * Bytes 0ad0-0b11 (66 B), the decomp FUN_10b8_0ad0 (main16_raw.c:16637):
 * the 16-byte-element twin of RefArrayFetchAt (RF0C20) - identical
 * shape, msg 0x1cd4 (0aef-0af8), stride 16 (`shl bx,4` @ 0b09, added to
 * the offset word `add ax,bx` @ 0b0c), dx:ax = data + idx*16. Returns
 * the POINTER. The decomp's int return is the (dx:ax) pair view; the
 * far-ptr return is the render (the callers deref the result as a far
 * ptr - see RefArrayFindItem 05e2).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern char far arrayRangeMsg16[];  /* s_Index_out_of_range.._11c0_1cd4 */
extern void far arrayAssert(char far *msg);
                             /* 0af3: (ds,off); add sp,4 */

void far * far RefArrayFetchAt16(void far *list, LONG idx)
{
    /* CHK(0): 33 c0 @ 0ada */
    if (*(unsigned long far *)((char far *)list + 4) <= (unsigned long)idx)
        arrayAssert(arrayRangeMsg16);              /* 0aef-0af8 */
    {
        WORD far *data;
        data = *(WORD far * far *)((char far *)list + 8);
                             /* 0afb-0b02 */
        return (void far *)((char far *)data + ((WORD)idx << 4));
                             /* 0b06-0b0c: shl bx,4; add ax,bx */
    }
}
