/*
 * HO0978.CPP - MAIN16.DLL gid 0x10f8 ord 32 @ 0x0978 - the text dump
 * walker (fn14, 177 B)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord32.bin,
 * base 0x10f80000.
 *
 * fn14 [0x0978,0x0a29) 177 B - CastDump(this): CHK(0xc); head: push
 *   ds:0x2220 -> vcall [0x4f0c]+0x54c 0x098a..0x0997 (add sp,4) -
 *   the APIVTBL slot law; r = 0 [bp-6]; loop r < cast->+0x2b (ja
 *   0x9a4): rec = ListFetch(this+0x27, r) lcall seg24:0xf0e
 *   0x09ba..0x09bf (add sp,8); push es:[bx+4] dword, es:[bx+8]+
 *   es:[bx+4]-1 dword, es:[bx+8] dword, r, ds:0x2229 -> vcall
 *   [0x4f0c]+0x54c 0x09f0..0x09fd (add sp,0x14 - the 5-arg flush);
 *   r++ 0x0a00; tail: push ds:0x2252 -> vcall +0x54c 0x0a12..0x0a1f.
 * NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far ListFetch24b(void far *lst, LONG idx);
                             /* seg24:0x0f0e */
extern void far * far ApiVtbl(void);
                             /* the [0x4f0c] APIVTBL fetch */
#define FLUSH_SLOT 0x54c                /* the +0x54c slot (roll4 law) */
#define DG_DUMP_A  ((void far *)0x2220L)
#define DG_DUMP_B  ((void far *)0x2229L)
#define DG_DUMP_C  ((void far *)0x2252L)

void far CastDump(void far *cast)
{
    LONG r;                             /* [bp-6] */
    void far *rec;
    void far *vt;

    vt = ApiVtbl();                     /* 0x098e */
    ((void(far *)(void far *))
        *(void far * far *)((char far *)vt + FLUSH_SLOT))
        (DG_DUMP_A);                     /* 0x0992 */
    r = 0;                              /* 0x099a */
    while (*(LONG far *)((char far *)cast + 0x2b) > r) {
        rec = ListFetch24b((char far *)cast + 0x27, r);  /* 0x09ba */
        vt = ApiVtbl();                 /* 0x09f4 */
        ((void(far *)(LONG, LONG, LONG, LONG, void far *))
            *(void far * far *)((char far *)vt + FLUSH_SLOT))
            (*(LONG far *)((char far *)rec + 4),
             *(LONG far *)((char far *)rec + 8)
               + *(LONG far *)((char far *)rec + 4) - 1,
             *(LONG far *)((char far *)rec + 8),
             r,
             DG_DUMP_B);                /* 0x09f8 */
        r += 1;                         /* 0x0a00 */
    }
    vt = ApiVtbl();                     /* 0x0a16 */
    ((void(far *)(void far *))
        *(void far * far *)((char far *)vt + FLUSH_SLOT))
        (DG_DUMP_C);                     /* 0x0a1a */
}
