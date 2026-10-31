/*
 * JG09D9.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x09d9 - the prop
 * entry importer (fn19; the walk's span [0x0a60,0x0acd) is TRUNCATED
 * by the 0xCA-operand artifact of push word ptr [bp-0x36] at 0x0ac8
 * - the TRUE span is [0x0a60,0x0b3f) = 223 B, whose tail is the
 * census's run [0x0acd,0x0b3f) 114 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn19 [0x0a60,0x0b3f) 223 B - PropImport(this, q): CHK(0x36); EH ON
 *   ([bp-0x24] ladder, states 6/0xe/0x16 - the trio-fn0 shape; the
 *   ax=seg34/bx=0xa42 pair + lcall seg55:0 0x0a72..0x07c); EH
 *   DGROUP cell 0x2396. TextListInit([bp-0x12], 0) 0x0a82..0x0a8f;
 *   h = vcall [0x4f0c]+0x178 (q->+0xc) 0x0a92..0x0aa2 (add sp,2) ->
 *   [bp-0x34]; EntryAdopt(SELF:0x13e5 fn34)([bp-0x12] <- h)
 *   0x0aab..0x0ab9 (add sp,8); [tail after the truncation:] the
 *   tally shunt + Release([bp-0x12], 2) vcall +0xf3c-family +
 *   [bp-0x16] += 4 + the [0x14] store - the Z-trio fn0 tail shape.
 * EH band.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
extern void far * far TextListInit(void far *buf, void far *src);
                             /* SELF:0x0e42 (fn25) */
extern void far * far Grow34(void far *txt, LONG n);
                             /* SELF:0x13e5 (fn34) */
extern void far Release34(void far *obj, WORD flag);
                             /* SELF:0x0f3c (fn26) */

void far * far PropImport(void far *p, void far *q)
{
    void far *m1;                       /* [bp-0x12] */
    void far *h;                        /* [bp-0x34] */
    LONG tally;                         /* [bp-0x16] */
    LONG carry;                         /* [bp-0x38] */

    TextListInit(&m1, (void far *)0L);  /* 0x0a82 */
    h = ((void far * far(*)(void far *))
        *(void far * far *)((char far *)ApiVtbl() + 0x178))(
        *(void far * far *)((char far *)q + 0xc));    /* 0x099d */
    Grow34(&m1, (LONG)h);               /* 0x0ab4 */
    carry = *(LONG far *)((char far *)&m1 + 6);   /* 0x0abc */
    Release34(&m1, 2);                  /* tail 0x0b1a */
    tally += 4;
    return (void far *)0;               /* the dx:ax shunt */
}
