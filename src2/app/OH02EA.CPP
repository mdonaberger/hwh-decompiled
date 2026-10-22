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
 * WALK ARTIFACT (roll-6 section 0, row 12): TRUE span [0x02ea,0x0b6a)
 * 2176 B (the census run [0x03ac,0x0b6a) 1982 B is continuation;
 * linear-decoded clean to the retf at 0x0b69).
 *
 * R2 2026-10-22 (cmpwin4 collapse pass): the body is now the literal
 * five-phase walk per the fndump rows -
 *   PHASE A 0x02ea..0x0470: the [bp-0x38] selection read via
 *     ord42:0x3c46 (the 16-word query with the &out arg + dx:ax pair
 *     return), the this->[+0x7f] clear, the probe40 gate + the
 *     f6e-table slot-4 call, and the item-iter walk start.
 *   PHASE B 0x0414..0x0687: the item loop (first4/next8 through the
 *     iter's *vt) with the 0x12/7 tag captures and the per-item si
 *     sweep (five literal Ord45:0x0324 set-arms by tag 4/0x13/2/
 *     3|0xf|0x10/0xe - NO folding, each its own Ord24Get + offset).
 *   PHASE C 0x068b..0x07a8: the [0x48] compare, the Gate45 0x12,
 *     the di sync sweep, the [bp-0x38] storeback, the [0x4c]/sel7
 *     compare + Gate45 7 + the sel7-vs-Ord24Get pair select + Sync45
 *     + the [0x4c] storeback, and the TWO Relay10a0 cs-arms (8-word
 *     ABI: this, this->[0x48], sel12v, 0x12, -1 / this, this->[0x4c],
 *     relayArgB, 7, -1).
 *   PHASE D 0x07a8..0x09f5: the pair sweep over this->[+0x1c] items
 *     (the [+0x17] skip) - FIVE literal PairClear45 arms (+4/+0xe/
 *     +0x18/+0x22/+0x2c) and FIVE literal PairApply45 arms (gate
 *     4/0x13/2/3/0xe - add sp,0xc each, the si word rides last).
 *   PHASE E 0x0a05..0x0b69: the iter release ladder (EhRelease55 +
 *     gInstCount movzx add + the slot-0 release with flag 3), the
 *     ord42:0x02f8 sync, the drain loop (slot-4 call + Ord5Cut + the
 *     [-0x14] release ladder) while probe40, the ord42:0x3c46 -1
 *     query into this->[0x34], the Notify2daa cs-call, the [0xbb]
 *     clear, and the OList48 flag-2 release + the ss:[0x14] park.
 *
 * ABI notes: the (LONG)(int)si casts are spilled through a LONG temp
 * (the census movsx/mov[bp-x]/push[bp-x] form, ~+6 B x 18 sites - the
 * owner-shapes class-1 law); Relay10a0 is the 8-WORD form (the first
 * render's 5x4-B form was +4 B x2 - fixed); the slot tables are the
 * es:[bx+N] function-pointer structs, NOT C++ vtables.
 *
 * RUN [0x0b6a,0x0b96) etc.: the sibling stubs ride owner TUs ( census
 * rows 0x0b6a/0x0b96/0x0bc9... cited in p1-roll6 section 1).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 -> dx:ax */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void  far Gate45(void far *this_, WORD gate);
                             /* ord45:0x047c add sp,8 */
extern void  far SetPair324(void far *this_, void far *slot,
                            void far *item, LONG z, LONG tag);
                             /* ord45:0x0324 add sp,0x14 (10 words) */
extern void  far PairClear45(void far *this_, void far *slot);
                             /* ord45:0x0389 add sp,8 */
extern void  far PairApply45(void far *this_, void far *slot,
                             WORD gate, WORD siw);
                             /* ord45:0x03d1 add sp,0xc (6 words) */
extern BYTE  far Probe40(void far *this_);      /* ord40:0x0bf1 -> al */
extern void far * far Q346(void far *this_, LONG r, LONG tag,
                           void far *out);
                             /* ord42:0x3c46 add sp,0x10; dx:ax pair */
extern void  far Sync2f8(void far *this_);      /* ord42:0x02f8 add sp,4 */
extern void far * far Ord2Find119e(void far *sel, LONG step, LONG to,
                                   LONG from);
                             /* ord2:0x119e add sp,0x10 -> dx:ax */
extern WORD  far EhRelease55(void far *obj, WORD flag);
                             /* ord55:0x030b add sp,6 -> ax (movzx'd) */
extern void far * far Ord5Cut(void far *arr, LONG i);
                             /* ord5:0x0aa1 add sp,8 -> dx:ax */
extern void  far Relay10a0(void far *this_, void far *pair, LONG sel,
                           WORD id, WORD minus1);
                             /* ord44:0x10a0 cs-near add sp,0x10 - the
                              * EIGHT-word ABI (OJ0F84) */
extern void  far Notify2daa(void far *this_);
                             /* ord44:0x2daa cs-near add sp,4 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 add sp,0xc */

#define gInstCount (*(LONG near *)0x10)

class OList48 {                          /* [bp-0xe] */
public:
    OList48();                           /* ord48:0x09d2(&obj) */
    ~OList48();                          /* ord48:0x0a42(&obj, 2) */
private:
    BYTE body_[0x10];
};

/* the es:[bx+N] function-pointer tables (NOT vtables): */
typedef struct {                         /* iter's *vt: first/next */
    BYTE p0[4];
    void far *(far *first4)(void far *self);  /* slot 4 -> item pair */
    void far *(far *next8)(void far *self);   /* slot 8 -> item pair */
} ITAB2;
typedef struct {                         /* the f6e table: slot 4 */
    BYTE p0[4];
    void (far *fn4)(void far *self);
} ITAB4;
typedef struct {                         /* the item table: slot 0x48 */
    BYTE p0[0x48];
    BYTE (far *fn48)(void far *self, void far *it);
} ITAB48;
typedef struct {                         /* the tracked release: slot 0 */
    void (far *rel0)(void far *self, WORD flag);
} ITAB0;

void far Relay04(void far *this_)
{
    OList48 obj48;                      /* [bp-0xe] */
    LONG r1;                            /* [bp-0x6] */
    LONG r0;                            /* [bp-0xa] */
    void far *tmp12;                    /* [bp-0x12] */
    void far *tmp14;                    /* [bp-0x16] */
    WORD state;                         /* [bp-0x28] */
    WORD parked;                        /* [bp-0x34] */
    LONG selCur12;                      /* [bp-0x38] */
    LONG sel12v;                        /* [bp-0x3c] */
    void far *item;                     /* [bp-0x40] */
    void far *sel7;                     /* [bp-0x44] */
    LONG relayArgB;                     /* [bp-0x48] */
    void far *iter;                     /* [bp-0x4c] */
    LONG t;                             /* the movsx spill temp */
    void far *tmp8c;                    /* [bp-0x8c] */
    BYTE flag8d;                        /* [bp-0x8d] */
    WORD di, si;

    TrioReg55();                        /* 0x0304 ord55:0x0000 */
    state = 6;                          /* 0x0311 */
    selCur12 = 0;                       /* 0x0309 */
    sel12v = 0;                         /* 0x0323 (0x40) */
    item = (void far *)0;               /* 0x032b */
    sel7 = (void far *)0;               /* 0x0333 (0x44) */
    relayArgB = 0;                      /* 0x033b (0x48) */
    *(BYTE far *)((char far *)this_ + 0x7f) = 0;  /* 0x0346 */
    if (Probe40(this_)) {               /* 0x0351 or al,al */
        (*(ITAB4 far * far *)((char far *)this_ + 0x6e))->fn4(
            (char far *)this_ + 0x6e);  /* 0x036e add sp,4 */
    }
    Ord42Extents(this_, &r0, &r1);      /* 0x0385 add sp,0xc */
    selCur12 = (LONG)Q346(this_, r0, 0x12L, (void far *)&sel12v);
                                        /* 0x039f add sp,0x10 */
    if (selCur12 == 0) {                /* 0x03ad */
        selCur12 = *(LONG far *)((char far *)this_ + 0x2c);
                                        /* 0x03b7 */
        sel12v = 0;                     /* 0x03c0 */
    }
    iter = Ord2Find119e(
        *(void far * far *)((char far *)this_ + 0x66),
        -1L, r0 - 1L >= 0L ? r0 - 1L : 0L,
        sel12v);                        /* 0x03f3 add sp,0x10 */
    item = (*(ITAB2 far * far *)&iter)->first4((void far *)&iter);
                                        /* 0x040d slot 4 */
    while (item != (void far *)0) {     /* 0x0682 head (0x0687 jne) */
        if (selCur12 == 0 &&            /* 0x0414 */
            *(LONG far *)((char far *)item + 4) == 0x12)
            selCur12 = (LONG)item;      /* 0x0426 */
        if (sel7 == (void far *)0 &&    /* 0x042e */
            *(LONG far *)((char far *)item + 4) == 7)
            sel7 = item;                /* 0x0444 */
        for (si = 0; (LONG)(int)si <
             *(LONG far *)((char far *)this_ + 0xc); si++) {
                                        /* 0x0659 head */
            void far *it;
            t = (LONG)(int)si;          /* 0x044d the spill form */
            it = Ord24Get((char far *)this_ + 8, t);
                                        /* 0x0463 add sp,8 */
            if (*(WORD far *)((char far *)it + 0x17) == 0)
                continue;               /* 0x0474/0x0484 jne 0x658 */
            t = (LONG)(int)si;          /* 0x0488 */
            if (!(*(ITAB48 far * far *)&item)->fn48(
                    (void far *)&item, it))
                continue;               /* 0x04b4 slot 0x48, je 0x658 */
            t = (LONG)(int)si;          /* 0x04dd */
            if (*(LONG far *)((char far *)item + 4) == 4) {
                                        /* 0x04c4 the tag-4 arm */
                SetPair324(this_,
                    (char far *)Ord24Get((char far *)this_ + 0x18,
                        t) + 4, (void far *)&item, 0L,
                    *(LONG far *)((char far *)item + 4));
                                        /* 0x0506 add sp,0x14 */
            }
            if (*(LONG far *)((char far *)item + 4) == 0x13) {
                                        /* 0x0511 the 0x13 arm */
                t = (LONG)(int)si;      /* 0x052a */
                SetPair324(this_,
                    (char far *)Ord24Get((char far *)this_ + 0x18,
                        t) + 0xe, (void far *)&item, 0L,
                    *(LONG far *)((char far *)item + 4));
                                        /* 0x0553 */
            }
            if (*(LONG far *)((char far *)item + 4) == 2) {
                                        /* 0x055e the 2 arm */
                t = (LONG)(int)si;      /* 0x0577 */
                SetPair324(this_,
                    (char far *)Ord24Get((char far *)this_ + 0x18,
                        t) + 0x18, (void far *)&item, 0L,
                    *(LONG far *)((char far *)item + 4));
                                        /* 0x05a0 */
            }
            if (*(LONG far *)((char far *)item + 4) == 3 ||
                *(LONG far *)((char far *)item + 4) == 0xf ||
                *(LONG far *)((char far *)item + 4) == 0x10) {
                                        /* 0x05ab..0x05c7 the triple */
                t = (LONG)(int)si;      /* 0x05de */
                SetPair324(this_,
                    (char far *)Ord24Get((char far *)this_ + 0x18,
                        t) + 0x22, (void far *)&item, 0L,
                    *(LONG far *)((char far *)item + 4));
                                        /* 0x0603 */
            }
            if (*(LONG far *)((char far *)item + 4) == 0xe) {
                                        /* 0x060e the 0xe arm */
                t = (LONG)(int)si;      /* 0x062b */
                SetPair324(this_,
                    (char far *)Ord24Get((char far *)this_ + 0x18,
                        t) + 0x2c, (void far *)&item, 0L,
                    *(LONG far *)((char far *)item + 4));
                                        /* 0x0650 */
            }
        }
        item = (*(ITAB2 far * far *)&item)->next8((void far *)&item);
                                        /* 0x0675 slot 8 */
    }
    if (*(LONG far *)((char far *)this_ + 0x48) == selCur12)
        goto phaseC2;                   /* 0x0697 je 0x71c */
    Gate45(this_, 0x12);                /* 0x06a4 add sp,8 */
    for (di = 0; (LONG)(int)di <
         *(LONG far *)((char far *)this_ + 0xc); di++) {
                                        /* 0x06e1 head */
        t = (LONG)(int)di;              /* 0x06b0 */
        Sync45(this_, Ord24Get((char far *)this_ + 8, t));
                                        /* 0x06d8 add sp,8 */
    }
    *(LONG far *)((char far *)this_ + 0x48) = selCur12;
                                        /* 0x06f6 */
    Relay10a0(this_,
        *(void far * far *)((char far *)this_ + 0x48),
        sel12v, 0x12, (WORD)-1);        /* 0x0716 add sp,0x10 */
phaseC2:
    if (*(LONG far *)((char far *)this_ + 0x4c) == (LONG)sel7)
        goto phaseD;                    /* 0x0728 je 0x7a8 */
    if (sel7 == (void far *)0)          /* 0x072a */
        Gate45(this_, 7);               /* 0x073a add sp,8 */
    if (sel7 == (void far *)0)          /* 0x0742 */
        Sync45(this_,
            Ord24Get((char far *)this_ + 8, 0L)); /* 0x0756 add sp,8 */
    else
        Sync45(this_,
            *(void far * far *)((char far *)sel7 + 0x44));
                                        /* 0x0765 the es:[bx+0x44] pair */
    *(void far * far *)((char far *)this_ + 0x4c) = sel7;
                                        /* 0x0782 */
    Relay10a0(this_,
        *(void far * far *)((char far *)this_ + 0x4c),
        relayArgB, 7, (WORD)-1);        /* 0x07a2 add sp,0x10 */
phaseD:
    for (si = 0; (LONG)(int)si <
         *(LONG far *)((char far *)this_ + 0x1c); si++) {
                                        /* 0x09f5 head */
        t = (LONG)(int)si;              /* 0x07ad */
        void far *it = Ord24Get((char far *)this_ + 8, t);
                                        /* 0x07c3 add sp,8 */
        if (*(WORD far *)((char far *)it + 0x17) == 0)
            continue;                   /* 0x07d4/0x07e4 */
        t = (LONG)(int)si;              /* 0x07e8 */
        PairClear45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 4);
                                        /* 0x0811 add sp,8 */
        t = (LONG)(int)si;              /* 0x0819 */
        PairClear45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0xe);
                                        /* 0x0842 */
        t = (LONG)(int)si;              /* 0x084a */
        PairClear45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0x18);
                                        /* 0x0873 */
        t = (LONG)(int)si;              /* 0x087b */
        PairClear45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0x22);
                                        /* 0x08a6 */
        t = (LONG)(int)si;              /* 0x08ae */
        PairClear45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0x2c);
                                        /* 0x08d9 */
        flag8d = 0;                     /* 0x08e1 */
        t = (LONG)(int)si;              /* 0x08e9 */
        PairApply45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 4,
            4, si);                     /* 0x0914 add sp,0xc */
        t = (LONG)(int)si;              /* 0x091f */
        PairApply45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0xe,
            0x13, si);                  /* 0x094a */
        t = (LONG)(int)si;              /* 0x0955 */
        PairApply45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0x18,
            2, si);                     /* 0x0980 */
        t = (LONG)(int)si;              /* 0x098b */
        PairApply45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0x22,
            3, si);                     /* 0x09b6 */
        t = (LONG)(int)si;              /* 0x09c1 */
        PairApply45(this_,
            (char far *)Ord24Get((char far *)this_ + 0x18, t) + 0x2c,
            0xe, si);                   /* 0x09ec */
    }
    if (iter != (void far *)0) {        /* 0x0a05 */
        tmp12 = iter;                   /* 0x0a0c */
        if (tmp12 != (void far *)0) {   /* 0x0a14 */
            gInstCount += (LONG)(unsigned)EhRelease55(
                (void far *)&tmp12, 0); /* 0x0a23 add sp,6 */
            state = 0x16;               /* 0x0a35 */
            (*(ITAB0 far * far *)&tmp12)->rel0((void far *)&tmp12, 3);
                                        /* 0x0a48 add sp,6 */
            state = 0x0e;               /* 0x0a4e */
        }
        iter = (void far *)0;           /* 0x0a55 */
    }
    Sync2f8(this_);                     /* 0x0a63 add sp,4 */
    while (Probe40(this_)) {            /* 0x0afd head (0x0b0d jne) */
        tmp8c = Ord24Get((char far *)this_ + 0x6e, 0L);
                                        /* 0x0a7c add sp,8 */
        (*(ITAB4 far * far *)&tmp8c)->fn4((void far *)&tmp8c);
                                        /* 0x0a9a add sp,4 */
        tmp14 = Ord5Cut((char far *)this_ + 0x6e, 0L);
                                        /* 0x0aae add sp,8 */
        if (tmp14 != (void far *)0) {   /* 0x0abc */
            gInstCount += (LONG)(unsigned)EhRelease55(
                (void far *)&tmp14, 0); /* 0x0acb add sp,6 */
            state = 0x26;               /* 0x0add */
            (*(ITAB0 far * far *)&tmp14)->rel0((void far *)&tmp14, 3);
                                        /* 0x0af0 add sp,6 */
            state = 0x1e;               /* 0x0af6 */
        }
    }                                   /* 0x0b0d */
    *(LONG far *)((char far *)this_ + 0x34) = (LONG)Q346(this_,
        r0, -1L, (void far *)0L);       /* 0x0b21 add sp,0x10 */
    Notify2daa(this_);                  /* 0x0b3c cs-near */
    *(BYTE far *)((char far *)this_ + 0xbb) = 0;  /* 0x0b45 */
    *(WORD near *)0x14 = parked;        /* 0x0b5d the ss:[0x14] park */
}                                       /* the OList48 flag-2 release
                                         * (ord48:0x0a42) rides the
                                         * obj48 destructor */
