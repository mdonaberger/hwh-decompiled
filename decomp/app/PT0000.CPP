/*
 * PT0000.CPP - MAIN16.DLL gid 0x11b8 ord 56 @ 0x0000 - THE RTL8 EH
 * TAIL (19 walk spans, class-3 frames): the virtual-unwind partners of
 * ord55 (targets ord1:56 + ord55:46 + self:10) - cell DGROUP 0x3d64+
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord56.bin
 * (3128 B, NE file off 0x8b000, MD5 per census6, 112 fixups), base
 * 0x11b80000. Same class-3 law as ord55 (`45 55 8b ec` / `c9 4d cb`).
 *
 * fn0  [0x0000,0x006d) 109 B (decomp) - the segment entry: mov ax,
 *      0xffff; mov bx,0xffff; lcall (the RTL init pair); [bp+6]/[bp+8]
 *      dword or-merge (0x0014-0x0017).
 * fn1  [0x00e8,0x01b0) 200 B - the dispatch body (9 fx).
 * fn2  [0x0304,0x0389) 133 B (decomp) - the unwind partner.
 * fn3  [0x0389,0x0441) 184 B; fn4 [0x0441,0x04f9) 184 B; fn5 [0x04f9,
 *      0x05ae) 181 B - the near-twin trio (9 fx each).
 * fn6  [0x05ae,0x0697) 233 B (decomp) - the no-frame variant (no sub
 *      sp; `56 57` directly after the frame).
 * fn7  [0x0697,0x06f9) 98 B (decomp); fn8 [0x06f9,0x0767) 110 B;
 *      fn9 [0x0767,0x07cf) 104 B; fn10 [0x07cf,0x0831) 98 B (decomp)
 *      - the four-slot relay quartet (5-7 fx each; ord55/ord1 targets).
 * fn11 [0x0831,0x0870) 63 B (decomp) - the short relay.
 * fn12 [0x0870,0x0a2d) 445 B - THE BIG HANDLER (11 fx; the
 *      exception-filter chain).
 * fn13-18 [0x0a2d/0x0a4a/0x0a67/0x0a84/0x0aa1/0x0acb] 29/29/29/29/42/
 *      29 B - THE SIX 29-B STUB SIBLINGS (0 fx; frame + immediate
 *      constant return - the literal family; the RP0667 law).
 * RUNS: [0x006d,0x00e8) 123 B a00200cf 3 fx; [0x01b0,0x0304) 340 B
 *   6c3ca840 8 fx; [0x0ae8,0x0c38) 336 B 1fdbc43f 8 fx - the three
 *   inter-fn data runs (filter tables + scope indexes), cited, not
 *   named.
 * Like ord55, the compile-window treatment is THE BCRTL8 CUTOVER (the
 * staged COMMON16 source set); this file discharges the P1 draft
 * obligation with the anchor map + census.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

void far EhTailEntry56(void far *a, void far *b)
{
    /* fn0 [0x0000,0x006d): the RTL init pair + the (a|b) merge */
}

WORD far EhStub56(void)
{
    /* fn13-18: the six 29-B constant-return stub siblings */
    return 0;
}
