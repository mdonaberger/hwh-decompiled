/*
 * EC1354.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x1354 - the cast
 * member family: ctor / dtor / dup / field-dtor (fns 13-16)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn13 [0x1354,0x1507) 435 B - CastNew(tag LONG, a LONG, b LONG):
 *   CHK(0x36) 0x135e; EH ON (ladder cell [bp-0x24], module block
 *   DGROUP 0x1e00); null this -> FarAlloc(0x64) 0x01378, je 0x14ed
 *   (0f 84 5f 01 at 0x138a); fn18() cwde push (the cast-count
 *   getter, SAME-TU far) 0x138e..0x1395; CastInit(this, 0x11, n)
 *   lcall seg21:0x1884 (FUN_10a0_1884) 0x0139f..0x13a4 (add sp,0xa);
 *   vt pair #1: +2 = seg(fix 0x1f8b), = 0x1f93 literal 0x13a7..;
 *   vt pair #2 (+0x18/+0x1a): = seg(0x1f8b), = 0x1fef literal
 *   0x13b5..0x13be (BOTH vt cells inside the [0x1f8b,0x1fff) tail
 *   run - the APIV/vt shared table); TextListInit(+0x44) and
 *   (+0x54) 8-word forms 0x13c4..0x13eb; EntryAdopt(+0x44 <- [bp+a]
 *   pair) seg34:0x10a6 0x013ee..0x1410; the +0x48 dword count dec
 *   + push + vcall es:[bx+4] (list delete-one) 0x01413..0x01434;
 *   byte es:[bx] == 0x20 (space) -> skip 0x0143b..0x01442 (je
 *   0x1480); else EntryAdopt(ss:&[bp-0x12] <- ds:0x1e40) 8-word
 *   0x01449..0x01457; EntryQuery(+0x44, [bp-0x12]) 0x0145a..0x0146e;
 *   EntryRelease(ss:&[bp-0x12], 2) 0x01471..0x0147d; EntryAdopt
 *   (+0x54 <- [bp+e] pair) 0x01480..0x014a2; the +0x58 count >
 *   0x1e clamp: vcall es:[bx+4] (this+0x54, 0x1e), byte es:[bx]=0,
 *   DynListPurge(this+0x54) lcall seg34:0x1668 0x014b0..0x014e2;
 *   byte +0x41 = 0 0x014e8; gInstCount inc 0x014ed; return this.
 * fn14 [0x1507,0x1597) 144 B - CastFree(this, flag): si=flag;
 *   gInstCount dec 0x0151c; vt pairs reset (0x1f93/0x1fef both)
 *   0x01529..0x01545; DynListDtor(+0x54, 2) then (+0x44, 2) lcall
 *   seg34:0x0f3c 0x01546..0x0156b; CastDrop(this, 0) lcall
 *   seg21:0x18fa 0x0156e..0x0157b (add sp,6); test si,1 ->
 *   FarFree(this) 0x01584..0x0158f.
 * fn15 [0x15bb,0x16be) 259 B - CastDup(this, src LONG):
 *   CHK(0x2e) 0x015c5; EH ON; [bp+a]==0 -> FarAlloc(0x64), je
 *   0x1627; ladder 0xe; CastNew(local=FarAlloc result, 0, this+0x54,
 *   this+0x44) push cs; call 0x1354 0x015f8..0x01616 (add sp,0xc);
 *   tally -= 0x15 0x01619; ladder 6; result -> [bp-0x28];
 *   CastBind([bp-0x28], this) lcall seg21:0x1962 0x01643..0x0164e
 *   (add sp,8); EntryAdopt(+0x44 <- dup+0x44 pair) 0x01651..0x0167a;
 *   EntryAdopt(+0x54 <- dup+0x54 pair) 0x0167d..0x016a6; return.
 * fn16 [0x1706,0x1790) 138 B - CastFieldSet(this, src LONG, a
 *   LONG): EH ON; EntryQuery(src+0x44, [bp-0x12]) 0x01728..0x0173c;
 *   EntryQuery(this, [bp-0x12] again) 0x01744..0x01754; EntryRelease
 *   (this, 2) 0x01757..0x0176b; ladder dance; [bp-0x16] += 4 -
 *   the same-tail epilogue shape as the trio (the [bp-0x30] read at
 *   0x01780).
 *
 * The 21:0x1884/0x18fa/0x1962 family = ord21 (gid 0x10a0, auth/
 * unlock_launcher band). fns 13-16 form ONE TU (fn13 <- fn15 push-cs).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#include <stddef.h>                      /* size_t/NULL: the host parse
                                         * gate (the E2 operator new);
                                         * BCC's size_t is the same
                                         * unsigned int */

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */
extern void       far FarFree(void far *p);/* FUN_1000_3f8a */
extern void       far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0x10a6 */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void       far DynListPurge(void far *lst);
                             /* seg34:0x1668 (FUN_1108_1668); the 4-B
                              * one-arg lcall at 0x014d3 - NOT a vcall */
