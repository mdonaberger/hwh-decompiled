// law: HHI_FORMAT.md:128-182 §4 Command opcodes + :247-269 Engine references.
// The opcode table below is the doc's serializer table, which its own
// verification note (HHI_FORMAT.md:132-138) states was verified byte-exact
// against MAIN16.DLL by disassembling the engine's scanf templates
// (2026-10-09). Opcodes 2, 9 and 17 are NOT covered by that pass and stay
// opaque arg vectors (doc [VERIFY] marks). The example-play corpus also uses
// ids the doc does not list — 8 and 12 in hippie.hhi, 14 elsewhere — which
// are retained opaquely like any other unknown id (ticket 005: unknown ops
// are never dropped, never invented semantics).
//
// This module is the citation table ONLY: `hwh-hhi` never interprets opcode
// semantics. Dispatch/apply belongs to hwh-logic/hwh-host (P1 tickets b/c).

/// Scene & shot commands (EventToken family) — HHI_FORMAT.md:140-146.
pub const OP_SCENE_SHOT: u8 = 18;
/// Title card / chapter caption [VERIFY] — HHI_FORMAT.md:145.
pub const OP_TITLE_CARD: u8 = 9;
/// Sound cue (`<< %hd %hd >>`, MAIN16.DLL 0x5561d family) — HHI_FORMAT.md:146.
pub const OP_SOUND_CUE: u8 = 5;
/// Speak assignment (ParaToken; recorder FUN_1148_22ee) — HHI_FORMAT.md:151.
pub const OP_SPEAK: u8 = 7;
/// Word replacement / pronunciation spotting [VERIFY] (ParaToken
/// `<< %hd%s%s >>`, FUN_1158_1e01) — HHI_FORMAT.md:152.
pub const OP_WORD_REPLACE: u8 = 17;
/// Play action — HHI_FORMAT.md:160 names it "set_pose", but that is the
/// serializer's DOC name only: the corpus args (1-9) exceed the 4-row POSE
/// tables and the readout-000 §5 law pins the semantics (play the design's
/// n-th ACTN action; 49 corpus instances). Renamed per ticket 001.
pub const OP_PLAY_ACTION: u8 = 1;
/// Set mood [VERIFY] — HHI_FORMAT.md:161.
pub const OP_SET_MOOD: u8 = 2;
/// Move to position (raw scene-stage pixels) — HHI_FORMAT.md:162.
pub const OP_MOVE_TO: u8 = 3;
/// Set facing/orientation (recorder FUN_1148_2b64) — HHI_FORMAT.md:163.
pub const OP_SET_FACING: u8 = 4;
/// Action/beat — HHI_FORMAT.md:164.
pub const OP_BEAT: u8 = 13;
/// Animate movement by delta (nonzero mode = enters-from-offstage display
/// strings at MAIN16.DLL 0x38351-0x3835d) — HHI_FORMAT.md:165.
pub const OP_ANIMATE_MOVE: u8 = 15;
/// Set visibility, argument order (slot, state) proven from all 6 corpus
/// instances (w41-visjj) — HHI_FORMAT.md:166.
pub const OP_SET_VISIBILITY: u8 = 16;
/// Set actor state (recorder FUN_1148_2dee) — HHI_FORMAT.md:167.
pub const OP_ACTOR_STATE: u8 = 19;

/// How well an opcode's serialization is grounded.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Grounding {
    /// Serializer verified byte-exact against MAIN16.DLL (HHI_FORMAT.md:132-138).
    SerializerVerified,
    /// Doc lists the id but marks it [VERIFY] — opaque arg vector.
    DocVerify,
    /// Not in the doc table; observed in the `example hhi/` corpus only.
    CorpusObserved,
}

/// One opcode's citation row.
#[derive(Debug, Clone, Copy)]
pub struct OpcodeInfo {
    pub id: u8,
    pub name: &'static str,
    /// `<<`-serializer format from HHI_FORMAT.md §4 (informational).
    pub format: &'static str,
    pub grounding: Grounding,
    /// Doc line or corpus file the id is evidenced by.
    pub evidence: &'static str,
}

const TABLE: &[OpcodeInfo] = &[
    OpcodeInfo { id: 1, name: "play_action", format: "<< %hd %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:160 (doc name \"set_pose\"); readout-000 §5 law: play the design's n-th ACTN — 49 corpus instances (bioclass 14 / jjfood 13 / philned 10 / Brndead 5 / hippie 5 / 005 2)" },
    OpcodeInfo { id: 2, name: "set_mood", format: "<< 2 charId moodId >>", grounding: Grounding::DocVerify, evidence: "HHI_FORMAT.md:161" },
    OpcodeInfo { id: 3, name: "move_to", format: "<< %hd %hd %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:162" },
    OpcodeInfo { id: 4, name: "set_facing", format: "<< %hd %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:163 (FUN_1148_2b64)" },
    OpcodeInfo { id: 5, name: "sound_cue", format: "<< %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:146" },
    OpcodeInfo { id: 7, name: "speak", format: "<< %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:151 (FUN_1148_22ee)" },
    OpcodeInfo { id: 8, name: "title_shot (corpus)", format: "<<  8 … \\0 … >>", grounding: Grounding::CorpusObserved, evidence: "example hhi/hippie.hhi `<<  8 19  1 Hippie\\sLove\\son\\sMars\\0  2  1 299  40  3  58  48 >>`" },
    OpcodeInfo { id: 9, name: "title_card", format: "<< 9 style \\rTitle\\0 alignment >>", grounding: Grounding::DocVerify, evidence: "HHI_FORMAT.md:145" },
    OpcodeInfo { id: 12, name: "corpus op 12 (semantics unknown)", format: "<< %hd %hd %hd >>", grounding: Grounding::CorpusObserved, evidence: "example hhi/hippie.hhi `<< 12 3 1 >>`" },
    OpcodeInfo { id: 13, name: "beat", format: "<< %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:164; arg ALWAYS 1 in the corpus (bioclass ×4, Brndead ×1, philned ×1) — not a TickBody class (`1158:04c1-0655` arming loop handles 4/2/19/3/15/16/18/7 only); semantics [VERIFY] (readout-000 §5)" },
    OpcodeInfo { id: 14, name: "corpus op 14 (semantics unknown)", format: "opaque", grounding: Grounding::CorpusObserved, evidence: "example hhi/ corpus (6 instances)" },
    OpcodeInfo { id: 15, name: "animate_move", format: "<< %hd %hd %hd %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:165" },
    OpcodeInfo { id: 16, name: "set_visibility", format: "<< %hd %hd %hd >> (slot, state)", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:166 (w41-visjj)" },
    OpcodeInfo { id: 17, name: "word_replace", format: "<< 17 surface\\0 replacement\\0 >>", grounding: Grounding::DocVerify, evidence: "HHI_FORMAT.md:152 (FUN_1158_1e01)" },
    OpcodeInfo { id: 18, name: "scene_shot", format: "<< %2hd %2hd %2hd + records", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:144 (MAIN16.DLL 0x5561d)" },
    OpcodeInfo { id: 19, name: "actor_state", format: "<< %hd %hd %hd >>", grounding: Grounding::SerializerVerified, evidence: "HHI_FORMAT.md:167 (FUN_1148_2dee)" },
];

/// Citation row for a documented or corpus-observed opcode; `None` for ids
/// with no grounding at all (still retained opaquely by the scanner).
pub fn info(op: u8) -> Option<&'static OpcodeInfo> {
    TABLE.iter().find(|t| t.id == op)
}

/// All table rows (for tools/tests).
pub fn table() -> &'static [OpcodeInfo] {
    TABLE
}
