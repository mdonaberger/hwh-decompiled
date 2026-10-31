/*
 * EB0B10.CPP - MAIN16.DLL gid 0x10c8 ord 26 @ 0x0b10 - the resource
 * cache loader (fn09, 1219 B - the segment's biggest function)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord26.bin,
 * base 0x10c80000.
 *
 * fn09 [0x0b10,0x0fd3) 1219 B - CacheLoad(this, name LONG):
 *   CHK(0xd4) 0x0b1a; si/di saved 0x0b22; ax=seg bx=0xac2, lcall
 *   seg55:0 0x0b24..0x0b2e; EH ladder 6 at [bp-0x60] 0x0b2f; two
 *   TextListInit lcall seg34:0xe42 8-word forms ([bp-0x12],
 *   [bp-0x22]) 0x0b34..0x0b51; byte [bp-0x6d]=0 0x0b54; dword
 *   [bp-0x72]=0 0x0b58; SceneThis[+0x66] dword -> [bp-0x82]
 *   (les bx,[0x4f50]; mov eax,es:[bx+0x66]) 0x0b60..0x0b6d; dword
 *   [bp-0x86]=0 0x0b6e; RecSeek(&[bp-0x7a], &[bp-0x76],
 *   [bp-0x80], [bp-0x82]) lcall seg2:0xec1 (FUN_1008_0ec1) 12-byte
 *   0x0b77..0x0b8d; compare + flags or 2 0x0b90..0x0b9f; the
 *   +0x1e window test (add eax,0x1e; cmp; jg) 0x0ba0..0x0bac ->
 *   byte [bp-0x6d]=1, flags |= 1, [bp-0x7a] = pos+0x1d 0x0bae..;
 *   RecRead(&[bp-0xb4], [bp-0x80], [bp-0x82], [bp-0x76], [bp-0x7a],
 *   0,0,0) lcall seg2:0xbde (FUN_1008_0bde) add sp,0x1c
 *   0x0bc4..0x0be7; si=0, byte [bp-0x6e]=0, jmp 0xe5c (the loop
 *   head) 0x0bea..0x0bf0.
 *   LOOP [0x0bf3,0x0e84]: al = [bp+si-0xb4] (cwde); == 0xfffa ->
 *   tag path 0x0bf8 (0f 85 38 02 jne 0xe37): RecFind(&[bp-0x72],
 *   [bp-0x82], [bp-0x80], pos+si, -1, 0) lcall seg2:0x1165
 *   (FUN_1008_1165) add sp,0x10 0x0bff..0x0c1b; null -> 0xe29
 *   (0f 84 fc 01); es:[bx+4] == 0x11 else 0xe1d (0f 85 e3 01)
 *   0x0c2d..0x0c36; vcall es:[bx+0x10] (obj size) 0x0c3a..0x0c4a
 *   -> di; FarAllocW(di+1) 0x0c4f..0x0c5e -> [bp-0x7e]; null ->
 *   0xd4f (0f 84 e5 00); the 17-word struct init ([bp-0xd6]..
 *   [bp-0xb6]: 0,0,0, ffff x3, 0, 9, 0,0,0,0, ffff, 1, ffff, 1, 0)
 *   0x0c6a..0x0cca; RecCtor(&[bp-0xd6], [bp-0x7e], 0,0,0; ss; cx=
 *   0x22) lcall seg1:0x47eb (FUN_1000_47eb) 0x0cd0..0x0ced (the
 *   34-byte date-record build); vcall es:[bx+0x14] (assign; add
 *   sp,0x36 - 27 bytes = 13 words + pad) 0x0cef..0x0cfd;
 *   [bp-0x92] = buf; ladder 0xe; EntryAdopt(ss:&[bp-0x32])
 *   lcall seg34:0xe42 0x0d0e..0x0d20; -> [bp-0x96]; EntryQuery
 *   lcall seg34:0x1486 into [bp-0x12] 0x0d2b..0x0d3d;
 *   EntryRelease(ss:&[bp-0x32], 2) 0x0d40..0x0d4c; free path:
 *   FarFree([bp-0x7e]) lcall seg1:0x3f8a 0x0d56..0x0d61, [bp-0x7e]
 *   = 0; ThingRefAdd([bp-0x72], [bp-0x96]) lcall seg26:0x19ee
 *   (fn20 - the 32-B helper, SAME-TU far) 0x0d6c..0x0d77 -> di;
 *   FarAllocW(di+1) 0x0d7c..0x0d8b -> [bp-0x7e]; nonnull ->
 *   ThingStrCopy([bp-0x72], [bp-0x96], [bp-0x7e], si)
 *   lcall seg26:0x1a0e (fn21) 0x0d95..0x0dac; [bp-0x8a] = buf;
 *   ladder 0x16; the TextList/EntryQuery/Release trio again into
 *   [bp-0x22] 0x0dbd..0x0dfb; else (tag mismatch): flags |= 4,
 *   byte [bp-0x6e]=1 0x0e1d..0x0e23; null-rec path 0x0e29:
 *   push ds:0x1dec; lcall seg29:0x1963 (ord29 fn31 - the msg
 *   sender) 0x0e2d..0x0e32; loop tail 0x0e35..0x0e80 (si++ ; the
 *   four exits: [bp-0x6e] set, si >= 0x1e, char == 0, char ==
 *   0xd/0xa) - the 0x0e80 jne 0xbf3 (0f 85 6f fd) closes the loop;
 *   RecIsEmpty(ss:&[bp-0x22]) lcall seg51:0x442 0x0e84..0x0e8e ->
 *   flags |= 8 when empty 0x0e95; flags == 0 -> the DynRefArray
 *   branch 0x0ee8: FarAlloc(0x36) -> [bp-0x4a]; ladder 0x36;
 *   ThingRefNew4([bp-0x4a], 0xd1, [bp-0x12], [bp-0x22], flags)
 *   push cs; call 0x25c (fn03, add sp,0x12) 0x0f19..0x0f1d; tally
 *   -= 0xb 0x0f20; ladder 0x2e; else branch 0x0ea3: FarAlloc(0x26)
 *   -> [bp-0x46]; ladder 0x26; SceneApply([bp-0x46], 0xd2, flags)
 *   lcall seg27:0x25c (GA025C - the seg-27 band ctor) 0x0eca..0x0ecf
 *   (add sp,0xa); tally -= 7 0x0ed2; ladder 0x1e; both join
 *   0x0ee0/0x0f2e: gCache ([0x4f58]/[0x4f5a]) = result 0x0f34;
 *   CachePut(gCache) lcall seg7:0x35c 0x0f3b..0x0f48; null ->
 *   0xfa5; ObjDrop(gCache, 0) lcall seg55:0x30b 0x0f62..0x0f6f
 *   (add sp,6; tally += movzx ax) 0x0f72..0x0f76; ladder 0x46;
 *   ObjFree(gCache, 3) vcall es:[bx] 0x0f81..0x0f92 (add sp,6);
 *   ladder 0x3e; gCache = 0 0x0f9c; EntryRelease(ss:&[bp-0x22], 2)
 *   and (ss:&[bp-0x12], 2) 0x0fa5..0x0fc0; return [bp-0x6c] ->
 *   ss:[0x14] 0x0fc3.
 *
 * The 5 seg2 (FUN_1008_*) calls = the resource-file reader family
 * (ord 2 = the twin UNLOCK stub band). ALL loop exits carry the
 * 0f 8x 00-disp forms (5 of the segment's 11) - the 66-form/
 * 386-branch class row.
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
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#ifdef __BORLANDC__
#define FP_OFF(fp)     ((unsigned)(fp))
#else
/* host-parse gate: the 64-bit host pointer cannot narrow to unsigned;
 * BCC renders FP_OFF of a far-ptr lvalue as the direct offset-cell
 * read (the [bp-0x80] push) - the byte law is identical either way */