extern void       far DynListDtor(void far *lst, WORD flag);
                             /* seg34:0x0f3c shared list-dtor cell */
extern void       far CastInit(void far *p, WORD tag, LONG n);
                             /* seg21:0x1884 (FUN_10a0_1884); add sp,0xa
                              * - n rides as the cwde'd dword */
extern void       far CastDrop(void far *p, WORD flag);
                             /* seg21:0x18fa */
extern void       far CastBind(void far *dup, void far *src);
                             /* seg21:0x1962 */
extern int        far CastCount(void);
                             /* fn18 @ 0x19c1 (same TU). SIGNED int:
                              * the (LONG) widening is the cwde (66 98)
                              * + push eax (66 50), the GA04C4 law */

/* the embedded-list member class: the +0x44/+0x54 members are list
 * OBJECTS (each carries its own vt - the vcall slots 4) with count
 * at member+4 (0x48/0x58) and sizeof 0x10 so l54 lands at +0x54 */
class CastList {
public:
    virtual void far v00(void);
    virtual void far * far v04(LONG n);
    LONG count;                          /* member+4 = 0x48/0x58 */
    BYTE _pad[8];                        /* sizeof 0x10 */
};

/* the 0x64-byte cast object: the two list members land at +0x44 and
 * +0x54 (0x44 + 0x10) - the vcall this-pointers are the MEMBER
 * addresses (push [bp+8],[bp+6]+0x44) with the vt fetched through
 * them (les bx,es:[bx+0x44]) */
class CastRec {
public:
    BYTE _head[0x44];
    CastList l44;                        /* +0x44 */
    CastList l54;                        /* +0x54 */
};

/* ---- the varargs/EH re-render law (varargs-fix 2026-10-21) ---- */
class TLBuf {                             /* the 14-B TextList cell:
                                          * ctor = TextListInit(this,src)
                                          * dtor = EntryRelease(this,2).
                                          * CastNew's l1 target shape is
                                          * ctor 0x01449 / query 0x0145a /
                                          * RELEASE 0x01471 mid-body - the
                                          * scope closes right there */
public:
    TLBuf(void far *src) { TextListInit(this, src); }
    ~TLBuf()             { EntryRelease(this, 2); }
private:
    BYTE _pad[14];
};

extern char EC_FMTE40[4];                /* ds:0x1e40 - the DGROUP-array
                                          * law (push ds / push imm16) */

/* E2 PROBE (varargs-fix sec.4 row E2, B-side): CastDup's arm as the
 * NEW-EXPRESSION shape with a DECLARED-ONLY ctor - the ctor binding
 * is an external @CastObj@$bctr EXTDEF (no extra PUBDEF fn emitted,
 * vs an out-of-line member definition), the operator new is the
 * FarAlloc(0x64) arm, the null test + the -0x15 tally ride INSIDE the
 * armed region. Prices the ≈+90 (trio 11 + arm 10 + park 9 +
 * adopt-shape +60). A-side = the staged EC1354 (explicit FarAlloc +
 * if + push-cs CastNew). */
