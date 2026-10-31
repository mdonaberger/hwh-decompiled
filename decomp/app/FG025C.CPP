/*
 * FG025C.CPP - MAIN16.DLL gid 0x10e0 ord 29 @ 0x025c - the menu-base
 * anchor + the sel-check (fns 3-5)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord29.bin,
 * base 0x10e00000.
 *
 * fn03 [0x025c,0x027e) 34 B - MenuBaseOff(): CHK(0); return dx:ax
 *   = 0 (33 c0 + the pop ds tail; the 66 36 ff 06-style null).
 *   NON-EH. Serves the [0x027e,0x0533) 693-B run's vt/type region
 *   (43 fixups - the menu-base class's descriptors).
 * fn04 [0x0533,0x0564) 49 B - MenuBaseSel(): CHK(0); `cmp si,3`
 *   dup at 0x0542/0x0545 then jne 0x0553 (0f 84 5e 01 at 0x0553 -
 *   the 386-branch row); the [bp+6]->+0x14 word compare; returns
 *   bool. NON-EH. RUN [0x0564,0x06ba) 342 B (17 fixups) follows.
 * fn05 [0x06ba,0x06e3) 41 B - the 41-B forwarder twin (== ord38
 *   fn02-family byte-equal, 10 census sites): fwd lcall
 *   seg5-family 4-word form. NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far * far MenuBaseOff(void)
{
    return (void far *)0L;              /* 0x0268 */
}

BYTE far MenuBaseSel(void far *mb)
{
    register WORD sel = *(WORD far *)((char far *)mb + 0x14);

    if (sel != 3)                       /* 0x0545/0x0553 */
        return 0;
    return 1;
}

extern void far MenuFwd41(void far *a, LONG b);
                             /* the seg5-family 4-word forwarder
                              * (fn05's masked target) */

void far MenuFwd41w(void far *a, LONG b)
{
    MenuFwd41(a, b);
}
