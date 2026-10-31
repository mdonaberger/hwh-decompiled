/*
 * EE19C1.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x19c1 - the small
 * helpers: count getter / CHK stub / field fetch / text copy
 * (fns 18-21; fn19 = the bare CHK stub twin)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn18 [0x19c1,0x19d9)  24 B - CastCount(): CHK(0); return ax=1
 *   0x019d2. NON-EH.
 * fn19 [0x19d9,0x19ee)  21 B - the bare CHK stub (twin: ord24@0x8ea,
 *   ord24@0xb12, ord27@0x44a, ord27@0x120c, ord38@0x0000, ord38@0x0a8c,
 *   ord38@0x14f6, ord38@0x165a - the Noop21/CHK21 family). Frame
 *   setup + CHK(0) + epilogue, zero body. Renders as the -w-par
 *   one-liner (roll3's WA0039 header-note convention - here it gets
 *   a real body because it is a named fn in the walk).
 * fn20 [0x19ee,0x1a0e)  32 B - ThingRefAdd(p, key): les bx,[bp+6];
 *   return dx:ax = es:[bx+0x58]/es:[bx+0x5a] dword 0x019ff..0x020a.
 * fn21 [0x1a0e,0x1a9b) 141 B - ThingStrCopy(p, key, buf, n LONG):
 *   CHK(4); i=0; loop: c = ListFetch1(p+0x54, i) (vcall es:[bx+4],
 *   8-byte) -> buf[i] = al 0x01a2a..0x01a56; i++; while (i < n &&
 *   ListFetch1(p+0x54, i) != 0) 0x01a5a..0x01a88; buf[i] = 0
 *   0x01a8a..0x01a90. The char-at-a-time list copy (the vcall +4
 *   per char).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ListFetch1(void far *lst, LONG idx);
                             /* the vcall es:[bx+4] on the +0x54 list */

WORD far CastCount(void)
{
    return 1;                           /* 0x019d2 */
}

void far CastStub21(void)
{
    /* fn19: the bare CHK stub (frame + CHK(0) + retf, -w-par law) */
}

LONG far ThingRefAdd(void far *p, void far *key)
{
    (void)key;
    return *(LONG far *)((char far *)p + 0x58);   /* 0x019ff */
}

void far ThingStrCopy(void far *p, void far *key, void far *buf,
                      LONG n)
{
    LONG i;                             /* [bp-6] */
    BYTE c;

    (void)key;
    i = 0;                              /* 0x01a20 */
    while (i < n) {                     /* 0x01a5a */
        c = *(BYTE far *)ListFetch1((char far *)p + 0x54, i);
        *(BYTE far *)((char far *)buf + (WORD)i) = c;  /* 0x01a4d */
        i++;                            /* 0x01a56 */
        if (*(BYTE far *)ListFetch1((char far *)p + 0x54, i) == 0)
            break;                      /* 0x01a88 */
    }
    *(BYTE far *)((char far *)buf + (WORD)i) = 0;      /* 0x01a8a */
}
