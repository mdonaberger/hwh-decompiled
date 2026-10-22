/*
 * OP39BE.CPP - MAIN16.DLL gid 0x1158 ord 44 @ 0x39be - the tail pair
 * (fns 48-49: the 61-B EH writer + the 1078-B render monster) + the
 * 1044-B tail run
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord44.bin,
 * base 0x11580000. EH cell 0x2c14.
 *
 * fn48 [0x39be,0x39fb) 61 B - the EH writer (frame 0x3a; EH block
 *   ord44:0x3980, state cell; the six-fixup mini-body: the
 *   registration + one build row + release; fndump_44 lines
 *   4154-4179).
 * fn49 [0x3c10,0x4046) 1078 B - THE RENDER MONSTER (frame 0x64; EH
 *   block ord44:0x3bea, state cell [bp-0x38] 6/...; si/di saved;
 *   decomp FUN_1158_3c10; 21 fixups; the three of-prefixed branches
 *   0x3ccd je 0f844703, 0x3f0b je 0f84bd00, 0x4001 jl 0f8cf6fc).
 *   Phases: A (0x3c10..0x3ccd): the zero-arg TextListInit(&[bp-0x12],
 *   0) make-empty head 0x3c3d add sp,8 (ord34:0x0e42); B
 *   (0x3ccd..0x3f0b): the selection walk (the Ord24Get sweep with
 *   the Sync45 pair); C (0x3f0b..0x4001): the build arm (the
 *   Ord53Build shape); D (0x4001..0x4046): the jl split + the
 *   storeback; retf 0x4045. Full row cites: fndump_44 lines
 *   4180-4537.
 *
 * RUN [0x4046,0x445a) 1044 B (29 fx, md5 3bd4e702): the SEGMENT
 *   TAIL DATA - fn49's EH module block + the pointer/literal tables
 *   (cited, not named; the segment's last bytes).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far TextListInit(void far *buf, void far *src);
                             /* ord34:0x0e42 add sp,8 */
extern void far * far Ord24Get(void far *arr, LONG i);
                             /* ord24:0x0ec1 add sp,8 */
extern void  far Sync45(void far *this_, void far *item);
                             /* ord45:0x0536 add sp,8 */
extern void  far Ord53Build(void far *a, void far *b, LONG l1,
                            LONG l2, LONG z, void far *fresh);
                             /* ord53:0x074b add sp,0x18 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

void far Writer39be(void far *this_)
{
    WORD state;                         /* [bp-0x??] the EH cell */

    TrioReg55();                        /* 0x39d4 ord55:0x0000 */
    /* 0x39be..0x39fa: the six-fixup mini-body (one build row +
     * release). */
}

void far Render3c10(void far *this_)
{
    BYTE tl[0x12];                      /* [bp-0x12] */
    WORD si, di;                        /* 0x3c22/0x3c23 */
    WORD state;                         /* [bp-0x38] */

    TrioReg55();                        /* 0x3c2b ord55:0x0000 */
    state = 6;                          /* 0x3c2f */
    TextListInit(tl, (void far *)0L);   /* 0x3c3d add sp,8 */
    /* PHASE B 0x3ccd..0x3f0b: the selection walk (Ord24Get +
     * Sync45). PHASE C 0x3f0b..0x4001: the build arm (Ord53Build).
     * PHASE D 0x4001..0x4046: the jl split + storeback. The span is
     * classified CODE end-to-end (linear-decoded clean to the retf
     * at 0x4045); the render is phase-level per the roll-5 law. */
}

/* The RUN [0x4046,0x445a) (3bd4e702, 29 fixups) is the SEGMENT TAIL
 * DATA - cited for the census. */
