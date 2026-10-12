# Walk cadence law - MAIN16 1178:0624 (RESOLVED 2026-10-10)
Addendum to /tmp/hh/WALK_STEPPER_SPEC.md sections 0-5. All cites seg:off from /tmp/hh/w016 dumps.

## Chain (re-verified)
op15 -> A.slot15 10a8:0556 -> 1158:2bba -> 1188:19c9 (scene method; per-slot counter scene->[si*2+0x34], asserts ds:0x3316/0x3343) -> 1120:1254 -> 1050:13db (queue poster; src/dst points = {elem_x + q->+0x91, elem_y + q->+0x93}, 1050:1444-1487) -> **1178:0624**. Walk-job embedded in 1050 queue at +0x17. Fields: +0x0f saved arg, +0x12 has-program flag, +0x19 mult/sound word, +0x1b x0 dword, +0x1f x1 dword, +0x1d y0 dword, +0x21 y1 dword, +0x23 dist double, +0x2b speed word, +0x2d N word.

## (d) N derivation (1178:0624 prologue)
- dy = to->+2 - from->+2 (1178:0684-0692 mov/sub); dx = to->[0] - from->[0] (1178:069f-06ab mov/sub); to double (fild/fstp qword 1178:0696/06af/06b3).
- dist = sqrt(dx*dx+dy*dy) DOUBLE: fld/fmul/fld/fmul/faddp 1178:06b7-06c7; sqrt lcall 1000:0bd8 1178:06d2; store this->+0x23 (1178:06de fstp qword).
- N = trunc(dist / (double)speed): speed = word this->+0x2b (1178:06ef); fild + fdivp 1178:06f7-06fb; lcall 1000:0ce7 1178:06fd. 1000:0ce7 sets x87 RC=chop (or byte [bp-1],0xc at 1000:0cf6) + fistp qword (1000:0cff) = truncate toward zero. Store word this->+0x2d (1178:0705).

## (a) per-step position law (loop body 1178:0770-07dd), i = 1..N
- y_i = y0 + (y1-y0)*i/N: (this->+0x21 - this->+0x1d) imul si; cdq; idiv word this->+0x2d; add this->+0x1d; cwde (1178:0770-078f). Signed 16-bit imul-then-idiv (C trunc).
- x_i = x0 + (x1-x0)*i/N: same idiom, +0x1f/-+0x1b/+0x1b (1178:0795-07b4).
- Apply: lcall es:[bx+0x1c] = api+0x1c(elem, y_i:dword, x_i:dword) (1178:07c7-07d6). HH16 1020:1c7f packs (y shl 16)|x: movsx eax,[bp+0xc]; shl eax,0x10; movzx edx,[bp+0xa]; or eax,edx (1020:1c90-1ca0); -> property writer 1020:1b03(obj, 6, packed) (1020:1ca5); then prop3 = -1 (1020:1cb4-1cbf).

## (b) completion
- Guard cmp this->+0x2d, si; jge 0x770 (1178:07e1-07e5): body runs i=1..N INCLUSIVE -> final step lands exactly on (x1,y1) (idiv exact at i=N).
- Completion notify api+0x2c(elem, -1, 0, 0xffff) (push -1/0/0xffff, 1178:07e7-07fe).

## (e) initial placement + flags
- api+0x14(elem, y0, x0, mult) 1178:0744-075c; mult = this->+0x12 ? this->+0x19 : 1 (1178:072b-0741). HH16 1020:1bd3 = props {1: mult, 6: (y0 shl 16)|x0, 3: -1} (1020:1be4-1c2a).
- Sound 1178:080e (called 1178:070f): api+0x20(elem, 0xa); if +0x12 && program != 0: iterate records via 1070:1f1a, tag==0 -> api+0xfc(param,0), api+0xf0(param), api+0xf4(param); else api+0xfc/f0/f4 with this->+0x19 (footstep loop).

