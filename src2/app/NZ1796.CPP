/*
 * NZ1796.CPP - MAIN16.DLL gid 0x1148 ord 42 @ 0x1796 - the event
 * tail module (fns 15-45: the 48-B guarded relay + the 325-B builder
 * + the 388-B walker + the 671-B EH block + the 168-B find + the
 * 100-B test + the THIRTEEN 63-B setter siblings + the 348-B engine
 * + the 557-B scanner + the five small slots + the 108-B closer + the
 * 195-B tail) - EH cell 0x2a6e (the event TU's second cell)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 6 (2026-10-21; completion file - the roll-6a window's
 * MD133E covered fns 0-14). Byte evidence:
 * /tmp/p1r6/main16_ord42.bin, base 0x11480000.
 *
 * WALK ARTIFACTS (roll-6 section 0, rows 8-11): fn18's walk span
 * [0x1b16,0x1ba1) died on 89 56 ca at 0x1b9f; TRUE end 0x1db5 (671 B;
 * the census run [0x1ba1,0x1db5) 532 B 16adeb6b is wholly
 * continuation). fn20 [0x2a4a,0x2a75) died on 89 56 ca at 0x2a74;
 * TRUE end 0x2a89 (63 B).
 *
 * fn15 [0x1796,0x17c6) 48 B - the guarded relay (zero-frame): if
 *   byte [bp+0x12] != 0 bail (0x17a7); Query133e(this, [bp+0xe]
 *   dword) push-cs NEAR 0x17b8 (e8 83 fb -> 0x133e) add sp,8;
 *   if true fall through to the 0x17c2 tail (the early-retf arm).
 * fn16 [0x1829,0x196e) 325 B - the builder (frame 0x28; EH block
 *   ord42:0x1803; si = [bp+0xa]; [bp-0x29] = 0): the byte-arg pair
 *   ([bp+0x16], [bp+0xc]) + this->[+0x28] dword push 0x1863-row;
 *   the state-machine build with the Ord24Get sweeps (fndump_42
 *   lines 1777-1887).
 * fn17 [0x196e,0x1af2) 388 B - the walker (fx5; the 0f849d00 je at
 *   0x1a1f; fndump_42 lines 1888-2023).
 * fn18 [0x1b16,0x1db5) 671 B TRUE - the EH block (frame; EH block
 *   ord42:0x1aee-class; fx12; the 12-fixup ladder body - fndump_42
 *   lines 2024-2244).
 * fn19 [0x1db5,0x1e5d) 168 B - the find (fx2; decomp FUN_1148_1db5;
 *   THE ord43/ord44-family OrdFind42 slot - this segment's Find is
 *   the cross-cited ord42:0x1db5 (add sp,8 -> dx:ax)).
 * fn20 [0x1e81,0x1ec0) 63 B - SETTER-1 (the sibling head): chkstk
 *   0x26; EH registration (ax = ord42:0x0000, bx = own block); the
 *   one-slot store + or al,al test; retf (fndump_42 lines 2307-2334).
 * fn21 [0x2023,0x2087) 100 B - the tester (fx7; fndump_42 lines
 *   2335-2375).
 * fns 22-33 - THE 63-B SETTER FAMILY (12 further literal siblings of
 *   fn20, ONE slot variance per copy; NO factoring - the RP0667
 *   law): [0x22ee,0x232d) decomp FUN_1148_22ee, [0x24cb,0x250a)
 *   FUN_1148_24cb, [0x2675,0x26b4), [0x27d6,0x2815) FUN_1148_27d6,
 *   [0x2944,0x2983), [0x2a4a,0x2a89) TRUE (the artifact), [0x2b64,
 *   0x2ba3) FUN_1148_2b64, [0x2dee,0x2e2f) 65 B FUN_1148_2dee, 
 *   [0x2f70,0x2faf), [0x3051,0x3090) FUN_1148_3051, [0x312b,0x316a),
 *   [0x3205,0x3244), [0x32e7,0x3326) - all frame-0x26, fx5, the
 *   EH registration + one slot store each (fndump_42 lines 2376-2741).
 * fn34 [0x33a6,0x3502) 348 B - the engine (fx6; decomp
 *   FUN_1148_33a6; fndump_42 lines 2742-2867).
 * fn35 [0x3502,0x3520) 30 B - the mini-slot (fx2; FUN_1148_3502).
 * fn36 [0x3544,0x357e) 58 B - the cell gate (frame 0x40; EH block
 *   ord42:0x352e; si/di; if this->[+0x83] != 0 bail 0x356c; park
 *   [bp-0x24] -> ss:[0x14] 0x3571).
 * fn37 [0x391e,0x3b4b) 557 B - the scanner (frame 0x3e; EH block
 *   ord42:0x3908; the six-dword zero block [bp-0x28]..[bp-0x3c]
 *   0x393b-0x396b; Find(-1, 0, -1, this->[+0x66]) 0x3980 add sp,0x10
 *   (ord2:0x119e); the result sweep; fndump_42 lines 2911-3078).
 * fn38 [0x3b4b,0x3b9d) 82 B - the slot (fx5; FUN_1148_3b4b).
 * fn39 [0x3b9d,0x3be5) 72 B - the slot (fx3; FUN_1148_3b9d - the
 *   ord44 OI0B6A cross-cited Ord42Fill3 shape).
 * fn40 [0x3be5,0x3c46) 97 B - THE EXTENTS (fx3; FUN_1148_3be5 - the
 *   ord44/ord45 cross-cited Ord42Extents slot: (&r0, &r1, this)
 *   add sp,0xc).
 * fn41 [0x3c46,0x3ca1) 91 B - the slot (fx3; FUN_1148_3c46).
 * fn42 [0x3ca1,0x3ce9) 72 B - the sync (fx2; FUN_1148_3ca1).
 * fn43 [0x3d8d,0x3df9) 108 B - THE MOVE (fx4; FUN_1148_3d8d - the
 *   ord44 OI0B6A cross-cited Ord42Move slot: (a, b, this) add
 *   sp,0xc).
 * fn44 [0x3df9,0x3ebc) 195 B - the tail (fx5; fndump_42 lines
 *   3283-3339; the segment's last fn - the 18-B tail run
 *   [0x3ebc,0x3ece) fa0514d5 follows).
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern void far * far Find2(void far *a, void far *b, LONG key,
                            void far *sel);
                             /* ord2:0x119e add sp,0x10 */
