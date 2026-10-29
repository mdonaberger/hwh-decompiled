/*
 * O53T332C.C - MAIN16.DLL ord-53 band-ladder TU 2C (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_04D4).  Code
 * TU for vendor fn [0x05cb,0x05ff) (52 B), byte truth
 * src2/skel27/O53_04D4.ASM:68-73.  Compiled via the CMPWIN8 window,
 * tuple -N -3 -zCSEG53C -zR_DATA.  All-opaque body (no C forms, no
 * long arithmetic) - default -3 axis.
 *
 * THE CHKSTK LAW: vendor head `33 c0 9a [DD->1:4106]` = the -WD
 * F_CHKSTK@ call at frame 0; BCC generates it.  NO C locals: the
 * epilogue is the frame-0 form 1f 5d 4d cb.
 *
 * ROWS: st2a0 @0x05cc ->57:38cc (prologue); st3 rows (1:4106
 * chkstk, 44:2c56) re-render EQUAL.  The DS literal cluster
 * ff 36 52 4f / ff 36 50 4f = [0x4f52] then [0x4f50] (the pilot's
 * BOOT-12 L law), vendor bytes verbatim.
 */

typedef unsigned char  BYTE;
typedef long           LONG;   /* windows.h LONG: the dword args */


extern void far O44_2c56(void);     /* 44:2c56 */

void far Op53_05cb(LONG p)
{
    asm {
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 066h, 026h, 0ffh, 077h, 010h       /* push dword es:[bx+10] */
        db 0c4h, 05eh, 006h
        db 026h, 0ffh, 077h, 019h             /* push es:[bx+0x19]   */
        db 0ffh, 036h, 052h, 04fh             /* push [0x4f52]       */
        db 0ffh, 036h, 050h, 04fh             /* push [0x4f50]       */
        call far ptr O44_2c56                 /* 9a + st3 (44:2c56)  */
        db 083h, 0c4h, 00ah
    }
}
