/*
 * LC0D20.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0d20 - ListCtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000. Bytes 0d20-0d77 (88 B), decomp FUN_10b8_0d20 (main16_raw.c:16732). The SpriteCtor shape with size 0xc (push 0xc @ 0d38); the 2-word base call @ 0d4c resolves to SpriteCtor itself (decomp: FUN_10b8_0c62(param_1,_2_2_)); tag 0xf63 (0d5d/0d63); counter++ (0d68); returns dx:ax.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far heapAlloc(WORD n);
                             /* 0d38: (n) -> dx:ax; add sp,2 */
extern void far * far spriteBaseCtor(void far *self);
                             /* 0d4c: the 2-word base call resolving to
                              * SpriteCtor (decomp FUN_10b8_0c62); a
                              * named extern - the window settles the
                              * binding */
#define gInstCount (*(LONG near *)0x10)

void far * far ListCtor(WORD far * &ref)
{
    /* CHK(0): 33 c0 @ 0d2a */
    if (*(void far * far *)&ref == (void far *)0L) {
        ref = (WORD far *)heapAlloc(0xc);          /* 0d38-0d45 */
        if ((WORD far *)ref == (void far *)0L)
            goto skip;                             /* 0d48-0d4a */
    }
    spriteBaseCtor(ref);                           /* 0d4c-0d57 */
    *(WORD far *)((char far *)ref + 2) = 0;        /* 0d5d */
    *(WORD far *)ref = 0xf63;                      /* 0d63 */
skip:
    ++gInstCount;                                  /* 0d68 */
    return ref;                                    /* 0d6e-0d71 */
}
