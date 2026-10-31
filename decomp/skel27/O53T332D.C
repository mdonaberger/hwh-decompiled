/*
 * O53T332D.C - MAIN16.DLL ord-53 band-ladder TU 2D (ticket
 * 009-m16-ladder, run 20261027-1100, lane T3a, cell O53_04D4).  Code
 * TU for vendor fn [0x05ff,0x0617) (24 B), byte truth
 * src2/skel27/O53_04D4.ASM:73-77.  Compiled via the CMPWIN8 window,
 * tuple -N -3 -zCSEG53C -zR_DATA.
 *
 * STRUCTURAL LAW: the pilot's Op53Mode class (readout 033) - a VOID
 * fn whose result rides AX via the asm common; TU 2A calls it
 * through asm and cwde-extends (the 66 98 after the same-seg
 * rewrite).  The near-call targets this fn's ENTRY 0x05ff.
 *
 * THE CHKSTK LAW: vendor head `33 c0 9a [DD->1:4106]` = the -WD
 * F_CHKSTK@ call at frame 0; BCC generates it.  NO C locals: the
 * epilogue is the frame-0 form 1f 5d 4d cb.
 *
 * ROWS: st2a0 @0x0600 ->57:38cc (prologue); st3 row (1:4106
 * chkstk) re-renders EQUAL.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


void far Op53_05ff(void)
{
    asm {
        db 0b8h, 001h, 000h                   /* mov ax,1 (the
                                                 vendor result)      */
    }
}
