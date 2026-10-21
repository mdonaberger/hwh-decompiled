/*
 * KP0932.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x0932 - the field
 * setter quad (fns 8-11; the 173-B sibling law — FOUR literal copies
 * differing only in the +0 / +4 / +6 / +8 store offset and the
 * DGROUP assert cell)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn08 [0x0932,0x09e4) 173 B - FieldSet0(this, key LONG, val LONG):
 *   CHK(0xc); Find(seg5:0xb5b)(this+0x54, key) 0x094c..0x096a (the
 *   66-pack return); -1 -> assert (ds:0x24f9 via seg29:0x1a6d)
 *   0x097e..0x0987; slot = Fetch(seg18:0xdd)(this+0x54, key)
 *   0x0992..0x09a7 -> [bp-0xa]; store: slot->+0 = [bp+0xe] dword
 *   (the ebx xchg form) 0x09ce..0x09d9. NON-EH.
 * fn09 [0x09e4,0x0a91) 173 B - FieldSet4: same; store slot->+4;
 *   assert ds:0x252d. (decomp FUN_1110_09e4.)
 * fn10 [0x0a91,0x0b3e) 173 B - FieldSet6: store slot->+6; assert
 *   ds:0x2564.
 * fn11 [0x0b3e,0x0beb) 173 B - FieldSet8: store slot->+8; assert
 *   ds:0x2594. (decomp FUN_1110_0b3e.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG far Find5(void far *lst, LONG key);
                             /* seg5:0x0b5b */
extern void far * far Fetch18(void far *lst, LONG key);
                             /* seg18:0x00dd */
extern void       far ErrAssert29(void far *cell);
                             /* seg29:0x1a6d */

#define DG_24f9 ((void far *)0x24f9L)  /* ds:0x24f9 */
#define DG_252d ((void far *)0x252dL)  /* ds:0x252d */
#define DG_2564 ((void far *)0x2564L)  /* ds:0x2564 */
#define DG_2594 ((void far *)0x2594L)  /* ds:0x2594 */

void far FieldSet0(void far *sc, LONG key, LONG val)
{
    void far *slot;                     /* [bp-0xa] */

    if (Find5((char far *)sc + 0x54, key) == -1L) /* 0x096d */
        ErrAssert29(DG_24f9);           /* 0x097e */
    slot = Fetch18((char far *)sc + 0x54, key);   /* 0x099e */
    *(LONG far *)slot = val;            /* 0x09d9 */
}

void far FieldSet4(void far *sc, LONG key, LONG val)
{
    void far *slot;                     /* [bp-0xa] */

    if (Find5((char far *)sc + 0x54, key) == -1L) /* 0x0a1f */
        ErrAssert29(DG_252d);           /* 0x0a30 */
    slot = Fetch18((char far *)sc + 0x54, key);   /* 0x0a50 */
    *(LONG far *)((char far *)slot + 4) = val;    /* 0x0a86 */
}

void far FieldSet6(void far *sc, LONG key, LONG val)
{
    void far *slot;                     /* [bp-0xa] */

    if (Find5((char far *)sc + 0x54, key) == -1L) /* 0x0bcc */
        ErrAssert29(DG_2564);           /* 0x0add */
    slot = Fetch18((char far *)sc + 0x54, key);   /* 0x0afd */
    *(WORD far *)((char far *)slot + 6) = (WORD)val;  /* 0x0b33 */
}

void far FieldSet8(void far *sc, LONG key, LONG val)
{
    void far *slot;                     /* [bp-0xa] */

    if (Find5((char far *)sc + 0x54, key) == -1L) /* 0x0b79 */
        ErrAssert29(DG_2594);           /* 0x0b8a */
    slot = Fetch18((char far *)sc + 0x54, key);   /* 0x0baa */
    *(WORD far *)((char far *)slot + 8) = (WORD)val;  /* 0x0be0 */
}
