# OVERLAY-LANE.md — the TEXT OVERLAY face law (evidence round 2026-11-07)

What MAIN16.DLL itself says about **MarkerFeltThin-Plain** — the
handwriting face the owner supplied as `fonts/Marker Felt.ttf` (FONT-LAW
§5 v3) — and about the font-template record the engine hands its font
factory. Every claim is byte-cited (file offset or `seg:off` under the
port's `segid = 0x1000 + 8·(segnum−1)` convention, INTRO-LANE.md) or
tagged `[VERIFY]`. Companion module: `hwh-logic::overlay`; draw entry:
`hwh_host::text::draw_overlay`.

## §1 The engine's font factory — one slot, twelve sites

MAIN16 never calls GDI. Every font in the DLL is created through the
**engine API vtable** `[0x4f0c]` (the pointer `_SCRIPTMAIN` stores at the
host↔activity handshake, INTRO-LANE §1) at **slot +0x138**:

```
les  bx, [0x4f0c]
lcall es:[bx + 0x138]        ; 26 ff 9f 38 01
```

The pattern `26 ff 9f 38 01` occurs **exactly 12 times** in the DLL's
code segments (exhaustive byte sweep, round 45). Signature (from every
site's argument block): `CreateFont(const char *face FAR, const void
*tpl FAR)` — cdecl, 8 argument bytes (`add sp, 8` at every site). The
one dynamic site takes the face as a caller argument instead.

| # | call site   | face push   | face                         | string file off |
|---|-------------|-------------|------------------------------|-----------------|
| 1 | 1048:0581   | 1048:0573   | "Times" (ds:0x5cd)           | 0x8c5cd |
| 2 | 10a0:1a9b   | 10a0:1a8e   | "Times" (ds:0x1b42)          | 0x8db42 |
| 3 | 10d8:11fe   | 10d8:11f0   | "Times" (ds:0x203f)          | 0x8e03f |
| 4 | 1108:09b6   | 1108:09a7   | **param** ([bp+0xa..0xd])    | — |
| 5 | 1110:189d   | 1110:188f   | "Times" (ds:0x2666)          | 0x8e666 |
| 6 | 1110:19af   | 1110:19a2   | "Times" (ds:0x266f)          | 0x8e66f |
| 7 | 1120:0432   | 1120:0425   | **"MarkerFeltThin-Plain"**   | 0x8e6f8 |
| 8 | 1138:050a   | 1138:04fd   | "Times" (ds:0x295a)          | 0x8e95a |
| 9 | 1180:03e6   | 1180:03d9   | "Times" (ds:0x2e38)          | 0x8ee38 |
| 10 | 1190:0570  | 1190:0562   | "Times" (ds:0x3645)          | 0x8f645 |
| 11 | 1190:0657  | 1190:0649   | **"MarkerFeltThin-Plain"**   | 0x8f64b |
| 12 | 11a8:053e  | 11a8:0530   | "Times" (ds:0x3cfc)          | 0x8fcfc |

(The Times string offsets are exactly the nine `"Times"` sites FONT-LAW
§1 already listed — this census is the code-side completion of that
string census. No other face string exists in the DLL and no direct GDI
`CreateFont` import exists.)

**Face-string offset correction.** FONT-LAW §1 cites the face at
`0x8f64c`; the 'M' is at **0x8f64b** (`68 4b 36` = `push 0x364b` @
1190:064a), 0x8f64c is the 'a'. The second copy sits at 0x8e6f8
(`push 0x26f8` @ 1120:0426). `hwh_logic::overlay::FACE_NAME_SITES` locks
both.

## §2 The font template (17 words) and the call-time SIZE law

All three pinned builds fill an identical **17-word template** (34 B,
word[i] = byte offset 2·i) from instruction immediates before the
CreateFont call:

- seg 37 object ctor: `1120:03d0..0x0424` (stack local `bp-0x4e`)
- seg 51 MarkerFelt dialog: `1190:05b1..0x0648` (the caller's record at
  `[bp+6]` — the decomp's StateDump @1190:05a0)
- seg 51 Times twin: `1190:046x..0x0562` (same record layout; the
  function the decomp census folds into CheckFeatureAccess @1190:0442)

| off  | word | value | note |
|------|------|-------|------|
| +0x00..0x04 | 0..2 | 0, 0, 0 | |
| +0x06, +0x08, +0x0a | 3..5 | −1, −1, −1 | |
| +0x0c | 6 | 0 | |
| **+0x0e** | **7** | **9** | **the font SIZE at CreateFont call time — 9 in every pinned build (both faces)** |
| +0x10..+0x16 | 8..11 | 0, 0, 0, 0 | |
| +0x18 | 12 | 0 | style (felt postlude ORs 0x10 into it) |
| +0x1a | 13 | −1 | |
| +0x1c | 14 | −1 | |
| +0x1e, +0x20 | 15, 16 | 1, 1 | |

`hwh_logic::overlay::TEMPLATE_CALL_TIME` is this array, test-locked.

**Postludes** (applied AFTER the CreateFont call, to the same words):

- **MarkerFelt pair** (identical at both felt sites):
  `+0x0e = 36`, `+0x12 = 45`, `+0x14 = 1`, `+0x18 |= 0x10`
  (1120:043a..0x0449; 1190:065f..0x067d).
  The decomp glosses these as dialog width 36 / height 45 / visible /
  style (decomp/src/auth/registration.cpp, StateDump).
- **Times twin**: `+0x18 = 0`, `+0x0e = 14`, `+0x12 = 0`, `+0x14 = 0`
  (1190:055c..0x0596) — 14 = the Times-14 point size the port's caption
  pen already carries (`hwh_assets::tnr14_adv`, FONT-LAW §5 v4).

The pair law is the strongest fact here: **both MarkerFelt consumers
build byte-identical templates and apply byte-identical postludes**;
the Times sites apply a different one. The field semantics beyond
"call-time size" are `[VERIFY]` (the Times twin's 14/0/0/0 fits no
simple rect gloss, so the 36/45/1 reading is carried as gloss only).

## §3 The two MarkerFelt consumers — what the DLL says

**Site 11 — the registration-screen dialog initializer @1190:05a0**
(decomp/src/auth/registration.cpp: "Initialize the registration dialog
structure … with the MarkerFeltThin_Plain font (the game's signature
font)"): fills the template (size 9), calls CreateFont, applies the felt
postlude, then stamps the record's completion sentinels
(`+0x00=0xffff`, `+0x02=0xe6e6`, `+0x04=0x3e3f` @1190:0685..0x0696).

**Site 7 — the seg-37 object constructor @FUN_1120_0283**: allocates a
0x4c-byte object (`mov ax,0x4c; lcall` @1120:028a), fills the same
template in a stack local, calls CreateFont with the 0x8e6f8 face copy,
applies the same felt postlude, copies the 34-byte template into the
object at **`this+0x49`** (`push …; ss; lea ax,[bp-0x4e]; [bp+8];
this+0x49; lcall` @1120:044d..0x0464 — the leading `0xf3ff` word's role
`[VERIFY]`), mirrors the geometry words into the object tail
(`+0x9e = +0x12`, `+0xa2 = +0x12 + +0x0e`, `+0xa0 = +0x10`,
`+0xa4 = +0x10 + +0x0c` @1120:0489..0x04d2), stores `this` into DGROUP
**`[0x5084]`** (@1120:03cc), and then allocates a 23-iteration run of
0xa6-byte elements (si = 0..0x16, @1120:04d3..0x054d). The one traced
reader of `[0x5084]` calls its vtable slot **+0x14** with 10 argument
bytes (`1120:1dde..0x1e0e`). The nature of the 23 elements and the
vtable protocol are `[VERIFY]` — no decomp census covers FUN_1120_0283
(seg 1120's census was re-attributed to the far-heap manager; 0x283 was
never rowed).

**Reachability — an honest negative.** Neither consumer is statically
referenced anywhere in the shipped DLL: no far `call` (`9a off 33/25`),
no near `call`/`jmp` (`e8`/`e9` rel), no push-immediate (`68 a0 05`,
`68 83 02`), no stored `seg:off` pointer word in any segment (exhaustive
scans, round 45). They are reached, if at all, through runtime-computed
targets (Borland vtable assembly) — **`[VERIFY]`**. The registration
attribution rests on the decomp; the seg-37 object's UI identity is
unpinned.

## §4 What this pins for the port — and what stays open

**Pinned (test-locked in `hwh_logic::overlay`):**

1. The face string bytes and its two DGROUP sites (§1).
2. The CreateFont slot (+0x138 of `[0x4f0c]`) and ABI (8 arg bytes) —
   the census table with all twelve seg:off cites.
3. The call-time template fill (17 words, size 9) and the felt/Times
   postlude pair law (§2).
4. The port binding: engine `"MarkerFeltThin-Plain"` →
   `hwh_assets::faces::Face::MarkerFelt` (the owner-TTF atlas, FONT-LAW
   §5 v3, 95/95 ASCII) — the atlas now has its first consumer:
   `hwh_host::text::draw_overlay`, gated by the hmtx-pen tests in
   `hwh-host/tests/text.rs` (the "Today was" line: Σadv 941/16 px,
   extent cols 10..68 at pen₀ 10 px, band rows 101..114 — all measured
   off the atlas itself).

**Open (`[VERIFY]` — do not invent):**

- The overlay's stage geometry and ink palette slot: no `.hhi` op arms
  the overlay (HHI_FORMAT.md ops 1..19 have no text-overlay op), the two
  engine consumers are statically unreferenced (§3), and the golden
  capline strips carry only the serif caption ink (no felt band to
  measure — checked capline_00.png this round). `draw_overlay` therefore
  takes `(pen_x_16, band_top, ink_slot)` from its caller.
- The template's field semantics beyond call-time size (§2), the
  `0xf3ff` copy word and the 23×0xa6 element run (§3), the vtable
  protocol at `[0x5084]`→+0x14.
- The call-time size 9 vs the atlas's strip-measured size 14: the
  engine's SIZE word is a point-size request to the host's font engine,
  not an atlas pixel height — the mapping is unpinned `[VERIFY]`; the
  port's one concrete datum remains the strip width fit (313.1 px vs
  314 px at size 14, FONT-LAW §5 v3).

## §5 Method note

Static tooling this round: `scripts/ne_disasm.py` (segment map +
capstone), a full-file immediate sweep for the `26 ff 9f 38 01` vtable
pattern, and byte-level scans for every plausible call/pointer encoding
of the two consumer addresses. The NE relocation tables could not be
decoded this round (the Borland fixup-record layout after each segment's
raw data resisted three parse attempts — counts plausible, record fields
misaligned); resolving them is the obvious next instrument for the §3
reachability `[VERIFY]`s. Everything else in this doc predates or is
independent of that gap.