## (c) async op-list stepper 1178:03c8 (the OTHER stepper)
Records via 1070:1f1a(prog, idx): stride 8 (shl bx,3 at 1070:1f53; assert idx < prog->+4 dword at 1070:1f33/1f3a). Record = dword tag at +4 (0..4), word param at +6. Dispatch jmp cs:[bx+0x564] table {0x420,0x484,0x4ad,0x4b3,0x4d8} (1178:0412-041b):
- op0 1178:0420: api+0x0c(elem, param + (this->+0x11 ? 0xfa : 0), this->+8) - cel/pose select (0xfa=250); this->+0xe=0.
- op1 1178:0484: api+0x30(elem, param, 0dword, 0, 1).
- op2 1178:04ad: stop flag [bp-3]=1.
- op3 1178:04b3: api+0x24(elem, param) (HH16 1020:1cca: prop3 = -param).
- op4 1178:04d8: sub-call 1178:056e(this, param).
- after: inc this->+0x17 (1178:04fd); loop while idx < prog->+0x1e (1178:050f); end -> api+0x2c(elem, idx+1 or -1) (1178:053d-0554). +0x17 = record cursor.
- 1070:1f1a: count dword at prog->+4 (mov eax,es:[bx+4] at 1070:1f2e); returns prog->+8 + idx*8 (1070:1f48-1f56).

## Demo cross-check (N law)
(237,54)->(115,50): dx=-122, dy=-4, dist=sqrt(14900)=122.0655; speed=8 -> N=trunc(15.258)=15; speed=16 -> N=7. bioclass 88px move: dist=88.09; speed=8 -> N=11. Endpoint exact by law.

## UNRECOVERED (exact next ranges)
1. Tick pacing of 1178:0624: loop is a plain blocking for-loop (si local), yet captures show gradual motion -> either the 1050 queue pump re-enters per tick with persisted cursor, or HH16 prop6 setter queues positions consumed by the thing VM at 18.2Hz. Decisive reads: HH16 1020:1b03 (property writer -> notify path); HH16 FUN_1020_1412 asm (thing VM tick, ops 1/2/3/5; partly decompiled hh16_raw.c:7187-7580); 1050 queue drain in /tmp/hh/w016/r1050_0000_0e00.txt (dumped UNREAD) - find caller of 1178:03c8 and whether 0624 is invoked per-tick or once.
2. Walk cel-flip period + frame id sequence: expect op0 (api+0x0c, param=cel id, +0xfa offset when this->+0x11) records interleaved with movement; sequence lives in compiled program (prog->+0x13, 1070 compiler; FUN_1070_10f6 decomp main16_raw.c:12373).
3. speed (+0x2b) source: writers of [queue+0x17]+0x2b / ctor defaults seg 1050 (op args or scene config).
# W016 APPEND (2026-10-10): CEL-FLIP LAW CLOSED + SPEED LAW BOUND

