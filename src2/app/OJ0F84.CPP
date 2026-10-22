/*
 * OJ0F84.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x0f84 - the maker
 * module (fns 14-16: the 218-B EH-block maker + the 310-B relay slot
 * + the 165-B dup maker) + the 376-B pointer-table run
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * WALK ARTIFACTS (roll-6 section 0, rows 13): fn14's walk span
 * [0x0f84,0x1024) died on 89 46 c8 at 0x1022; TRUE end 0x105e
 * (218 B; data residue [0x105e,0x10a0) 66 B e5c728fc below).
 *
 * fn14 [0x0f84,0x105e) 218 B - the text-list node maker (frame 0x58;
 *   own EH block ord44:0x0f66, state cell [bp-0x28] 6/0x16/0xe):
 *   TextListInit(&[bp-0x12], 0) 0x0fb7 add sp,8 (ord34:0x0e42 - the
 *   zero-arg make-empty form); Ord51Ctor(&[bp-0x5a]) 0x0fc4 add
 *   sp,4 (ord51:0x05a0); fresh = FarAlloc(0x4b) 0x0fce add sp,2
 *   (ord1:0x402a); if fresh: state 0x16; Ord53Build(&[bp-0x5a],
 *   &[bp-0x12], [bp+0xa] + 1, [bp+0xa], 0, fresh) 0x1004 add
 *   sp,0x18 (ord53:0x074b - TWELVE words: the ss pair + ss pair +
 *   len+1 + len + 0 + fresh pair); gInstCount -= 7 (0x100b 66-form);
 *   state 0xe; if fresh != 0: AddRemove94(this, fresh, 1) push-cs
 *   NEAR 0x103b (e8 ae fe -> 0x0eec) add sp,0xa (FIVE words);
 *   EntryRelease(&[bp-0x12], 2) 0x1049 add sp,6; park [bp-0x34].
 * fn15 [0x10a0,0x11d6) 310 B - THE RELAY (frame 0x32; EH block
 *   ord44:0x107a, state cell [bp-0x1c]; the OH02EA PHASE-C slot):
 *   si = [bp+0x14]; if [bp+0xa] == 0 (0x10c1 jne): item = 0;
 *   else if si >= 0 && si < this->[0xc] (0x10d2/0x10dd):
 *   item = Ord24Get(this->[+8], si) 0x10fb add sp,8;
 *   arm A (item path): fresh = FarAlloc(0x25) 0x110b; if fresh:
 *   state 0xe; Ord52Build(this->[+0x48], item, fresh, movsx
 *   [bp+0x12]) 0x1140 add sp,0x10 (ord52:0x15da - EIGHT words);
 *   gInstCount -= 3 (0x1147); state 6;
 *   arm B ([bp+0xa] != 0, 0x115f): fresh = FarAlloc(0x19) 0x1162;
 *   if fresh: state 0x1e; Ord52Build2([bp+0xa], [bp+0xc], [bp+0xe]
 *   + 1, [bp+0xe], fresh) 0x1191 add sp,0x10 (ord52:0x14e7);
 *   gInstCount -= 3 (0x1198); state 0x16;
 *   tail: AddRemove94(this, result, 1) push-cs NEAR 0x11c1
 *   (e8 28 fd -> 0x0eec) add sp,0xa; park [bp-0x28] -> ss:[0x14].
 * fn16 [0x11fa,0x129f) 165 B - the dup maker (frame 0x26; EH block
 *   ord44:0x11e4, state cell [bp-0x18]): if Ord51Test([bp+0xa],
 *   [bp+0xc]) (0x121e add sp,4, ord51:0x1e3a; or al,al je bail
 *   0x1227): fresh = FarAlloc(0x19) 0x122c; if fresh: state 0xe;
 *   Ord52Build2([bp+0xa], [bp+0xc], [bp+0xe] + 1, [bp+0xe], fresh)
 *   0x125b add sp,0x10 (ord52:0x18f2 - the ord52 DUP slot);
 *   gInstCount -= 3 (0x1262); state 6; AddRemove94(this, fresh, 1)
 *   NEAR 0x128b (e8 5e fc) add sp,0xa; park [bp-0x24].
 *
 * RUNS: [0x1024,0x10a0) 66 B (5 fx, md5 e5c728fc) fn14's EH data
 *   residue; [0x11d6,0x11fa) 36 B (2 fx, md5 d593f239) THE F-CLASS
 *   36-B EH BLOCK (=ord24@0x551 family, 10 placements); [0x129f,
 *   0x1417) 376 B (31 fx, md5 014bcc0e) the fn17 EH module block +
 *   pointer table (precedes the 2061-B fn17 per the ord-25
 *   convention).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far TextListInit(void far *buf, void far *src);
                             /* ord34:0x0e42 add sp,8 */
extern void  far Ord51Ctor(void far *obj);      /* ord51:0x05a0 */
extern void far * far FarAlloc(WORD cb);        /* ord1:0x402a */
extern void  far Ord53Build(void far *a, void far *b, LONG l1,
                            LONG l2, LONG z, void far *fresh);
                             /* ord53:0x074b add sp,0x18 */
