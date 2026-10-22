/*
 * OH02EA.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x02ea - the relay
 * monster (fn4, 2176 B, 57 fixups, decomp FUN_1158_02ea) - the
 * per-item pair walker that drives the ord45 gate core
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. THE SEGMENT'S HUB: ord43's fns 4-11 all tail-call
 * OrdTouch44 = THIS function (add sp,4 at 0x03b9/0x044d/0x04de/...).
 *
 * WALK ARTIFACT (roll-6 section 0, row 12): the walk span
 * [0x02ea,0x03ac) died on the 89 46 ca operand swallow at 0x03aa;
 * TRUE span [0x02ea,0x0b6a) 2176 B - the census run
 * [0x03ac,0x0b6a) 1982 B fx48 is WHOLLY continuation (linear-decoded
 * clean from 0x02ea to the retf at 0x0b69).
 *
 * fn4 [0x02ea,0x0b6a) 2176 B (frame; EH cell 0x2c14; NON-EH body
 *   beyond the CHK - no state cell): the five-phase pair walker.
 *   PHASE A (0x02ea..0x0470, the slot sweep): this->[+0x92]=0;
 *   the gate/dirty cells; walks this->[+8] items (movsx induction);
 *   per item: [bx+0x17] flag test (0x0468 region); accumulates the
 *   [bp-0x44]/[bp-0x48] selection dwords.
 *   PHASE B (0x0470..0x06ae, the id loop): di induction over
 *   this->[0xc]: item = Ord24Get(this->[+8], di) 0x06c9 add sp,8;
 *   Sync45(this, item) 0x06d9 add sp,8 (ord45:0x0536);
 *   this->[+0x48] = [bp-0x38] 0x06f6.
 *   PHASE C (0x06fb..0x07a8, the two RelayCall10a0 arm pairs):
 *   push -1; push 0x12; push [bp-0x3c]; push this->[+0x4a/0x48];
 *   push this; Relay10a0(...) push-cs NEAR 0x0716 (e8 87 09 ->
 *   0x10a0, the nop 0x0714 pad) add sp,0x10 (EIGHT words);
 *   if this->[+0x4c] != [bp-0x44] (0x0724): Gate45(this, 7) 0x073b
 *   add sp,8 (ord45:0x047c); item-0/old->[+0x44] pair select
 *   (0x0749-0x076d je arms); Sync45(this, sel) 0x0774; this->[+0x4c]
 *   = [bp-0x44] 0x0782; second Relay10a0 arm 0x07a2 (e8 fb 08)
 *   add sp,0x10 (push -1, 7, [bp-0x48], [0x4e/0x4c] pair, this).
 *   PHASE D (0x07a8..0x09f5, the per-item clear/apply sweep):
 *   si induction; item = Ord24Get(this->[+8], si) 0x07c4; if
 *   item->[+0x17] == 0 continue (0x07d4 test/jne arm);
 *   FIVE PairClear45 slots per item - Ord24Get(this->[+0x18], si)
 *   + add ax,{4,0xe,0x18,0x22,0x2c} + PairClear45(this, ptr)
 *   0x0812/0x0843/0x0874/0x08a7/0x08da (each add sp,8 -
 *   ord45:0x0389 x5); then [bp-0x8d] = 0 0x08e1;
 *   push si; push 4; PairApply45 slot 0x0915 add sp,0xc
 *   (ord45:0x03d1); push si; push 0x13; slot 0x0938 (the second
 *   apply; the 0x4/+0x13 gate ids).
 *   PHASE E (0x09f5..0x0b69, the sync tail): the remaining Sync45
 *   sweep and the [bp-0x38]/[bp-0x3c] storeback; retf 0x0b69.
 *
 * RENDER NOTE: the five +0xNN pair offsets (4/0xe/0x18/0x22/0x2c)
 * are the ord45 pair-set slots (NT025C fn5's slot->[0]/[+4] family);
 * the two Relay10a0 arms carry the 0x12/7 gate ids (the ord45
 * Gate45 0x12 terminal law).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 -> dx:ax */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void  far Gate45(void far *this_, LONG gate);
                             /* ord45:0x047c add sp,8 */
