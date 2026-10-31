/*
 * RF0C20.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0c20 - RefArrayFetchAt
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape: one function +
 * an extern surface declared to the shapes the bytes show, minimal
 * typedefs, no windows.h, -D_WINDOWS provenance. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000. This is the fetch the seg-27 TUs already extern (MAA17C7/
 * MCD1968 call it as (far list, LONG idx), add sp,8) - ABI kept.
 *
 * Bytes 0c20-0c61 (66 B), the decomp FUN_10b8_0c20 (main16_raw.c:16657):
 * count = *(ulong far *)((char far *)list + 4); if (count <= idx)
 * arrayAssert (the ds:0x1d0b message, 0c3f-0c48, falls THROUGH - no
 * return); then data = *(far far *)((char far *)list + 8)
 * (0c4b-0c52: les bx,[bp+6]; mov dx,es:[bx+0xa]; mov ax,es:[bx+8]);
 * the stride is 4 (shl bx,2 @ 0c59) added to the OFFSET word (add ax,bx
 * @ 0c5c); returns dx:ax = data + idx*4 (the POINTER, not a deref).
 * The 4-byte-element fetch; the 16-byte twin is RF0AD0.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

/* the DGROUP-resident assert messages: the target pushes ds then the
 * masked offset (`1e | 68 0b 1d` @ 0c3f-0c40) - a far arg whose seg is
 * ds = a DGROUP static's address. The offset is a fixup cell in our
 * link; the extern names the role. */
extern char far arrayRangeMsg4[];   /* s_Index_out_of_range.._11c0_1d0b */
extern void far arrayAssert(char far *msg);
                             /* 0c43: (ds,off) -> no return expected;
                              * add sp,4 */

void far * far RefArrayFetchAt(void far *list, LONG idx)
{
    /* CHK(0): 33 c0 @ 0c2a (0 locals) */
    if (*(unsigned long far *)((char far *)list + 4) <= (unsigned long)idx)
        arrayAssert(arrayRangeMsg4);               /* 0c3f-0c48 */
    {
        WORD far *data;
        data = *(WORD far * far *)((char far *)list + 8);
                             /* 0c4b-0c52: the dword at list+8 */
        return (void far *)((char far *)data + ((WORD)idx << 2));
                             /* 0c56-0c5c: mov bx,[bp+0xa]; shl bx,2;
                              * add ax,bx - the stride in the OFFSET
                              * register, dx:ax returned */
    }
}
