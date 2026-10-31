/*
 * NF0611.CPP - MAIN16.DLL gid 0x1150 ord 43 @ 0x0611 - the setter/
 * chain/adopt module (fns 9-14: the 265-B two-slot setter + the 162-B
 * chain + the 274-B tag dispatcher + the 80-B adopt + the 30-B index
 * reset + the 310-B EH-block ctor) + the NEW 88-B EH data run
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord43.bin,
 * base 0x11500000. Same TU as NE0280 (EH cell 0x2c14 throughout).
 *
 * fn9  [0x0611,0x071a) 265 B - the two-slot setter (frame 0x14;
 *   di = [bp+0xa]): pair = Find(this, 0) 0x0632 add sp,8
 *   (ord42:0x1db5); pair->[+4] = di 0x0654; pair->[+6..+8] =
 *   Ord48Fill(pair->[+4], 0) 0x0662 add sp,4 (ord48:0x105f);
 *   r2 = Ord40Get(this) 0x067e add sp,4 (ord40:0x0c72); r2->[+4] =
 *   di 0x0691; r2->[+6..+8] = Ord48Fill(r2->[+4], 0) 0x069f;
 *   OrdGate45(this, 0x12) 0x06bb add sp,8; loop si = 0..this->[0xc]
 *   (0x06f5 movsx/jb): item = Ord24Get(this->[+8], si) 0x06dd add
 *   sp,8 (ord24:0x0ec1, dx:ax straight-pushed 0x06e4); OrdSync45(this,
 *   item) 0x06ed add sp,8; OrdTouch44(this) 0x070a add sp,4.
 * fn10 [0x071a,0x07bc) 162 B - the chain (frame 4):
 *   Ord12Gate(idx, 0) 0x0735 add sp,6 (ord12:0x1236);
 *   pair = Find(this, 0) 0x0746; Ord35Chain(pair, idx) 0x0760 add
 *   sp,8 (ord35:0x0d1b); keep = Ord12Fetch0641(0) 0x076c add sp,2 -
 *   ONE word cleaned, the second zero word left resident below sp =
 *   the stale-slot passthrough (the GA01D9 law); OrdReload43(keep,
 *   this, 0) via push-cs NEAR call 0x077c (e8 e3 fb -> ord43:0x0362)
 *   add sp,0xa (five words: keep pair + this pair + the stale zero);
 *   OrdGate45(this, 3) 0x078b; OrdSync45(this, idx) 0x07a0; OrdTouch44
 *   (this) 0x07ae.
 * fn11 [0x07bc,0x08ce) 274 B - the tag dispatcher (frame 0x10):
 *   t = Ord12Tag(idx) 0x07d5 add sp,4 (ord12:0x11fb);
 *   if t == 2 (0x07dc): d = [bp+0xa] dword; r = Ord37Get14([0x4f4c]->
 *     [+0x1c], d) 0x07fb (ord37:0x1472 - the script-window handle
 *     pair cell [0x4f4c], dword slot +0x1c; FOUR words cleaned at the
 *     0x082a join)
 *   else: r = Ord37Get15([0x4f4c]->[+0x1c], d) 0x081d (ord37:0x152a);
 *   [bp-6] = pack(r) 0x0821-0x082d (the 66-form shl eax,0x10/shrd
 *   eax,edx,0x10 dword-pack return idiom); Ord12Put(&d, idx) 0x083d
 *   add sp,8 (ord12:0x0b27); Ord12Gate(idx, 1) 0x084d add sp,6;
 *   pair = Find(this, 0) 0x085e; Ord35Put(pair, idx) 0x0877 add sp,8
 *   (ord35:0x0beb); OrdReload43(this, idx, 0) push-cs NEAR call
 *   0x088e (e8 d1 fa -> 0x0362) add sp,0xa; OrdGate45(this, 3)
 *   0x089d; OrdSync45(this, idx) 0x08b1; OrdTouch44(this) 0x08c0.
 * fn12 [0x08ce,0x091e) 80 B - the adopt (frame 6):
 *   d = [bp+0xa] dword -> [bp-6]; EntryAdopt34(this->[+8],
 *   DGROUP[0x2c8c]+0x1c) 0x08ff add sp,8 (ord34:0x10a6 - the
 *   EntryAdopt slot; the DGROUP literal-address row: ax = [0x2c8c]
 *   + 0x1c, dx = [0x2c8e]); DG_2c8c->[+0x2c] = [bp+0xe] 0x0913.
 * fn13 [0x091e,0x093c) 30 B - the index reset (zero-frame):
 *   this->[+0x64] = 0 (0x0932). NON-EH beyond the CHK.
 * fn14 [0x0994,0x0aca) 310 B - the EH-block ctor (frame 0x36):
 *   own EH block ord43:0x0966 (registration 0x09ad, args
 *   ax = ord43:0x0000, bx = ord43:0x0966); state cell [bp-0x2c]
 *   ladders 6 -> 0xe -> 0x16 -> 0xe -> 0x26 -> 0x1e -> 0xe (the
 *   segment's deepest); obj ctor Ord18Ctor(&[bp-0x12]) 0x09bc add
 *   sp,4 (ord18:0x0315); old = this->[+0x2c] (0x09c6); if old:
 *   EhRelease55(old) 0x09df add sp,6 + gInstCount += movzx 0x09ea +
 *   the vt es:[bx] 3-word call 0x0a03 (state 0x16/0xe ladder);
 *   new = FarAlloc(0x68) 0x0a13 add sp,2 (ord1:0x402a); if new:
 *   state 0x26; Ord35Bind(&obj, [0x2106], new) 0x0a39 add sp,0xa
 *   (ord35:0x0280 - THE BUILD-TAG CELL [0x2106] == 0x2c, the ZUM27
 *   stamp's runtime reader; five words); gInstCount -= 0x19
 *   0x0a40 (66-form sub); state 0x1e; this->[+0x2c] = new 0x0a57;
 *   vt new->[+0x34]() 0x0a74 add sp,4; Ord51Init(new, -1) 0x0a8a
 *   add sp,8 (ord51:0x1be4); vt new->[+0x34]() again 0x0aa6; obj
 *   dtor Ord18Dtor(&obj, 2) 0x0ab5 add sp,6 (ord18:0x0039);
 *   park [bp-0x38] -> ss:[0x14] 0x0abf.
 *
 * RUN [0x093c,0x0994) 88 B (6 fixups, md5 9c8a77da): NEW EH module
 *   block serving fn14 (precedes its CHK per the ord-25 convention;
 *   joins the f36_scan corpus of NEW blocks).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Ord48Fill(void far *slot, LONG zero);
                             /* ord48:0x105f add sp,4 -> dx:ax */
