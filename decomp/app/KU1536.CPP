/*
 * KU1536.CPP - MAIN16.DLL gid 0x1110 ord 35 @ 0x1536 - the sound
 * dispatch quad (fns 20-23; the 130-B sibling law — the slot field
 * +4/+6/+8 and the miss-arm seg12 cell are the only variance)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord35.bin,
 * base 0x11100000.
 *
 * fn20 [0x1536,0x15c4) 142 B - SndKill(this, a, b): slot = Find18
 *   (seg12:0xdd)(this+0x54, a, b) 0x1548..0x0155d -> [bp-6];
 *   slot == -1 (je 0x15ad): Off(seg12:0x1236)(a, b, 0) 0x15ad..
 *   0x15ba (add sp,6); else: Off(a, b, 1) 0x156d..0x0157a; h =
 *   ListFetch24(this+0x44, slot) 0x1585..0x01598 -> pair; Play
 *   (seg12:0xb27)(h, a, b) 0x0159d..0x15a8 (add sp,8). NON-EH.
 * fn21 [0x15c4,0x1646) 130 B - SndSetVol: same head; h = fetch;
 *   Vol(seg12:0x1217)(a, b, h->+4) 0x01627..0x162c (add sp,6); miss
 *   -> Vol0(seg12:0x91f)(a, b) 0x1637..0x163c (add sp,4).
 * fn22 [0x1646,0x16c8) 130 B - SndSetPan: Pan(seg12:0xad1)(a, b,
 *   h->+6) 0x16a9..0x16ae; miss -> Pan0(seg12:0x9b8)(a, b).
 * fn23 [0x16c8,0x174a) 130 B - SndSetDur: Dur(seg12:0xa2e)(a, b,
 *   h->+8) 0x172b..0x01730; miss -> Dur0(seg12:0x942)(a, b).
 * (decomp defs: FUN_1110_09e4-family siblings live in KP0932; this
 * quad is the SOUND-side dispatcher.)
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG far Find18(void far *lst, WORD a, WORD b);
                             /* seg12:0x00dd */
extern void far * far ListFetch24(void far *lst, LONG idx);
                             /* seg18:0x0ec1 */
extern void       far SndOff12(WORD a, WORD b, WORD f);
                             /* seg12:0x1236 */
extern void       far SndPlay12(void far *h, WORD a, WORD b);
                             /* seg12:0x0b27 */
extern void       far SndVol12(WORD a, WORD b, WORD v);
                             /* seg12:0x1217 */
extern void       far SndVol012(WORD a, WORD b);
                             /* seg12:0x091f */
extern void       far SndPan12(WORD a, WORD b, WORD v);
                             /* seg12:0x0ad1 */
extern void       far SndPan012(WORD a, WORD b);
                             /* seg12:0x09b8 */
extern void       far SndDur12(WORD a, WORD b, WORD v);
                             /* seg12:0x0a2e */
extern void       far SndDur012(WORD a, WORD b);
                             /* seg12:0x0942 */

void far SndKill(void far *sc, WORD a, WORD b)
{
    LONG slot;                          /* [bp-6] */
    void far *h;                        /* dx:ax */

    slot = Find18((char far *)sc + 0x54, a, b);   /* 0x01558 */
    if (slot == -1L) {                  /* 0x01566 */
        SndOff12(a, b, 0);              /* 0x015b5 */
        return;
    }
    SndOff12(a, b, 1);                  /* 0x0175 */
    h = ListFetch24((char far *)sc + 0x44, slot); /* 0x01593 */
    SndPlay12(h, a, b);                 /* 0x015a3 */
}

void far SndSetVol(void far *sc, WORD a, WORD b)
{
    LONG slot;                          /* [bp-6] */
    void far *h;

    slot = Find18((char far *)sc + 0x54, a, b);   /* 0x015e6 */
    if (slot == -1L) {                  /* 0x015f4 */
        SndVol012(a, b);                /* 0x01637 */
        return;
    }
    h = ListFetch24((char far *)sc + 0x44, slot); /* 0x01611 */
    SndVol12(a, b, *(WORD far *)((char far *)h + 4));  /* 0x01627 */
}

void far SndSetPan(void far *sc, WORD a, WORD b)
{
    LONG slot;                          /* [bp-6] */
    void far *h;

    slot = Find18((char far *)sc + 0x54, a, b);   /* 0x01668 */
    if (slot == -1L) {                  /* 0x01676 */
        SndPan012(a, b);                /* 0x016b9 */
        return;
    }
    h = ListFetch24((char far *)sc + 0x44, slot); /* 0x01693 */
    SndPan12(a, b, *(WORD far *)((char far *)h + 6));  /* 0x016a9 */
}

void far SndSetDur(void far *sc, WORD a, WORD b)
{
    LONG slot;                          /* [bp-6] */
    void far *h;

    slot = Find18((char far *)sc + 0x54, a, b);   /* 0x016ea */
    if (slot == -1L) {                  /* 0x016f8 */
        SndDur012(a, b);                /* 0x0173b */
        return;
    }
    h = ListFetch24((char far *)sc + 0x44, slot); /* 0x01715 */
    SndDur12(a, b, *(WORD far *)((char far *)h + 8));  /* 0x0172b */
}
