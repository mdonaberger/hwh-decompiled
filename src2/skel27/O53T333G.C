/*
 * O53T333G.C - MAIN16.DLL ord-53 band-ladder TRANCHE-3 stem 06dA
 * (ticket 009-m16-ladder, run 20261027-1100, lane T3b).  DATA TU for
 * the 06FB cell's run: [0x08d7,0x0a00) (297 B), byte truth
 * src2/skel27/O53_06FB.ASM:116-158.  The TU has no code, hence no
 * -WD prologue and no anchor.
 *
 * THE FAR-OBJECT PAD LAW (boot-#4 falsification, readout 057; this
 * file is the fix): BCC 4.5x places FAR DATA objects 2-ALIGNED to
 * their module offset REGARDLESS of the tuple's -a-.  Boot-#3 padded
 * a struct at odd seat 0xe1; boot-#4 decomposed to a `void far *`
 * scalar + BYTE[10] arrays per the 047 §8 law - and the POINTER
 * STILL padded (its pubdef seat measured 0xe2, not 0xe1: one pad
 * byte before the object, the whole tail +1, LEDATA 298/297).  This
 * window is the wave's ONLY odd-module data region: its base 0x8d7
 * is ODD while every object seat in the vendor stream (0x9b8, 0x9c6,
 * 0x9d4, 0x9ee, 0x9f6, 0x9fe ...) is EVEN-absolute, so EVERY object
 * lands on an odd module offset.  No C far-object species can sit
 * there (pointer = align 2, boot-#4; struct = align 2, boot-#3;
 * arrays inherit the preceding pad; only 1-B char scalars are
 * align-1, and they cannot carry the DD/dw fixups).  THE FIX: emit
 * the whole 297-B window as FILE-SCOPE BASM data rows - TASM assembles
 * db/dw/dd rows PACKED (zero alignment, the code-stem asm law), the
 * `dd far ptr` rows re-render the 19 st3 DD species, the `dw` rows
 * re-render the three st5 slot species (the T3c-documented `dw sym`
 * loc5 PTR32 closure), and the labels carry the publics at their
 * exact iso seats.  No C data objects remain, so there is no
 * C-vs-asm placement order question: the SEG53C contribution is the
 * asm block, in source order, 297 B.
 *
 * STREAM (source order = iso order): DD 44:43ae + z4 + DD[3]
 * {53:081b, 53:0888, ->_O53_08f7} + z4 + DD[2] {53:06a2, 53:06fb} +
 * the O53_08f7 label record (80 B, "TokenPause") + the O53_0947
 * label record (16 B) + the O53_0957 label record (80 B,
 * "TokenSound") + the O53_09a7 vt head (16 B) + the 17th byte
 * @0x09b7 + three 14-B descriptor records (O53_09b8/O53_09c6/
 * O53_09d4, each DD + 9-B literal + 1 pad byte) + lit[12] + the
 * three st5 slot rows ->O53_09b8/09c6/09d4 interleaved with the
 * q5[6] literals.
 *
 * ROWS: 19 `dd far ptr` rows (st3 EMITTED, loc3/span4 - the cell
 * ASM's own `DD FAR PTR` rendering) + 3 `dw` slot rows (st5 parks,
 * loc5 2-B [mpo,mpo+2) at 0x09ee/0x09f6/0x09fe = ledata 0x117/0x11f/
 * 0x127 - the gate's exact slot sites).  The dw sites ride TLINK/
 * G2-ledger re-bind exactly as the C WORD-cast spelling did (the
 * site literal is the module-relative offset; the iso park bytes
 * stay ff ff per image law L9 - gate-masked either way).
 *
 * PUBLICS (seats = module offsets, ALL delta-0 vs iso): _O53_08d7@0,
 * _O53_08db@4, _O53_08df@8, _O53_08eb@0x14, _O53_08ef@0x18,
 * _O53_08f7@0x20, _O53_0947@0x70, _O53_0957@0x80, _O53_09a7@0xd0
 * (the pilot's vt target), _O53_09b7@0xe0, _O53_09b8@0xe1 (the
 * off-half target of 0AcA/0AcB/0AcC's `dw` pairs), _O53_09bc@0xe5,
 * _O53_09c6@0xef, _O53_09ca@0xf3, _O53_09d4@0xfd, _O53_09d8@0x101,
 * _O53_09e2@0x10b (the 0AcA `dw` pair target).  The T2-junk s5a/q5a/
 * s5b/q5b/s5c publics of the C-object shape are gone (never consumed
 * cross-TU).  Op53_06a2/Op53_0572/Op53_05cb are T3a-owned fns (name
 * coordination, readout 047); Op53Free/Op53Switch are the pilot's.
 *
 * NOTE FOR THE CEO (gate src needles, o53_ladder_gate.py SRC_CHECKS
 * - lane cannot edit the gate): the 333G needle
 * `WORD far O53T_s5a = (unsigned)&O53_09b8;` no longer exists (the
 * C-object slot spelling is replaced by the asm `dw` row above);
 * the three `#pragma option -z*` needles still hold.  The OBJ-side
 * gate window (the contract command, no --src) is unchanged.
 */