extern void  far EntryRelease(void far *obj, WORD flag);
                             /* ord34:0x0f3c */
extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void  far Ord52Build(void far *pair, void far *item,
                            void far *fresh, LONG v);
                             /* ord52:0x15da add sp,0x10 */
extern void  far Ord52Build2(void far *a, void far *b, LONG l1,
                             LONG l2, void far *fresh);
                             /* ord52:0x14e7 (relay arm) /
                              * ord52:0x18f2 (dup arm) add sp,0x10 */
extern WORD  far Ord51Test(void far *a, void far *b);
                             /* ord51:0x1e3a add sp,4 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

#define gInstCount (*(LONG near *)0x10)   /* ss:[0x10] */

/* TU-local near-call target: fn13's add/remove pair (OI0B6A). */
void far AddRemove94(void far *this_, void far *id, BYTE add);

void far MakerF84(void far *this_, LONG len)
{
    BYTE tl[0x12];                      /* [bp-0x12] the text list */
    BYTE obj51[0x5a];                   /* [bp-0x5a] */
    void far *fresh;                    /* [bp-0x16] */
    WORD state;                         /* [bp-0x28] */

    TrioReg55();                        /* 0x0f9d ord55:0x0000 */
    TextListInit(tl, (void far *)0L);   /* 0x0fb7 add sp,8 */
    Ord51Ctor(obj51);                   /* 0x0fc4 add sp,4 */
    fresh = FarAlloc(0x4b);             /* 0x0fce add sp,2 */
    if (fresh != (void far *)0L) {      /* 0x0fdd */
        state = 0x16;                   /* 0x0fdf */
        Ord53Build(obj51, tl, len + 1L, len, 0L, fresh);
                                        /* 0x1004 add sp,0x18 */
        gInstCount -= 7L;               /* 0x100b */
        state = 0x0e;                   /* 0x1012 */
    }
    if (fresh != (void far *)0L)        /* 0x1025 */
        AddRemove94(this_, fresh, 1);   /* 0x103b NEAR add sp,0xa */
    EntryRelease(tl, 2);                /* 0x1049 add sp,6 */
}

void far Relay310(void far *this_, void far *a, void far *b, LONG e,
                  WORD v, WORD si)
{
    void far *item = (void far *)0L;    /* [bp-0x30] */
    void far *fresh;                    /* [bp-0x6]/[bp-0xa] */
    WORD state;                         /* [bp-0x1c] */

    TrioReg55();                        /* 0x10bd ord55:0x0000 */
    if (a == (void far *)0L && (LONG)(int)si >= 0L &&
        (LONG)(int)si < *(LONG far *)((char far *)this_ + 0xc)) {
        item = Ord24Get(*(void far * far *)((char far *)this_ + 8),
                        (LONG)(int)si); /* 0x10fb add sp,8 */
        fresh = FarAlloc(0x25);         /* 0x110b */
        if (fresh != (void far *)0L) {  /* 0x111a */
            state = 0x0e;               /* 0x111c */
            Ord52Build(*(void far * far *)((char far *)this_ + 0x48),
                       item, fresh, (LONG)(int)v);
                                        /* 0x1140 add sp,0x10 */
            gInstCount -= 3L;           /* 0x1147 */
            state = 6;                  /* 0x114e */
        }
    } else {
        fresh = FarAlloc(0x19);         /* 0x1162 */
        if (fresh != (void far *)0L) {  /* 0x1171 */
            state = 0x1e;               /* 0x1173 */
            Ord52Build2(a, b, e + 1L, e, fresh);
                                        /* 0x1191 add sp,0x10 */
            gInstCount -= 3L;           /* 0x1198 */
            state = 0x16;               /* 0x119f */
        }
    }
    AddRemove94(this_, fresh, 1);       /* 0x11c1 NEAR add sp,0xa */
}

void far MakerDup(void far *this_, void far *a, void far *b, LONG e)
{
    void far *fresh;                    /* [bp-0x6] */
    WORD state;                         /* [bp-0x18] */

    TrioReg55();                        /* 0x1213 ord55:0x0000 */
    if (Ord51Test(a, b)) {              /* 0x121e add sp,4 */
        fresh = FarAlloc(0x19);         /* 0x122c */
        if (fresh != (void far *)0L) {  /* 0x123b */
            state = 0x0e;               /* 0x123d */
            Ord52Build2(a, b, e + 1L, e, fresh);
                                        /* 0x125b add sp,0x10 */
            gInstCount -= 3L;           /* 0x1262 */
            state = 6;                  /* 0x1269 */
        }
        AddRemove94(this_, fresh, 1);   /* 0x128b NEAR add sp,0xa */
    }
}

/* The RUNS [0x1024,0x10a0) / [0x11d6,0x11fa) / [0x129f,0x1417) are
 * DATA (EH blocks + the fn17 pointer table) - no C body; cited. */
