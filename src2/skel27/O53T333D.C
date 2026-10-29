/*
 * O53T333D.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 06cD
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 06FB cell's fn4: vendor fn [0x081b,0x0888) (109 B), byte truth
 * src2/skel27/O53_06FB.ASM:78-98.  Tuple -zCSEG53C -zR_DATA (-3 axis:
 * 66h dword forms only, no 286 add/adc pair).
 *
 * ROWS: st2a0 @0x081c ->57:38cc (prologue).  Q4 PARK @0x0844 ->53:08d7
 * (additive, expected-MISSING): literal `26 c7 47 02 00 00`, no fixup
 * (O53T32F precedent).  Four st3 rows re-render EQUAL: 1:4106
 * (chkstk, frame 0 xor form), 34:0f3c, 52:0325, 1:3f8a.
 *
 * THE SI LAW (T32F): push si / pop si around `mov si,[bp+0xa]` +
 * `test si,1`, all body literals; the pop-si sits at the end of the
 * last block immediately before BCC's generated frame-0 epilogue
 * 1f 5d 4d cb.  si is never a C object.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O34_0f3c(void);     /* 34:0f3c (T2-resolved) */
extern void far O52_0325(void);     /* 52:0325 (pilot-resolved) */
extern void far O1_3f8a(void);      /* 1:3f8a  (T2-resolved) */

/*
 * fn4 @0x081b (109 B = 10-B prologue + 7-B frame-0 chkstk + 88-B body
 * + 4-B unwind).  Dtor-side free: si = [bp+0xa], counter DEC
 * (66 36 ff 0e 10 00, the ff /1 law), dword null test, vt stores
 * (es:[bx+2]=0 Q4 park, es:[bx]=0x08df), 34:0f3c(2-word),
 * 52:0325(3-word), test si,1 / FarFree iff set.
 */
void far Op53_081b(WORD a6, WORD a8, WORD aa)
{
    asm {
        db 056h                               /* push si             */
        db 08bh, 076h, 00ah                   /* mov si,[bp+0ah]     */
        db 066h, 036h, 0ffh, 00eh, 010h, 000h /* dec dword ss:[0x10] */
        db 066h, 083h, 07eh, 006h, 000h       /* cmp dword [bp+6],0  */
        db 074h, 046h                         /* jz +0x46            */
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 026h, 0c7h, 047h, 002h, 000h, 000h /* es:[bx+2]=0 Q4 PARK */
        db 026h, 0c7h, 007h, 0dfh, 008h       /* es:[bx]=0x08df      */
        db 06ah, 002h                         /* push 2              */
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
        db 005h, 019h, 000h                   /* add ax,0x19         */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 050h                               /* push ax             */
        call far ptr O34_0f3c                 /* 9a + st3 (34:0f3c)  */
        db 083h, 0c4h, 006h                   /* add sp,6            */
        db 06ah, 000h                         /* push 0              */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 0ffh, 076h, 006h                   /* push [bp+6]         */
        call far ptr O52_0325                 /* 9a + st3 (52:0325)  */
        db 083h, 0c4h, 006h                   /* add sp,6            */
        db 0f7h, 0c6h, 001h, 000h             /* test si,1           */
        db 074h, 00eh                         /* jz +0xe             */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 0ffh, 076h, 006h                   /* push [bp+6]         */
        call far ptr O1_3f8a                  /* 9a + st3 (1:3f8a)   */
        db 083h, 0c4h, 004h                   /* add sp,4            */
        db 05eh                               /* pop si              */
    }
}
