/*
 * OO2F79.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x2f79 - the cell trio
 * + the 1493-B scanner (fns 44-47)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * WALK ARTIFACT (roll-6 section 0, row 16): fn47's TRUE span
 * [0x3365,0x393a) 1493 B (the census run [0x3444,0x39be) splits into
 * continuation + the [0x393a,0x39be) 132 B data residue).
 *
 * R2 2026-10-22 (cmpwin4 collapse pass): fn47 renders the full
 * literal rescan per the fndump rows -
 *   head 0x3365..0x3477: frame 0xce; state cell [bp-0x74]; the
 *   OList48 local (ord48:0x09d2); Ord42Extents; [-0x84] = r0; the
 *   ord2:0x119e Find (-1L, this->[0x66] pair) -> the iter; the two
 *   ord34:0x12cc sub-list inits ([bp-0x1e]/[bp-0x2e] from r0 - r1
 *   idx) + the 0x80-block init ([bp-0x3e]); flag [bp-0xa1] = 0.
 *   THE WALK 0x347a..0x37c3 (while it != 0): slot 0x10 -> [-0x8c];
 *   if ([-0x8c] > pos): Grow34(&[bp-0x3e], d+2); [-0x98] = buf->[8];
 *   the ord2:0x0bde 14-word insert (0,0,0, sel, pos, idpair,
 *   this->[0x66]); Ord34End1; EntryQuery34 x2 (buf->[0] into
 *   [bp-0x1e]/[bp-0x2e]); the tag-0x11 arm (state 0xe: Ord26:0x1ab7
 *   + EntryQuery34 + flag-2 release + slot 0x10 -> [-0xa0];
 *   AllocCopy4080(lo+1) -> [-0x9c]; if copy: the 17-word rec init
 *   ([bp-0xd0..-0xb2] the 0/0/0/-1x4/9/1/1 ladder) + RecInit47eb
 *   (the reg-arg form, priced) + the slot-0x14 call (the rec rides
 *   the caller frame - the twin-call FLAG-b family, priced); state
 *   0x16; TextListInit34(&[bp-0x5e], sub2); EntryQuery34(&[bp-0x2e],
 *   sub3); release); Ord51:0x1e1e probe; the [bp-0xa1] flag 0xf84
 *   cs-arms; Writer39be(this, &[bp-0x1e], &[bp-0x2e], cur, sel)
 *   cs-call x2 (0x370e/0x388f); Ord34:0x163c flushes; cur = sel+1;
 *   the tag-5/tag-9 arms; slot 0x38 (&it, sel); slot 8 (Next).
 *   tail 0x37c4..0x3939: the pos-vs-end Grow34 + insert + queries +
 *   Writer39be; the iter release ladder (EhRelease55 + movzx add +
 *   slot-0 flag-3 release); the four flag-2 releases (buf3e, l2e,
 *   l1e, OList48); the ss:[0x14] park.
 *
 * fn44 [0x2f79,0x2ff5) 124 B - the cell reader (zero-frame): reads
 *   this->[+0x80]/[+0x88] + the [0x4f4c] pair (fndump 3591-3632).
 * fn45 [0x2ff5,0x304e) 89 B - the cell setter (zero-frame): the
 *   [+0x88] gate write (fndump 3633-3662).
 * fn46 [0x3080,0x30ea) 106 B - the far-sync (frame 0x40; si saved):
 *   the [0x4f4c] walk + the Sync45 tail (fndump 3663-3706); called
 *   cs-near from OK1417's fn17.
 *
 * RUNS: [0x304e,0x3080) 50 B (8b4f4c5b) = the 50-B EH-BLOCK TWIN;
 *   [0x30ea,0x3365) 635 B (ff6e0d00) fn47's EH module block;
 *   [0x393a,0x39be) 132 B the fn47 data residue.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void  far Ord48Ctor(void far *obj);      /* ord48:0x09d2 add sp,4 */
extern void  far Ord48Dtor(void far *obj, WORD flag);
                             /* ord48:0x0a42 add sp,6 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */
extern void  far Ord42Extents(void far *this_, void far *r0,
                              void far *r1);    /* ord42:0x3be5 add sp,0xc */
extern void far * far Ord2Find119e(void far *sel, LONG step, LONG to,
                                   LONG from);
                             /* ord2:0x119e add sp,0x10 -> dx:ax */
