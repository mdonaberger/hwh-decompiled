/*
 * PD0B27.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0b27 - ?PtrListDtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0b27-0b92 (108 B). No EH. The 0x8cd-class dtor (the sibling
 * of DD0947's 0x8d9 and TT025C's 0x8e5). Args (5 words): node off
 * [bp+6], node seg [bp+8], flags [bp+0xa] (si @ 0x0b39). CHK(0)
 * 0x0b31-0x0b37. si pushed 0x0b38.
 *
 * Flow: counter -= 1 (66 36 ff 0e 10 00 @ 0x0b3c); if (node != 0)
 * (cmp dword @ 0x0b42, je -> 0x0b8e):
 *   stamp node->[2] = 0, node->[0] = 0x8cd (0x0b4c/0x0b52);
 *   ?EntryRelease(node->[8] (dword), es:[bx+0xa]/es:[bx+8] pushed
 *   0x0b5a/0x0b5e, lcall 0x0b62, add sp,4 - the held member's far
 *   VALUE as the only arg);
 *   holderCleanup(node, 0) (push 0 0x0b6a, node pair, lcall 0x0b72,
 *   add sp,6 - the MenuCleanup9-family (far, word) ABI);
 *   if (flags & 1) (test si,1 0x0b7a) farFree(node) (0x0b80-0x088b,
 *   add sp,4).
 * Epilogue: pop si; pop ds/pop bp/dec bp/retf (NO lea tail - the
 * plain pop-ds epilogue, unlike DD0947's).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far entryRelease(void far *p);
                             /* 0x0b62: (far) - the held member's
                              * release (?-name, target masked) */
extern void far holderCleanup(void far *node, WORD flag);
                             /* 0x0b72: (far, word); add sp,6 */
extern void far farFree(void far *p);
                             /* 0x0b86: (far); add sp,4 */
#define gInstCount (*(LONG near *)0x10)

void far PtrListDtor(WORD nodeOff, WORD nodeSeg, WORD flags)
{
    void far *node;
    register WORD si;
    /* CHK(0): xor ax,ax @ 0x0b31 (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);
    si = flags;

    gInstCount -= 1;                           /* 0x0b3c */
    if (node != (void far *)0L) {              /* 0x0b42 */
        *(WORD far *)((char far *)node + 2) = 0;   /* 0x0b4c */
        *(WORD far *)((char far *)node) = 0x8cd;   /* 0x0b52: restamp */
        entryRelease(*(void far * far *)((char far *)node + 8));
                             /* 0x0b5a-0x0b67: the held member */
        holderCleanup(node, 0);                /* 0x0b6a-0x0b77 */
        if (si & 1)                            /* 0x0b7a */
            farFree(node);                     /* 0x0b80-0x0b8b */
    }
}
