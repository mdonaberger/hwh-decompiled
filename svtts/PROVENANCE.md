# Provenance — svtts/

Cloned 2026-11-01 from https://github.com/joshknnd1982/softvoice-sapi5
(preservation/interoperability copy; upstream LICENSE + NOTICE.md carried
verbatim and govern their respective files).

Contents of record:
- bin/SVENG32.DLL, bin/SVctl32.DLL, bin/Svspan32.dll — the proprietary
  1997 SoftVoice engine files (SoftVoice, Inc. / The Productivity Works;
  see NOTICE.md — not MIT, no redistribution license granted; carried
  here for local binary analysis toward a clean-room reimplementation,
  same preservation basis as iso_extract/).
- bin/svwebspeak-host.exe — the 32-bit engine host (NOTICE.md terms).
- src/, tools/, installer/, README.md — the MIT-licensed SAPI5 wrapper
  + tooling (the wrapper SOURCE documents the engine control surface).

Project use: the hwh port's speech layer (hwh-tts) reimplements this
engine as pure Rust (formant synthesis — math + tables, no weights) so
Hollywood High's voices are reproducible on any system. The Win16
sibling (repo-root svtts.dll, 104 KB) is the interface Hollywood High
itself loaded; SVENG32 is the richer 32-bit analysis target.
