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

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

extern void       far TextListInit(void far *buf, void far *src);
                             /* seg34:0x0e42 */
extern void       far EntryAdopt(void far *dst, void far *src);
                             /* seg34:0xe42 8-word form */
extern void far * far EntryQuery(void far *obj, void far *key);
                             /* seg34:0x1486 */
extern void       far EntryRelease(void far *obj, WORD flag);
                             /* seg34:0x0f3c */
extern LONG       far RecSeek(void far *a, void far *b, WORD c,
                              LONG d);
                             /* seg2:0xec1 (FUN_1008_0ec1) */
extern void       far RecRead(void far *buf, WORD h1, LONG h2,
                              LONG a, LONG b, LONG c, LONG d, LONG e);
                             /* seg2:0xbde (FUN_1008_0bde), add sp,0x1c */
extern LONG       far RecFind(void far *out, WORD h1, LONG h2,
                              LONG pos, LONG a, LONG b);
                             /* seg2:0x1165 (FUN_1008_1165) */
extern void       far RecCtor(void far *rec, void far *buf, LONG a,
                              LONG b, LONG c, WORD sseg, WORD n);
                             /* seg1:0x47eb (FUN_1000_47eb) */
extern void far * far FarAllocW(WORD cb);  /* FUN_1000_4080 */
extern void       far FarFree(void far *p);/* FUN_1000_3f8a */
extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */
extern WORD       far RecIsEmpty(void far *rec);
                             /* seg51:0x0442 (FUN_1190_0442) */
extern void       far MsgSend29(LONG a, LONG b);
                             /* seg29:0x1963 (FUN_10e0_1963) - the
                              * ds:0x1dec 2-dword send */
extern void far * far ThingRefAdd(void far *a, void far *b);
                             /* fn20 @ 0x19ee (same TU, far) */
extern void       far ThingStrCopy(void far *a, void far *b,
                                   void far *buf, WORD n);
                             /* fn21 @ 0x1a0e (same TU, far) */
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
extern void       far ObjFree(void far *p, WORD flag);
                             /* the es:[bx] dtor vcall */
extern WORD       far ObjSize(void far *o);      /* vt +0x10 */
extern void       far ObjAssign(void far *o);    /* vt +0x14 */
extern void       far EntryAddCh(void far *l, WORD ch);
                             /* seg34:0x11fd - (word, ss:buf) 6-byte */

#define gCache (*(void far * near *)0x4f58)
#define SceneRec (*(void far * near *)0x4f50)
#define gTally (*(LONG near *)0x10)

#define FL_SEEK2 2u
#define FL_SIZE  1u
#define FL_TYPE  4u
#define FL_EMPTY 8u

void far * far CacheLoad(void far *self, LONG name)
{
    BYTE  rec[0x1e];                    /* [bp-0xb4] */
    void far *l1, *l2;                  /* [bp-0x12], [bp-0x22] */
    LONG  flags = 0;                    /* [bp-0x86] */
    WORD  done = 0;                     /* [bp-0x6e] */
    WORD  wrapped = 0;                  /* [bp-0x6d] */
    LONG  pos, hi;                      /* [bp-0x76], [bp-0x7a] */
    LONG  handle;                       /* [bp-0x82] */
    void far *found;                    /* [bp-0x72] */
    void far *buf;                      /* [bp-0x7e] */
    register WORD i, n;
    void far *cell;                     /* [bp-0x46]/[bp-0x4a] */

    TextListInit(&l1, (void far *)0);   /* 0x0b34 */
    TextListInit(&l2, (void far *)0);   /* 0x0b44 */
    handle = *(LONG far *)((char far *)SceneRec + 0x66); /* 0x0b60 */
    RecSeek(&hi, &pos, FP_OFF(handle), FP_SEG(handle));  /* 0x0b77 */
    if (pos == hi)
        flags |= FL_SEEK2;              /* 0x0b9a */
    if (pos + 0x1e <= hi) {             /* 0x0ba0 */
        wrapped = 1;
        flags |= FL_SIZE;
        hi = pos + 0x1d;
    }
    RecRead(rec, FP_OFF(handle), FP_SEG(handle), pos, hi, 0, 0, 0);
    i = 0;
    done = 0;
    for (;;) {                          /* 0x0bf3 loop */
        if (*(WORD far *)(rec + i) == (WORD)0xfffa) {
            /* tag char path (the 0xfffa word test at 0x0bf8) */
            found = (void far *)RecFind(&found, FP_OFF(handle),
                                        FP_SEG(handle),
                                        pos + (LONG)(int)i, -1, 0);
            if (found == (void far *)0L) {
                MsgSend29(0x1dec, 0);   /* 0x0e29 (ds:0x1dec) */
            } else if (*(LONG far *)((char far *)found + 4) == 0x11) {
                n = ObjSize(found);     /* vcall +0x10 */
                buf = FarAllocW(n + 1);
                if (buf != (void far *)0L) {
                    RecCtor(&rec[0], buf, 0, 0, 0, FP_SEG(&rec[0]),
                            0x22);
                    ObjAssign(found);   /* vcall +0x14 */
                    EntryAdopt(&l1, (void far *)0);
                    *(void far * far *)&cell = EntryQuery(&l1, found);
                    EntryRelease(&l1, 2);
                    ThingRefAdd(found, cell);
                    buf = FarAllocW(n + 1);
                    ThingStrCopy(found, cell, buf, i);
                    EntryAdopt(&l2, (void far *)0);
                    EntryQuery(&l2, found);
                    EntryRelease(&l2, 2);
                }
                if (buf != (void far *)0L)
                    FarFree(buf);       /* 0x0d56 */
            } else {
                flags |= FL_TYPE;       /* 0x0e1d */
                done = 1;
            }
        } else {
            EntryAddCh(&l2, rec[i]);    /* 0x0e37/0x0e41 */
            EntryAddCh(&l1, rec[i]);
        }
        i++;
        if (done || i >= 0x1e || rec[i] == 0 ||
            rec[i] == 0xd || rec[i] == 0xa)
            break;                      /* 0x0e80 jne 0xbf3 */
    }
    if (!RecIsEmpty(&l2))               /* 0x0e84 */
        flags |= FL_EMPTY;
    if (flags == 0) {                   /* 0x0e9b je 0xee8 */
        cell = FarAlloc(0x36);          /* 0x0ee8 */
        if (cell != (void far *)0L) {
            ThingRefNew4(cell, 0xd1, l1, l2, flags);  /* 0x0f19 */
            gTally -= 0xb;
        }
    } else {
        cell = FarAlloc(0x26);          /* 0x0ea3 */
        if (cell != (void far *)0L) {
            SceneApply27(cell, 0xd2, flags);          /* 0x0eca */
            gTally -= 7;
        }
    }
    gCache = cell;                      /* 0x0f34 */
    CachePut(gCache);                   /* 0x0f3b */
    if (gCache != (void far *)0L) {     /* 0x0f4b */
        gTally += ObjDrop(gCache, 0);   /* 0x0f62 */
        ObjFree(gCache, 3);             /* 0x0f81 */
        gCache = (void far *)0L;        /* 0x0f9c */
    }
    EntryRelease(&l2, 2);
    EntryRelease(&l1, 2);
    return gCache;
}
