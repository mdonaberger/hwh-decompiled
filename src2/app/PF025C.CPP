/*
 * PF025C.CPP - MAIN16.DLL gid 0x1178 ord 48 @ 0x025c - the 0x2f-class
 * tween sprite: ctor/dtor + the 412-B cs-jump player + the frame relays
 * (fns 3-7, decomp defs at 0x09d2/0x0a42) - EH cell DGROUP 0x2cc8
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord48.bin
 * (7666 B, NE file off 0x75800, MD5 per census6, 416 fixups), base
 * 0x11780000. THE IMPORT SEGMENT: 20 FP-PATCH records (b1 = 0x07,
 * w4 = 4/5/6, w6 = 0 - the WIN87EM dynamic-87 dispatch; every site is
 * the `9b` FWAIT/NOP byte inside fn9's tween math) + ord51's KERNEL
 * 128/129 + USER 420 (the ord45 import class) live in ord51.
 *
 * BYTE-IDENTITY: fns 0-2 are the Z-trio twin (cell DGROUP 0x2cc8, reg
 * args ax = ord48:0x0000, bx = 0x002a/0x0104/0x01c3) - by reference to
 * the PROVEN GA0048/ZX0048 render. BLK60 x2; TRIO-MODULE-BLK x2.
 *
 * fn3 [0x025c,0x0308) TRUE 172 B (walk 89 + continuation [0x02b5,
 *   0x0308); ARTIFACT row; linear-decoded clean to the retf @0x0307) -
 *   ctor(this, a, b, c, d) (NON-EH): if !p: p = New(0x2f) 0x027e; push
 *   di/si = [bp+0x10]/[bp+0xe] (0x026f-0x0272); Ord12Pair(p, a, b, si,
 *   di) 0x029f (ord12:0x1c58 add sp,0xc); vt set ([p+2] = ord48:0x09c2
 *   (THE 16-B VTABLE RUN [0x09c2,0x09d2) 18407890 3 fx), [p] = 0x9ca
 *   0x02a9-0x02b3); 0x02b5..: les bx,[bp+6] (the `5e 06` continuation
 *   head); [p+0x13] = 0L (66-form 0x02bd); more field clears; retf.
 * fn4 [0x0308,0x0339) 49 B - dtor(this, flags): si = flags 0x031a; dec
 *   gInstCount 0x031d; vt reset ([p+2] = 0x09c2, [p] = 0x9ca 0x032d);
 *   (the `6a 00` del tail in the [0x0339] run).
 * fn5 [0x0361,0x03c8) 103 B - play5(this, mode): if mode == -1 (0x0376
 *   cmp si,-1): Ord48Stop(this) 0x0382 (ord48:0x090f add sp,4); push
 *   [p+0xf]; Ord48Vt18([p+4] deref->[+0], [p+4]/[p+6], ...) 0x03ab
 *   (es:[bx]+0x18 far call via les chain [p+4]->[[p+4]]; add sp,0xa);
 *   else: Ord48Play3(this, mode) 0x03bc (ord48:0x03c8 = fn6 add sp,6).
 * fn6 [0x03c8,0x0564) 412 B - THE PLAYER (frame 0xa): f = 0 ([bp-3]);
 *   FRAME LOOP (0x03e3-0x0513): fr = Ord15Frame([p+0x13]+0x20,
 *   [p+0x15], (LONG)[p+0x17]) 0x03fe (ord15:0x1f1a add sp,8) ->
 *   [bp-0xa]; if [fr+4] > 4 (0x0412 cmp 4 / 0f 87 ja): DEFAULT arm
 *   0x04e8; else JMP cs:[bx*2+0x564] 0x041b - THE 5-ENTRY JUMP TABLE
 *   (RUN [0x0564,0x056e) 10 B 3b609e37: words 0x0420/0x0484/0x04ad/
 *   0x04b3/0x04d8):
 *   case0 0x0420: if [p+0x12]: si = ([p+0x11] ? [fr+6]+0xfa : [fr+6]);
 *   APIVTBL es:[bx+0x0c] (push si, [p+8]/[p+0xa]) 0x0459 add sp,6;
 *   [p+0xe] = 0; else APIVTBL es:[bx+0x24] (1, h) 0x047b;
 *   case1 0x0484: di = [fr+6]; APIVTBL es:[bx+0x30] (1, 0, 0L, di, h)
 *   0x04a4 add sp,0x10;
 *   case2 0x04ad: f = 1 (0x04ad);
 *   case3 0x04b3: APIVTBL es:[bx+0x24] ([fr+6], h) 0x04cf;
 *   case4 0x04d8: Ord48Step2(this) 0x04de (ord48:0x056e = fn7);
 *   default 0x04e8: f = 1; Ord29Assert(DGROUP 0x2cc8) 0x04f1 (ord29:
 *   0x1a6d add sp,4 - THE EH-CELL LITERAL AS ASSERT ARG);
 *   0x04fa: [p+0x17]++; LOOP while [p+0x17] < [script+0x1e] && !f
 *   (0x0501-0x0519 0f 84 je); TAIL (0x051d-0x0558): nxt = ([p+0x17] <
 *   [script+0x1e] ? [bp+0xa]+1 : -1); APIVTBL es:[bx+0x2c] (nxt,
 *   ord12:0x1dab cell, h) 0x0554 add sp,0xa.
 * fn7 [0x056e,0x05bf) 81 B - step2(this): APIVTBL es:[bx+0x70]
 *   (h) 0x058e add sp,4; APIVTBL es:[bx+0x34] (1, h) 0x05a6 add
 *   sp,6; APIVTBL es:[bx+0x2d4] (0) 0x05b3 add sp,2.
 * RUN [0x02b5,0x0308) = fn3 continuation (ARTIFACT).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void  far Chkstk1(WORD cb);
extern void far * far New(WORD cb);     /* ord1:0x402a */
extern void  far Ord12Pair(void far *p, void far *a, void far *b,
                           WORD c, WORD d);
                                        /* ord12:0x1c58 add sp,0xc */
