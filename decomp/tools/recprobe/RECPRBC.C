/* RECPRBC.C - record-debt probe, BCC A/B cell (ticket 004-record-probe).*/
/* BCC -ml -WD -c -f (the PROBE.RSP flavor).  Throwaway scaffolding.*/
/* No runtime calls; every fixup stays attributable.*/
/**/
/* ROWS:*/
/*   C1  FP_OFF(import-sym)   -> predicted `mov ax, offset` + loc1 hint.*/
/*       THE content-flavor row: does BCC write 00 00 LEDATA content*/
/*       (like TASM) or the ff ff the target's armed rows carry?  This*/
/*       decides whether the armed st2/st5 debts have ANY authoring path*/
/*       or are permanently out of grammar reach.*/
/*   C2  far-pointer initializer -> the file-parity "far (-ml) = the*/
/*       record class" row: which loc class does BCC's DD init emit*/
/*       (loc3 pointer32 or loc5)?*/
/*   C3  float multiply under -f -> the WIN87EM st5/alg3 hint control*/
/*       (the O48-proven class; in-probe completeness, t1=5 expected).*/

extern void far GETMODULEHANDLE(void);   /* IMPORT.LIB KERNEL!47 */
extern char far * RB_FPV;        /* C0DL PUBDEF */

char far * RBGPTR;

int RBOff(void)
{
    RBGPTR = (char far *) GETMODULEHANDLE;      /* C2 */
    return FP_OFF(GETMODULEHANDLE);             /* C1 */
}

double RBD = 2.0;

double RBFmul(void)
{
    return RBD * 3.0;                           /* C3 */
}