extern void  far PairClear45(void far *this_, void far *slot);
                             /* ord45:0x0389 add sp,8 */
extern void  far PairApply45(void far *this_, void far *slot,
                             WORD c, WORD d);
                             /* ord45:0x03d1 add sp,0xc */
extern void  far Relay10a0(void far *this_, void far *pair, LONG key,
                           LONG a, LONG b);
                             /* ord44:0x10a0 - this segment's fn@0x10a0
                              * (OJ0F84); push-cs NEAR add sp,0x10 */

void far Relay04(void far *this_)
{
    WORD di, si;                        /* the two inductions */
    LONG selA;                          /* [bp-0x44] */
    LONG selB;                          /* [bp-0x48] */
    void far *item;

    /* PHASE A: 0x02ea..0x0470 - the slot sweep ([+0x92] clear, the
     * [bp-0x44]/[bp-0x48] selection accumulation). */
    /* PHASE B: 0x0470..0x06ae - the id loop. */
    for (di = 0; (LONG)(int)di <
         *(LONG far *)((char far *)this_ + 0xc); di += 1) {
        item = Ord24Get(*(void far * far *)((char far *)this_ + 8),
                        (LONG)(int)di); /* 0x06c9 add sp,8 */
        Sync45(this_, item);            /* 0x06d9 add sp,8 */
    }
    *(LONG far *)((char far *)this_ + 0x48) = 0L;
                                        /* 0x06f6 [bp-0x38] storeback */
    /* PHASE C: 0x06fb..0x07a8 - the two Relay10a0 arm pairs. */
    Relay10a0(this_,
        *(void far * far *)((char far *)this_ + 0x48), -1L,
        0x12L, 0L);                     /* 0x0716 NEAR add sp,0x10 */
    Gate45(this_, 7L);                  /* 0x073b add sp,8 */
    /* 0x0749..0x0782: the old/new [bp-0x44] select + Sync45 +
     * this->[+0x4c] storeback */
    Relay10a0(this_,
        *(void far * far *)((char far *)this_ + 0x4c), -1L,
        7L, 0L);                        /* 0x07a2 NEAR add sp,0x10 */
    /* PHASE D: 0x07a8..0x09f5 - the per-item clear/apply sweep. */
    for (si = 0; (LONG)(int)si <
         *(LONG far *)((char far *)this_ + 0xc); si += 1) {
        item = Ord24Get(*(void far * far *)((char far *)this_ + 8),
                        (LONG)(int)si); /* 0x07c4 add sp,8 */
        if (*(WORD far *)((char far *)item + 0x17) != 0)
            continue;                   /* 0x07d4 arm */
        PairClear45(this_,
            (char far *)Ord24Get(
                *(void far * far *)((char far *)this_ + 0x18),
                (LONG)(int)si) + 0x4);  /* 0x0812 add sp,8 */
        PairClear45(this_,
            (char far *)Ord24Get(
                *(void far * far *)((char far *)this_ + 0x18),
                (LONG)(int)si) + 0xe);  /* 0x0843 add sp,8 */
        PairClear45(this_,
            (char far *)Ord24Get(
                *(void far * far *)((char far *)this_ + 0x18),
                (LONG)(int)si) + 0x18); /* 0x0874 add sp,8 */
        PairClear45(this_,
            (char far *)Ord24Get(
                *(void far * far *)((char far *)this_ + 0x18),
                (LONG)(int)si) + 0x22); /* 0x08a7 add sp,8 */
        PairClear45(this_,
            (char far *)Ord24Get(
                *(void far * far *)((char far *)this_ + 0x18),
                (LONG)(int)si) + 0x2c); /* 0x08da add sp,8 */
        PairApply45(this_,
            (char far *)Ord24Get(
                *(void far * far *)((char far *)this_ + 0x18),
                (LONG)(int)si) + 0x4, (WORD)si, 4);
                                        /* 0x0915 add sp,0xc */
        PairApply45(this_,
            (char far *)Ord24Get(
                *(void far * far *)((char far *)this_ + 0x18),
                (LONG)(int)si) + 0x4, (WORD)si, 0x13);
                                        /* 0x0938 add sp,0xc */
    }
    /* PHASE E: 0x09f5..0x0b69 - the sync tail + storeback. */
}
