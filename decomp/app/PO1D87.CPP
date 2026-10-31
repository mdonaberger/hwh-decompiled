/*
 * PO1D87.CPP - MAIN16.DLL gid 0x1188 ord 50 @ 0x1d87 - THE WORLD-HANDLE
 * SEGMENT TAIL: the field-reset fn + the run-swap pair + the last
 * command handlers + the 386-B mega-tail fn44 TRUE (fns 40-44,
 * decomp def at 0x1941) - EH cell DGROUP 0x2e8c
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord50.bin
 * (9128 B, NE file off 0x7aa00, MD5 per census6, 356 fixups), base
 * 0x11880000. THE ORD44-FARM FORWARD TARGET: the [0x4f4c]/[0x4f4e]
 * world pair; ord50's fns are the scene-command engine.
 *
 * fn40 [0x1d87,0x1e3a) 179 B - reset40(this): Ord48Swap 0x1d9b
 *   (ord48:0x1dad) on [this+0x18/0x1a/0x1c/0x1e/0x20/0x22/0x24/0x26/
 *   0x28/0x2a]; Ord37Swap 0x1db9 (ord37:0x1ba1); Ord54Warn 0x1e17
 *   (ord54:0x0c0d).
 * fn41 [0x1e3a,0x1e68) 46 B - relay41: Ord37Get 0x1e4c (ord37:0x1996).
 * fn42 [0x1e68,0x1e96) 46 B - relay42: Ord54Get 0x1e7e (ord54:0x0c9d).
 * fn43 [0x1e96,0x1ec4) 46 B - relay43 (0x10 cell read).
 * fn44 [0x21d4,0x2356) TRUE 386 B (walk 163 + continuation [0x2277,
 *   0x2356); ARTIFACT row; 82-B table residue [0x2356,0x23a8)) - THE
 *   MEGA-RELAY: Ord29StrCtor 0x21ec (ord29:0x1963, cell); Ord37Cmd
 *   0x21fc (ord37:0x1e0f); Ord4Cmd 0x2210 (ord4:0x177a); Ord29StrDtor
 *   0x2224; Ord37Cmd2 0x2234 (ord37:0x20b1); Ord4Cmd2 0x2248 (ord4:
 *   0x2af1); Ord16Vt 0x225c (ord16:0x0956); Ord17Vt 0x226a (ord17:
 *   0x26f0); Ord29Str 0x2278 (ord29:0x17f3); Ord47Big 0x2286 (ord47:
 *   0x218a); Ord50Self 0x2294 (ord50:0x2300); Ord54Init 0x22a2 (ord54:
 *   0x05c3); the [0x2356] table = the dispatch residue.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void  far Ord48Swap(void far *p);        /* ord48:0x1dad */
extern void  far Ord37Swap(void far *p);        /* ord37:0x1ba1 */
extern void  far Ord54Warn(void far *p);        /* ord54:0x0c0d */
extern WORD  far Ord37Get(void far *p); /* ord37:0x1996 */
extern WORD  far Ord54Get(void far *p); /* ord54:0x0c9d */
extern void  far Ord29StrCtor(void far *cell);  /* ord29:0x1963 */
extern void  far Ord29StrDtor(void far *cell);  /* ord29:0x1963 (rel) */
extern void  far Ord37Cmd(void far *p); /* ord37:0x1e0f */
extern void  far Ord4Cmd(void far *p);  /* ord4:0x177a */
extern void  far Ord37Cmd2(void far *p);        /* ord37:0x20b1 */
extern void  far Ord4Cmd2(void far *p); /* ord4:0x2af1 */
extern void  far Ord16Vt(void far *p);  /* ord16:0x0956 */
extern void  far Ord17Vt(void far *p);  /* ord17:0x26f0 */
extern void  far Ord29Str(void far *cell);      /* ord29:0x17f3 */
extern void  far Ord47Big(void far *p); /* ord47:0x218a */
extern void far * far Ord50Self(void far *p);   /* ord50:0x2300 */
extern void  far Ord54Init(void far *p);        /* ord54:0x05c3 */

void far Ord50Reset40(void far *this_)
{
    Ord48Swap((char far *)this_ + 0x18);    /* 0x1d9b */
    Ord48Swap((char far *)this_ + 0x1c);
    Ord48Swap((char far *)this_ + 0x20);
    Ord48Swap((char far *)this_ + 0x24);
    Ord48Swap((char far *)this_ + 0x28);
    Ord37Swap(this_);                       /* 0x1db9 */
    Ord54Warn(this_);                       /* 0x1e17 */
}

WORD far Ord50Relay41(void far *p) { return Ord37Get(p); }
WORD far Ord50Relay42(void far *p) { return Ord54Get(p); }

void far Ord50Mega44(void far *this_)
{
    Ord29StrCtor((void far *)0x2e8c);       /* 0x21ec cell arg */
    Ord37Cmd(this_);                        /* 0x21fc */
    Ord4Cmd(this_);                         /* 0x2210 */
    Ord29StrDtor((void far *)0x2e8c);       /* 0x2224 */
    Ord37Cmd2(this_);                       /* 0x2234 */
    Ord4Cmd2(this_);                        /* 0x2248 */
    Ord16Vt(this_);                         /* 0x225c */
    Ord17Vt(this_);                         /* 0x226a */
    Ord29Str((void far *)0x2e8c);           /* 0x2278 */
    Ord47Big(this_);                        /* 0x2286 */
    Ord50Self(this_);                       /* 0x2294 */
    Ord54Init(this_);                       /* 0x22a2 */
}

/* ---- RUN [0x2356,0x23a8) 82 B fx29: the dispatch residue table ---- */
