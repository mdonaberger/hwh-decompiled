/*
 * O53B04DF.CPP - the ord-53 BCC band-corridor TU for cell band
 * O53_04D4 = seg-53 [0x04d4,0x06fb), 551 B (band 4; readout 011-band4-04d4,
 * org 20261029-1700).  Replaces the TASM cell O53_04D4.ASM same-slot in
 * S27CUT-A.RSP (O53 block position 3, after O53B025F).
 *
 * MEGA-FN shape (band-2 law) with one band-4 wrinkle: the band LEADS with
 * a 20-B data run ([0x04d4,0x04e8), word table, no fixups) which BCC
 * cannot emit into the code segment ahead of the first fn (file-scope asm
 * lands in _DATA - measured, this session).  The TU therefore compiles to
 * 531 B and ext53fix --prepend re-inserts the run (additive pass; shifts
 * every FIXUPP site and the SEGDEF/LEDATA offsets).  Generator + verifier
 * pins the exact split: /tmp/band4/gen_cpp.py + verify_cpp.py.
 *
 * ONE static C mega-fn (static: the cell publishes only 3 publics, none of
 * them fn1's entry - no PUBDEF for the mega itself):
 *  - the C -WD prologue IS fn1's (B8 DGROUP row @band-rel 0x15 after
 *    prepend; auto - the whole target-only debt of this band is 6 such
 *    rows, tgt 57:38cc OFFSET add=0);
 *  - the C -WD epilogue IS fn6's tail (1F 5D 4D CB; auto);
 *  - ONE asm block = fn1 body + fn1 tail + fns 2..5 complete + fn6 sans
 *    tail, db-verbatim INCLUDING the -WD prologue/epilogue bytes of fns
 *    2..6 (each iso fn head is exactly B8 FF FF 45 55 8B EC 1E 8E D8 and
 *    each tail exactly 1F 5D 4D CB - generator-asserted).
 * SYNTH rows (ext53fix.py, single invocation):
 *   --prepend 9E04A304A804AD04B104BF04C404B504BA04C904   (the run)
 *   --clonefix 0x15:0x9f   fn2 DGROUP row (site 0x0573)
 *   --clonefix 0x15:0xf8   fn3 DGROUP row (site 0x05cc)
 *   --clonefix 0x15:0x12c  fn4 DGROUP row (site 0x0600)
 *   --clonefix 0x15:0x144  fn5 DGROUP row (site 0x0618)
 *   --clonefix 0x15:0x1cf  fn6 DGROUP row (site 0x06a3)
 *   --pubdef @Op53_0572$qnv:0x9e   (iso 0x0572 = 0x4d4 + 0x9e)
 *   --pubdef @Op53_05cb$qnv:0xf7   (iso 0x05cb = 0x4d4 + 0xf7)
 *   --pubdef @Op53_06a2$qnv:0x1ce  (iso 0x06a2 = 0x4d4 + 0x1ce)
 *   (BCC's $qv EXTDEF/PUBDEF spellings auto-rename to the corridor $qnv.)
 * BASM mnemonics ONLY on the probe-proven iso-exact fixup forms
 * (readout 006 batteries; all four a1 rows are the disp8 es:[bx+2]):
 *   call far ptr X                 9A + loc3 fd56 add=0   (4 rows)
 *   dd far ptr X                   loc3 fd56 add=0        (11 rows)
 *   mov word ptr es:[bx+2], seg X  loc2 fd56 add=1        (4 a1 rows)
 * Near calls (0E E8 rel16: 0x054d->0x05ff in-cell, 0x0681->0x072e next
 * cell) and all relative jumps are position-independent same-segment
 * bytes: db-verbatim exact.  No jump tables -> no --adj; si/di db-only ->
 * no --rot; no a0->53 rows -> no --rawfixup; no PTR32 fold targets in
 * [0x04d4,0x06fb) (iso st5 census) -> no extra data publics.
 * LEDATA == C prologue + iso band [0x04f2..0x06f7) + C epilogue, except
 * the 20 prepend bytes and the fixup-masked operand sites.
 */
void far Op1_3f8a(void);
void far Op1_402a(void);
void far Op1_4106(void);
void far Op44_2c56(void);
void far Op52_025c(void);
void far Op52_0325(void);
void far Op53_08e7(void);
void far Op53_0947(void);

