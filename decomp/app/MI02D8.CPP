/*
 * MI02D8.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x02d8 - MenuItemDtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 02d8-0330 (89 B), decomp FUN_10c0_02d8 (main16_raw.c:16867),
 * atlas name MenuItemDtor (sprite/actor_manager.cpp @ 10c0:02d8).
 * Zero-locals CHK(0) 0x02e2-0x02e8. Args: node far [bp+6/8], flags
 * [bp+0xa] (si @ 0x02ea). si pushed 0x02e9.
 *
 * Flow: counter -= 1 (66 36 ff 0e 10 00 @ 0x02ed); if (node != 0)
 * (cmp dword @ 0x02f3, je -> 0x032c):
 *   stamp node->[2] = 0, node->[0] = 0x1a36 (0x02fd/0x0303 - the
 *   MI025C restamp idiom);
 *   ?MenuBaseCleanup191a(node, 0) (push 0 0x0308, node pair, lcall
 *   0x0310, add sp,6 - decomp FUN_10e0_191a (node, seg, 0), the
 *   (far, word) cleanup ABI; ?-name);
 *   if (flags & 1) (test si,1 0x0318) FarFree(node) (lcall 0x0324,
 *   add sp,4 - decomp FUN_1000_3f8a = the GB07E5 FarFree cell).
 * Epilogue: pop si; pop ds/pop bp/dec bp/retf (plain).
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

extern void far menuBaseCleanup191a(void far *node, WORD flag);
                             /* FUN_10e0_191a (decomp); 0x0310: (far,
                              * word); add sp,6 (?-name) */
extern void far FarFree(void far *p);
                             /* FUN_1000_3f8a (the GB07E5 cell);
                              * 0x0324, add sp,4 */
#define gInstCount (*(LONG near *)0x10)

void far MenuItemDtor(WORD nodeOff, WORD nodeSeg, WORD flags)
{
    void far *node;
    register WORD si;
    /* CHK(0): xor ax,ax @ 0x02e2 (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);
    si = flags;

    gInstCount -= 1;                           /* 0x02ed */
    if (node != (void far *)0L) {              /* 0x02f3 */
        *(WORD far *)((char far *)node + 2) = 0;   /* 0x02fd */
        *(WORD far *)((char far *)node) = 0x1a36;  /* 0x0303: restamp */
        menuBaseCleanup191a(node, 0);          /* 0x0308-0x0315 */
        if (si & 1)                            /* 0x0318 */
            FarFree(node);                     /* 0x031e-0x0329 */
    }
}
