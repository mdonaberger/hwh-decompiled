/*
 * SC0C62.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0c62 - SpriteCtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000. Bytes 0c62-0cb9 (88 B), decomp FUN_10b8_0c62 (main16_raw.c:16677). The ref param is a C++ REFERENCE to a far ptr (the ctor reads AND writes the caller arg slot: cmp dword [bp+6] @ 0c73, the alloc write-back @ 0c84-0c87); null -> alloc(8) (push 8; lcall; add sp,2); alloc 0:0 SKIPS the init (or ax,dx; je 0caa); the base init takes (off,seg) add sp,4; tag stores METHOD-FIRST (+2=0 @ 0c9f then +0=0xd1b @ 0ca5, the DRAFT-10d0 law); the DGROUP dword counter at ss:[0x10] increments (66 36 ff 06 10 00 @ 0caa); returns dx:ax = ref.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far heapAlloc(WORD n);
                             /* 0c7a: (n) -> dx:ax; add sp,2 */
extern void far spriteBaseInit(void far *self);
                             /* 0c8e: (off, seg); add sp,4 - the masked
                              * 2-word base call */

/* the DGROUP dword instance counter at ss:[0x10] (66 36 ff 06 10 00) -
 * a MAIN16-model ss:-prefixed near-abs cell; whether 4.52 emits the 36
 * prefix itself is a window check (FLAG) */
#define gInstCount (*(LONG near *)0x10)

void far * far SpriteCtor(WORD far * &ref)
{
    /* CHK(0): 33 c0 @ 0c6c */
    if (*(void far * far *)&ref == (void far *)0L) {
                             /* 0c73: cmp dword [bp+6],0 */
        ref = (WORD far *)heapAlloc(8);            /* 0c7a-0c87 */
        if ((WORD far *)ref == (void far *)0L)
            goto skip;                             /* 0c8a-0c8c */
    }
    spriteBaseInit(ref);                           /* 0c8e-0c99 */
    *(WORD far *)((char far *)ref + 2) = 0;        /* 0c9f: method first */
    *(WORD far *)ref = 0xd1b;                      /* 0ca5: tag second */
skip:
    ++gInstCount;                                  /* 0caa */
    return ref;                                    /* 0cb0-0cb3 dx:ax */
}
