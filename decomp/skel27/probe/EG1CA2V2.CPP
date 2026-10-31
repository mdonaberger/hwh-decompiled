/*
 * EG1CA2.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x1ca2 - the scene
 * cast importer (fn25, 745 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn25 [0x1ca2,0x1f8b) 745 B - CastImport(p, rec LONG):
 *   CHK(0xa4) 0x01cac; si/di saved; ax=seg bx=0x1c6c, lcall seg55:0
 *   0x01cb6..0x01cc0; EH ladders 6/0xe/0x16/0x1e/0x26/0x2e at cell
 *   [bp-0x3c]; null p -> FarAlloc(0x64), je 0x1f6f (0f 84 91 02 at
 *   0x01cda); CastCount() cwde push (fn18) 0x01cde..0x01ce4;
 *   CastInit(p, 0x11, n) lcall seg21:0x1884 0x01cee..0x01cf3; vt
 *   pairs (0x1f93 + 0x1fef, seg fix 0x1f8b) 0x01cf6..0x01d0d;
 *   TextListInit(+0x44) and (+0x54) 0x01d13..0x01d3a; THE BLOCK
 *   MOVES: si=0x1e00, di=&[bp-0x86], es=ss, cld, cx=0xf, rep
 *   movsw + movsb (31 bytes from DGROUP 0x1e00 -> [bp-0x86]) and
 *   si=0x1e20 -> [bp-0xa6] 0x01d3d..0x01d5c - the two DGROUP
 *   template records copied to the stack; eax = es:[bx+8] of
 *   [bp+a] -> [bp-0x54] 0x01d5d..0x01d68; ScanFields([bp-0x52],
 *   [bp-0x54], ds:0x1e52, ss:&[bp-0x4c], ss:&[bp-0x7a], ss:&[bp-0x86])
 *   lcall seg1:0x2c65 (FUN_1000_2c65) add sp,0x14 0x01d69..0x01d89
 *   -> [bp-0x4a]; == 3 -> ok 0x01d8f..0x01d93 (je 0x1dc7); else
 *   ErrBuild7(&[bp-0x56], 0,0,0, 5, 0xffff:0x1a05, 0) lcall
 *   seg54:0xeeb 0x01dac..0x01db1 (add sp,4); RecFail10(&[bp-0x56],
 *   ds:0x19d1) lcall seg55:0x18c9 0x01db9..0x01dc4 (add sp,0x1a);
 *   ladder 6; TextListInit([bp-0x12] <- &[bp-0x86]) 0x01dcc..0x01ddc;
 *   -> [bp-0x5a]; EntryAdopt(+0x44 <- pair) seg34:0x10a6
 *   0x01de5..0x01dff; EntryRelease([bp-0x12], 2) 0x01e02..0x01e0e;
 *   DynListFetch(+0x44, [bp+c]) lcall seg34:0x1c0f 0x01e11..0x01e20
 *   -> [bp-0x50]; [bp-0x5e] = it; EntryAdopt(+0x44 <- [bp-0x5e]
 *   pair) 0x01e29..0x01e4b; ObjDrop/free ladders 0x16/0xe
 *   0x01e4e..0x01e95; ladder 0x1e; TextListInit([bp-0x26] <-
 *   &[bp-0xa6]) 0x01e9c..0x01eac -> [bp-0x62]; EntryAdopt(+0x54 <-
 *   pair) 0x01eb5..0x01ecf; EntryRelease([bp-0x26], 2) 0x01ed2..
 *   0x01ede; DynListFetch(+0x54) 0x01eeb..0x01ef3 -> [bp-0x50];
 *   [bp-0x66] = it; EntryAdopt(+0x54 <- [bp-0x66] pair)
 *   0x01ef9..0x01f1b; ObjDrop/free ladders 0x2e/0x26 0x01f1e..;
 *   byte +0x41 = 0 0x01f67; gInstCount inc 0x01f6f; return [bp-0x48].
 *
 * DATA [0x1f8b,0x1fff) 116 B (25 fixups, md5 43de4d24) ==
 * ord27@0x0dd4 byte-equal (census4 twin walk): the APIV/vt shared
 * table - 29 dword slots (25 fixed), the vt cells 0x1f93/0x1fef
 * live inside it. ZERO code bytes.
 *
 * The DGROUP 0x1e00/0x1e20 template records + ds:0x1e52 fmt +
 * seg8 0x1a05/0x19d1 error lits = the import grammar (the p1-roll2
 * AD1730 0x4f0c+0x54c slot law's callers' side).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far FarAlloc(WORD cb);
extern void far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42; the +0x44/+0x54 init calls
                              * (add sp,8); the 0x01dcc/0x01e9c calls
                              * store the result ([bp-0x5a]/[bp-0x62]) */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6; add sp,8 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c; add sp,6 */