extern void far * far Ord40Get(void far *this_);
                             /* ord40:0x0c72 add sp,4 -> dx:ax */
extern void  far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 -> dx:ax */
extern void  far Ord12Gate(void far *idx, WORD v);
                             /* ord12:0x1236 add sp,6 */
extern WORD  far Ord12Tag(void far *idx);
                             /* ord12:0x11fb add sp,4 -> ax */
extern void  far Ord12Put(void far *d, void far *idx);
                             /* ord12:0x0b27 add sp,8 */
extern LONG  far Ord12Fetch0641(LONG zero);
                             /* ord12:0x0641 add sp,2 (stale-slot
                              * passthrough: one word left) */
extern void  far Ord35Chain(void far *pair, void far *idx);
                             /* ord35:0x0d1b add sp,8 */
extern void  far Ord35Put(void far *pair, void far *idx);
                             /* ord35:0x0beb add sp,8 */
extern void  far * far Ord37Get14(void far *h, LONG d);
                             /* ord37:0x1472 - script-window dword */
extern void  far * far Ord37Get15(void far *h, LONG d);
                             /* ord37:0x152a */
extern void  far EntryAdopt34(void far *list, void far *entry);
                             /* ord34:0x10a6 add sp,8 */
extern void  far Ord18Ctor(void far *obj);
                             /* ord18:0x0315 add sp,4 */
extern void  far Ord18Dtor(void far *obj, WORD flag);
                             /* ord18:0x0039 add sp,6 */
