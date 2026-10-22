/*
 * FD07BA.CPP - MAIN16.DLL gid 0x10d8 ord 28 @ 0x07ba - the 0x46-class
 * sprite family: ctor / dtor / dup / formatter / combiner
 * (fns 23-27)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord28.bin,
 * base 0x10d80000.
 *
 * fn23 [0x07ba,0x0836) 124 B - SpriteNew(this LONG, tag WORD):
 *   CHK(0); EH OFF; null this -> FarAlloc(0x46) 0x07d2..0x07e4 (je
 *   0x826); fn28() cwde push (the class-id getter, SAME-TU near)
 *   0x07e6..0x07ec; SpriteInit(this, 0xd, n) lcall seg9:0x9ac
 *   (FUN_1040_09ac) 0x07f7..0x07fc (add sp,0xe); vt pair +2=seg(fix
 *   seg0x1c@0xcc6 = SELF), = 0xcce literal; vt2 +0x18/+0x1a =
 *   0xd2a literal 0x080d..0x0816; +0x44 = [bp+a] 0x081c..0x0822;
 *   gInstCount inc; return this.
 * fn24 [0x0836,0x089e) 104 B - SpriteFree(this, flag): si=flag;
 *   gInstCount dec; vt pairs reset (0xcce/0xd2a) 0x0858..0x0874;
 *   SpriteDrop(this, 0) lcall seg9:0xa50 (FUN_1040_0a50) 0x0875..
 *   0x0882 (add sp,6); test si,1 -> FarFree 0x088b..0x0896.
 * fn25 [0x08c2,0x096e) 172 B - SpriteDup(this, src LONG): CHK(0x26);
 *   EH ON (cell [bp-0x18], ladders 0xe/6); [bp+a]==0 -> FarAlloc
 *   (0x46), je 0x921; ladder 0xe; SpriteNew(local, [bp+6]->+0x44)
 *   push cs; call 0x07ba 0x08ff..0x0910 (add sp,6); tally -= 0xd;
 *   ladder 6; result -> [bp-0x28]; SpriteBind([bp-0x28], this)
 *   lcall seg9:0xb32 (FUN_1040_0b32) 0x0937..0x0948 (add sp,8);
 *   +0x44 swap: [bp-0x28]->+0x44 = this->+0x44 0x094b..0x0958;
 *   return [bp-0x28].
 * fn26 [0x09b6,0x0a92) 220 B - SpriteFmt(this, src LONG): CHK(0xb2);
 *   EH ON (cell [bp-0x24], ladders 6/0xe/0x16); [bp+a]->+0x44 word
 *   push; RecFmt(&[bp-0xb4], ds:0x1fe4, 0xd) lcall seg1:0x2bdf
 *   0x09e6..0x09eb (add sp,0xc) -> [bp-0x32]; == -1 -> ErrBuild7
 *   (0xffff:0x1bf3) lcall seg54:0xf2e 0x0a0e..0x0a13; RecFail10
 *   (ds:0x1bbf) lcall seg55:0x18c9 0x0a21..0x0a26 (add sp,0x1a);
 *   ladder 6; TextListInit([bp-0x12] <- &[bp-0xb4]) 0x0a2e..0x0a3e;
 *   ladder 0xe; EntryQuery(this, [bp-0x12]) lcall seg34:0xfa8
 *   0x0a46..0x0a56; ladder 0x16; EntryRelease(this, 2) 0x0a59..;
 *   tally += 4; return [bp-0x30].
 * fn27 [0x0ae4,0x0b9b) 183 B - SpriteJoin(this, src LONG): CHK(0x3e);
 *   EH ON (cell [bp-0x34], ladders 6/0xe/0x16); the DOUBLE combine:
 *   MenuEntryInitKey1(this, ds:0x1ff2, src+0x2c) push cs; call 0x0737
 *   (fn22 = the trio InitKey1, the LANDED 3-arg $qnvt1t1 form, 001-r1)
 *   0x0b24..0x0b28 (add sp,0xc); MenuEntryInitList1(&l2, &l1,
 *   src+0x1c) push cs; call 0x05a6 (fn20 = trio InitList1, the LANDED
 *   3-arg form) 0x0b34..0x0b38; EntryRelease
 *   ([bp-0x12], 2) lcall seg34:0xf3c 0x0b3b..0x0b47; ladder 0xe;
 *   EntryQuery(this, [bp-0x22]) lcall seg34:0xfa8 0x0b4f..0x0b5f;
 *   ladder 0x16; EntryRelease([bp-0x22], 2) 0x0b62..0x0b7b; tally
 *   [bp-0x26] += 4; return [bp-0x40].
 *
 * The 0x46-byte class + the ds:0x1fe4/0x1ff2 fmt lits (DGROUP, this
 * band) = the sprite-name grammar. fns 23-27 form ONE TU with the
 * trio (push-cs chain 0x07ba <- 0x090d; 0x0b24 -> 0x0737).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#include <stddef.h>                      /* size_t/NULL: the host
                                         * parse gate; BCC's size_t
                                         * is the same unsigned int */

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern BYTE err10[10];                  /* fn26's [bp-0x34] error cell */
extern void far * far FarAlloc(WORD cb);
extern void       far FarFree(void far *p);
extern void       far SpriteInit(void far *p, WORD tag, LONG n);
                             /* seg9:0x09ac (FUN_1040_09ac); add sp,0xa:
                              * the n arg rides as the cwde'd dword
                              * (66 50 push eax at 0x07ed) */
