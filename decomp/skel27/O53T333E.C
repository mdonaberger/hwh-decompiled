/*
 * O53T333E.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 06cE
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 06FB cell's fn5: vendor fn [0x0888,0x08bf) (55 B), byte truth
 * src2/skel27/O53_06FB.ASM:99-110.  Tuple -zCSEG53C -zR_DATA (-3
 * axis).  ROWS: st2a0 @0x0889 ->57:38cc; st3 rows 1:4106 (chkstk,
 * frame 0) + 44:2a92 re-render EQUAL.  Frame 0, frame-0 epilogue.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O44_2a92(void);     /* 44:2a92 (demand: mint at seat) */

/*
 * fn5 @0x0888 (55 B = 10-B prologue + 7-B chkstk + 34-B body + 4-B
 * unwind).  Ctor-side sibling: inc dword es:[bx+0x10], then
 * push [bp+8], ax = [bp+6]+0x19, push [0x4f52], push [0x4f50],
 * far call 44:2a92, add sp,0xc.
 */
void far Op53_0888(WORD a6, WORD a8)
{
    asm {
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 066h, 026h, 0ffh, 077h, 010h       /* inc dword es:[bx+10h]*/
        db 08bh, 046h, 006h                   /* mov ax,[bp+6]       */
        db 005h, 019h, 000h                   /* add ax,0x19         */
        db 0ffh, 076h, 008h                   /* push [bp+8]         */
        db 050h                               /* push ax             */
        db 0ffh, 036h, 052h, 04fh             /* push [0x4f52]       */
        db 0ffh, 036h, 050h, 04fh             /* push [0x4f50]       */
        call far ptr O44_2a92                 /* 9a + st3 (44:2a92)  */
        db 083h, 0c4h, 00ch                   /* add sp,0xc          */
    }
}