extern void  far * far FarAlloc(WORD cb);
                             /* ord1:0x402a add sp,2 -> dx:ax */
extern void  far Ord51Init(void far *p, LONG v);
                             /* ord51:0x1be4 add sp,8 */
extern void  far EhRelease55(void far *old);
                             /* ord55:0x030b add sp,6 */
extern void  far OrdReload43(void far *this_, void far *idx,
                             BYTE touch);
                             /* ord43:0x0362 - NE0280's fn4; the
                              * push-cs NEAR-call target */
extern void far * far OrdFind42(void far *this_, LONG zero);
                             /* ord42:0x1db5 add sp,8 -> dx:ax */
extern void  far OrdGate45(void far *this_, WORD gate);
                             /* ord45:0x047c add sp,8 */
extern void  far OrdSync45(void far *this_, void far *idx);
                             /* ord45:0x0536 add sp,8 */
extern void  far OrdTouch44(void far *this_);
                             /* ord44:0x0b6a add sp,4 */
extern void  far Ord35Bind(void far *obj, WORD tag, void far *fresh);
                             /* ord35:0x0280 add sp,0xa - the BUILD-TAG
                              * bind ([0x2106] == 0x2c) */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */
#define DG_2c8c   (*(void far * near *)0x2c8c) /* module-object pair */
#define DG_4f4c   (*(void far * near *)0x4f4c) /* script window */
#define DG_2106   (*(WORD near *)0x2106)       /* build tag == 0x2c */

void far OrdSetTwo43(void far *this_, WORD val)
{
    void far *pair;                     /* [bp-6] */
    void far *r2;                       /* [bp-0x12] */
    WORD di = val;                      /* 0x0625 */
    WORD si;                            /* 0x06c2 */
    LONG i;                             /* [bp-0x16] */

    pair = OrdFind42(this_, 0L);        /* 0x0632 add sp,8 */
    *(WORD far *)((char far *)pair + 4) = di;          /* 0x0654 */
    *(void far * far *)((char far *)pair + 6) =
        Ord48Fill(*(void far * far *)((char far *)pair + 4), 0L);
                                        /* 0x0662 add sp,4 */
    r2 = Ord40Get(this_);               /* 0x067e add sp,4 */
    *(WORD far *)((char far *)r2 + 4) = di;            /* 0x0691 */
    *(void far * far *)((char far *)r2 + 6) =
        Ord48Fill(*(void far * far *)((char far *)r2 + 4), 0L);
                                        /* 0x069f add sp,4 */
    OrdGate45(this_, 0x12);             /* 0x06bb add sp,8 */
    for (si = 0; (LONG)(int)si <
         *(LONG far *)((char far *)this_ + 0xc); si += 1) {
                                        /* 0x06f5 movsx/jb */
        i = (LONG)(int)si;              /* 0x06c6 movsx */
        OrdSync45(this_, Ord24Get(
            *(void far * far *)((char far *)this_ + 8), i));
                                        /* 0x06dd/0x06ed add sp,8 */
    }
    OrdTouch44(this_);                  /* 0x070a add sp,4 */
}

void far OrdChain43(void far *this_, void far *idx)
{
    LONG keep;                          /* 0x0773-0x0774 the parked
                                         * dx:ax pair */
    void far *pair;

    Ord12Gate(idx, 0);                  /* 0x0735 add sp,6 */
    pair = OrdFind42(this_, 0L);        /* 0x0746 add sp,8 */
    Ord35Chain(pair, idx);              /* 0x0760 add sp,8 */
    keep = Ord12Fetch0641(0L);          /* 0x076c add sp,2 - the
                                         * stale-slot passthrough */
    OrdReload43(this_, (void far *)keep, 0);
                                        /* 0x077c NEAR add sp,0xa -
                                         * args (this, keep, stale) */
    OrdGate45(this_, 3);                /* 0x078b add sp,8 */
    OrdSync45(this_, idx);              /* 0x07a0 add sp,8 */
    OrdTouch44(this_);                  /* 0x07ae add sp,4 */
}