#pragma option -zR_DATA
#pragma option -zESEG53C
#pragma option -zFCODE

extern void far O44_43ae(void);     /* 44:43ae (demand)      */
extern void far O35_226a(void);     /* 35:226a (demand)      */
extern void far O44_4212(void);     /* 44:4212 (demand)      */
extern void far O4_2908(void);      /* 4:2908  (T1-resolved) */
extern void far O4_294a(void);      /* 4:294a  (T1-resolved) */

extern void far Op53_081b(void);    /* 53:081b (this lane, 333D)  */
extern void far Op53_0888(void);    /* 53:0888 (this lane, 333E)  */
extern void far Op53_06a2(void);    /* 53:06a2 (T3a stem)         */
extern void far Op53_06fb(void);    /* 53:06fb (this lane, 333A)  */
extern void far Op53_0572(void);    /* 53:0572 (T3a stem)         */
extern void far Op53_05cb(void);    /* 53:05cb (T3a stem)         */
extern void far Op53Free(void);     /* 53:02f0 (pilot fn2)        */
extern void far Op53Switch(void);   /* 53:0349 (pilot fn3)        */

/* the 297-B run [0x08d7,0x0a00), module offset = iso - 0x08d7.
 * Labels sit at their exact iso seats; every byte outside a dd/dw
 * operand span is the vendor literal. */

