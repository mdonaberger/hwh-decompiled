/*
 * IR1736.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x1736 - the six 41-B
 * field comparators (fns 56-61; the 41-B comparator family, one cmp +
 * one set-al arm each)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn56 [0x1736,0x175f) 41 B - CmpEq(a, b) -> BYTE: eax = a->+4;
 *   == b->+4 -> return 0 else al=1 0x1747..0x0175b. NON-EH.
 * fn57 [0x179b,0x17c4) 41 B - CmpLt: a->+4 >= b->+4 (jae skip) ->
 *   return 0 else al=1 (returns a<b) 0x17ac..0x017c0. NON-EH.
 * fn58 [0x1818,0x1841) 41 B - CmpLt2: identical bytes to fn57
 *   (jae 0x1841) 0x1829..0x0183d. NON-EH.
 * fn59 [0x1895,0x18be) 41 B - CmpGt: jbe skip -> returns a>b
 *   0x18a6..0x018ba. NON-EH.
 * fn60 [0x1912,0x193b) 41 B - CmpGt2: identical bytes to fn59
 *   (jbe) 0x1923..0x01937. NON-EH.
 * fn61 [0x198f,0x19b8) 41 B - CmpNe: je skip -> al=0 (returns
 *   a!=b, the inverted fn56) 0x19a0..0x019b4. NON-EH.
 * (Between them: the 60/84-B wrapper-table runs 30e1f942/77b52317/
 * 575b549f/9b8af348 x2 - the per-comparator vt rows.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

BYTE far CmpEq(void far *a, void far *b)
{
    if (*(LONG far *)((char far *)a + 4)
        == *(LONG far *)((char far *)b + 4))
        return 0;                       /* 0x1757 je */
    return 1;                           /* 0x1759 */
}

BYTE far CmpLt(void far *a, void far *b)
{
    if (*(LONG far *)((char far *)a + 4)
        >= *(LONG far *)((char far *)b + 4))
        return 0;                       /* 0x17bc jae */
    return 1;                           /* 0x17be */
}

BYTE far CmpLt2(void far *a, void far *b)
{
    if (*(LONG far *)((char far *)a + 4)
        >= *(LONG far *)((char far *)b + 4))
        return 0;                       /* 0x1839 jae */
    return 1;                           /* 0x183b */
}

BYTE far CmpGt(void far *a, void far *b)
{
    if (*(LONG far *)((char far *)a + 4)
        <= *(LONG far *)((char far *)b + 4))
        return 0;                       /* 0x18b6 jbe */
    return 1;                           /* 0x18b8 */
}

BYTE far CmpGt2(void far *a, void far *b)
{
    if (*(LONG far *)((char far *)a + 4)
        <= *(LONG far *)((char far *)b + 4))
        return 0;                       /* 0x1933 jbe */
    return 1;                           /* 0x1935 */
}

BYTE far CmpNe(void far *a, void far *b)
{
    BYTE al;    /* the equal-arm passthrough (untouched in target) */

    if (*(LONG far *)((char far *)a + 4)
        == *(LONG far *)((char far *)b + 4))
        return al;                      /* 0x19b0 je: al untouched */
    return 0;                           /* al = 0 arm 0x19b2 (b000) */
}
