/*
 * LD0D78.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0d78 - ListDtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000. Bytes 0d78-0de3 (108 B), decomp FUN_10b8_0d78 (main16_raw.c:16759). The SpriteDtor shape PLUS the data-array free BEFORE the release: les bx,[bp+6]; push es:[bx+0xa]; push es:[bx+8]; lcall (0d9a-0db8 - the list->[8]/[0xa] pair); then the 3-word release (0dbb-0dc8); then the flags&1 free (0dd1-0ddc).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

/* BCC-side shim (closer-compile boot-4): the drafts were host-parsed
 * with a gcc far/MK_FP shim, but BCC has no builtins for these names
 * without DOS.H, which the ACTR10D0 shape deliberately omits. These
 * are Borland DOS.H's own macro spellings. */
#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far heapFree(void far *p);
                             /* 0da8/0dd1: (off, seg); add sp,4 */
extern void far objRelease3(WORD off, WORD seg, WORD flag);
                             /* 0dbb: (off, seg, 0); add sp,6 */
#define gInstCount (*(LONG near *)0x10)

void far ListDtor(WORD far *ref, WORD flags)
{
    register WORD si;
    /* CHK(0): 33 c0 @ 0d82 */
    si = flags;                                    /* 0d8a */
    --gInstCount;                                  /* 0d8d */
    if (ref == (void far *)0L)                     /* 0d93 */
        return;
    *(WORD far *)((char far *)ref + 2) = 0;        /* 0d9d */
    *(WORD far *)ref = 0xf63;                      /* 0da3 */
    heapFree(*(void far * far *)((char far *)ref + 8));
                             /* 0da8-0db8: the [8]/[0xa] pair */
    objRelease3(FP_OFF(ref), FP_SEG(ref), 0);      /* 0dbb-0dc8 */
    if (si & 1)                                    /* 0dcb */
        heapFree(ref);                             /* 0dd1-0ddc */
}