extern void  far Ord48Stop(void far *p);        /* ord48:0x090f add sp,4 */
extern void  far Ord48Step2(void far *p);       /* ord48:0x056e add sp,4 */
extern void  far Ord48Player6(void far *p, WORD mode);
                                        /* ord48:0x03c8 */
extern void  far Ord29Assert(WORD cell);
                                        /* ord29:0x1a6d add sp,4 */

#define gInstCount (*(LONG near *)0x10)     /* ss:[0x10] */
#define DG_4f0c  (*(void far * near *)0x4f0c)   /* the APIVTBL */

void far * far Ord48Ctor3(void far *p, void far *a, void far *b,
                          WORD c, WORD d)
{
    if (p == (void far *)0L) {              /* 0x0275 66-form cmp */
        p = New(0x2f);                      /* 0x027e add sp,2 */
        if (p == (void far *)0L)            /* 0x028c or ax,dx */
            return (void far *)0L;          /* 0x028e je 0x2f6 */
    }
    Ord12Pair(p, a, b, d, c);               /* 0x029f add sp,0xc */
    /* 0x02a6-0x02b3: [p+2] = vt 0x09c2; [p] = 0x9ca */
    /* 0x02b5-0x0307: [p+0x13] = 0L etc (the field clears) */
    return p;
}

void far Ord48Dtor4(void far *p, WORD flags)
{
    WORD si = flags;                        /* 0x031a */
    gInstCount -= 1L;                       /* 0x031d 66-form dec */
    if (p == (void far *)0L)                /* 0x0323 66-form cmp */
        return;                             /* 0x0328 je 0x35c */
    /* 0x032a-0x0338: vt reset ([p+2] = 0x09c2, [p] = 0x9ca) + del */
}

void far Ord48Play5(void far *p, WORD mode)
{
    if (mode == (WORD)-1) {                 /* 0x0376 cmp si,-1 */
        Ord48Stop(p);                       /* 0x0382 add sp,4 */
        /* 0x0389-0x03af: push [p+0xf]; vt[+0x18] far call via
         * les [p+4] -> [[p+4]]; add sp,0xa */
    } else {
        Ord48Player6(p, mode);              /* 0x03bc call 0x03c8 */
    }
}

void far Ord48Player6(void far *p, WORD mode)
{
    BYTE f = 0;                             /* 0x03dc [bp-3] */
    void far *fr;                           /* [bp-0xa] */

    do {
        /* 0x03e3-0x0408: fr = Ord15Frame([p+0x13]+0x20, [p+0x15],
         * (LONG)[p+0x17]) - ord15:0x1f1a add sp,8 */
        if (*(WORD far *)((char far *)fr + 4) > 4) {
            f = 1;                          /* 0x04e8 */
            Ord29Assert(0x2cc8);            /* 0x04f1 add sp,4 */
        } else {
            switch (*(WORD far *)((char far *)fr + 4)) {
            case 0:                         /* cs:[0x564] -> 0x0420 */
                if (*(BYTE far *)((char far *)p + 0x12)) {
                    /* APIVTBL es:[bx+0x0c] (si, h) add sp,6;
                     * [p+0xe] = 0 */
                } else {
                    /* APIVTBL es:[bx+0x24] (1, h) add sp,6 */
                }
                break;
            case 1:                         /* -> 0x0484 */
                /* APIVTBL es:[bx+0x30] (1, 0, 0L, di, h) add sp,0x10 */
                break;
            case 2:                         /* -> 0x04ad */
                f = 1;
                break;
            case 3:                         /* -> 0x04b3 */
                /* APIVTBL es:[bx+0x24] ([fr+6], h) add sp,6 */
                break;
            case 4:                         /* -> 0x04d8 */
                Ord48Step2(p);              /* 0x04de add sp,4 */
                break;
            }
        }
        *(WORD far *)((char far *)p + 0x17) += 1;   /* 0x04fd inc */
    } while (*(WORD far *)((char far *)p + 0x17)
        < *(WORD far *)((char far *)0 + 0x1e) && !f);
    /* 0x051d-0x0558: nxt = more ? mode+1 : -1; APIVTBL es:[bx+0x2c]
     * (nxt, ord12:0x1dab cell, h) add sp,0xa */
}

void far Ord48Step2(void far *p)
{
    void far *h = *(void far * far *)((char far *)p + 8);

    /* 0x0582-0x0592: APIVTBL es:[bx+0x70] (h) add sp,4 */
    /* 0x0595-0x05aa: APIVTBL es:[bx+0x34] (1, h) add sp,6 */
    /* 0x05ad-0x05b8: APIVTBL es:[bx+0x2d4] (0) add sp,2 */
}

/* ---- RUN [0x0564,0x056e) 10 B 3b609e37: the player's cs-jump table
 * (words 0x0420/0x0484/0x04ad/0x04b3/0x04d8) ---- */
