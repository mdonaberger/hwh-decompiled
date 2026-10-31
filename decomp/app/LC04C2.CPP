/*
 * LC04C2.CPP - MAIN16.DLL gid 0x1118 ord 36 @ 0x04c2 - the CHK farm
 * (fns 19-20, TWO foreign-TU ctor stubs) + the three NEW 37-B EH
 * data-block runs
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21). Byte evidence: /tmp/p1r6/main16_ord36.bin,
 * base 0x11180000.
 *
 * fn19 [0x04c2,0x04d7) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x2958 - the ORD-40 TU's EH base; this stub is that TU's ctor
 *   check, placed here by the linker). -w-par law.
 * fn20 [0x04fc,0x0511) 21 B - the bare CHK stub twin (DGROUP cell
 *   0x2c8c - a third TU's EH base whose main body lives outside this
 *   segment). -w-par law.
 *
 * RUN [0x049d,0x04c2) 37 B (1 fixup, md5 1ecbf5fc): NEW F-class 36-B
 *   EH-block variant serving fn19's TU (type-desc cell + state pair;
 *   precedes its CHK per the ord-25 convention; joins the f36_scan
 *   corpus beside roll4's f22372f3).
 * RUN [0x04d7,0x04fc) 37 B (1 fixup, md5 dc0c8e19): the fn20-TU
 *   variant.
 * RUN [0x0511,0x0536) 37 B (1 fixup, md5 69b34087): the fn21-TU
 *   variant (serves LD0536's module head).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far ListStub19(void)
{
    /* fn19: the bare CHK stub (DGROUP 0x2958), -w-par law */
}

void far ListStub20(void)
{
    /* fn20: the bare CHK stub (DGROUP 0x2c8c), -w-par law */
}

/* The three 37-B runs are DATA (EH state blocks), not code; they
 * render inside the TU tables at link time (the -Vf law: the +60
 * delta is EH data blocks only). No C body - cited for the census:
 *   [0x049d,0x04c2) md5 1ecbf5fc   [0x04d7,0x04fc) md5 dc0c8e19
 *   [0x0511,0x0536) md5 69b34087                                     */
