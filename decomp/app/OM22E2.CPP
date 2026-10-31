/*
 * OM22E2.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x22e2 - the big gate
 * trio (fns 26-28: the 287-B EH writer + the 144-B cell gate + the
 * 1323-B relay monster)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * R2 2026-10-22 (cmpwin4 collapse pass):
 * fn26 [0x22e2,0x2401) 287 B (frame 0x38; EH cell 0x22c4; si/di
 *   saved): the f6e drain walk - while (this->[0x72] > 0 && !flag):
 *   it = Ord24Get(this+0x6e, 0); if (it->[0x15] == id): tmp =
 *   Ord5Cut(this+0x6e, 0); if (tmp): the EhRelease55 + movzx add +
 *   state 0xe + slot-0 flag-3 + state-6 ladder; count++ else flag=1;
 *   then if (id == 1): state 0x16; the ds:0x2c24 ARMED init of the
 *   [bp-0x16] tracked local; Ord50:0x1e68([0x4f4c]/[0x4f4e] pair,
 *   &local); its flag-2 release; the [-0x34] park.
 * fn27 [0x2401,0x2491) 144 B - THE CELL GATE (zero-frame):
 *   this->[0x80] = 1; if ([bp+0xa] != 0): [0x81] = 1 +
 *   ord40:0x25e6(this); if (probe40 && flag == 0): the cs-calls
 *   0x1e01(this, 8, 0) + 0x1e01(this, 1, 0) + 0x2004(this); the tail
 *   cs-call 0x24f1(this) = fn28. (The first render's [0x92]/[0x91]
 *   guess was WRONG - the census cells are [0x80]/[0x81].)
 * fn28 [0x24f1,0x2a1c) 1323 B (frame 0x3e; EH block 0x24bb; state
 *   [bp-0x20]): THREE literal probe blocks - the head block
 *   (0x2522..0x26b8: the [0x8c]-mask form, release states 0xe/6),
 *   the tag-1 block (0x26ba..0x285b: flags == 1, mask al&1, states
 *   0x1e/0x16) and the tag-2 block (0x285c..0x29fd: flags == 2, mask
 *   al&2, states 0x2e/0x26). Each block: it = Ord24Get(f6e, 0);
 *   flags = Ord52:0x039f(it) (the shl/shrd LONG pack); the mask
 *   test; the [0xbb]/Ord52:0x03bf/[0x7f] triple gate; q =
 *   Ord52:0x03db(&[-0x34], &[-0x30], 0L, it); Ord2:0x0ef8(q1, q2,
 *   this->[0x66]); Ord42:0x3d8d(q1, q2, this); the slot-4 fire
 *   (add sp,4); the OR into this->[0x8c]; tmp = Ord5Cut(f6e, 0) +
 *   the release ladder (EhRelease55 + movzx add + slot-0 flag-3).
 *   The head-block miss -> Notify2daa (0x2a00); the [-0x2c] park.
 *
 * RUNS: [0x2306,0x2401) FOLDED into fn26 (the artifact); [0x2491,
 * 0x24f1) 96 B (ea0f2f73) fn28's EH module block; [0x2619,0x2a1c)
 * FOLDED into fn28.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void far * far Ord5Cut(void far *arr, LONG i);
                             /* ord5:0x0aa1 add sp,8 -> dx:ax */
extern void  far TrioReg55(void);               /* ord55:0x0000 */
extern WORD  far EhRelease55(void far *obj, WORD flag);
                             /* ord55:0x030b add sp,6 -> ax */
extern BYTE  far Probe40(void far *this_);      /* ord40:0x0bf1 -> al */
extern void  far Ord40Gate6(void far *this_);   /* ord40:0x25e6 add sp,4 */
extern void  far Notify2daa(void far *this_);
                             /* ord44:0x2daa cs-near add sp,4 */
extern LONG  far Ord52Flags(void far *it);
                             /* ord52:0x039f add sp,4 -> shl/shrd pack */