class CastObj {
public:
    CastObj(LONG a, LONG b);                  /* declared only; this =
                                   * the new cell (the CastNew first
                                   * arg IS the object - implicit) */
    void far * far operator new(size_t cb);   /* = FarAlloc(0x64) */
private:
    BYTE _body[0x64];
};

#define gInstCount (*(LONG near *)0x10)

void far * far CastNew(LONG tag, LONG a, LONG b)
{
    void far *l1;                        /* [bp-0x12] */
    void far *aslot;                     /* [bp-0x34]: the a copy */
    void far *bslot;                     /* [bp-0x38]: the b copy */
    LONG  tally;                         /* priced */

    if (tag == 0L) {                     /* 66 83 7e 06 00 */
        tag = (LONG)FarAlloc(0x64);      /* 0x01378 -> [bp+6/8] */
    }
    if (tag != 0L) {                     /* or ax,dx; je 0x14ed (the
                                          * alloc-fail path still falls
                                          * to the tally inc) */
        CastInit(*(void far * far *)&tag, 0x11, (LONG)CastCount());
                             /* 0x0139f; add sp,0xa */
        /* the vt pair stores are TWO word stores each
         * (0x13a7..0x13be): seg-clear word first, then the offset */
        {
            void far *p = *(void far * far *)&tag;
            *(WORD far *)((char far *)p + 2) = 0;
            *(WORD far *)((char far *)p) = 0x1f93;
            *(WORD far *)((char far *)p + 0x1a) = 0;
            *(WORD far *)((char far *)p + 0x18) = 0x1fef;
            /* the two 8-B list inits (0x13c4..0x13eb) */
            TextListInit((char far *)p + 0x44, (void far *)0L);
            TextListInit((char far *)p + 0x54, (void far *)0L);
            /* the +0x44 adopt: the a slot copy + the *(a+8) deref
             * (0x13ee..0x1410) */
            aslot = *(void far * far *)&a;
            EntryAdopt((char far *)p + 0x44,
                       *(void far * far *)((char far *)aslot + 8));
            /* the count-1 member vcall (0x1413..0x1434): the slot-4
             * vt of the +0x44 list object */
            {
                void far *seed = ((CastRec far *)p)->l44.v04(
                    ((CastRec far *)p)->l44.count - 1L);
                if ((int)(signed char)*(BYTE far *)seed != 0x20) {
                             /* mov al,es:[bx]; cwde; cmp ax,0x20
                              * (0x143b..0x1442) */
                    TLBuf l1(EC_FMTE40);
                             /* 0x01449 ctor (add sp,8; the DGROUP-array
                              * law on the fmt arg) */
                    EntryQuery((char far *)p + 0x44, &l1);
                             /* 0x0145a; add sp,8 */
                }        /* l1 dtor = EntryRelease(&l1,2) 0x01471 */
            }
            /* the +0x54 adopt: the b slot copy + the *(b+8) deref
             * (0x01480..0x014a2) */
            bslot = *(void far * far *)&b;
            EntryAdopt((char far *)p + 0x54,
                       *(void far * far *)((char far *)bslot + 8));
            /* the 0x1e clamp (0x014a5..0x014e2) */
            if (((CastRec far *)p)->l54.count > 0x1e) {
                             /* 66 26 83 7f 58 1e; jbe */
                *(BYTE far *)((CastRec far *)p)->l54.v04(0x1eL) = 0;
                             /* 66 6a 1e push; vcall slot 4; the
                              * result [0] = 0 (0x014cf) */
                DynListPurge((char far *)p + 0x54);
                             /* 0x014d3; add sp,4 - the plain 4-B
                              * lcall on &l54 */
            }
            *(BYTE far *)((char far *)p + 0x41) = 0;   /* 0x014e8 */
        }
    }
    gInstCount += 1;                     /* 0x014ed (ALL paths) */
    return *(void far * far *)&tag;
}

