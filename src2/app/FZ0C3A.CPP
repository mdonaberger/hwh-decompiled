/*
 * FZ0C3A.CPP - MAIN16.DLL gid 0x10e8 ord 30 @ 0x0c3a - the prop
 * id trio: class getter / finder / updater (fns 16-18)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 4 (2026-10-21). Byte evidence: /tmp/p1r4/main16_ord30.bin,
 * base 0x10e80000.
 *
 * fn16 [0x0c3a,0x0c52) 24 B - PropClass(): CHK(0); return ax=2
 *   0x0c4b (twin ord27@0x0cc2). NON-EH.
 * fn17 [0x0c52,0x0c99) 71 B - PropFind1(p): CHK(0); EH OFF;
 *   TokenFind([bp+6]->+0x44 pair, 1) lcall seg12:0x1236
 *   (FUN_1058_1236) 0x0c63..0x0c75 (add sp,6); PropBindAt(p,
 *   p+0x48, pair) lcall seg12:0xb27 0x0c78..0x0c92 (add sp,8).
 *   (The +0x48 in/out cell.)
 * fn18 [0x0c99,0x0db1) 280 B - PropUpdate(p): CHK(0xc) 0x0ca3;
 *   EH OFF; TokenTest(p pair) lcall seg12:0xb95 (FUN_1058_0b95)
 *   0x0cb6..0x0cbb (add sp,4) -> bool al; true -> eax = ([bp+6]->
 *   +0x44)->+0x39 dword -> [bp-6], jmp 0xd4e; false -> TokenKind
 *   (p pair) lcall seg12:0x11df 0x0cdf..0x0ce4 (add sp,4) == 2 ->
 *   PropFetch2([bp-0xa] pair, [0x4f4c]->+0x1c/+0x1e pair) lcall
 *   seg37:0x15dc 0x0d0a..0x0d0f; else PropFetch1([bp-0xe] pair,
 *   [0x4f4c] pair) lcall seg37:0x165f 0x0d2f..0x0d34; THE 66-FORM
 *   PACK: shl eax,0x10; shrd eax,edx,0x10 (66 c1 e0 10 / 66 0f ac
 *   d0 10) 0x0d34..0x0d3d; add sp,8; [bp-6] = eax; then +0x48
 *   OVERRIDE: [bp-6].lo = [bp+6]->+0x48 0x0d44..0x0d4b; the SET:
 *   push [bp-6] pair; push ss:&[bp-6]... wait - the byte-real
 *   chain: push this+0x48 pair; push ss:&[bp-6]; push p pair;
 *   push the [0x4f52]/[0x4f50] pair; lcall seg44:0x2bba 0x0d68..
 *   0x0d75 (add sp,0x10 - 8 words); TokenSet([bp-0xa]... the
 *   (p pair, 1) lcall seg12:0x1236 0x0d78..0x0d8a (add sp,6);
 *   PropBindAt(p, p+0x48, pair) lcall seg12:0xb27 0x0d97..0x0da7
 *   (add sp,8); ret.
 *
 * FLAG (66-form class): fn18 carries the shl/shrd dword pack
 * verbatim (the ord-24 RF0575-idom, third segment). The seg37
 * 0x15dc/0x165f fetches = the auth/unlock band's table cells
 * (the [0x4f4c] script-window handle).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern BYTE       far TokenTest(void far *p);
                             /* seg12:0x0b95 (FUN_1058_0b95) */
extern WORD       far TokenKind(void far *p);
                             /* seg12:0x11df (FUN_1058_11df) */
extern void       far TokenFind(void far *fld, WORD mode);
                             /* seg12:0x1236 (FUN_1058_1236) */
extern void       far TokenSet(void far *fld, WORD mode);
                             /* seg12:0x1236's set-form cell */
extern void       far PropBindAt(void far *p, void far *cell,
                                 void far *key);
                             /* seg12:0x0b27 (FUN_1058_0b27) */
extern LONG       far PropFetch2(void far *fld, void far *w);
                             /* seg37:0x15dc - the 66-form dword
                              * return pack */
extern LONG       far PropFetch1(void far *fld, void far *w);
                             /* seg37:0x165f */
extern void       far ScenePut44(void far *sc, void far *cell,
                                 void far *key, void far *h);
                             /* seg44:0x2bba - 8-word call */
extern void far * far ScriptW(void);
                             /* the [0x4f4c]/[0x4f4e] far cell */
extern void far * far SceneHandlePair(void);

#define gInstCount (*(LONG near *)0x10)

WORD far PropClass(void)
{
    return 2;                           /* 0x0c4b */
}

void far PropFind1(void far *p)
{
    TokenFind(*(void far * far *)((char far *)p + 0x44), 1);
    PropBindAt(p, (char far *)p + 0x48,
               *(void far * far *)((char far *)p + 0x44));
}

LONG far PropUpdate(void far *p)
{
    LONG v;                             /* [bp-6] */
    void far *fld = *(void far * far *)((char far *)p + 0x44);

    if (TokenTest(p)) {                 /* 0x0cbe */
        v = *(LONG far *)((char far *)fld + 0x39);   /* 0x0cc9 */
    } else {
        if (TokenKind(p) == 2)          /* 0x0ce7 */
            v = PropFetch2(fld, (char far *)ScriptW() + 0x1c);
        else
            v = PropFetch1(fld, ScriptW());
        *(WORD far *)((char far *)&v) =
            *(WORD far *)((char far *)p + 0x48);     /* 0x0d47 */
    }
    ScenePut44(SceneHandlePair(), fld, (char far *)p + 0x48,
               &v);                     /* 0x0d68 */
    TokenSet(fld, 1);                   /* 0x0d78 */
    PropBindAt(p, (char far *)p + 0x48, fld);        /* 0x0d97 */
    return v;
}
