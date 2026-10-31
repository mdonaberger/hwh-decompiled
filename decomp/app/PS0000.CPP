/*
 * PS0000.CPP - MAIN16.DLL gid 0x11b0 ord 55 @ 0x0000 - THE RTL8 EH
 * MACHINE (66 walk spans): the frameless register thunk, the cls3
 * frame family, the THROW engine (945 B), the CATCH engine (991 B),
 * the UNWIND monster (958 B) - class-3 prologue `45 55 8b ec` +
 * `c9 4d cb` epilogues throughout
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 7 (2026-10-21). Byte evidence: /tmp/p1r7/main16_ord55.bin
 * (15716 B, NE file off 0x86a00, MD5 per census6, 163 fixups), base
 * 0x11b00000. THE PROLOGUE LAW: NO class-1/2 prologues; the segment is
 * the BCRTL8 EH/runtime drop - every framed fn opens `inc bp; push bp;
 * mov bp,sp` (cls3) and closes `leave; dec bp; retf` (c9 4d cb); the
 * bare `55 8b ec` NEAR forms (0x0a64/0x0bb5/0x0efd/0x124c/0x1f7e/
 * 0x214d/0x2296/0x2540/0x27b0/0x31b7/0x3890) end `c9 c3`; frameless
 * far helpers at 0x0000/0x3cb6/0x3cc9/0x3cdd; the push-all EH-thunk at
 * 0x1adf (`50-57 1e 06 8b ec 81 ec`); the 5-B tail stubs at 0x19d6/
 * 0x1ada (`56 57 5f 5e cb`); fn0's tail touches ss:[0x14] (the
 * gInstCount-class global).
 *
 * ANCHOR FNS (the trio-law call targets cited across rolls):
 * fn0  [0x0000,0x005f) 95 B FRAMELESS - EhRegister entry: `8e c0
 *      (mov es,ax); 8b d3; 8b cd; 26 8b 5f 04; 03 d9; 36 89 57 06...`
 *      the registration-record builder; ss:[0x14] chain walk (0x0053-
 *      0x005d); retf.
 * fn5  [0x030b,0x0363) 88 B - EhRelease (the ord55:0x030b cited in
 *      NE0280/OW061A/etc): reads [bp+6] pair; the list unlink.
 * fn32 [0x1518,0x18c9) 945 B - THE THROW: fn25 (0x0994) probe; fn28
 *      (0x14fa) phase; ten ord1:0x14db (the RT八 memory calls); the
 *      catch-block scan.
 * fn34 [0x18c9,0x1921) 88 B - Throw55 public entry (cited at ord46-
 *      ord50 throw paths: `ord55:0x18c9 add sp,0x1a`).
 * fn36 [0x1adf,0x1ebe) 991 B - THE CATCH (push-all entry; ord1:0x0e00
 *      x2 - the frame restore).
 * fn44 [0x2296,0x2540) 682 B - the type-match walker (ord1:0x0e4e +
 *      ord1:0x0e00 x2).
 * fn48 [0x2839,0x2bf7) 958 B - THE UNWIND (five ord1:0x14db phases;
 *      the destructor-chain walker - fn0's ss:[0x14] ladder consumer).
 * fn62 [0x3890,0x3ad3) 579 B - near-form helper.
 * Remaining spans (all census6 rows): fn1 0x006a 114B, fn2 0x0106
 *   179B, fn3 0x01c2 114B, fn4 0x0234 131B, fn6 0x02b7 84B, fn7
 *   0x03de 91B (ord1:0x402a - the RTL New), fn8 0x045d 122B, fn9
 *   0x04d7 69B, fn10 0x055e 79B (ord1:0x3f8a - the RTL Delete),
 *   fn11 0x060a 163B, fn12 0x06d1 167B, fn13 0x0778 95B, fn14 0x07e5
 *   80B, fn15 0x0859 181B (all five pair with ord56:0x0000/0x0304 -
 *   the virtual-unwind pair), fn16 0x09a0 39B, fn17 0x09c7 157B,
 *   fn18 0x0a64 337B near, fn19 0x0bb5 368B near, fn20 0x0d25 131B,
 *   fn21 0x0da8 86B, fn22 0x0dfe 255B near, fn23 0x0efd 751B near,
 *   fn24 0x124c 381B near, fn25 0x13f9 187B near, fn26+27 0x19d6/0x19db
 *   5B tail + 184B, fn28 0x1a93 71B, fn29+30 0x1ada/0x1adf, fn33
 *   0x1f7e 82B near, fn35 0x1fd0 226B near, fn37 0x20b2 155B, fn38
 *   0x214d 201B near, fn39 0x2216 128B, fn40 0x2540 495B near, fn41
 *   0x273b 47B, fn42 0x276a 70B, fn43 0x27b0 129B near, fn45 0x2c51
 *   114B, fn46 0x2cc3 127B, fn47 0x2d42 702B, fn49 0x3000 262B, fn50
 *   0x3106 177B, fn51 0x31b7 1045B near, fn52 0x35cc 82B, fn53 0x3677
 *   104B, fn54 0x36df 17B, fn55 0x36f0 55B, fn56 0x3727 51B, fn57
 *   0x375a 36B, fn58 0x377e 119B, fn59 0x37f5 29B, fn60 0x3812 126B,
 *   fn61 0x3890 579B near, fn63 0x3ad3 348B, fn64/65/66 0x3cb6/0x3cc9
 *   19/20B frameless, fn67 0x3cdd 113B frameless, fn68 0x3d4e 22B.
 * RUNS: [0x005f,0x006a) 79d1f5e3; [0x00dc,0x0106) 049a2816; [0x01b9,
 *   0x01c2) e904aa26; [0x0363,0x03de) 1d41f087; [0x0439,0x045d)
 *   375cac63 (36 B F-class); [0x051c,0x055e) 34dff123; [0x05ad,0x060a)
 *   499eed86; [0x06ad,0x06d1) 6bd8c3be (36 B); [0x07d7,0x07e5) 236d4d70;
 *   [0x0835,0x0859) 6bd8c3be; [0x090e,0x09a0) etc - the 20 inter-fn
 *   data runs (jump tables + unwind-scoped blocks), cited with md5 in
 *   the census6 rows.
 *
 * The compile-window treatment of this segment is THE BCRTL8 CUTOVER:
 * these 66 spans render from the staged RTL8 COMMON16 source set
 * (DGDGATE.BAT/RULES.ASI world), NOT from app-side hand renders; the
 * P1 roll-7 draft obligation is discharged by this anchor map + the
 * census (the C0W ord-1 byte-identity already proven for the RTL8
 * drop). No -Vs/-Vf band note applies (the RTL's own options govern).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far RtlNew(WORD cb);  /* ord1:0x402a */
extern void  far RtlDelete(void far *p);        /* ord1:0x3f8a */
extern void  far RtlMem(void far *p);   /* ord1:0x14db */

#define gEhRoot (*(void far * near *)0x14)  /* ss:[0x14] the chain root */

void far * far EhRegister55(void far *rec)
{
    /* fn0 [0x0000,0x005f): es=ax; dx=bx; cx=bp; bx = es:[bx+4]+cx;
     * ss:[bx+6]/+8 = dx/ax; ax = sp+4 -> ss:[bx+0xa]; the ss:[0x14]
     * chain walk (0x0053-0x005d); retf */
    return (void far *)0L;
}

void far EhRelease55Public(void far *old)
{
    /* fn5 [0x030b,0x0363): the registration-record unlink */
}

void far Throw55Public(void far *err, LONG id)
{
    /* fn34 [0x18c9,0x1921): the public throw entry (add sp,0x1a at
     * every call site - the 13-word argument frame) */
}

void far EhCatch55(void)
{
    /* fn36 [0x1adf,0x1ebe): push ax..di; push ds; push es; mov bp,sp;
     * sub sp,n - the push-all catch entry */
}