extern BYTE  far Ord52HasText(void far *it);    /* ord52:0x03bf add sp,4 */
extern void  far Ord52Split(void far *out1, void far *out2, LONG z,
                            void far *it);
                             /* ord52:0x03db add sp,0xc */
extern void  far Ord2Tail2(void far *q1, void far *q2, void far *sel);
                             /* ord2:0x0ef8 add sp,0xc */
extern void  far Ord42SyncQ(void far *q1, void far *q2, void far *this_);
                             /* ord42:0x3d8d add sp,0xc */
extern void  far EntryRelease34(void far *obj, WORD flag);
                             /* ord34:0x0f3c add sp,6 */
extern void  far Relay1e01(void far *this_, WORD a, WORD b);
                             /* ord44:0x1e01 cs-near add sp,8 */
extern void  far Touch2004(void far *this_);
                             /* ord44:0x2004 cs-near add sp,4 */
extern void  far Ord50Rel35b(void far *h, void far *local);
                             /* ord50:0x1e68 add sp,8 */

#define gInstCount (*(LONG near *)0x10)
#define DG_4f4c   (*(WORD near *)0x4f4c)       /* the world handle */
#define DG_4f4e   (*(WORD near *)0x4f4e)
#define DG_2c24   ((void far *)0x2c24L)         /* ds:0x2c24 armed dst */

typedef struct {                         /* the tracked release slot 0 */
    void (far *rel0)(void far *self, WORD flag);
} ITAB0m;
typedef struct {                         /* the item's slot-4 table */
    BYTE p0[4];
    void (far *fn4)(void far *self);
} VT4m;

class OTrk16 {                           /* [bp-0x16] fn26's armed local */
public:
    OTrk16();                            /* the ds:0x2c24 armed init */
    ~OTrk16();                           /* ord34:0x0f3c(&obj, 2) */
private:
    BYTE body_[0x12];
};

/* the slot-4 fire (each block's own literal call): */
static void far FireSlot4(void far *obj)
{
    (*(VT4m far * far *)obj)->fn4((void far *)&obj);
}
                             /* renders les [obj]; les es:[bx];
                              * lcall es:[bx+4]; add sp,4 - the census
                              * 0x2626/0x27c8/0x296a forms */

void far Relay1323(void far *this_);

void far Writer22e2(void far *this_, LONG id)
{
    WORD state;                         /* [bp-0x28] */
    BYTE flag;                          /* [bp-0x35] */
    WORD count;                         /* si */
    WORD di;
    void far *it;                       /* [-0x3a] */
    void far *tmp;                      /* [-0x6] */
    WORD parked;                        /* [-0x34] */

    TrioReg55();                        /* 0x22fd */
    count = 0;                          /* 0x2301 */
    flag = 0;                           /* 0x2303 */
    for (di = 0; ; di++) {              /* 0x2398 head */
        if (!(*(LONG far *)((char far *)this_ + 0x72) > 0L &&
              flag == 0))
            break;                      /* 0x2399/0x23a8 */
        it = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x2319 add sp,8 */
        if (*(LONG far *)((char far *)it + 0x15) == id) {
                                        /* 0x232a */
            tmp = Ord5Cut((char far *)this_ + 0x6e, 0L);
                                        /* 0x2342 add sp,8 */
            if (tmp != (void far *)0) { /* 0x2350 */
                gInstCount += (LONG)(unsigned)EhRelease55(
                    (void far *)&tmp, 0);         /* 0x235f add sp,6 */
                state = 0x0e;           /* 0x2371 */
                (*(ITAB0m far * far *)&tmp)->rel0((void far *)&tmp, 3);
                                        /* 0x2384 add sp,6 */
                state = 0x06;           /* 0x238a */
            }
            count++;                    /* 0x2391 */
        } else {
            flag = 1;                   /* 0x2394 */
        }
    }
    if (id == 1L) {                     /* 0x23b0 */
        state = 0x16;                   /* 0x23b7 */
        {
            OTrk16 obj16;               /* [bp-0x16] the armed init */
            void far *h;
            *(WORD far *)&h = DG_4f4c;  /* 0x23d2 */
            ((WORD far *)&h)[1] = DG_4f4e;
            Ord50Rel35b(h, (void far *)&obj16);
                                        /* 0x23db add sp,8 */
        }                               /* the flag-2 release rides the
                                        * obj16 destructor (0x23e9) */
    }
    *(WORD near *)0x14 = parked;        /* 0x23f4 the ss:[0x14] park */
}