void far OrdTagPut43(void far *this_, void far *idx)
{
    WORD t;                             /* 0x07dc */
    LONG d;                             /* [bp-0xa] = the idx pair */
    LONG r;                             /* [bp-6] the packed result */
    void far *pair;

    t = Ord12Tag(idx);                  /* 0x07d5 add sp,4 */
    d = (LONG)idx;                      /* 0x07e1 [bp+0xa] dword */
    if (t == 2)                         /* 0x07dc cmp ax,2 */
        r = (LONG)Ord37Get14(
            (char far *)DG_4f4c + 0x1c, d);   /* 0x07fb */
    else
        r = (LONG)Ord37Get15(
            (char far *)DG_4f4c + 0x1c, d);   /* 0x081d */
    /* 0x0821: shl eax,0x10 / shrd eax,edx,0x10 pack -> [bp-6] */
    Ord12Put(&r, idx);                  /* 0x083d add sp,8 */
    Ord12Gate(idx, 1);                  /* 0x084d add sp,6 */
    pair = OrdFind42(this_, 0L);        /* 0x085e add sp,8 */
    Ord35Put(pair, idx);                /* 0x0877 add sp,8 */
    OrdReload43(this_, idx, 0);         /* 0x088e NEAR add sp,0xa */
    OrdGate45(this_, 3);                /* 0x089d add sp,8 */
    OrdSync45(this_, idx);              /* 0x08b1 add sp,8 */
    OrdTouch44(this_);                  /* 0x08c0 add sp,4 */
}

void far OrdAdopt43(void far *this_, void far *d, WORD tag)
{
    EntryAdopt34(*(void far * far *)((char far *)this_ + 8),
                 (char far *)DG_2c8c + 0x1c);
                                        /* 0x08ff add sp,8 - the
                                         * DGROUP literal-address row */
    *(WORD far *)((char far *)DG_2c8c + 0x2c) = tag;
                                        /* 0x0913 */
}

void far OrdReset43(void far *this_)
{
    *(WORD far *)((char far *)this_ + 0x64) = 0;       /* 0x0932 */
}

LONG far OrdNew43(void far *this_)
{
    LONG old;                           /* [bp-0x16] */
    void far *fresh;                    /* [bp-0x1a] */
    BYTE obj[0x12];                     /* [bp-0x12] the ss-frame obj */
    WORD state;                         /* [bp-0x2c] the ladder cell */

    Ord18Ctor(obj);                     /* 0x09bc add sp,4 */
    old = *(LONG far *)((char far *)this_ + 0x2c);     /* 0x09c6 */
    if (old != 0L) {                    /* 0x09cf FLAG */
        EhRelease55((void far *)old);   /* 0x09df add sp,6 */
        gInstCount += 1L;               /* 0x09ea movzx form */
        state = 0x16;                   /* 0x09f0 */
        /* 0x09fd: vt es:[bx] 3-word call */
        state = 0x0e;                   /* 0x0a09 */
    }
    fresh = FarAlloc(0x68);             /* 0x0a13 add sp,2 */
    if (fresh != (void far *)0L) {      /* 0x0a20 or ax,dx / je */
        state = 0x26;                   /* 0x0a24 */
        Ord35Bind(obj, DG_2106, fresh); /* 0x0a39 add sp,0xa - the
                                         * BUILD-TAG cell [0x2106] */
        gInstCount -= 0x19L;            /* 0x0a40 66-form sub */
        state = 0x1e;                   /* 0x0a47 */
    }
    *(LONG far *)((char far *)this_ + 0x2c) = (LONG)fresh;
                                        /* 0x0a57 */
    /* 0x0a74: vt fresh->[+0x34](); 0x0a8a Ord51Init(fresh, -1);
     * 0x0aa6: vt fresh->[+0x34]() again */
    Ord51Init(fresh, -1L);              /* 0x0a8a add sp,8 */
    Ord18Dtor(obj, 2);                  /* 0x0ab5 add sp,6 */
    return (LONG)fresh;                 /* 0x0a4e dx:ax */
}

/* The 88-B RUN [0x093c,0x0994) is DATA (fn14's EH module block); it
 * renders inside the TU tables at link time. No C body - cited for
 * the census: md5 9c8a77da, 6 fixups. */
