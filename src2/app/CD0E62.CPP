/*
 * CD0E62.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0e62 - ?CountListDrain
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0e62-0ec0 (95 B). No EH. The 0xf63-class drain (CA0DE4's
 * twin; census slot 25). Args (3 words): node off [bp+6], node seg
 * [bp+8], pad [bp+0xa] never read. CHK(4) @ 0x0e6c (frame 4 - the
 * [bp-6] LONG loop counter).
 *
 * Flow: i ([bp-6] dword) = 0 (mov dword [bp-6],0 66 c7 46 fa form
 * 0x0e74); jmp to the test (eb 22 0x0e7c - the while-rewrite):
 *   body: les bx,[bp+6] (0x0e7e); les bx,es:[bx+8] (0x0e81 - the
 *   held ARRAY); ax = (WORD)i << 2 (mov ax,[bp-6] 0x0e85, shl ax,2
 *   0x0e88, add bx,ax 0x0e8b); item = es:[bx] pair (push es:[bx+2]
 *   0x0e8d, push es:[bx] 0x0e91); entryRelease(item) (lcall 0x0e94,
 *   add sp,4 - the PD0B27 (far) release ABI); i += 1 (66 ff 46 fa
 *   inc dword [bp-6] 0x0e9c).
 *   test: node->[4] > i UNSIGNED (mov eax,es:[bx+4] 66 26 8b 47 04
 *   0x0ea3, cmp eax,[bp-6] 66 3b 46 fa 0x0ea8, JA 0x0eac - the
 *   unsigned-above loop, i is a dword).
 * Finally node->[4] = 0 (66 26 c7 47 04 imm32 = 0, 0x0eb1-0x0ebb).
 * Epilogue: lea-form tail (lea sp,[bp-2] 0x0eba); retf 0x0ec0.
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
                             /* 0x0e94: (far) - the PD0B27 release ABI
                              * (?-name, target masked) */
#define gInstCount (*(LONG near *)0x10)

void far CountListDrain(WORD nodeOff, WORD nodeSeg, WORD pad)
{
    void far *node;
    LONG i;                        /* [bp-6], the dword loop counter */
    /* CHK(4): mov ax,4 @ 0x0e6c */
    node = MK_FP(nodeSeg, nodeOff);

    for (i = 0; *(unsigned long far *)((char far *)node + 4) >
         (unsigned long)i; i++) {
                             /* 0x0e74-0x0eac: the UNSIGNED loop */
        entryRelease(
            *(void far * far *)(*(char far * far *)
                                ((char far *)node + 8) +
                               (unsigned)i * 4));
                             /* 0x0e7e-0x0e99: les the array, index
                              * i<<2, push the far VALUE */
    }
    *(LONG far *)((char far *)node + 4) = 0;   /* 0x0eae-0x0ebb */
}
