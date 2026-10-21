/*
 * KE1668.CPP - MAIN16.DLL gid 0x1108 ord 34 @ 0x1668 - the text
 * reset + the length sync + the case maps (fns 39-42; the 107-B
 * literal pair)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord34.bin,
 * base 0x11080000.
 *
 * fn39 [0x163c,0x1668) 44 B - TextReset(this): +4 = 0; *this->+8 = 0
 *   0x164d..0x01663. NON-EH.
 * fn40 [0x1668,0x16ba) 82 B - SyncLen(this): +4 = Len(seg1:0xf52)
 *   (this->+8) 0x1679..0x01695 (movzx); +4 > +0xc (jbe skip) ->
 *   ErrAssert(seg29:0x1a6d)(ds:0x23b8) 0x16aa..0x16b3. NON-EH.
 * fn41 [0x16ba,0x1725) 107 B - ToUpper(this): loop i < +4 (ja
 *   0x16d6): c = buf[i]; 0x61 <= c <= 0x7a (jl 0x1706/jg) -> buf[i]
 *   = c + 0xe0 (the add al,0xe0 lower-case->upper wrap) 0x16f3..
 *   0x01703; return this. NON-EH.
 * fn42 [0x1725,0x1790) 107 B - ToLower(this): same loop; 0x41 <= c
 *   <= 0x5a -> buf[i] = c + 0x20 0x0175e..0x0176e. NON-EH.
 * (The cwde-based signed-char compares - the 66-form sibling of the
 * dword-pack class.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern WORD far Len1(void far *s);
                             /* seg1:0x0f52 */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_23b8 ((void far *)0x23b8L)  /* ds:0x23b8 */

void far TextReset(void far *p)
{
    *(LONG far *)((char far *)p + 4) = 0;         /* 0x164d */
    *(BYTE far *)
      *(void far * far *)((char far *)p + 8) = 0; /* 0x0165c */
}

void far SyncLen(void far *p)
{
    *(LONG far *)((char far *)p + 4) =
        (LONG)(WORD)Len1(*(void far * far *)((char far *)p + 8));
                                        /* 0x01684 */
    if (*(LONG far *)((char far *)p + 4)
        > *(LONG far *)((char far *)p + 0xc))     /* 0x16a3 */
        ErrAssert29(DG_23b8);           /* 0x16aa */
}

void far * far ToUpper(void far *p)
{
    LONG i;                             /* [bp-6] */

    for (i = 0; i < *(LONG far *)((char far *)p + 4); i++) {
        BYTE c = *(BYTE far *)
            ((char far *)*(void far * far *)((char far *)p + 8)
             + (WORD)i);                /* 0x16dd */
        if (c >= 0x61 && c <= 0x7a)     /* 0x16e6/0x16ee */
            *(BYTE far *)
              ((char far *)*(void far * far *)((char far *)p + 8)
               + (WORD)i) = c + 0xe0;   /* 0x016f5 */
    }
    return p;                           /* 0x1718 */
}

void far * far ToLower(void far *p)
{
    LONG i;                             /* [bp-6] */

    for (i = 0; i < *(LONG far *)((char far *)p + 4); i++) {
        BYTE c = *(BYTE far *)
            ((char far *)*(void far * far *)((char far *)p + 8)
             + (WORD)i);                /* 0x0174b */
        if (c >= 0x41 && c <= 0x5a)     /* 0x01751/0x01759 */
            *(BYTE far *)
              ((char far *)*(void far * far *)((char far *)p + 8)
               + (WORD)i) = c + 0x20;   /* 0x01760 */
    }
    return p;                           /* 0x01783 */
}