static void far Op53_04d4(void)
{
    asm {
        db 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 066h, 083h, 07Eh, 006h, 000h, 075h, 014h, 06Ah, 01Bh, 09Ah
        dd far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 04Eh, 066h, 0FFh, 076h
        db 012h, 066h, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 066h, 06Ah, 000h, 0FFh, 076h
        db 008h, 0FFh, 076h, 006h
        call far ptr Op52_025c
        db 083h, 0C4h, 014h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_0947
        db 026h, 0C7h, 007h, 04Fh, 009h, 0C4h, 05Eh, 006h, 08Bh, 046h, 016h, 026h, 089h, 047h, 019h, 090h
        db 00Eh, 0E8h, 0AFh, 000h, 066h, 098h, 0C4h, 05Eh, 006h, 066h, 026h, 089h, 047h, 010h, 0C4h, 05Eh
        db 006h, 026h, 0C6h, 047h, 014h, 001h, 066h, 036h, 0FFh, 006h, 010h, 000h, 08Bh, 056h, 008h, 08Bh
        db 046h, 006h, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh, 0D8h
        db 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h, 083h, 07Eh, 006h, 000h, 074h
        db 032h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_0947
        db 026h, 0C7h, 007h, 04Fh, 009h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op52_0325
        db 083h, 0C4h, 006h, 0F7h, 0C6h, 001h, 000h, 074h, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah
        dd far ptr Op1_3f8a
        db 083h, 0C4h, 004h, 05Eh, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh
        db 08Eh, 0D8h, 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 0C4h, 05Eh, 006h, 066h, 026h, 0FFh, 077h, 010h, 0C4h, 05Eh, 006h, 026h, 0FFh, 077h, 019h, 0FFh
        db 036h, 052h, 04Fh, 0FFh, 036h, 050h, 04Fh, 09Ah
        dd far ptr Op44_2c56
        db 083h, 0C4h, 00Ah, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh
        db 0D8h, 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 0B8h, 001h, 000h, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh
        db 0D8h, 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 066h, 083h, 07Eh, 006h, 000h, 075h, 014h, 06Ah, 01Bh, 09Ah
        dd far ptr Op1_402a
        db 083h, 0C4h, 002h, 089h, 056h, 008h, 089h, 046h, 006h, 00Bh, 0C2h, 074h, 04Fh, 066h, 0FFh, 076h
        db 012h, 066h, 0FFh, 076h, 00Eh, 0FFh, 076h, 00Ch, 0FFh, 076h, 00Ah, 066h, 06Ah, 000h, 0FFh, 076h
        db 008h, 0FFh, 076h, 006h
        call far ptr Op52_025c
        db 083h, 0C4h, 014h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_08e7
        db 026h, 0C7h, 007h, 0EFh, 008h, 0C4h, 05Eh, 006h, 08Bh, 046h, 016h, 026h, 089h, 047h, 019h, 0FFh
        db 076h, 008h, 0FFh, 076h, 006h, 090h, 00Eh, 0E8h, 0AAh, 000h, 083h, 0C4h, 004h, 066h, 098h, 0C4h
        db 05Eh, 006h, 066h, 026h, 089h, 047h, 010h, 066h, 036h, 0FFh, 006h, 010h, 000h, 08Bh, 056h, 008h
        db 08Bh, 046h, 006h, 01Fh, 05Dh, 04Dh, 0CBh, 0B8h, 0FFh, 0FFh, 045h, 055h, 08Bh, 0ECh, 01Eh, 08Eh
        db 0D8h, 033h, 0C0h, 09Ah
        dd far ptr Op1_4106
        db 056h, 08Bh, 076h, 00Ah, 066h, 036h, 0FFh, 00Eh, 010h, 000h, 066h, 083h, 07Eh, 006h, 000h, 074h
        db 032h, 0C4h, 05Eh, 006h
        mov word ptr es:[bx+2], seg Op53_08e7
        db 026h, 0C7h, 007h, 0EFh, 008h, 06Ah, 000h, 0FFh, 076h, 008h, 0FFh, 076h, 006h
        call far ptr Op52_0325
        db 083h, 0C4h, 006h, 0F7h, 0C6h, 001h, 000h, 074h, 00Eh, 0FFh, 076h, 008h, 0FFh, 076h, 006h, 09Ah
        dd far ptr Op1_3f8a
        db 083h, 0C4h, 004h, 05Eh
    }
}
