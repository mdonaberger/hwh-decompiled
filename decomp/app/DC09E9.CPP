/*
 * DC09E9.CPP - MAIN16.DLL gid 0x10b8 ord 24 @ 0x09e9 - ?ProxyHolderCreate
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord24.bin (3947 B, NE file off 0x3b600, shift 9, MD5
 * f3f06de4f40d0a2fd45b85cd7e9d068d), capstone CS_MODE_16, base
 * 0x10b80000.
 *
 * Bytes 09e9-0acf (231 B). EH FUNCTION (the 0x8d9 DynRefArray<ResProxy>
 * holder create; EH band, -Vf, no -Vs).
 *
 * Args (5 words): node off [bp+6], node seg [bp+8], idx LONG
 * [bp+0xa/0xc] (the WHOLE dword rides: `66 ff 76 0a` push dword
 * [bp+0xa] @ 0x0a23 - param 3 is a LONG). CHK(0x22) @ 0x09f3.
 * REGISTRATION TRIO @ 0x09fb-0x0a05 (b8 masked / bb = 0x90d - the
 * 20-B table in the [0x08ff,0x0947) data at 0x090d / lcall seg55:0).
 *
 * Flow: if (node == 0) (cmp dword @ 0x0a06): node = heapAlloc(0xc)
 * (push 0xc 0x0a0d, add sp,2; result WRITES THE ARG SLOTS 0x0a17/
 * 0x0a1a); if still 0 (or ax,dx; je 0x0a1f -> 0x0ab6) return node.
 * ?HolderInit(node) (push node pair 0x0a27-0x02a, lcall 0x0a2d,
 * add sp,4 - the 2-word (far) init, cf. TT025C's thingInit).
 * stamp node->[2] = 0, node->[0] = 0x8d9 (0x0a38/0x0a3e).
 * fresh = heapAlloc((WORD)idx * 16 + 4) (mov ax,[bp+0xa] 0x0a43 - the
 *   LOW word of the LONG; shl ax,4 0x0a46; add ax,4 0x04a9; push ax
 *   0x0a4c; lcall 0x0a4f; add sp,2; result [bp-6]/[bp-4] 0x0a55/
 *   0x0a58);
 * if (fresh != 0) (cmp dword [bp-6],0 66-form 0x0a5b, je 0x0a60 ->
 *   0x0a8e - the null arm passes fresh through to the store):
 *   ARM [bp-0x18] = 0xe (0x0a62);
 *   ?ProxyInit8(fresh, 0x10, (LONG)(WORD)idx, 0x215, 0xffff, 0)
 *   (push 0 0x0a67, push 0xffff 0x0a6a, push 0x215 0x0a6d, movzx
 *   eax,word [bp+0xa] + 66 push = (LONG)(WORD)idx 0x0a70-0x0a75, push
 *   0x10 0x0a77, push [bp-4]/[bp-6] 0x0a79/0x0a7c, lcall 0x0a7f,
 *   add sp,0x10 = 8 words; callee ABI: (fresh far @+6, 0x10 @+a,
 *   LONG idx @+c, 0x215 @+e, 0xffff @+0x10, 0 @+0x12));
 *   DISARM [bp-0x18] = 6 (0x0a87); jmp +6 0x0a8c;
 *   else arm: dx:ax = fresh (0x0a8e/0x0a91).
 * node->[8] = fresh (dword store es:[bx+8]/es:[bx+0xa] 0x0a94-0x0a9b).
 * if (node->[8] == 0) (cmp dword es:[bx+8],0 66 26-form 0x0aa2):
 *   arrayAssert(holderMsg1cc5) (push ds + push 0x1cc5 0x0aaa/0x0aab -
 *   the far arg with ds = DGROUP static, the RF0AD0 arrayAssert
 *   family; add sp,4).
 * counter += 1 (66 36 ff 06 10 00 @ 0x0ab6); EH TAIL: mov ax,
 * [bp-0x24] / mov ss:[0x14],ax (0x0abc/0x0abf); return dx:ax = the
 * (possibly overwritten) arg slots 0x0ac3/0x0ac6; lea tail.
 *
 * FLAG (the open source-shape cell): the alloc -> null-test -> ARM ->
 * init-call -> DISARM sequence is byte-shaped like the MA18B2
 * new-expression (whose null test skips ctor AND disarm), but the
 * allocator size is DATA-DEPENDENT (idx*16+4) while a BCC new-
 * expression pushes sizeof(class) - the variable-size cell has no
 * ANSI render. Rendered as heapAlloc + bare armed call with the
 * dtor-carrying local forcing registration; the {0xe,6} pair is the
 * named divergence (GA0048 FLAGged-ladder precedent).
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

extern void far * far heapAlloc(WORD n);
                             /* 0x0a0f/0x0a4f: (n) -> dx:ax; add sp,2 */
extern void far holderInit(void far *node);
                             /* 0x0a2d: (node) far; add sp,4 (?-name) */
extern void far proxyInit8(void far *fresh, WORD a, LONG idx, WORD b,
                           WORD c, WORD d);
                             /* 0x0a7f: 8-word ABI (see header); the
                              * armed call (?-name, target masked) */
extern char far holderMsg1cc5[];
                             /* the ds:0x1cc5 assert message cell */
extern void far arrayAssert(char far *msg);
                             /* the RF0AD0/RF0C20 assert family */
#define gInstCount (*(LONG near *)0x10)

class EhScope09e9 {
public:
    EhScope09e9() {}
    ~EhScope09e9();
private:
    BYTE _body[4];
};

void far * far ProxyHolderCreate(WORD nodeOff, WORD nodeSeg, LONG idx)
{
    void far *node, *fresh;
    EhScope09e9 scope;
    /* CHK(0x22): mov ax,0x22 @ 0x09f3 */
    node = MK_FP(nodeSeg, nodeOff);

    if (node == (void far *)0L) {              /* 0x0a06 */
        node = heapAlloc(0xc);                 /* 0x0a0d-0x0a1a */
        if (node == (void far *)0L)            /* 0x0a1d-0x0a1f */
            return node;                       /* 0x0ab6 tail */
    }
    holderInit(node);                          /* 0x0a27-0x0a32 */
    *(WORD far *)((char far *)node + 2) = 0;   /* 0x0a38 */
    *(WORD far *)((char far *)node) = 0x8d9;   /* 0x0a3e: the stamp */
    fresh = heapAlloc((WORD)idx * 16 + 4);     /* 0x0a43-0x0a58 */
    if (fresh != (void far *)0L) {             /* 0x0a5b */
        proxyInit8(fresh, 0x10, (LONG)(int)(WORD)idx, 0x215,
                   0xffff, 0);
                             /* 0x0a67-0x0a84 (FLAG: the {0xe,6} armed
                              * region, see header) */
    } else {
        /* the null arm passes fresh (0:0) through: 0x0a8e-0x0a91 */
    }
    *(void far * far *)((char far *)node + 8) = fresh;
                             /* 0x0a94-0x0a9b: the held-member store */
    if (*(void far * far *)((char far *)node + 8) ==
        (void far *)0L)                        /* 0x0aa2 */
        arrayAssert(holderMsg1cc5);            /* 0x0aaa-0x0ab3 */
    gInstCount += 1;                           /* 0x0ab6 */
    return node;                               /* 0x0ac3-0x0ac6 */
}