extern void  far Ord2Ins66(void far *sel, LONG z1, LONG z2, LONG z3,
                           LONG a, LONG b, void far *scratch);
                             /* ord2:0x0bde add sp,0x1c */
extern void  far SubInit12cc(void far *dst, LONG idx);
                             /* ord34:0x12cc add sp,8 */
extern void  far Grow34(void far *buf, LONG cb);
                             /* ord34:0x13e5 add sp,8 */
extern void  far Ord34End1(void far *buf);      /* ord34:0x1668 add sp,4 */
extern void  far EntryQuery34(void far *a, void far *b);
                             /* ord34:0x1486 add sp,8 */
extern void  far EntryRelease34(void far *obj, WORD flag);
                             /* ord34:0x0f3c add sp,6 */
extern void  far Flush34(void far *buf);        /* ord34:0x163c add sp,4 */
extern void far * far TextListInit34(void far *dst, void far *src);
                             /* ord34:0x0e42 add sp,8 -> dx:ax (the
                              * 0x3671 capture: [-0xae]/[-0xac]) */
extern void  far Ord26Add1ab7(void far *l, void far *it);
                             /* ord26:0x1ab7 add sp,8 */
extern void far * far AllocCopy4080(WORD cb);
                             /* ord1:0x4080 add sp,2 -> dx:ax */
extern void  far Delete1(void far *p);          /* ord1:0x3f8a add sp,4 */
extern WORD  far EhRelease55(void far *obj, WORD flag);
                             /* ord55:0x030b add sp,6 -> ax */
extern BYTE  far Probe51e1e(void far *it);      /* ord51:0x1e1e -> al */
extern void  far AnchorF84(void far *this_, LONG sel);
                             /* ord44:0xf84 cs-near add sp,8 */
extern void  far Writer39be(void far *this_, void far *r0,
                            void far *r1, LONG a, LONG b);
                             /* ord44:0x39be cs-near add sp,0x14 (fn48) */
extern void  far RecInit47eb(LONG z1, LONG z2, LONG z3, void far *src,
                             void far *dst);
                             /* ord1:0x47eb - the REAL form passes
                              * (ax=ss:&rec, dx=ss, cx=0x22) in
                              * REGISTERS with these stack words; the
                              * C spelling is priced */

#define gInstCount (*(LONG near *)0x10)
#define DG_4f4c   (*(void far * near *)0x4f4c) /* the world handle */

class OList48v {                         /* [bp-0xe] fn47's tracked local */
public:
    OList48v();                          /* ord48:0x09d2(&obj) */
    ~OList48v();                         /* ord48:0x0a42(&obj, 2) */
private:
    BYTE body_[0x10];
};

/* the es:[bx+N] walk tables: */
typedef struct {
    BYTE p0[4];
    void far *(far *first4)(void far *self);   /* slot 4 */
    void far *(far *next8)(void far *self);    /* slot 8 */
    void far *(far *at10)(void far *self);     /* slot 0x10 */
    void far *(far *add14)(void far *self);    /* slot 0x14 (the rec
                                * rides the caller frame - priced) */
    BYTE p18[0x20];
    void (far *put38)(void far *self, LONG sel);  /* slot 0x38 */
} WVT47;
typedef struct {                         /* the tracked release */
    void (far *rel0)(void far *self, WORD flag);
} ITAB0r;
typedef struct { BYTE f[17]; } SCANTAB;  /* the 34-B rec */

LONG far CellRead2f79(void far *this_)
{
    return *(LONG far *)((char far *)this_ + 0x88);
}

void far CellSet2ff5(void far *this_, LONG v)
{
    *(LONG far *)((char far *)this_ + 0x88) = v;
}

void far FarSync3080(void far *this_)
{
    WORD si;                            /* 0x3092 */
    TrioReg55();
    Sync45(this_, (void far *)0L);      /* slot render */
}