extern void       far SpriteDrop(void far *p, WORD flag);
                             /* seg9:0x0a50 */
extern void       far SpriteBind(void far *dup, void far *src);
                             /* seg9:0x0b32 */
extern int        far SpriteClass(void);
                             /* fn28 @ 0x0b9b (same TU; PROTOTYPE-ONLY
                              * at fn23's compile point -> plain lcall
                              * 0x07e6, not the push-cs form). SIGNED
                              * int: the (LONG) widening is the cwde
                              * (66 98) + push eax (66 50), the
                              * GA04C4 ColorIndex law */
extern WORD       far RecFmt(void far *buf, void far *fmt, WORD a,
                             WORD b);
                             /* seg1:0x2bdf - 12-B ABI (add sp,0xc):
                              * pushes 0x09d3..0x09e5 = src->[0x44]
                              * word (deepest), 6a 0d, ds:0x1fe4,
                              * ss:&buf */
extern void       far errFmt1(void far *rec);
                             /* seg54:0x0f2e - the 4-B interleave call
                              * (add sp,4) of the staged block
                              * 0x09f7..0x0a13 */
extern void       far RecFail10(void far *rec, WORD z1, WORD lit,
                                LONG z2, WORD ffff, WORD z3, WORD five,
                                WORD z4, WORD z5, LONG z6);
                             /* seg55:0x18c9 - THE 13-WORD ABI (add
                              * sp,0x1a), the errFmt2 family (PL0FF3
                              * law): pushes 0x09f7..0x0a0d stage the
                              * 11-word block (66 6a 00 / 6a 00 / 6a 00
                              * / 6a 05 / 68 0000 / 68 ffff / 66 6a 00 /
                              * ss:lea&rec), call #1 (errFmt1) eats the
                              * TOP pair (add sp,4), then ss:&rec AGAIN
                              * + 68 0000 + 68 bf1b complete call #2's
                              * low args 0x0a16..0x0a26; add sp,0x1a
                              * cleans the 9 carried + 4 words. The
                              * contiguous typed 13-word render pushes
                              * the same 26 stack bytes - PL0FF3 §2(2):
                              * mass matches, only the ORDER differs. */
extern void       far TextListInit(void far *buf, void far *src);
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x0fa8 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern void far * far MenuEntryInitList1(void far *node,
                              void far *list, void far *key);
                             /* fn20 @ 0x05a6 (trio TU ZJ05A6) - THE
                              * LANDED GA0048 FORM ($qnvt1t1, 131 B,
                              * target-matched; the band is the law,
                              * 001-r1): THREE far slots = 12 B, add
                              * sp,0xc cleans its OWN 12. fn27's site
                              * is (l2, l1, src+0x1c) - the 8-B
                              * reading's "carried dirt" pair is the
                              * key arg */
