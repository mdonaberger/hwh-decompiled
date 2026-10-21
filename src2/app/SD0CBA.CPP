/*
 * SD0CBA.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0cba - SpriteDtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 draft (author roll 2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000. Bytes 0cba-0d12 (102 B), decomp FUN_10b8_0cba (main16_raw.c:16704). flags -> si (0ccc); counter-- FIRST (0ccf); null test (0cd5); tag stores method-first (0cdf/0ce5); the 3-word release (0, seg, off) (0cea-0cf7, add sp,6 - the PSD1706 3-arg release shape); flags&1 -> the 2-word free (0d00-0d0b, add sp,4).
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
                             /* 0d00: (off, seg); add sp,4 */
extern void far objRelease3(WORD off, WORD seg, WORD flag);
                             /* 0cea: (off, seg, 0); add sp,6 - the
                              * PSD1706 3-arg release shape */
#define gInstCount (*(LONG near *)0x10)

void far SpriteDtor(WORD far *ref, WORD flags)
{
    register WORD si;
    /* CHK(0): 33 c0 @ 0cc4 */
    si = flags;                                    /* 0ccc */
    --gInstCount;                                  /* 0ccf */
    if (ref == (void far *)0L)                     /* 0cd5 */
        return;
    *(WORD far *)((char far *)ref + 2) = 0;        /* 0cdf */
    *(WORD far *)ref = 0xd1b;                      /* 0ce5 */
    objRelease3(FP_OFF(ref), FP_SEG(ref), 0);      /* 0cea-0cf7 */
    if (si & 1)                                    /* 0cfa */
        heapFree(ref);                             /* 0d00-0d0b */
}