extern void far * far DynListFetch(void far *lst);
                             /* seg34:0x1c0f - the 4-B call (push the
                              * this+0x44/0x54 pair, add sp,4); the
                              * result dx:ax -> [bp-0x50] */
extern void       far CastInit(void far *p, WORD tag, LONG n);
                             /* seg21:0x1884; add sp,0xa - n rides as
                              * the cwde'd dword (66 50) */
extern int        far CastCount(void);
                             /* fn18 @ 0x19c1 - SIGNED int: the (LONG)
                              * widening is the cwde (66 98); the
                              * target calls it push-cs (0x01cde, same
                              * trioB TU) - our split renders lcall
                              * (+1 code B, priced) */
extern WORD       far ScanFields(LONG key, void far *fmt,
                                 void far *out, void far *ra,
                                 void far *rb);
                             /* seg1:0x2c65 (FUN_1000_2c65); add sp,0x14
                              * = 20 B: pushes 0x01d69..0x01d83 = &r2
                              * (deepest), &r1, &out, ds:0x1e52, dword
                              * [bp-0x52/0x54] (the rec->[8] key) */
extern void       far errFmt1(void far *rec);
                             /* seg54:0x0eeb; the 4-B interleave call
                              * (add sp,4) of the staged error block */
extern void       far RecFail10(void far *rec, WORD z1, WORD lit,
                                LONG z2, WORD ffff, WORD z3, WORD five,
                                WORD z4, WORD z5, LONG z6);
                             /* seg55:0x18c9; add sp,0x1a - THE 13-WORD
                              * errFmt2-family ABI; here with the
                              * 0x19d1 literal (0x01dbc) */
extern char EG_FMTE52[4];                /* ds:0x1e52 - the ScanFields
                                          * fmt DGROUP-array law */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x30b; add sp,6; result movzx'd
                              * into the tally (0x01e6d) */

#define gInstCount (*(LONG near *)0x10)

/* the 31-byte template record (rep movsw cx=0xf + movsb) */
struct Rec31 {
    BYTE b[31];
};

/* the vtable-object class for the freed-list dtor vcalls (slot 0,
 * the es:[bx] form at 0x01e8a/0x01f5a); the MCD1968 armed-delete law
 * renders them as `delete` (arm/disarm states around the vcall).
 * V2 PROBE (varargs-fix sec.4 row V2, B-side): the l1/l2 guards as
 * the CTOR-RETURN-FORWARD spelling - TextListInit's return pair is
 * CONSUMED INTO the object (the q member) instead of the A-side
 * separate q1/q2 cells ([bp-0x5a]/[bp-0x62]); the guard stays a
 * tracked local (trio + ladders + park = the ≈+50 mass the row
 * prices). A-side = the staged EG1CA2 (POD l1/l2 + explicit). */
class RecVt {
public:
    virtual ~RecVt();                    /* the MCD1968 armed-delete
                                          * law: the deleting-dtor
                                          * vcall (slot 0, flag 3) is
                                          * `delete`'s render, and the
                                          * dtor-carrying class arms
                                          * the region */
    virtual void far v00(WORD flag);
};

class TLB2 {                             /* the 14-B cell + the q slot */
public:
    TLB2(void far *src) { q = TextListInit(this, src); }
    ~TLB2()             { EntryRelease(this, 2); }
    void far * far Q(void) { return q; }
private:
    void far *q;
    BYTE _pad[12];                       /* sizeof 16 = cell + q */
};