char EC_FMTE40[4] = { 0, 0, 0, 0 };      /* ds:0x1e40 stand-in */

void far CastFree(void far *p, WORD flag)
{
    register WORD f = flag;              /* push si; mov si,[bp+0xa] */
    gInstCount -= 1;                     /* 66 36 ff 0e 1000 */
    if (p == (void far *)0L)             /* 66 83 7e 06 00; je */
        return;
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x01529 */
    *(WORD far *)((char far *)p) = 0x1f93;
    *(WORD far *)((char far *)p + 0x1a) = 0;     /* 0x01537 */
    *(WORD far *)((char far *)p + 0x18) = 0x1fef;
    DynListDtor((char far *)p + 0x54, 2);  /* 0x01546; add sp,6 */
    DynListDtor((char far *)p + 0x44, 2);  /* 0x0155a; add sp,6 */
    CastDrop(p, 0);                      /* 0x0156e; add sp,6 */
    if (f & 1)                           /* test si,1 */
        FarFree(p);                      /* 0x01584; add sp,4 */
}

/* STAGED (probe row E2): CastDup's arm is the new-expression shape
 * (FarAlloc 0x64 + null test + push-cs CastNew ctor + the -0x15 tally
 * inside the arm), but the ctor IS this TU's CastNew - an in-TU
 * out-of-line member definition would emit its own PUBDEF function.
 * The probe prices: static-ctor binding vs free-ctor form.
 * E2 B-SIDE: the arm is `new CastObj(...)` (declared-only ctor -
 * external EXTDEF binding, no PUBDEF). */
void far * far CastDup(void far *p, LONG src)
{
    CastObj far *co;                     /* [bp-4/6], the armed cell */
    void far *res;                       /* [bp-0x26/0x28] */
    void far *lcell;                     /* [bp-0x2a/0x2c] (p+0x44) */
    void far *lcell2;                    /* [bp-0x2e/0x30] (p+0x54) */
    LONG  tally;                         /* priced */

    if (src == 0L) {                     /* 66 83 7e 0a 00; jne 0x1635 */
        co = new CastObj((LONG)((char far *)p + 0x44),
                         (LONG)((char far *)p + 0x54));
                             /* alloc push 0x64 + or ax,dx; je; ARM;
                              * external ctor call (the this pair rides
                              * the member convention); DISARM - the
                              * MA18B2 geometry with the EXTDEF
                              * binding (0x015f8..0x01616's target
                              * block) */
        if (co != NULL)
            gInstCount -= 0x15;          /* 66 36 83 2e 1000 15 - inside
                                          * the armed region */
        res = co;                        /* dx/ax -> [bp-0x26/28] */
    } else {
        res = *(void far * far *)&src;   /* 66 8b 46 0a */
    }
    CastBind(res, p);                    /* 0x01649; add sp,8 */
    /* the two adopts deref slot+8 (0x01651..0x016a6) */
    lcell = (char far *)p + 0x44;
    EntryAdopt((char far *)res + 0x44,
               *(void far * far *)((char far *)lcell + 8));
    lcell2 = (char far *)p + 0x54;
    EntryAdopt((char far *)res + 0x54,
               *(void far * far *)((char far *)lcell2 + 8));
    return res;                          /* park [bp-0x24] (priced) */
}

void far CastFieldSet(void far *p, LONG src, LONG a)
{
    void far *l1;                        /* [bp-0x12] */
    LONG  tally;                         /* [bp-0x16] += 4: 0x01778 */

    EntryQuery((char far *)((char far *)src + 0x44), &l1);
                             /* 0x01728; add sp,8 */
    EntryQuery(p, &l1);                  /* 0x01744; add sp,8 */
    EntryRelease(p, 2);                  /* 0x0176b; add sp,6 - the
                                          * dx:ax ret-save pair rides
                                          * the ladder (priced) */
    tally += 4;                          /* 0x01778 add/adc */
    (void)a;
}
