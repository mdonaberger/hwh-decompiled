/*
 * O53T333A.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 06cA
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  Code TU for
 * the 06FB cell's fn1: vendor fn [0x06fb,0x072f) (52 B), byte truth
 * src2/skel27/O53_06FB.ASM:38-49 (obj_gate 0-drift, TASM-transcribed
 * rows = the emission contract).  Compiled via the CMPWIN8 window,
 * tuple -zCSEG53C -zR_DATA (code -> SEG53C, DGROUP _DATA present and
 * EMPTY - the 0-len anchor class; the -WD prologue DS-load fixup
 * resolves to the shared ZC1 seat 0x38cc, readout 035 §3).
 *
 * ROWS (fixdiff --ord 53, this cell): st2a0 @0x06fc ->57:38cc (the
 * -WD prologue imm, fn_start+1 - the anchor law).  The two st3 call
 * rows (1:4106 chkstk, 44:2c2b) re-render EQUAL.  No Q4/P2 sites in
 * this fn.
 *
 * LAWS (tranche-1/2 boot-proven, readouts 024/038): BCC generates the
 * 10-B -WD prologue, the frame-0 F_CHKSTK@ call (33 c0 9a + DD -> the
 * xor form at frame 0) and the frame-0 epilogue 1f 5d 4d cb - do NOT
 * author them.  The body is the opaque db-literal corridor (pilot
 * BOOT-13 law); `call far ptr` statements carry the st3 rows.
 * BC++ inline-asm laws: no `;` comments inside blocks; 6a-push and
 * canonicalization-risk bytes stay literal db.
 *
 * The O44_2c2b extern is a documented stub-set/alias demand (CEO mint
 * at 44:2c2b, EXT27AM retf class) - see readout 047-t3b demand list.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;


extern void far O44_2c2b(void);     /* 44:2c2b */

/*
 * fn1 @0x06fb (52 B = 10-B -WD prologue + 7-B frame-0 F_CHKSTK@ call
 * + 31-B body + 4-B unwind 1f 5d 4d cb).  Ctor-side counter op: inc
 * dword es:[bx+0x10] (ff /0, the INC law), then push es:[bx+0x19],
 * push [0x4f52], push [0x4f50], far call 44:2c2b, add sp,0xa.
 */
void far Op53_06fb(WORD a6)
{
    asm {
        db 0c4h, 05eh, 006h                   /* les bx,[bp+6]       */
        db 066h, 026h, 0ffh, 077h, 010h       /* inc dword es:[bx+10h]*/
        db 0c4h, 05eh, 006h
        db 026h, 0ffh, 077h, 019h             /* push es:[bx+19h]    */
        db 0ffh, 036h, 052h, 04fh             /* push [0x4f52]       */
        db 0ffh, 036h, 050h, 04fh             /* push [0x4f50]       */
        call far ptr O44_2c2b                 /* 9a + st3 (44:2c2b)  */
        db 083h, 0c4h, 00ah                   /* add sp,0xa          */
    }
}