#define FP_OFF(fp)     ((unsigned)((unsigned long)(void far *)(fp) & 0xFFFFu))
#endif
#endif

extern void far * far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42; add sp,8 - the return is
                              * stored for the tmp-slot trios
                              * (dx:ax -> [bp-0x96]/[bp-0x8e]) */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern LONG       far RecSeek(void far *a, void far *b, WORD c,
                              WORD d);
                             /* seg2:0xec1 (FUN_1008_0ec1); add sp,0xc:
                              * pushes 0x0b77..0x0b84 = ss:&[bp-0x7a]
                              * (deepest), ss:&[bp-0x76], [bp-0x80]
                              * (FP_SEG), [bp-0x82] (FP_OFF) */
extern void       far RecRead(WORD hlo, WORD hhi, void far *rec,
                              LONG pos, LONG hi2, LONG z1, LONG z2,
                              LONG z3);
                             /* seg2:0xbde (FUN_1008_0bde); add sp,0x1c =
                              * 28 B: pushes 0x0bc4..0x0be2 = 66 6a 00
                              * x3 (deepest), dword [bp-0x7a], dword
                              * [bp-0x76], ss:&[bp-0xb4], [bp-0x80],
                              * [bp-0x82] - the THREE dwords are the
                              * zero tail args */