extern void far * far MenuEntryInitKey1(void far *node,
                              void far *dead, void far *key);
                             /* fn22 @ 0x0737 - THE LANDED GA0048 FORM
                              * ($qnvt1t1): (node, dead, key) with the
                              * middle slot never read (GA0048's
                              * `dead` law) = (this, FD_FMT_E2,
                              * src+0x2c); the 4-arg reading's k2 slot
                              * is List1's key, pushed at ITS site.
                              * Spelling verbatim HC13D5/FX0A1E */

/* ---- the varargs/EH re-render law (varargs-fix 2026-10-21) ----------
 * The window proved fn25/fn26/fn27 carry the target's EH registration
 * trio + {6,0xe,0x16} state ladders + the park tail (eh-shape-2026-10-20
 * INSERT1 law: dtor-carrying class locals arm the machinery). The
 * staged drafts rendered every local as POD + free calls, so BCC armed
 * nothing - the collapse. Shapes below are the in-repo-proven
 * spellings: MA18B2 (new-expression arm), MCD1968 (armed delete),
 * INSERT1 (dtor-carrying local with per-object +8 states). */
class SpriteObj {
                             /* the 0x46 sprite as a new-expression
                              * arm (fn25 SpriteDup; MA18B2 law): the
                              * target's FarAlloc + or ax,dx; je null
                              * test IS the operator-new shape, the
                              * push-cs SpriteNew call is the ctor,
                              * the -0xd tally rides INSIDE the arm */
public:
    SpriteObj(WORD tag);                 /* = SpriteNew(this, tag) */
    ~SpriteObj();                        /* handed to the list - never
                                          * run on the normal path */
    void far * far operator new(size_t cb);   /* = FarAlloc(0x46);
                                          * returns NULL on exhaustion */
private:
    BYTE _body[0x46];                    /* sizeof 0x46 = the push 0x46
                                          * allocator arg (0x08e6) */
};

class TLBuf {                             /* the 14-B TextList cell
                                          * family (l1/l2 [bp-0x12]/
                                          * [bp-0x22]): ctor =
                                          * TextListInit(this, src),
                                          * dtor = EntryRelease(this,2)
                                          * - the INSERT1 shape (state
                                          * +8 per completed object).
                                          * fn26/fn27 do NOT consume
                                          * TextListInit's return pair,
                                          * so the ctor discards it
                                          * (no [bp-x] store) */
public:
    TLBuf(void far *src) { TextListInit(this, src); }
    ~TLBuf()             { EntryRelease(this, 2); }
private:
    BYTE _pad[14];                       /* sizeof 14 = the cell */
};

/* the DGROUP fmt literals (ds:0x1fe4 / ds:0x1ff2): the target args
 * are push ds / push imm16 DGROUP-offset fixups - the MEI1380A
 * GD_WARNSTR law renders exactly that from an in-TU char array; the
 * MK_FP literal form renders the 6-B 66 68 imm32 dword push (-2 B
 * per site was part of the collapse) */
extern char FD_FMT_E4[4];                /* ds:0x1fe4 (fn26) */
extern char FD_FMT_E2[4];                /* ds:0x1ff2 (fn27) */

#define gInstCount (*(LONG near *)0x10)

void far * far SpriteNew(LONG thisp, WORD tag)
{
    /* the target reuses the ARG SLOTS as the locals (mov [bp+6],ax
     * 0x07dc) - the source assigns the argument itself; the alloc
     * rides the if-condition so BCC tests the dx:ax pair directly
     * (or ax,dx 0x07d8) instead of re-reading the slot */
    if (thisp == 0L) {                          /* 66 83 7e 06 00 */
        if ((thisp = (LONG)FarAlloc(0x46)) == 0L)
            return *(void far * far *)&thisp;
    }
    SpriteInit(*(void far * far *)&thisp, 0xd,
               (LONG)SpriteClass());            /* 0x07f7: cwde;
                                                 * push eax = the dword
                                                 * n arg */
    /* the vt pair stores are TWO word stores each (0x07ff..0x081a):
     * the seg-clear word first, then the offset literal. NO pointer
     * local: each store derives les bx,[bp+6] from the arg slot
     * itself (the band-span-2026-10-21 -12: the [bp-6] copy made
     * BCC reserve chkstk locals AND duplicate the load) */
    *(WORD far *)((char far *)*(void far * far *)&thisp + 2) = 0;
    *(WORD far *)((char far *)*(void far * far *)&thisp) = 0xcce;
    *(WORD far *)((char far *)*(void far * far *)&thisp + 0x1a) = 0;
    *(WORD far *)((char far *)*(void far * far *)&thisp + 0x18) = 0xd2a;
    *(WORD far *)((char far *)*(void far * far *)&thisp + 0x44) = tag;
    gInstCount += 1;                     /* 66 36 ff 06 1000 */
    return *(void far * far *)&thisp;    /* dx:ax = [bp+8]/[bp+6] */
}

