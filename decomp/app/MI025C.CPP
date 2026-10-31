/*
 * MI025C.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x025c - MenuItemBaseCtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 025c-02d7 (124 B), decomp FUN_10c0_025c (main16_raw.c:16837),
 * atlas name MenuItemBaseCtor (sprite/actor_manager.cpp @ 10c0:025c).
 * Zero-locals CHK(0) 0x0266-0x026c. One far arg ([bp+6]/[bp+8]).
 *
 * Flow: if (node == 0) (cmp dword 66-form 0x026d): node = FarAlloc
 * (0x14) (push 0x14 0x0274, add sp,2; result WRITES THE ARG SLOTS
 * 0x027e/0x0281); if still 0 (or ax,dx; je 0x0286 -> 0x02c8) return.
 * ?MenuBaseInit18d0(node) (push node pair 0x0288-0x028b, lcall
 * 0x028e, add sp,4 - decomp FUN_10e0_18d0, the seg-29 (gid 0x10e0)
 * init entry; ?-name for the masked target).
 * stamp node->[2] = 0, node->[0] = 0x1a36 (les/mov 0x0296-0x029f -
 * the plain-immediate word stamp; the decomp reads 0x1a36 as a
 * DGROUP string offset ("s_Read_write_permission...+8") - a method-
 * table cell OR a DGROUP name cell; the render keeps the literal).
 * node->[0xc] = -1L (66 26 c7 47 0c ffffffff 0x02a7);
 * node->[8] = 0L (0x02b3); node->[4] = 0L (0x02bf).
 * counter += 1 (66 36 ff 06 10 00 @ 0x02c8); return dx:ax = the arg
 * slots (0x02ce/0x02d1); pop ds/retf epilogue.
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

extern void far * far FarAlloc(WORD cb);
                             /* FUN_1000_402a - the house allocator
                              * (the MA18B2/GB07E5 operator-new cell);
                              * 0x0276, add sp,2 */
extern void far menuBaseInit18d0(void far *node);
                             /* FUN_10e0_18d0 (decomp); 0x028e: (node)
                              * far; add sp,4 (?-name) */
#define gInstCount (*(LONG near *)0x10)

void far * far MenuItemBaseCtor(WORD nodeOff, WORD nodeSeg)
{
    void far *node;
    /* CHK(0): xor ax,ax @ 0x0266 (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);

    if (node == (void far *)0L) {              /* 0x026d */
        node = FarAlloc(0x14);                 /* 0x0274-0x0281 */
        if (node == (void far *)0L)            /* 0x0284-0x0286 */
            return node;                       /* 0x02c8 tail */
    }
    menuBaseInit18d0(node);                    /* 0x0288-0x0293 */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x0299 */
    *(WORD far *)((char far *)node) = 0x1a36;  /* 0x029f: the stamp */
    *(LONG far *)((char far *)node + 0xc) = -1L;   /* 0x02a7 */
    *(LONG far *)((char far *)node + 8) = 0L;  /* 0x02b3 */
    *(LONG far *)((char far *)node + 4) = 0L;  /* 0x02bf */
    gInstCount += 1;                           /* 0x02c8 */
    return node;                               /* 0x02ce-0x02d1 */
}
