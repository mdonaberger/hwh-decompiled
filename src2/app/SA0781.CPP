/*
 * SA0781.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0781 - ?AssertStub
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0781-07a4 (36 B). No args (zero-locals form: `33 c0` +
 * chkstk 0x078b-0x0791). Body: arrayAssert(ds:0x1c9e) - push ds
 * (0x0792) + push 0x1c9e (0x0793, a DGROUP static's offset - the far
 * arg whose segment is ds, the DRAFT-10b8 finding-3 class) + lcall
 * (0x0796) + add sp,4. The assert message cell 0x1c9e differs from
 * the fetch pair's (0x1cd4/0x1d0b) - a third DGROUP string.
 *
 * FLAG: the tail loads `mov ax,<DGROUP masked>` (0x079e) before
 * pop ds/pop bp/dec bp/retf - an ax value no ANSI statement produces
 * (the register-trace cell family, RF0575's findItemTrace FLAG); the
 * render omits it, a NAMED divergence for the window.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern char far arrayMsg1c9e[];
                             /* the ds:0x1c9e DGROUP message cell */
extern void far arrayAssert(char far *msg);
                             /* the RF0AD0/RF0C20 assert family */

void far AssertStub0781(void)
{
    /* CHK(0): xor ax,ax @ 0x078b (zero-locals form) */
    arrayAssert(arrayMsg1c9e);                 /* 0x0792-0x079b */
    /* FLAG: mov ax,<DGROUP> @ 0x079e not rendered (see header) */
}