void far SpriteFree(void far *p, WORD flag)
{
    register WORD f = flag;              /* push si; mov si,[bp+0xa] */
    gInstCount -= 1;                     /* 66 36 ff 0e 1000 */
    if (p == (void far *)0L)             /* 66 83 7e 06 00; je */
        return;
    *(WORD far *)((char far *)p + 2) = 0;        /* 0x0858 */
    *(WORD far *)((char far *)p) = 0xcce;
    *(WORD far *)((char far *)p + 0x1a) = 0;     /* 0x0866 */
    *(WORD far *)((char far *)p + 0x18) = 0xd2a;
    SpriteDrop(p, 0);                    /* 6a 00; add sp,6 */
    if (f & 1)                           /* test si,1 */
        FarFree(p);                      /* add sp,4 */
}

void far * far SpriteDup(void far *p, LONG src)
{
    void far *dup;                       /* [bp-4/6], the FarAlloc cell */
    SpriteObj far *sd;                   /* the new-expression arm */
    void far *res;                       /* [bp-0x26/0x28], the result
                                          * slot pair */
    LONG  tally;                         /* priced: never in _TEXT */

    if (src == 0L) {                     /* 66 83 7e 0a 00; jne 0x92f */
        sd = new SpriteObj(
                 *(WORD far *)((char far *)p + 0x44));
                             /* 0x08e6 alloc (push 0x46) -> or ax,dx;
                              * je 0x921 (the operator-new null test);
                              * ARM 0xe; ctor = the push-cs SpriteNew
                              * call 0x090c; DISARM 6 - the MA18B2
                              * geometry */
        if (sd != NULL)
            gInstCount -= 0xd;           /* 66 36 83 2e 1000 0d - inside
                                          * the armed region */
        dup = sd;                        /* dx/ax -> [bp-4/6] */
        res = dup;                       /* -> [bp-0x26/28] join */
    } else {
        res = *(void far * far *)&src;   /* 66 8b 46 0a join */
    }
    SpriteBind(res, p);                  /* 0x0937; add sp,8 */
    *(WORD far *)((char far *)res + 0x44) =
        *(WORD far *)((char far *)p + 0x44);          /* 0x094b */
    return res;                          /* dx:ax = [bp-0x26/28] */
}

void far SpriteFmt(void far *p, LONG src)
{
    BYTE  buf[0xac];                     /* [bp-0xb4] */
    WORD  fh;                            /* [bp-0x32] */
    BYTE  errrec[10];                    /* [bp-0x34], the RecFail10
                                          * record (shares the frame
                                          * with the dead fh cell) */
    LONG  tally;                         /* [bp-0x16] += 4 survives:
                                          * 0x0a7a add/adc */

    fh = RecFmt(buf, FD_FMT_E4, 0xd,
                *(WORD far *)((char far *)(void far *)src + 0x44));
                             /* 0x09d3..0x09eb: les bx,[bp+0xa];
                              * push es:[bx+0x44] (deepest), 6a 0d,
                              * push ds; push 0x1fe4 (the DGROUP-array
                              * law), ss:&buf - FOUR args, 12 B */
    if (fh == (WORD)-1) {                /* cmp [bp-0x32],-1 */
        errFmt1(&errrec[0]);             /* 0x0a0e; add sp,4 - the
                                          * interleave call of the
                                          * staged block */
        RecFail10(&errrec[0], 0, 0x1bbf, 0L, 0xffff, 0, 5, 0, 0, 0L);
                             /* 0x0a21; add sp,0x1a - THE 13-WORD
                              * errFmt2-family ABI; the contiguous
                              * typed render pushes the same 26 stack
                              * bytes (PL0FF3 §2(2) law) */
    }
    {                                    /* l1's scope: the target arms
                                          * the region with state 6 at
                                          * 0x0a29 (before the ctor) */
        TLBuf l1(buf);                   /* 0x0a2e ctor (add sp,8);
                                          * dtor = EntryRelease(this,2)
                                          * at scope end - INSERT1 law;
                                          * the target's dtor geometry
                                          * here is a named probe row */
        EntryQuery(p, &l1);              /* 0x0a46; add sp,8 - &l1 IS
                                          * the [bp-0x12] cell */
    }
    EntryRelease(p, 2);                  /* 0x0a6d; add sp,6 - the
                                          * dx:ax ret-save push/pop pair
                                          * rides the ladder (priced) */
    tally += 4;                          /* 0x0a7a add [bp-0x16],4;
                                          * adc [bp-0x14],0 */
}

