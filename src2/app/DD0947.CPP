/*
 * DD0947.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x0947 - ?ProxyHolderDtor
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 0947-09e8 (162 B). EH FUNCTION (the DynRefArray<ResProxy>
 * holder class, stamp 0x8d9 - cf. the type names in the [0x0878,
 * 0x08ea) data: "DynRefArray<ResProxy> ( *)[]"). THIS TU COMPILES IN
 * THE EH BAND (-Vf, no -Vs).
 *
 * Args (5 words): node off [bp+6], node seg [bp+8], flags [bp+0xa]
 * (si @ 0x095a). CHK(0x22) @ 0x0951. REGISTRATION TRIO @ 0x095d-0x0967:
 * `mov ax,<DGROUP shared EH block> (masked) / mov bx,0x931 (the
 * 20-B table offset INSIDE this segment - the same-segment table
 * offset needs NO fixup, cf. seg-27's masked bb; the table lives in
 * the [0x08ff,0x0947) data at 0x0931) / lcall seg55:0
 * ___InitExceptBlock`. Frame 0x22 (the EH growth).
 *
 * Flow: counter -= 1 (66 36 ff 0e 10 00 @ 0x0968); if (node != 0)
 * (cmp dword [bp+6],0 @ 0x096e, je -> 0x09da):
 *   stamp node->[2] = 0, node->[0] = 0x8d9 (0x0978/0x097e - the
 *   0x8d9 stamp; 0x8e5/0x8d9/0x8cd = three consecutive 12-B
 *   method-table cells);
 *   proxy = node->[8] (dword load es:[bx+8] -> [bp-6]/[bp-4]
 *   0x0983-0x098b);
 *   ARM: [bp-0x18] = 0xe (0x098f);
 *   ?ProxyDispose9(proxy, 6, 0x10, 0L, 0x1d, 0xffff, 0)
 *   (push 0 0x0994, push 0xffff 0x0997, push 0x1d 0x099a, push 0L
 *   66 6a 00 0x099c, push 0x10 0x099f, push 6 0x09a1, push [bp-4]/
 *   [bp-6] 0x09a3/0x09a6, lcall 0x09a9, add sp,0x12 = 9 words;
 *   callee ABI: (proxy far @+6, 6 @+a, 0x10 @+c, 0L @+e, 0x1d @+0x12,
 *   0xffff @+0x14, 0 @+0x16));
 *   DISARM: [bp-0x18] = 6 (0x09b1);
 *   holderCleanup(node, 0) (push 0 0x09b6, node pair, lcall 0x09be,
 *   add sp,6 - the GB07E5 MenuCleanup9 (far, word) ABI);
 *   if (flags & 1) (test si,1 0x09c6) farFree(node) (0x09cc-0x09d7,
 *   add sp,4).
 * EH TAIL: mov ax,[bp-0x24] / mov word ss:[0x14],ax (0x09da/0x09dd -
 * the park restore, park disp -0x24); pop si 0x09e1; lea-form tail.
 *
 * FLAG (the open source-shape cell): the ARM/DISARM pair wraps the
 * ?ProxyDispose9 call, whose first arg is the HELD MEMBER's value
 * (no in-function alloc, no ss:&local push) - neither the MA18B2
 * new-expression form nor the GA0048 local-ctor form reproduces the
 * exact {0xe,6} placement. The render keeps a dtor-carrying local
 * (which forces the registration + park + frame growth per the
 * INSERT1.OBJ law) and the bare call; the state-store pair is a NAMED
 * divergence for the measure window (the GA0048 FLAGged-ladder
 * precedent). Iterate source shape only on a real dump mismatch.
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

extern void far proxyDispose9(void far *proxy, WORD a, WORD b, LONG c,
                              WORD d, WORD e, WORD f);
                             /* 0x09a9: 9-word ABI (see header); the
                              * armed call (?-name, target masked) */
extern void far holderCleanup(void far *node, WORD flag);
                             /* 0x09be: (far, word); add sp,6 - the
                              * GB07E5 MenuCleanup9 ABI family */
extern void far farFree(void far *p);
                             /* 0x09d2: (far); add sp,4 */
#define gInstCount (*(LONG near *)0x10)

/* the EH-carrying local (NEW-3 shape): forces the registration trio,
 * the frame growth and the park tail under the EH tuple */
class EhScope0947 {
public:
    EhScope0947() {}
    ~EhScope0947();
private:
    BYTE _body[4];
};

void far ProxyHolderDtor(WORD nodeOff, WORD nodeSeg, WORD flags)
{
    void far *node, *proxy;
    EhScope0947 scope;
    /* CHK(0x22): mov ax,0x22 @ 0x0951 */
    node = MK_FP(nodeSeg, nodeOff);

    gInstCount -= 1;                           /* 0x0968 */
    if (node != (void far *)0L) {              /* 0x096e */
        *(WORD far *)((char far *)node + 2) = 0;   /* 0x0978 */
        *(WORD far *)((char far *)node) = 0x8d9;   /* 0x097e: restamp */
        proxy = *(void far * far *)((char far *)node + 8);
                             /* 0x0983-0x098b: the held member dword */
        proxyDispose9(proxy, 6, 0x10, 0L, 0x1d, 0xffff, 0);
                             /* 0x0994-0x09ae (FLAG: the {0xe,6} armed
                              * region around this call is the open
                              * source-shape cell, see header) */
        holderCleanup(node, 0);                /* 0x09b6-0x09c3 */
        if (flags & 1)                         /* 0x09c6 */
            farFree(node);                     /* 0x09cc-0x09d7 */
    }
}
