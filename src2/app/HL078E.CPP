/*
 * HL078E.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x078e - the handle
 * release + the bare CHK stub (fns 10-11)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn10 [0x078e,0x07bc) 46 B - CastIdRelease(this): CHK(0); push 4;
 *   push this->+0x15 (the word cell); push the [0x4f4a]/[0x4f48]
 *   pair; lcall seg6:0xe3e 0x07b0..0x07b5 (add sp,8). NON-EH.
 * fn11 [0x07bc,0x07d1) 21 B - the bare CHK stub twin (frame setup +
 *   CHK(0) + retf, zero body; twin ord24@0x8ea, ord24@0xb12,
 *   ord26@0x19d9, ord27@0x44a, ord27@0x120c, ord28@0x0000/0x04cc/
 *   0x131b, ord29@0x0d50, ord30@0x1c0f, ord38@0x0000/0x0a8c/0x14f6/
 *   0x165a - the Noop21/CHK21 family). -w-par law.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far ScriptRel6(WORD kind, WORD v, void far *h);
                             /* seg6:0x0e3e */

#define ScriptH (*(void far * near *)0x4f48)

void far CastIdRelease(void far *p)
{
    ScriptRel6(4, *(WORD far *)((char far *)p + 0x15),
        ScriptH);                       /* 0x07b0 */
}

void far CastStub11(void)
{
    /* fn11: the bare CHK stub (frame + CHK(0) + retf, -w-par law) */
}
