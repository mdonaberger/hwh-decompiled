/*
 * EN0B12.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0b12 - ?Noop0b12
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0b12-0b26 (21 B). The empty body (census slot 16): DGROUP
 * head, zero-locals CHK(0) - xor ax,ax 0x0b1c, chkstk lcall 0x0b1e,
 * pop ds/pop bp/dec bp/retf 0x0b23-0x0b26. The EN08EA twin.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far Noop0b12(void)
{
    /* CHK(0): xor ax,ax @ 0x0b1c; retf 0x0b26 - the empty body */
}