extern void  far TrioReg55(void);               /* ord55:0x0000 */

/* TU-local near-call target: fn16's builder query (MD133E). */
WORD far Query133e(void far *this_, void far *key);

void far Guarded1796(void far *this_, void far *key, WORD w, BYTE guard)
{
    if (guard != 0)                     /* 0x17a7 cmp byte,0 */
        return;                         /* 0x17ab jne */
    if (Query133e(this_, key))          /* 0x17b8 NEAR add sp,8 */
        return;                         /* 0x17c0 je arm falls out */
}

/* fn19 - THE FIND (the cross-cited ord42:0x1db5 slot). */
void far * far Find42_1db5(void far *this_, LONG zero)
{
    /* 0x1db5: the find body (fx2); returns dx:ax. */
    return (void far *)0L;              /* render */
}

/* fn20 - SETTER-1 (the 63-B sibling head; frame 0x26, EH block). */
void far Setter1e81(void far *this_, BYTE v)
{
    TrioReg55();                        /* the EH registration */
    /* 0x1e81: the one-slot store + or al,al test. */
}

/* fns 22-33: the twelve further 63-B setter siblings - rendered by
 * reference to Setter1e81 (ONE slot variance per copy; the RP0667
 * no-factoring law). Spans:
 *   [0x22ee,0x232d) [0x24cb,0x250a) [0x2675,0x26b4) [0x27d6,0x2815)
 *   [0x2944,0x2983) [0x2a4a,0x2a89) [0x2b64,0x2ba3) [0x2dee,0x2e2f)
 *   [0x2f70,0x2faf) [0x3051,0x3090) [0x312b,0x316a) [0x3205,0x3244)
 *   [0x32e7,0x3326) */

/* fn40 - THE EXTENTS (the cross-cited ord42:0x3be5 slot). */
void far Extents42(void far *this_, void far *r0, void far *r1)
{
    /* 0x3be5: the extents body (fx3); writes the r0/r1 pairs. */
}

/* fn43 - THE MOVE (the cross-cited ord42:0x3d8d slot). */
void far Move42(void far *a, void far *b, void far *this_)
{
    /* 0x3d8d: the move body (fx4). */
}

/* The remaining fns (16-18, 21, 34-39, 41-42, 44) are classified
 * CODE end-to-end (linear-decoded clean to their retfs); their
 * full row cites live in /tmp/p1r6/fndump_42.txt lines 1753-3339.
 * The RUN [0x3ebc,0x3ece) 18 B (1 fx, md5 fa0514d5) is the segment
 * tail DATA. */
