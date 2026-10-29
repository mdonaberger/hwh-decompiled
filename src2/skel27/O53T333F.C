/*
 * O53T333F.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 06cF
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 06FB cell's fn6: vendor fn [0x08bf,0x08d7) (24 B), byte truth
 * src2/skel27/O53_06FB.ASM:111-115.  Tuple -zCSEG53C -zR_DATA (-3
 * axis).  ROWS: st2a0 @0x08c0 ->57:38cc; st3 row 1:4106 (chkstk,
 * frame 0) re-renders EQUAL.  Body = `mov ax,3` literal (the vendor's
 * constant return riding AX), then BCC's frame-0 epilogue 1f 5d 4d
 * cb.  fn6 is the target of stem 06cC's same-seg rel16 literal
 * (0x00c1 from 0x07fe) - this TU MUST seat at [0x08bf,0x08d7).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


void far Op53_08bf(WORD a6)
{
    asm {
        db 0b8h, 003h, 000h                   /* mov ax,3            */
    }
}
