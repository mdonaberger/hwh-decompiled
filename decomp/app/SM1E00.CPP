/*
 * SM1E00.CPP — MAIN16.DLL seg 2 (gid 0x1008), the _SCRIPTMAIN export
 * Hollywood High (1996) by Theatrix Interactive
 *
 * cutover-prep 2026-10-21, ticket 2. The resident-name-table export the
 * QEMU load gate recorded as the seg-2 dependency (gate-window §3.3:
 * LDSHELL's rc=2 "mapped, export missing"; qemu-loadgate §6/LOADSHELL.C:
 * "target export 2 -> seg2+7680"). This renders the REAL entry — not a
 * scaffold — for the seg-2 band window (work-queue MAIN16 ord 2, gid
 * 4104, 7,799 B, P2; this file is its first module draft).
 *
 *   _SCRIPTMAIN @ 1008:1e00   119 B  [0x1e00,0x1e77)  (retf, seg end)
 *   decomp: decomp/main16_raw.c:6676 (_SCRIPTMAIN, __cdecl16far — the
 *           one name Ghidra carries, from the NE resident-name table)
 *   bytes:  seg 2 extracted from iso_extract/MAIN16.DLL (7,799 B), the
 *           [0x1e00,0x1e77) walk below; fixups decoded from the NE
 *           relocation records (@0x1e01 DGROUP alias, @0x1e0d
 *           seg01:0x4106, @0x1e3a seg17:0x16d5, @0x1e6b seg02:0x1daa,
 *           @0x1e71 seg02:0x1deb).
 *   EH: NONE (no registration trio; frame 0 — xor ax,ax chkstk only).
 *   EXPORT: `__export` puts the EXPDEF in the OBJ (the DEF
 *           one-statement law — S27.DEF/MAIN16.DEF carry one section;
 *           the EXPORTS path is closed) — TLINK /Twd adds the resident
 *           name; the entry-table FIXED bit (target reads 03) is the
 *           link window's check.
 *
 * BYTE WALK (seg2:0x1e00..0x1e76):
 *   mov ax,DGROUP (fix 0x1e01) / 45 55 8b ec / 1e / 8e d8
 *   xor ax,ax 0x1e0a; lcall seg01:0x4106 0x1e0c (fix 0x1e0d) — the
 *        -N frame-0 stack check (F_CHKSTK@, the RTL band)
 *   stash parm1's two dwords into DGROUP (the APIV/engine pointer
 *        pair POP1AE2's family dispatches through):
 *        les bx,[bp+6] 0x1e11; mov eax,es:[bx] 0x1e14 (66 26 8b 07);
 *        mov [0x4f0c],eax 0x1e18 (66 a3 0c 4f);
 *        les bx,[bp+6] 0x1e1c (RELOADED — the -Z- per-store idiom);
 *        mov eax,es:[bx+4] 0x1e1f (66 26 8b 47 04);
 *        mov [0x4f10],eax 0x1e24 (66 a3 10 4f)
 *   the tail-tag gate:
 *        les bx,[bp+0xa] 0x1e28; cmp dword es:[bx+8],-0x7c 0x1e2b
 *        (66 26 83 7f 08 84); jne +0e 0x1e31 (the mismatch path skips
 *        the call);
 *        push [bp+0xc] 0x1e33; push [bp+0xa] 0x1e36 (parm2, seg
 *        first); lcall seg17:0x16d5 0x1e39 (fix 0x1e3a — the ord-24
 *        band's FUN_10b0_16d5); add sp,4 0x1e3e
 *   the descriptor stomp through parm2:
 *        les bx,[bp+0xa] 0x1e41; mov dword es:[bx],0x6a 0x1e44
 *        (66 26 c7 07 6a 00 00 00);
 *        les bx,[bp+0xa] 0x1e4c; mov dword es:[bx+4],0x5c4 0x1e4f
 *        (66 26 c7 47 04 c4 05 00 00);
 *        les bx,[bp+0xa] 0x1e58; mov dword es:[bx+8],0x7c 0x1e5b
 *        (66 26 c7 47 08 7c 00 00 00) — the +8 dword BECOMES the
 *        0x7c tail tag the gate above tests;
 *        les bx,[bp+0xa] 0x1e64;
 *        mov word es:[bx+0x2a],0xffff 0x1e67 (26 c7 47 2a ff ff —
 *        fixup 0x1e6b -> seg02:0x1daa);
 *        mov word es:[bx+0x28],0xffff 0x1e6d (26 c7 47 28 ff ff —
 *        fixup 0x1e71 -> seg02:0x1deb) — the tail pair's offset words
 *        (the two error-return functions immediately preceding this
 *        export in seg 2; the segment halves are the block's own seg —
 *        the seg-half store is NOT in this function; open cell below)
 *   pop ds 0x1e73 / pop bp 0x1e74 / dec bp 0x1e75 / retf 0x1e76
 *        (plain retf = cdecl; the caller cleans 8 words)
 *
 * OPEN CELLS (seg-2 module ticket, not this render):
 *   - the +0x28/+0x2a cells: the C render stores FP_OFF() of the two
 *     tail functions (offset fixups). Whether the consumer reads them
 *     as two offset words or as one overlapping far pair is pinned by
 *     the seg-2 window's fixed-offset run (the fixup typology
 *     src=02/src=05 needs the loaded-image check).
 *   - FUN_1008_1daa [0x1daa,0x1dd1), FUN_1008_1dd1 [0x1dd1,0x1deb),
 *     FUN_1008_1deb [0x1deb,0x1e00) — the three tail functions this
 *     export references; same-module likelihood high (same
 *     ReportError string family), near-call evidence absent; they are
 *     this module's next census rows.
 *   - signature of FUN_10b0_16d5 (seg 17): rendered (void far*) — the
 *     call marshals parm2's word pair only.
 *
 * COMPILE (the seg-2 band window): the app-band class with seg 2's
 * -zC spelling, -N for the chkstk, e.g.
 *   BCC -ml -WD -Vs -O -Z- -a- -c -D_WINDOWS -w -w-asm -xc -X \
 *       -zC<seg2name> -zR_DATA -N -3 -c -oSM1E00.OBJ SM1E00.CPP
 * (the exact -zC name is the seg-2 link window's first decision; the
 * export needs __export, NOT a DEF statement — the one-statement law).
 */