void far Scan3365(void far *this_)
{
    OList48v obj48;                     /* [bp-0xe] fn47 */
    LONG r1;                            /* [bp-6] */
    LONG r0;                            /* [bp-0xa] */
    void far *l1e;                      /* [bp-0x1e] */
    void far *l2e;                      /* [bp-0x2e] */
    BYTE buf3e[0x30];                   /* [bp-0x3e] the 0x80 block */
    void far *l4e;                      /* [bp-0x4e] */
    void far *l5e;                      /* [bp-0x5e] */
    LONG tmp62;                         /* [bp-0x62] */
    WORD state;                         /* [bp-0x74] */
    WORD parked;                        /* [bp-0x80] */
    LONG cur;                           /* [bp-0x84] */
    void far *iter;                     /* [bp-0x88] */
    LONG sel;                           /* [bp-0x8c] */
    LONG pos;                           /* [bp-0x90] */
    LONG endr;                          /* [bp-0x94] */
    WORD idw;                           /* [bp-0x96] */
    LONG id;                            /* [bp-0x98] */
    void far *it;                       /* [bp-0xa6] */
    void far *sub;                      /* [bp-0xaa] */
    void far *sub3;                     /* [bp-0xae] */
    void far *copy;                     /* [bp-0x9c] */
    BYTE flag;                          /* [bp-0xa1] */
    SCANTAB rec;                        /* [bp-0xd0] the 0x22 rec */
    WORD i;

    TrioReg55();                        /* 0x337e */
    state = 6;                          /* 0x3382 */
    Ord42Extents(this_, &r0, &r1);      /* 0x33a4 add sp,0xc */
    cur = r0;                           /* 0x33ac */
    iter = Ord2Find119e(
        *(void far * far *)((char far *)this_ + 0x66),
        -1L, r1, r0);                   /* 0x33cb add sp,0x10 */
    sel = 0;                            /* 0x33db */
    pos = 0;                            /* 0x33e4 */
    endr = r1;                          /* 0x33ed */
    SubInit12cc(&l1e, r0 - r1);         /* 0x3406 add sp,8 */
    SubInit12cc(&l2e, r0 - r1);         /* 0x341e */
    SubInit12cc(&buf3e, 0x80L);         /* 0x3431 */
    flag = 0;                           /* 0x3439 */
    id = *(LONG far *)((char far *)&buf3e + 8);   /* 0x343e */
    cur = r0;                           /* 0x3447 */
    it = (*(WVT47 far * far *)&iter)->first4((void far *)&iter);
                                        /* 0x345f slot 4 */
    pos = r0;                           /* 0x3472 */
    while (it != (void far *)0) {       /* 0x37ba head */
        sel = (LONG)(*(WVT47 far * far *)&iter)->at10(
            (void far *)&iter);         /* 0x3489 slot 0x10 */
        if (sel > pos) {                /* 0x349d */
            Grow34(&buf3e, sel - pos + 2L);       /* 0x34bb add sp,8 */
            id = *(LONG far *)((char far *)&buf3e + 8);   /* 0x34c3 */
            Ord2Ins66(
                *(void far * far *)((char far *)this_ + 0x66),
                0L, 0L, 0L, sel, pos, (void far *)&id);
                                        /* 0x34f2 add sp,0x1c */
            Ord34End1(&buf3e);          /* 0x34ff add sp,4 */
            EntryQuery34(&buf3e, &l1e); /* 0x3511 add sp,8 */
            EntryQuery34(&buf3e, &l2e); /* 0x3523 */
        }
        if (*(LONG far *)((char far *)it + 4) == 0x11L) {
                                        /* 0x352f the 0x11 arm */
            state = 0x0e;               /* 0x353a */
            Ord26Add1ab7(&l4e, it);     /* 0x354c add sp,8 */
            EntryQuery34(&l4e, &l1e);   /* 0x355d */
            EntryRelease34(&l4e, 2);    /* 0x356c add sp,6 */
            sub = (*(WVT47 far * far *)&it)->at10((void far *)&it);
                                        /* 0x3583 slot 0x10 */
            copy = AllocCopy4080(
                (WORD)(*(LONG far *)&sub + 1));   /* 0x3598 add sp,2 */
            if (copy != (void far *)0L) {         /* 0x35a8 */
                for (i = 0; i < 17; i++)          /* 0x35b2..0x3612 */
                    rec.f[i] = 0;
                rec.f[3] = (WORD)-1; rec.f[4] = (WORD)-1;
                rec.f[5] = (WORD)-1; rec.f[6] = (WORD)-1;
                rec.f[7] = 9; rec.f[13] = (WORD)-1;
                rec.f[14] = 1; rec.f[15] = (WORD)-1;
                rec.f[16] = 1;
                RecInit47eb(0L, 0L, 0L, copy, &rec);
                                        /* 0x3632 the reg-arg form */
                it = (void far *)(*(WVT47 far * far *)&it)->add14(
                    (void far *)&it);   /* 0x3646 the rec rides the
                                        * caller frame (priced) */
                state = 0x16;           /* 0x3657 */
                sub3 = TextListInit34(&l5e, sub); /* 0x3669 + 0x3671
                                        * the dx:ax capture */
                EntryQuery34(&l2e, sub3);         /* 0x3686 */
                EntryRelease34(&l5e, 2);          /* 0x3695 */
            }
        }
        if (copy != (void far *)0L) {   /* 0x369d */
            Delete1(copy);              /* 0x36ad add sp,4 */
            copy = (void far *)0L;      /* 0x36b5 */
        }
        if (Probe51e1e(it)) {           /* 0x36c6 or al,al */
            if (flag != 0) {            /* 0x36d4 */
                AnchorF84(this_, sel);  /* 0x36e7 cs add sp,8 */
                flag = 0;               /* 0x36ed */
            }
            Writer39be(this_, &l1e, &l2e, cur, sel);
                                        /* 0x370e cs add sp,0x14 */
            Flush34(&l1e);              /* 0x3719 add sp,4 */
            Flush34(&l2e);              /* 0x3726 */
            cur = sel + 1L;             /* 0x372e */
            if (flag != 0 &&            /* 0x373a/0x3745 */
                *(LONG far *)((char far *)it + 4) != 5L) {
                AnchorF84(this_, sel);  /* 0x3759 cs */
                flag = 0;
            }
            if (*(LONG far *)((char far *)it + 4) == 9L)
                flag = 1;               /* 0x3770 */
            (*(WVT47 far * far *)&it)->put38((void far *)&it, sel);
                                        /* 0x3789 add sp,8 */
        }
        it = (*(WVT47 far * far *)&iter)->next8((void far *)&iter);
                                        /* 0x379f slot 8 */
        pos = sel + 1L;                 /* 0x37ae */
    }
    if (pos > endr)                     /* 0x37ce jg */
        goto releases;                  /* 0x3895 */
    Grow34(&buf3e, endr - pos + 1L);    /* 0x37e5 add sp,8 */
    id = *(LONG far *)((char far *)&buf3e + 8);   /* 0x37ed */
    Ord2Ins66(
        *(void far * far *)((char far *)this_ + 0x66),
        0L, 0L, 0L, endr, pos, (void far *)&id);
                                        /* 0x381c add sp,0x1c */
    Ord34End1(&buf3e);                  /* 0x382a */
    EntryQuery34(&buf3e, &l1e);         /* 0x383c */
    EntryQuery34(&buf3e, &l2e);         /* 0x384e */
    if (flag != 0) {                    /* 0x3855 */
        AnchorF84(this_, sel);          /* 0x3868 cs */
        flag = 0;
    }
    Writer39be(this_, &l1e, &l2e, cur, endr);
                                        /* 0x388f cs add sp,0x14 */
releases:
    if (iter != (void far *)0) {        /* 0x3895 */
        tmp62 = (LONG)iter;             /* 0x389d */
        if (tmp62 != 0) {               /* 0x38a6 */
            gInstCount += (LONG)(unsigned)EhRelease55(
                (void far *)&tmp62, 0); /* 0x38b5 add sp,6 */
            state = 0x26;               /* 0x38c7 */
            (*(ITAB0r far * far *)&tmp62)->rel0((void far *)&tmp62, 3);
                                        /* 0x38da add sp,6 */
            state = 0x1e;               /* 0x38e0 */
        }
        iter = (void far *)0;           /* 0x38e7 */
    }
    EntryRelease34(&buf3e, 2);          /* 0x38f7 add sp,6 */
    EntryRelease34(&l2e, 2);            /* 0x3906 */
    EntryRelease34(&l1e, 2);            /* 0x3915 */
    Ord48Dtor(&obj48, 2);               /* 0x3924 */
    *(WORD near *)0x14 = parked;        /* 0x392f the ss:[0x14] park */
}

/* The RUNS [0x304e,0x3080) (8b4f4c5b, the 50-B twin), [0x30ea,0x3365)
 * (ff6e0d00) and [0x393a,0x39be) (residue) are DATA - cited. */