void far * far CastImport(void far *p, LONG rec)
{
    struct Rec31 r1, r2;                /* [bp-0x86], [bp-0xa6] */
    BYTE  out[14];                      /* [bp-0x4c] */
    BYTE  errrec[10];                   /* [bp-0x56] */
    WORD  nf;                           /* [bp-0x4a] */
    void far *cell;                     /* [bp-0x50] */
    void far *cellA, *cellB;            /* [bp-0x5e], [bp-0x66]: the
                                         * release-path copies */
    void far *d1, *d2;                  /* [bp-0x16], [bp-0x2a] */
    LONG  key;                          /* [bp-0x54]: rec->[8] */
    LONG  tally;                        /* [bp-0x3c] ladder cell rides
                                         * here (priced) */

    if (p == (void far *)0L) {          /* 66 83 7e 06 00 */
        p = FarAlloc(0x64);             /* 0x01cc8 -> [bp+6/8] */
    }
    if (p != (void far *)0L) {          /* or ax,dx; je 0x1f6f -> the
                                         * tally inc on ALL paths */
        CastInit(p, 0x11, (LONG)CastCount());    /* 0x01cee */
        /* the vt pair stores are TWO word stores each
         * (0x01cf6..0x01d0d) */
        *(WORD far *)((char far *)p + 2) = 0;
        *(WORD far *)((char far *)p) = 0x1f93;
        *(WORD far *)((char far *)p + 0x1a) = 0;
        *(WORD far *)((char far *)p + 0x18) = 0x1fef;
        TextListInit((char far *)p + 0x44, (void far *)0L);
                             /* 0x01d20; add sp,8 */
        TextListInit((char far *)p + 0x54, (void far *)0L);
                             /* 0x01d35; add sp,8 */
        /* THE BLOCK MOVES (0x01d3d..0x01d5c): BCC renders the struct
         * assignments as si=imm / lea di / push ss pop es / cld /
         * mov cx,0xf / rep movsw / movsb */
        r1 = *(struct Rec31 far *)MK_FP(0 /*ds*/, 0x1e00);
                             /* fetches, not arg pushes: the MK_FP form
                              * is the byte law here (les/lds reads) */
        r2 = *(struct Rec31 far *)MK_FP(0 /*ds*/, 0x1e20);
        key = *(LONG far *)((char far *)rec + 8); /* 66 8b -> -0x54 */
        nf = ScanFields(key, EG_FMTE52, &out[0], &r1, &r2);
                             /* 0x01d84; add sp,0x14 - the fmt arg is
                              * push ds; push imm16 (DGROUP-array law) */
                             /* 0x01d84; add sp,0x14 -> [bp-0x4a] */
        if (nf != 3) {                  /* cmp [bp-0x4a],3; je */
            errFmt1(&errrec[0]);        /* 0x01dac; add sp,4 */
            RecFail10(&errrec[0], 0, 0x19d1, 0L, 0xffff, 0, 5,
                      0, 0, 0L);
                             /* 0x01dbf; add sp,0x1a - THE 13-WORD
                              * errFmt2-family ABI (the PL0FF3 law) */
        }
        {                               /* g1's scope CLOSES at the
                                         * target's mid-body release
                                         * 0x01e02..0x01e0e (the dtor IS
                                         * the EntryRelease(&l1,2)) */
            TLB2 g1(&r1);               /* 0x01dd7 (V2 B-side: the ctor
                                         * consumes the return into the
                                         * q member; A-side q1 -> [bp-5a]) */
            EntryAdopt((char far *)p + 0x44,
                       *(void far * far *)((char far *)g1.Q() + 8));
                             /* 0x01de5: the q1+8 deref, add sp,8 */
        }                               /* dtor: EntryRelease(&g1,2) */
        cell = DynListFetch((char far *)p + 0x44);
                             /* 0x01e1b; add sp,4 -> [bp-0x50] */
        cellA = cell;                   /* 66 8b -> [bp-0x5e] */
        EntryAdopt((char far *)p + 0x44,
                   *(void far * far *)((char far *)cellA + 8));
                             /* 0x01e34; add sp,8 */
        d1 = cell;                      /* 66 8b -> [bp-0x16] */
        if (d1 != (void far *)0L) {     /* 0x01e56 */
            tally += (LONG)(unsigned)ObjDrop(d1, 0);
            delete (RecVt far *)d1;     /* 0x01e8a: the ARMED DELETE */
        }
        {                               /* g2's scope = the 0x01ed2..
                                         * 0x01ede mid-body release */
            TLB2 g2(&r2);               /* 0x01ea7 (V2 B-side; A-side
                                         * q2 -> [bp-0x62]) */
            EntryAdopt((char far *)p + 0x54,
                       *(void far * far *)((char far *)g2.Q() + 8));
                             /* 0x01eb5; add sp,8 */
        }                               /* dtor: EntryRelease(&g2,2) */
        cell = DynListFetch((char far *)p + 0x54);
                             /* 0x01eeb; add sp,4 -> [bp-0x50] */
        cellB = cell;                   /* 66 8b -> [bp-0x66] */
        EntryAdopt((char far *)p + 0x54,
                   *(void far * far *)((char far *)cellB + 8));
                             /* 0x01f04; add sp,8 */
        d2 = cell;                      /* 66 8b -> [bp-0x2a] */
        if (d2 != (void far *)0L) {     /* 0x01f26 */
            tally += (LONG)(unsigned)ObjDrop(d2, 0);
            delete (RecVt far *)d2;     /* 0x01f5a: the ARMED DELETE */
        }
        *(BYTE far *)((char far *)p + 0x41) = 0; /* 0x01f67 */
    }
    gInstCount += 1;                    /* 0x01f6f (ALL paths) */
    return p;                           /* park [bp-0x48] (priced) */
}

char EG_FMTE52[4] = { 0, 0, 0, 0 };      /* ds:0x1e52 stand-in */