#include <stddef.h>                     /* NULL */
#include <dos.h>                        /* FP_OFF, FP_SEG */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void far FUN_10b0_16d5(void far *state);
                             /* seg17:0x16d5 (fix 0x1e3a) — the ord-24
                              * band; called with parm2's word pair when
                              * the +8 tail tag mismatches */
extern void far FUN_1008_1daa(WORD w);
                             /* seg2:0x1daa — tail fn (retf 0xa) */
extern void far FUN_1008_1deb(void);
                             /* seg2:0x1deb — tail fn (retf) */

/* the engine pointer pair POP1AE2's APIV family dispatches through
 * (ds:[0x4f0c] = the vtable pointer, ds:[0x4f10] = its companion);
 * near-abs DGROUP casts, zero fixups (the POP1AE2/GD10A4 idiom). */
#define ENGINE_VTB   (*(void far * near *)0x4f0c)
#define ENGINE_VTB2  (*(void far * near *)0x4f10)

void far __export _SCRIPTMAIN(void far *parm1, void far *parm2)
{
    /* stash parm1's two dwords into DGROUP 0x4f0c/0x4f10 (0x1e11-0x27;
     * the target RELOADS les [bp+6] for the second dword — the -Z-
     * per-store idiom; two statements keep it) */
    ENGINE_VTB  = *(void far * far *)parm1;
    ENGINE_VTB2 = *(void far * far *)((char far *)parm1 + 4);

    /* the tail-tag gate (0x1e28-0x3f): parm2->[8] != -124L calls the
     * seg-17 surface with parm2; the C comparison renders the 66-form
     * dword test (the band's `66 26 83 7f` class) */
    if (*(LONG far *)((char far *)parm2 + 8) != -124L)
        FUN_10b0_16d5(parm2);

    /* the descriptor stomp (0x1e41-0x63): 0x6a / 0x5c4 / 0x7c dwords
     * through parm2 — each with its own les (the per-store idiom) */
    *(LONG far *)((char far *)parm2 + 0x0) = 0x6aL;
    *(LONG far *)((char far *)parm2 + 0x4) = 0x5c4L;
    *(LONG far *)((char far *)parm2 + 0x8) = 0x7cL;

    /* the tail pair (0x1e64-0x72): the two offset words of the tail
     * functions, stored +0x2a FIRST (0x1e67) then +0x28 (0x1e6d) —
     * statement order preserves the emission order; the fixups land
     * seg2:0x1daa / seg2:0x1deb at load */
    *(WORD far *)((char far *)parm2 + 0x2a) = FP_OFF(FUN_1008_1daa);
    *(WORD far *)((char far *)parm2 + 0x28) = FP_OFF(FUN_1008_1deb);
}

/* COMPILE-WINDOW ACCEPTANCE:
 * - 119 B; frame 0 (xor ax,ax chkstk; the __export far cdecl prologue
 *   renders mov ax,DGROUP / 45 55 8b ec / 1e / 8e d8 exactly).
 * - the two 66 a3 stores to 0x4f0c/0x4f10 with ONE les per dword
 *   (0x1e11/0x1e1c — the reload is the -Z- signature; if BCC commons
 *   the les, the pair needs the comma-join treatment ACTR10D0's NUDGE
 *   ledger documents).
 * - the gate: 66 26 83 7f 08 84 + jne +0e; the call block push
 *   [bp+0xc]/[bp+0xa] + lcall seg17 + add sp,4.
 * - the stomp: 66 26 c7 07/47/47 dword immediates 0x6a/0x5c4/0x7c,
 *   one les each (0x1e41/0x1e4c/0x1e58).
 * - the tail pair: 26 c7 47 2a ff ff THEN 26 c7 47 28 ff ff, with the
 *   OFF fixups to the two tail fns (open cell: the seg-half law).
 * - the export: EXPDEF _SCRIPTMAIN in the OBJ; resident-name entry 3;
 *   entry-table flag 03 (FIXED) — ne_cmp the resident/entry tables
 *   after the seg-2 link (the gate's rc=2 then closes: LOADSHELL.C's
 *   GetProcAddress resolves).
 */