void far Gate2401(void far *this_, BYTE flag)
{
    *(BYTE far *)((char far *)this_ + 0x80) = 1;  /* 0x2415 */
    if (flag != 0) {                    /* 0x241b */
        *(BYTE far *)((char far *)this_ + 0x81) = 1;  /* 0x2424 */
        Ord40Gate6(this_);              /* 0x2430 add sp,4 */
    }
    if (Probe40(this_) && flag == 0) {  /* 0x243e/0x244a */
        Relay1e01(this_, 8, 0);         /* 0x245b cs add sp,8 */
        Relay1e01(this_, 1, 0);         /* 0x246c cs */
        Touch2004(this_);               /* 0x2479 cs add sp,4 */
    }
    Relay1323(this_);                   /* 0x2487 cs -> fn28 */
}

/* ---- fn28: the three literal probe blocks ---- */
void far Relay1323(void far *this_)
{
    WORD state;                         /* [bp-0x20] */
    WORD parked;                        /* [bp-0x2c] */
    void far *q1;                       /* [-0x34] */
    void far *q2;                       /* [-0x30] */
    void far *it;                       /* [-0x36]/[-0x3a]/[-0x3e] */
    void far *tmp;                      /* [-0x6]/[-0xa]/[-0xe] */
    LONG flags;

    TrioReg55();                        /* 0x250a */
    state = 6;
    if (!Probe40(this_)) {              /* 0x2514 */
        Notify2daa(this_);              /* 0x2a08 cs add sp,4 */
        goto park;
    }
    /* ---- BLOCK 1 (head, 0x2522..0x26b8) ---- */
    if (Probe40(this_)) {               /* 0x2528 */
        it = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x2543 */
        flags = Ord52Flags(it);         /* 0x254e add sp,4 */
        if ((*(LONG far *)((char far *)this_ + 0x8c) & flags) == 0L) {
                                        /* 0x2561 test */
            if (*(BYTE far *)((char far *)this_ + 0xbb) == 0 &&
                Ord52HasText(Ord24Get((char far *)this_ + 0x6e, 0L))
                                        /* 0x258f add sp,4 */
                && *(BYTE far *)((char far *)this_ + 0x7f) != 0) {
                                        /* 0x259e */
                Ord52Split(&q1, &q2, 0L,
                    Ord24Get((char far *)this_ + 0x6e, 0L));
                                        /* 0x25c7 add sp,0xc */
                Ord2Tail2(q1, q2,
                    *(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x25e2 add sp,0xc */
                Ord42SyncQ(q1, q2, this_);        /* 0x25f8 add sp,0xc */
            }
            it = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x260c */
            FireSlot4(it);              /* 0x2626 add sp,4 */
            flags = Ord52Flags(Ord24Get((char far *)this_ + 0x6e, 0L));
                                        /* 0x2645 add sp,4 */
            *(LONG far *)((char far *)this_ + 0x8c) |= flags;
                                        /* 0x2658 */
            tmp = Ord5Cut((char far *)this_ + 0x6e, 0L);
                                        /* 0x266c add sp,8 */
            if (tmp != (void far *)0) { /* 0x2679 */
                gInstCount += (LONG)(unsigned)EhRelease55(
                    (void far *)&tmp, 0);         /* 0x2688 add sp,6 */
                state = 0x0e;           /* 0x269a */
                (*(ITAB0m far * far *)&tmp)->rel0((void far *)&tmp, 3);
                                        /* 0x26ad add sp,6 */
                state = 0x06;           /* 0x26b3 */
            }
        }
    }
    /* ---- BLOCK 2 (tag 1, 0x26ba..0x285b) ---- */
    if (Probe40(this_)) {               /* 0x26c0 */
        it = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x26db */
        flags = Ord52Flags(it);         /* 0x26e6 */
        if (flags == 1L &&              /* 0x26f6 */
            (*(LONG far *)((char far *)this_ + 0x8c) & 1L) == 0L) {
                                        /* 0x2707 test al,1 */
            if (*(BYTE far *)((char far *)this_ + 0xbb) == 0 &&
                Ord52HasText(Ord24Get((char far *)this_ + 0x6e, 0L))
                                        /* 0x2731 */
                && *(BYTE far *)((char far *)this_ + 0x7f) != 0) {
                                        /* 0x2740 */
                Ord52Split(&q1, &q2, 0L,
                    Ord24Get((char far *)this_ + 0x6e, 0L));
                                        /* 0x2769 add sp,0xc */
                Ord2Tail2(q1, q2,
                    *(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x2784 */
                Ord42SyncQ(q1, q2, this_);        /* 0x279a */
            }
            it = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x27ae */
            FireSlot4(it);              /* 0x27c8 */
            flags = Ord52Flags(Ord24Get((char far *)this_ + 0x6e, 0L));
                                        /* 0x27e7 */
            *(LONG far *)((char far *)this_ + 0x8c) |= flags;
                                        /* 0x27fa */
            tmp = Ord5Cut((char far *)this_ + 0x6e, 0L);
                                        /* 0x280e */
            if (tmp != (void far *)0) { /* 0x281b */
                gInstCount += (LONG)(unsigned)EhRelease55(
                    (void far *)&tmp, 0);         /* 0x282b */
                state = 0x1e;           /* 0x283c */
                (*(ITAB0m far * far *)&tmp)->rel0((void far *)&tmp, 3);
                                        /* 0x284f */
                state = 0x16;           /* 0x2855 */
            }
        }
    }
    /* ---- BLOCK 3 (tag 2, 0x285c..0x29fd) ---- */
    if (Probe40(this_)) {               /* 0x2862 */
        it = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x287d */
        flags = Ord52Flags(it);         /* 0x2888 */
        if (flags == 2L &&              /* 0x2898 */
            (*(LONG far *)((char far *)this_ + 0x8c) & 2L) == 0L) {
                                        /* 0x28a9 test al,2 */
            if (*(BYTE far *)((char far *)this_ + 0xbb) == 0 &&
                Ord52HasText(Ord24Get((char far *)this_ + 0x6e, 0L))
                                        /* 0x28d3 */
                && *(BYTE far *)((char far *)this_ + 0x7f) != 0) {
                                        /* 0x28e2 */
                Ord52Split(&q1, &q2, 0L,
                    Ord24Get((char far *)this_ + 0x6e, 0L));
                                        /* 0x290b add sp,0xc */
                Ord2Tail2(q1, q2,
                    *(void far * far *)((char far *)this_ + 0x66));
                                        /* 0x2926 */
                Ord42SyncQ(q1, q2, this_);        /* 0x293c */
            }
            it = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x2950 */
            FireSlot4(it);              /* 0x296a */
            flags = Ord52Flags(Ord24Get((char far *)this_ + 0x6e, 0L));
                                        /* 0x2989 */
            *(LONG far *)((char far *)this_ + 0x8c) |= flags;
                                        /* 0x299c */
            tmp = Ord5Cut((char far *)this_ + 0x6e, 0L);
                                        /* 0x29b0 */
            if (tmp != (void far *)0) { /* 0x29bd */
                gInstCount += (LONG)(unsigned)EhRelease55(
                    (void far *)&tmp, 0);         /* 0x29cd */
                state = 0x2e;           /* 0x29de */
                (*(ITAB0m far * far *)&tmp)->rel0((void far *)&tmp, 3);
                                        /* 0x29f1 */
                state = 0x26;           /* 0x29f7 */
            }
        }
    }
park:
    *(WORD near *)0x14 = parked;        /* 0x2a11 the ss:[0x14] park */
}

/* The RUN [0x2491,0x24f1) (ea0f2f73) is fn28's EH module block -
 * DATA, cited. */