extern LONG       far RecFind(WORD hlo, WORD hhi, LONG pos,
                              LONG neg1, LONG zero);
                             /* seg2:0x1165 (FUN_1008_1165); add sp,0x10
                              * = 16 B; returns LONG -> [bp-0x72]
                              * (mov [bp-0x70],dx 0x0c1e) - NO out
                              * pointer arg */
extern void       far RecCtor(void far *rec, LONG z1, LONG z2,
                              LONG z3, void far *buf);
                             /* seg1:0x47eb (FUN_1000_47eb); the target
                              * block 0x0cd0..0x0ce8 stages 0L,0L,0L,buf
                              * (16 B) with the rec in dx:ax + cx=0x22
                              * register cells (FLAG: the dx:ax/cx
                              * staging is BCC-owned; the cdecl render
                              * pushes rec as the 5th slot, +4 stack) */
extern void far * far FarAllocW(WORD cb);  /* FUN_1000_4080 */
extern void       far FarFree(void far *p);/* FUN_1000_3f8a */
extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */
extern BYTE       far RecIsEmpty(void far *rec);
                             /* seg51:0x0442 (FUN_1190_0442); the test
                              * is or al,al (0x0e91) = BYTE return */
extern void       far MsgSend29(void far *lit);
                             /* seg29:0x1963 (FUN_10e0_1963); ONE far
                              * literal arg: push ds; push 0x1dec;
                              * add sp,4 (0x0e29..0x0e32) */
extern int        far ThingRefAdd(void far *a);
                             /* fn20 @ 0x19ee (trioB TU -> true lcall
                              * 0x0d72); ONE far arg (add sp,4) - the
                              * byte evidence, not the 2-arg guess;
                              * ax -> di */
extern void       far ThingStrCopy(void far *a, void far *buf,
                                   LONG n);
                             /* fn21 @ 0x1a0e (trioB TU -> lcall);
                              * add sp,0xc: pushes 0x0d95..0x0da4 =
                              * 66 0f bf c7 movsx di (deepest),
                              * [bp-0x7c], [bp-0x7e], [bp-0x70],
                              * [bp-0x72] = (found, buf, movsx n) */
extern void far * far ThingRefNew4(void far *p, WORD tag,
                                   void far *a, void far *b,
                                   LONG flags);
                             /* fn03 @ 0x25c (same TU; 0x12-byte
                              * call = 4 dwords + word) */
extern void       far SceneApply27(void far *p, WORD tag, LONG n);
                             /* seg27:0x025c (GA025C - the seg-27
                              * band ctor; 0xa-byte call) */
extern void       far CachePut(void far *p);
                             /* seg7:0x035c (FUN_1030_035c) */
extern WORD       far ObjDrop(void far *p, WORD flag);
                             /* seg55:0x030b (FUN_11b0_030b) */
extern void       far EntryAddCh(void far *l, WORD ch);
                             /* seg34:0x11fd - (word, ss:buf) 6-byte */

/* ---- the varargs/EH re-render law (varargs-fix 2026-10-21) ----------
 * CacheLoad is the segment's biggest EH-armed function (target trio at
 * 0x0b24 + nine {6..0x46} state ladders + the park tail). The staged
 * draft armed nothing. Shapes: INSERT1 dtor-carrying locals (l1/l2),
 * MCD1968 armed delete (cell2), MEI1380A DGROUP array (0x1dec), and
 * the far-pointer-handle law: the target keeps `handle` as the two
 * word cells [bp-0x80]/[bp-0x82] and pushes them DIRECTLY at every
 * RecSeek/RecRead/RecFind call - a `LONG handle` + FP_OFF/FP_SEG
 * re-expands (mov eax/shr 0x10/movzx/push eax) at every site. */
