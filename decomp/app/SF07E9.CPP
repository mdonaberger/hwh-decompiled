/*
 * SF07E9.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x07e9 - ?Fwd07e9
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 07e9-080b (35 B). The 2-word forwarder (census slot 10): one
 * far arg ([bp+6]/[bp+8]), zero-locals CHK(0) 0x07f3-0x07f9, body =
 * ?fwdFar(arg) (push [bp+8]/[bp+6] 0x07fa/0x07fd, lcall 0x0800,
 * add sp,4) - a (far)->void tail call expressed as a plain call (the
 * target does NOT jmp). ?-name: the target is masked; the ABI is
 * 2 words.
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

extern void far fwdFar(void far *p);
                             /* 0x0800: (far); add sp,4 (?-name) */

void far Fwd07e9(WORD argOff, WORD argSeg)
{
    /* CHK(0): xor ax,ax @ 0x07f3 (zero-locals form) */
    fwdFar(MK_FP(argSeg, argOff));             /* 0x07fa-0x0805 */
}