asm {
/* BASM ORDER LAW (boot-#5 CC falsifier, CEO adjudication): the public
 * directives must FOLLOW their label definitions in a file-scope asm
 * block - public-before-label is a BCC asm compile error.  The publics
 * therefore ride the block tail; seats are label positions, unaffected. */

_O53_08d7:                                /* 0x08d7 */
        dd        far ptr O44_43ae        /* -> 44:43ae */
_O53_08db:                                /* 0x08db */
        db        000h, 000h, 000h, 000h
_O53_08df:                                /* 0x08df */
        dd        far ptr Op53_081b       /* -> 53:081b */
        dd        far ptr Op53_0888       /* 0x08e3 -> 53:0888 */
        dd        far ptr _O53_08f7       /* 0x08e7 -> 53:08f7 */
_O53_08eb:                                /* 0x08eb */
        db        000h, 000h, 000h, 000h
_O53_08ef:                                /* 0x08ef */
        dd        far ptr Op53_06a2       /* -> 53:06a2 */
        dd        far ptr Op53_06fb       /* 0x08f3 -> 53:06fb */

_O53_08f7:                                /* 0x08f7 - 80-B label record */
        db        01bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h
        db        077h, 010h, 03ch, 000h, 048h, 000h
        db        000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        db        000h, 000h, 000h, 000h
        db        003h, 000h
        db        003h, 000h
        dd        far ptr Op53_06a2       /* 0x0915 -> 53:06a2 */
        db        005h, 000h, 04ch, 000h
        db        054h, 06fh, 06bh, 065h, 06eh, 050h, 061h, 075h
        db        073h, 065h              /* "TokenPause" @0x091d */
        db        049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h
        db        069h, 06fh, 06eh, 000h  /* "Instruction\0" @0x0927 */
        dd        far ptr O35_226a        /* 0x0933 -> 35:226a */
        db        000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h
        db        000h, 000h, 000h, 000h
        db        000h, 000h, 000h, 000h

_O53_0947:                                /* 0x0947 - 16-B record */
        dd        far ptr _O53_0957       /* -> 53:0957 */
        db        000h, 000h, 000h, 000h
        dd        far ptr Op53_0572       /* 0x094f -> 53:0572 */
        dd        far ptr Op53_05cb       /* 0x0953 -> 53:05cb */

_O53_0957:                                /* 0x0957 - 80-B label record */
        db        01bh, 000h, 003h, 000h, 026h, 000h, 000h, 000h
        db        077h, 010h, 03ch, 000h, 048h, 000h
        db        000h, 000h, 000h, 000h, 000h, 000h, 000h, 000h
        db        000h, 000h, 000h, 000h
        db        003h, 000h
        db        003h, 000h
        dd        far ptr Op53_0572       /* 0x0975 -> 53:0572 */
        db        005h, 000h, 04ch, 000h
        db        054h, 06fh, 06bh, 065h, 06eh, 053h, 06fh, 075h
        db        06eh, 064h              /* "TokenSound" @0x0979 */
        db        049h, 06eh, 073h, 074h, 072h, 075h, 063h, 074h
        db        069h, 06fh, 06eh, 000h  /* "Instruction\0" @0x0987 */
        dd        far ptr O35_226a        /* 0x0993 -> 35:226a */
        db        000h, 000h, 003h, 000h, 000h, 000h, 000h, 000h
        db        000h, 000h, 000h, 000h
        db        000h, 000h, 000h, 000h

_O53_09a7:                                /* 0x09a7 - vt head */
        dd        far ptr O44_4212        /* -> 44:4212 */
        db        000h, 000h, 000h, 000h
        dd        far ptr Op53Free        /* 0x09af -> 53:02f0 */
        dd        far ptr Op53Switch      /* 0x09b3 -> 53:0349 */

_O53_09b7:                                /* 0x09b7 - the vt 17th byte */
        db        000h

_O53_09b8:                                /* 0x09b8 - descriptor 1 DD */
        dd        far ptr O4_2908         /* -> 4:2908 */
_O53_09bc:                                /* 0x09bc - 9 vendor bytes */
        db        004h, 000h, 0eeh, 0ffh, 000h, 000h, 000h, 000h
        db        000h
        db        000h                    /* 0x09c5 pad byte */

_O53_09c6:                                /* 0x09c6 - descriptor 2 DD */
        dd        far ptr O4_294a         /* -> 4:294a */
_O53_09ca:                                /* 0x09ca - 9 vendor bytes */
        db        094h, 000h, 006h, 000h, 000h, 000h, 000h, 000h
        db        000h
        db        000h                    /* 0x09d3 pad byte */

_O53_09d4:                                /* 0x09d4 - descriptor 3 DD */
        dd        far ptr O4_294a         /* -> 4:294a */
_O53_09d8:                                /* 0x09d8 - 9 vendor bytes */
        db        0b4h, 000h, 006h, 000h, 000h, 000h, 000h, 000h
        db        000h
        db        000h                            /* 0x09e1 */
_O53_09e2:                                /* 0x09e2 - the 0AcA target */
        db        000h, 000h, 000h, 000h
        db        0d0h, 0ffh, 000h, 000h  /* 0x09e6 */
        db        005h, 000h, 000h, 000h  /* 0x09ea */
        dw        _O53_09b8               /* 0x09ee slot -> 53:09b8 */
        db        006h, 000h, 005h, 000h  /* 0x09f0 */
        db        004h, 000h              /* 0x09f4 */
        dw        _O53_09c6               /* 0x09f6 slot -> 53:09c6 */
        db        00eh, 000h              /* 0x09f8 */
        db        005h, 000h              /* 0x09fa */
        db        004h, 000h              /* 0x09fc */
        dw        _O53_09d4               /* 0x09fe slot -> 53:09d4 */

public _O53_08d7, _O53_08db, _O53_08df, _O53_08eb, _O53_08ef
public _O53_08f7, _O53_0947, _O53_0957, _O53_09a7, _O53_09b7
public _O53_09b8, _O53_09bc, _O53_09c6, _O53_09ca, _O53_09d4
public _O53_09d8, _O53_09e2
}