## CEL-FLIP LAW (CLOSED — full VM cite r1178_0300_0570.txt)
Op-list program object: count word @+0x1e, records @+0x20, record = {dword @+0, word tag @+4, word param @+6} stride 8.
Deserializer 1178:0e78: stream ints -> +0x1e,+0x20,+0x26,+0x28; strings -> +0x0e/+0x2e (1108:10a6); 4 ints -> +0x3e/+0x40/+0x42/+0x44; +0x2a=[+8]*10. (1178:0fd1 writes PROGRAM+0x42 — NOT walk speed.)
Runner 1178:03c8 (called via 0361, 1 record/tick from hh16 VM):
- fetch: 1070:1f1a([job+0x13] prog_far, [job+0x17] cursor) (03e3-0402); tag=[rec+4] word; dispatch cs:[bx+0x564]={0420,0484,04ad,04b3,04d8} (041b, table @0564).
- **tag0 CEL-FLIP (0420-0482)**: if [job+0x12]: param'=[rec+6]+(byte [job+0x11] ? 0xfa : 0) (042a-0447); **api+0x0c([job+8] elem_far, param')** = SetCel (0459; api+0x0c = 1020:1b35); [job+0xe]=0. If NOT [job+0x12]: api+0x24(elem,1) = 1-tick hold (046a-047f).
- **tag1 (0484)**: api+0x30(elem, [rec+6], 0, 0, 0, 1) (04a4).
- **tag2 HALT (04ad)**: set stop flag, exit loop.
- **tag3 (04b3)**: api+0x24(elem, [rec+6]) — the wait/prop op (hh16: op3 negated arg = wait |arg| ticks).
- **tag4 (04d8)**: call 1178:056e(this) = stop-walk (api+0x70, api+0x34(elem,1), api+0x2d4(0)).
- after each: inc [job+0x17] (04fd); loop while cursor < [prog+0x1e] (0501-0519); exit -> api+0x2c(elem, far 1058:1dab, cursor or -1) completion callback (053f-0554).
- **+0xfa=250 semantics: flat cel-index bias added to every tag0 param when job+0x11 set — the walk-pose cel block base within the actor's roster cel space.** job+0x12 = program-is-cel-list flag; job+0x11 = actor-class (PC/NPC) cel-base selector. {roster}{pose}{frame}: param = pose_block+frame, +250 maps idle-block params into walk block.
Binding: 1050:1897 post: prog = api+0x7c([queue+0x1f/0x21] = walk-job+8 elem_far) (192e); 1050:1b74 binds prog into 5 idle slots via **api+0x44(slot, prog_far)** x5 (slots +0x4e,+0x7b,+0x8a,+0x6c,+0x5d, 1b86-1c58); arms walk job (queue+0x17) + op-list job (queue+8) via 1058:1ef3 (1969,197b); callback 1058:1dab on slot +0x8a (199f). Arm/disarm idle slots: 16da (1ef3 x5) / 1785 (1f4f x5) gated on thing [+0x3d] busy && [+0x17]==0 && [+0xa4].

## SPEED LAW (BOUND — writer is engine-side; MAIN16-side exhausted)
- Law: N = trunc(dist / [job+0x2b]); only read 1178:06ef (fld/fild/fdivp/trunc -> [job+0x2d], 0705). job = queue+0x17 (passed at 1050:14d7-14e1).
- **NO MAIN16.DLL store reaches [queue+0x42]/[job+0x2b]**: exhaustive store sweep (all `mov [reg+0x42],reg` and `+0x2b` encodings across every dump) hits only: 1058:088b `[thing+0x2b]=arg` (actor-class SetSpeed; pushes [thing+0x2b] -> 1100:0af5, ret to [thing+0x45]/[+0x47], r1058_0500_1d00.txt:357-361) and 1178:0fd1 (program-class deserializer, see above).
- SetSpeed (1058:0874) callers (fixups tseg=12): 1040:1361 (scene load: stream int#4 -> speed), 1040:14cf (restore: [saved+0x2c] -> speed, r1040_12c0_1500.txt:180-185), **1138:1d50 SetThingSpeed(thing, speed): 1058:0874(thing,speed); byte [thing+0x14]=1; 1058:069c(thing,0) -> 1188:1f0b(engine table 0x4f4c, ...) notify (r1138_1d20_1dc0.txt:32-43); sole caller 1040:1634 = script SetSpeed command**.
- Queue API 1050:1dfd/235e/249c: ZERO MAIN16 callers (fixups) — exported to HH16.EXE; the engine drives and initializes queue/job fields.
- **Conclusion [INFERENCE, bounded]: walk-job+0x2b is initialized by HH16.EXE from the actor's thing speed (thing+0x2b, script SetSpeed).** Demo check: dist 122.07 / 8 = 15.26 -> N=15 (if observed N=15, speed=8 confirmed).
- Next range if the engine-side copy must be pinned: HH16.EXE code calling exported MAIN16 queue API (walk-post glue); not in MAIN16.DLL. Alternative in-DLL path ruled out: 1058:1ef3/1e34/1f4f ctors store no speed (r1058_1d00_1f60.txt:181-212); walk-job vtable 1178:09c2 = {1050:2a14, 0, dtor 0308, run 0361} — no SetSpeed entry (vt dump 2026-10-10).