class TLKey {                             /* fn27's [bp-0x12] key cell:
                                          * ctor = MenuEntryInitKey1
                                          * (this, dead, key) - THE
                                          * LANDED 3-ARG FORM (001-r1;
                                          * dead = the FD_FMT_E2 slot,
                                          * pushed but never read,
                                          * GA0048's law), dtor =
                                          * EntryRelease(this,2) - the
                                          * target releases it mid-body
                                          * at 0x0b3b, so its scope
                                          * CLOSES there (INSERT1: the
                                          * dtor is the release) */
public:
    TLKey(void far *fmt, void far *k1)
        { MenuEntryInitKey1(this, fmt, k1); }
    ~TLKey()                              { EntryRelease(this, 2); }
private:
    BYTE _pad[14];
};

void far * far SpriteJoin(void far *p, LONG src)
{
    BYTE  l2[14];                        /* [bp-0x22]: POD - the target
                                          * releases it EXPLICITLY at
                                          * 0x0b62 (outside l1's scope) */
    void far *r;
    void far *key2;                      /* src+0x1c = the landed List1
                                          * key arg: the NAMED LOCAL
                                          * pins the temp-slot render
                                          * (mov/mov/add + slot stores,
                                          * then push [bp-x] pair - the
                                          * shape the target carries;
                                          * a call-site expression
                                          * renders 10 B register-direct
                                          * and the segment sheds 11 B,
                                          * the 001-r1 CMPWIN3 finding) */
    LONG  tally;                         /* [bp-0x26] += 4: 0x0b83 */

    key2 = (char far *)((char far *)src + 0x1c);

    {
        TLKey l1(FD_FMT_E2,
                 (char far *)((char far *)src + 0x2c));
                             /* 0x0b06..0x0b28: THREE far slots (the
                              * landed Key1 form: this, dead=FD_FMT_E2,
                              * key=src+0x2c); push cs; call 0x737;
                              * add sp,0xc - FD_FMT_E2 = the DGROUP-array
                              * law (push ds / push imm16) */
        MenuEntryInitList1(&l2[0], &l1, key2);
                             /* 0x0b2b..0x0b38: (l2, l1, key2) - the
                              * landed List1 form, THREE far slots = 12
                              * B (add sp,0xc cleans its own 12); push
                              * cs; call 0x5a6 - the 8-B reading's
                              * "carried dirt" pair is the key arg */
    }                                    /* l1 dtor = EntryRelease(&l1,2)
                                          * 0x0b3b; add sp,6 */
    r = EntryQuery(p, &l2[0]);           /* 0x0b4f; add sp,8 */
    EntryRelease(&l2[0], 2);             /* 0x0b76; add sp,6 - the
                                          * dx:ax ret-save pair of r
                                          * rides the ladder (priced) */
    tally += 4;                          /* 0x0b83 add/adc */
    return r;                            /* dx:ax; park [bp-0x40]
                                          * -> ss:[0x14] (priced) */
}

char FD_FMT_E4[4] = { 0, 0, 0, 0 };      /* ds:0x1fe4 stand-in */
char FD_FMT_E2[4] = { 0, 0, 0, 0 };      /* ds:0x1ff2 stand-in */
