/*
 * O53T337A.C - MAIN16.DLL ord-53 band-ladder T3 lane-C TU 7A (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3c).  CODE TU for the 13C0
 * cell's 2-fn chain [0x13c0,0x140f) (79 B = fn 0x13c0 55 B + fn
 * 0x13f7 24 B), byte truth src2/skel27/O53_13C0.ASM.  Tuple
 * -zCSEG53C -zR_DATA, codegen axis -3 (no add/adc pair in the cell).
 * Two fns in one TU = the T1/T2 pattern (source order = stream
 * order, no inter-fn padding).
 *
 * ROWS: st2a0 @0x13c1 + st2a0 @0x13f8 (ledata 0x01/0x38) ->57:38cc
 * (both AUTO).  Both fns are frame 0 -> BCC generates the xor-form
 * F_CHKSTK@ call (the 8/8 vendor + 7/7 T1/T2 evidence: every -WD fn
 * probes).  fn 0x13c0's st3 call row 44:2a92 re-renders EQUAL
 * (demand _O44_2a92, alias to the standing @Op44_2a92$qnv).  fn
 * 0x13f7 = xor probe + literal `b8 02 00` + the generated frame-0
 * epilogue 1f 5d 4d cb (ends 0x140e).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O44_2a92(void);     /* 44:2a92 (demand: _O44_2a92) */

/* fn 13c0 @0x13c0 (55 B = 10-B prologue + 7-B frame-0 F_CHKSTK@ +
 * body + 4-B unwind 1f 5d 4d cb @0x13f3). */
void far Op53_13c0(void)
{
    asm {
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]      */
        db 066h, 026h, 0ffh, 077h, 03dh       /* es: inc dword [bx+3d] */
        db 08bh, 046h, 006h, 005h, 044h, 000h /* ax=[bp+6]+0x44     */
        db 0ffh, 076h, 008h, 050h             /* push [bp+8],ax     */
        db 0ffh, 036h, 052h, 04fh, 0ffh, 036h, 050h, 04fh
        call far ptr O44_2a92                 /* 9a + st3 (44:2a92) */
        db 083h, 0c4h, 00ch                   /* add sp,0xc         */
    }
}

/* fn 13f7 @0x13f7 (24 B = 10-B prologue + 7-B frame-0 F_CHKSTK@ +
 * `b8 02 00` + 4-B unwind 1f 5d 4d cb, ends 0x140e). */
void far Op53_13f7(void)
{
    asm {
        db 0b8h, 002h, 000h                   /* mov ax,2           */
    }
}