class TLBuf {                             /* the 14-B TextList cell:
                                          * ctor = TextListInit(this,src)
                                          * dtor = EntryRelease(this,2)
                                          * - l1/l2's target releases are
                                          * the TAIL calls 0x0fa5/0x0fb4,
                                          * exactly the scope end */
public:
    TLBuf(void far *src) { TextListInit(this, src); }
    ~TLBuf()             { EntryRelease(this, 2); }
private:
    BYTE _pad[14];
};

extern char EB_MSGDEC[4];                /* ds:0x1dec - the MsgSend29
                                          * DGROUP-array law */

/* the two branch constructions (0x0ee8/0x0ea3) as new-expression
 * arms (MA18B2 law): the target's FarAlloc(0x36)/(0x26) + or ax,dx;
 * je null tests + the ctor calls (ThingRefNew4 = DX025C's fn03,
 * SceneApply27 = GA025C - both EXTERNAL TUs, so the declared-only
 * ctor binding is the MA18B2 form) + the tallies INSIDE the arms +
 * the 0x36/0x26/0x2e/0x1e ladder stores around them */
class ThingRefObj {
public:
    ThingRefObj(WORD tag, void far *a, void far *b, LONG f);
                             /* = ThingRefNew4(this, tag, a, b, f) */
    ~ThingRefObj();          /* handed to the cache - never run here */
    void far * far operator new(size_t cb); /* = FarAlloc(0x36) */
private:
    BYTE _body[0x36];
};
class SceneObj {
public:
    SceneObj(WORD tag, LONG f);          /* = SceneApply27(this,tag,f) */
    ~SceneObj();
    void far * far operator new(size_t cb); /* = FarAlloc(0x26) */
private:
    BYTE _body[0x26];
};

#define gCache (*(void far * near *)0x4f58)
#define SceneRec (*(void far * near *)0x4f50)
#define gTally (*(LONG near *)0x10)

char EB_MSGDEC[4] = { 0, 0, 0, 0 };      /* ds:0x1dec stand-in */

#define FL_SEEK2 2u
#define FL_SIZE  1u
#define FL_TYPE  4u
#define FL_EMPTY 8u

/* the vtable-object class for the found-record vcalls:
 * slot 0x10 = size (0x0c46), slot 0x14 = assign (0x0cf9), slot 0 =
 * the dtor/free vcall (0x0f8f); BCC renders the double-les + lcall
 * es:[bx+slot] form when the object pointer is a local slot */
class RecVt {
public:
    /* V1 PROBE (varargs-fix 2026-10-21 sec.4 row V1, B-side): the
     * dtor-FIRST spelling - `virtual ~RecVt()` occupies slot 0 and the
     * `delete (RecVt far *)cell2` render is the same flag-3 deleting
     * vcall through the les-chain; v00 moves to slot 4 (the layout the
     * MCD1968 law's ED1814/EG1CA2 already use). A-side = the staged
     * EB0B10 (v00 at slot 0, no dtor) in the same window. */
    virtual ~RecVt();
    virtual void far v00(WORD flag);
    virtual void far v04(void);
    virtual void far v08(void);
    virtual void far v0c(void);
    virtual WORD  far size10(void);
    virtual void  far assign14(void);
};

/* the 34-byte (0x22) date-record staged at [bp-0xd6] before the
 * RecCtor call (17 word stores, 0x0c6a..0x0cca, IN THE TARGET'S
 * STORE ORDER) */
struct Rec34 {
    WORD f[17];
};

