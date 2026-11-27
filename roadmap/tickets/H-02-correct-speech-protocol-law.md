# H-02 — Correct and complete the speech-protocol law

**Depends on:** H-01

## Why

`docs/speech-protocol.md` is an implementation contract, but it currently identifies `seg099_0832` as the narrator window proc. The observed lifted structure says otherwise: `seg099_0832` is a message filter, while `seg095_0C1D` is the real frame window proc that calls it. An implementer following the current prose can attach behavior to the wrong carrier and break narration dispatch.

## Background the implementer needs

The speech wrappers and their observed responsibilities are documented in `docs/speech-protocol.md:1-183`: `seg099_077D` translates text, applies setters, and calls `SVTextToPhon`; `seg099_06C6` narrates with flags 8 or `0x18`; `seg099_057B` translates and narrates with language hard-coded to 1; and `seg099_0621` derives nine setter values from voice fields. `recomp/hal/svtts_mac.c` and `port/crates/hwh-tts/src/bin/sv-session.rs` are the existing host/sidecar seams, not permission to redesign the protocol.

## Do

Correct the `seg099_0832` description everywhere in `docs/speech-protocol.md` and cite `seg095_0C1D` as the observed frame window proc. Complete sections 7 and 8 with the message-filter chain, translate/narrate entry points, voice-field ownership, sidecar request/response boundaries, and the exact conditions under which speech is considered observed rather than inferred. Preserve all measured calling conventions and flag values. Cross-reference `S-01` for first-speech acceptance and the later speech tickets for setter, mouth, caption, lifecycle, and regression work. Do not turn an uninspected generated function body into a new behavioral claim.

## Done when

The document no longer calls `seg099_0832` a window proc; the filter/window-proc relationship is explicit; every wrapper claim has a segment:offset citation; and sections 7–8 give an implementer enough contract detail to route the speech tickets without rediscovering the naming error.

## Verify

Statically compare every changed statement against `docs/speech-protocol.md:1-183`, the named lifted carriers, and `recomp/hal/svtts_mac.c`. Check that `S-01` and the document use the same acceptance vocabulary. Do not use a successful sidecar unit test as proof that the guest called speech.

## Risks / unknowns

Any wrapper behavior not established by the existing document or inspected carrier remains `[VERIFY]`. Do not infer a window procedure from a nearby address or from the word “narrator.”
