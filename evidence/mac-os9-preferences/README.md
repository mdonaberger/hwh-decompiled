# The Mac original's preferences file

`Theatrix Preferences/Hollywood High™ Preferences` is the Mac OS 9 version's
own preferences file, as the VM that recorded the golden masters had it:
data fork empty, resource fork 440 bytes
(sha256 `63af2b4ebe3f18dd1a98e4ce3595e3144144be050578ccfbbaa6ab2426e289c6`).

## Where it came from

- VM: `~/Library/Containers/com.utmapp.UTM/Data/Documents/PLAYGROUND - Mac OS 9.2.1.utm`,
  disk `Data/disk-0.qcow2` (last written 2026-11-06, the days of the golden
  sessions). The bundle itself was not touched: `qemu-img convert` made a
  raw working copy in `/tmp`, the HFS+ volume ("untitled", partition 9 of
  the Apple Partition Map) was copied out, and `7zz x` extracted
  `untitled/System Folder/Preferences/Theatrix Preferences/*`. The copies
  were deleted afterwards.
- Not on the CD in this form. The hybrid disc (`.vm/HWOODHIGH.ISO`) carries
  an `Apple_HFS` partition "Hollywood High" in a proprietary layout: its
  driver partition is "QuickTOPiX II by OMI" and neither `hdiutil` nor
  `7zz` opens it. The repo's copy of that ISO also stops at 179 MB of the
  402 MB the partition map claims.

## Why it matters

The Windows engine reads its configuration from `prefs.ini`:
`[configuration] Main Activity`, `Alternate Directory`, `Min Memory`,
`Name`, and `[WINR] id128`. On our CD `id128=test` — the installer's
placeholder, which the plan recorded as the cause of the undecoded record
and the synthesized step durations. This file is the same configuration on
the Mac side, with data in it:

| bytes | content |
|---|---|
| `00 00 00 04 "Main"` | the main activity name (`Main Activity` on Windows) |
| `00 00 00 02 "*:"` | two bytes |
| `00 00 00 07 "6 H F "` | a codec id (Windows: `theatrix.ini [CVPP] ID950 = "M P 4"`) |
| `00 00 00 08 00a4 0168 0270 03e8` | four 16-bit values: 164, 360, 624, 1000 |
| `"SORT"` … `"CVPP"` … | the record type names the Windows side reads (`CVPP`) |
| `"WINR" 00000026 "conf"` + 34 bytes | the record itself, 17 words: `0001 0032 03b6 ffff 0000 0000 0e00 0000 0080 ffff 0000 0000 1900 0000 0000 8000 0000` |
| `0d "Main Activity"`, `13 "Alternate Directory"`, `07 "6 H F "` | the keys and the codec id once more, as Pascal strings |

The file is not a standard resource fork past its first sixteen bytes (the
map is not a resource map), so it is a format of the program's own.

## State of the reading (2026-11-27)

Recorded, not yet used. How the Windows engine parses `[WINR] id128` into
the records whose `+0x3A` carries an animation's timing (`seg065.c`) has
not been decoded against this data. The pacing gap measured against the
golden on that date was attributed elsewhere first — see
"the play's timing, caption by caption" in `PLAN.md`: at HH16's rates the
engine's speech is about a quarter shorter than the Mac original's, while
the pauses between captions match.