void far * far CacheLoad(void far *self, LONG name)
{
    BYTE  rec[0x1e];                    /* [bp-0xb4] */
    void far *tmp32, *tmp42;            /* [bp-0x32], [bp-0x42] */
    void far *a1, *a2;                  /* [bp-0x92], [bp-0x8a] (the
                                        * buf slot copies) */
    void far *q1, *q2;                  /* [bp-0x96], [bp-0x8e] (the
                                        * TextListInit returns) */
    LONG  flags = 0;                    /* [bp-0x86] */
    WORD  done = 0;                     /* [bp-0x6e] BYTE cell */
    BYTE  wrapped = 0;                  /* [bp-0x6d] BYTE cell */
    LONG  pos, hi;                      /* [bp-0x76], [bp-0x7a] */
    void far *handle;                   /* [bp-0x80]/[bp-0x82]: the FAR
                                         * POINTER local - the target
                                         * pushes its two word cells
                                         * directly at every Rec call */
    void far *found;                    /* [bp-0x72] */
    void far *buf;                      /* [bp-0x7e] */
    struct Rec34 r34;                   /* [bp-0xd6] */
    void far *cell;                     /* [bp-0x46]/[bp-0x4a] */
    void far *cell2;                    /* [bp-0x4e] (the gCache copy) */
    register int i, n;

    TLBuf l1((void far *)0L);           /* 0x0b34 ctor (add sp,8) -
                                         * the INSERT1 armed object */
    TLBuf l2((void far *)0L);           /* 0x0b44 ctor (add sp,8) */
    handle = *(void far * far *)((char far *)SceneRec + 0x66); /* 0x0b60 */
    RecSeek(&hi, &pos, FP_OFF(handle), FP_SEG(handle));  /* 0x0b77 */
    if (pos == hi)
        flags |= FL_SEEK2;              /* 66 83 8e .. 02 */
    if (pos + 0x1e <= hi) {             /* 66 8b/c3/cmp/jg */
        wrapped = 1;
        flags |= FL_SIZE;
        hi = pos + 0x1d;
    }
    RecRead(FP_OFF(handle), FP_SEG(handle), &rec[0], pos, hi,
            0L, 0L, 0L);                /* 0x0bc4; add sp,0x1c */
    i = 0;
    done = 0;
    for (;;) {                          /* 0x0bf3 loop */
        if ((WORD)(int)(signed char)rec[i] == (WORD)0xfffa) {
            /* the tag test: mov al; cwde; cmp ax,0xfffa; jne
             * (0x0bf3..0x0bfb) - the signed-char WORD compare */
            found = (void far *)RecFind(FP_OFF(handle),
                                        FP_SEG(handle),
                                        pos + (LONG)i, -1L, 0L);
            /* 0x0bff; add sp,0x10; result dx:ax -> [bp-0x72] */
            if (found == (void far *)0L) {
                MsgSend29(EB_MSGDEC);    /* 0x0e29: push ds; push imm16
                                          * (the DGROUP-array law) */
            } else if (*(LONG far *)((char far *)found + 4) == 0x11) {
                n = ((RecVt far *)found)->size10();
                             /* 0x0c3a: push found pair, double les,
                              * lcall es:[bx+0x10], add sp,4 -> di */
                buf = FarAllocW(n + 1);  /* lea ax,[di+1] */
                if (buf != (void far *)0L) {
                    /* THE 17-WORD RECORD BUILD (0x0c6a..0x0cca):
                     * individual field stores in the target's
                     * scrambled store order */
                    r34.f[0] = 0;
                    r34.f[1] = 0;
                    r34.f[2] = 0;
                    r34.f[3] = 0xffff;
                    r34.f[4] = 0xffff;
                    r34.f[5] = 0xffff;
                    r34.f[6] = 0;
                    r34.f[7] = 9;
                    r34.f[8] = 0;
                    r34.f[9] = 0;
                    r34.f[10] = 0;
                    r34.f[11] = 0;
                    r34.f[14] = 0xffff;
                    r34.f[16] = 1;
                    r34.f[13] = 0xffff;
                    r34.f[15] = 1;
                    r34.f[12] = 0;
                    RecCtor(&r34, 0L, 0L, 0L, buf);
                             /* 0x0cd0..0x0ce8: 0L,0L,0L,buf staged;
                              * the rec rides dx:ax + cx=0x22 (FLAG
                              * register cells; the cdecl render
                              * pushes &r34 as the last slot and
                              * cleans add sp,0x14 here) */
                    ((RecVt far *)found)->assign14();
                             /* 0x0ced..0x0cfd: the shared-cleanup
                              * vcall (add sp,0x36 = RecCtor's 16 +
                              * found 4 + the 34-B by-value rec the
                              * target stages via dx:ax/cx - PRICED) */
                    a1 = buf;            /* mov eax -> [bp-0x92] */
                    q1 = TextListInit(&tmp32, a1);
                             /* 0x0d0e; add sp,8; dx:ax -> [bp-0x96] */
                    EntryQuery(&l1, q1); /* 0x0d2b; add sp,8 */
                    EntryRelease(&tmp32, 2);  /* 0x0d40; add sp,6 */
                }
                if (buf != (void far *)0L) {
                    FarFree(buf);        /* 0x0d56; add sp,4 */
                    buf = (void far *)0L;    /* 66 c7 .. 00000000 */
                }
                n = (int)ThingRefAdd(found);
                             /* 0x0d6c: ONE far arg (add sp,4);
                              * ax -> di */
                buf = FarAllocW(n + 1);  /* 0x0d7c */
                if (buf != (void far *)0L) {
                    ThingStrCopy(found, buf, (LONG)n);
                             /* 0x0d95; add sp,0xc (movsx n) */
                    a2 = buf;            /* mov eax -> [bp-0x8a] */
                    q2 = TextListInit(&tmp42, a2);
                             /* 0x0dbd; add sp,8; -> [bp-0x8e] */
                    EntryQuery(&l2, q2); /* 0x0dda; add sp,8 */
                    EntryRelease(&tmp42, 2);  /* 0x0def; add sp,6 */
                }
            } else {
                flags |= FL_TYPE;        /* or dword,4 (0x0e1d) */
                done = 1;                /* mov byte [bp-0x6e],1 */
            }
        } else {
            EntryAddCh(&l2, rec[i]);     /* 0x0e37; add sp,6 */
            EntryAddCh(&l1, rec[i]);     /* 0x0e41; add sp,6 */
        }
        i++;
        if (done || i >= 0x1e || rec[i] == 0 ||
            (WORD)(int)(signed char)rec[i] == (WORD)0xd ||
            (WORD)(int)(signed char)rec[i] == (WORD)0xa)
            break;                       /* 0x0e80 jne 0xbf3 */
    }
    if (!RecIsEmpty(&l2))                /* or al,al (0x0e91) */
        flags |= FL_EMPTY;               /* or dword,8 */
    if (flags == 0) {                    /* 0x0ee8 branch */
        ThingRefObj far *t = new ThingRefObj(0xd1, &l1, &l2, flags);
                             /* 0x0eea alloc (push 0x36, add sp,2);
                              * or ax,dx; je 0xf2e; ARM 0x36; ctor =
                              * the push-cs fn03 call 0x0f19 (add
                              * sp,0x12); DISARM 0x2e */
        if (t != NULL)
            gTally -= 0xb;               /* 0x0f20, inside the arm */
        cell = t;                        /* dx/ax -> [bp-0x48/0x4a] */
    } else {                             /* 0x0ea3 branch */
        SceneObj far *sc = new SceneObj(0xd2, flags);
                             /* 0x0ea5 alloc (push 0x26, add sp,2);
                              * or ax,dx; je 0xee0; ARM 0x26; ctor =
                              * 0x0eca (add sp,0xa); DISARM 0x1e */
        if (sc != NULL)
            gTally -= 7;                 /* 0x0ed2, inside the arm */
        cell = sc;                       /* dx/ax -> [bp-0x44/0x46] */
    }
    gCache = cell;                       /* 0x0f34 */
    CachePut(gCache);                    /* 0x0f3b; add sp,4 */
    if (gCache != (void far *)0L) {      /* 0x0f4b */
        cell2 = gCache;                  /* mov eax -> [bp-0x4e] */
        if (cell2 != (void far *)0L) {   /* 0x0f5b */
            gTally += (LONG)(unsigned)ObjDrop(cell2, 0);
                             /* 0x0f62; add sp,6; movzx eax,ax;
                              * add dword ss:[0x10] */
            delete (RecVt far *)cell2;   /* 0x0f81: the ARMED DELETE
                              * (MCD1968 law): flag-3 virtual deleting
                              * dtor through the les-chain vcall,
                              * arm/disarm states around it */
            gCache = (void far *)0L;     /* 66 c7 06 .. 00000000 */
        }
    }
    /* l1/l2 dtors = EntryRelease(&l2,2) 0x0fa5, EntryRelease(&l1,2)
     * 0x0fb4 - the scope-end releases, compiler-emitted in the
     * target's own order (l2 first: reverse completion) */
    return gCache;                       /* 0x0fc3: the target parks
                                          * [bp-0x6c] -> ss:[0x14] and
                                          * leaves dx:ax at the junk
                                          * pair - PRICED (the park
                                          * cell; our render loads the
                                          * gCache pair, +6 B) */
}
