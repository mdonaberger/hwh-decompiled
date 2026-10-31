/*
 * PROBEFP.C - throwaway FP-patch probe TU (ticket 002-s1-fpprobe).
 *
 * NOT PART OF ANY LINK THAT SHIPS.  This TU exists only to make BCC
 * 4.52 (the /Twd flavor the seg-1 spine uses) emit 80x87 wait-form
 * code (FWAIT 9Bh + ESC D8h-DFh) so the probe link can prove whether
 * TLINK 7.1 grows the WIN87EM dynamic-80x87 dispatch-patch fixup
 * class (st=5 PTR32, alg=3, f2=0x07) from BCC -f code.
 *
 * Compile flags mirror the RTL8 member RSP family (FILES.RSP) plus
 * the explicit -f the ticket asks for; see PROBE.RSP.
 *
 * Shape coverage sought from C:
 *   - plain  {WAIT ESC n}            -> 9b d8..df   (target t1=5, x97)
 *   - ES:    {WAIT ES: ESC n}        -> 9b 26 d8..  (target t1=4, x10)
 *     (large-model far-float derefs are the es:-override candidates)
 *   - FNSTSW/FCOM compare chains for extra 9b sites
 *   - FLDZ/FILD/FISTP conversion forms
 * The 90 9b (NOP-FWAIT) and 9b 9b shapes are hand-parked in
 * PROBESTB.ASM's SHPTEXT because C codegen cannot place them on
 * demand (ticket scope item 3).
 *
 * NO runtime calls: every operation is inline 87 code.  Anything that
 * would pull CWL/MATHWL members (sqrt, printf, ...) is deliberately
 * absent so the probe DLL stays minimal and every fixup in the image
 * is attributable to one of the two probe objects.
 */

static float  pf_acc  = 1.0;            /* memory-operand ESC sites (_DATA) */
static double pf_dacc = 2.0;

/* plain register-register + stack-memory ESCs */
float pf_addf(float a, float b)  { return a + b; }
float pf_subf(float a, float b)  { return a - b; }
float pf_mulf(float a, float b)  { return a * b; }
float pf_divf(float a, float b)  { return a / b; }

double pf_addd(double a, double b) { return a + b; }
double fp_muld_divd(double a, double b, double c) { return a * b / c; }

/* memory-operand accumulate against _DATA statics */
float  pf_bumpf(float v) { pf_acc  += v;  return pf_acc; }
double pf_bumpd(double v) { pf_dacc += v; return pf_dacc; }

/* far-float derefs: large-model ES:-override candidates (t1=4 class) */
float pf_fget(const float far *p) { return *p; }
void  pf_fset(float far *p, float v) { *p = v; }

float pf_acc_far(const float far *p, int n)
{
    float s = 0;
    int   i;
    for (i = 0; i < n; i++)
        s += p[i];
    return s;
}

/* compare chains: FCOM/FNSTSW AX + FWAIT before the flags decode */
int pf_lt(float a, float b)  { return a <  b; }
int pf_cmpd(double a, double b, float c)
{
    if (a == b) return 2;
    if (a >  b) return 1;
    return (c >= 0.0) ? 3 : 0;
}

/* conversion forms: FISTP/FILD and the float<->double widening */
long   pf_toint(double d)  { return (long)d; }
double pf_fromlong(long n) { return (double)n; }
float  pf_tofloat(double d) { return (float)d; }

/* mixed shape: far load + static store + double widening */
float pf_mix(const float far *pa, double b)
{
    float f = *pa + (float)b;
    pf_acc  += f;
    pf_dacc += (double)f;
    return f;
}
