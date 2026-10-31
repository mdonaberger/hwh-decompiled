#!/bin/sh
# STAGEWIN5.SH - host-side staging for the CMPWIN5 window (2026-10-22:
# the 8 COLLAPSED re-renders + the ord37 six, collapse-rerenders
# 2026-10-22). Mirrors the STAGEWIN4 discipline; touches ONLY
# work/CMPWIN5/** and work/CMPWIN5.BAT (never SKEL27, never the
# CMPWIN/CMPWIN2/CMPWIN3/CMPWIN4 trees). 14 in-window TUs (9 EH -Vf +
# 5 app -Vs, the CMPWIN4 class split) + the M3 TASM probe cell.
#   - STALENESS GATE (the ticket law: md5-prove staleness where a prior
#     OBJ exists): every staged source md5 must DIFFER from its
#     CMPWIN4-census md5 (the bytes the prior OBJs were built from) -
#     all 14 TUs have prior CMPWIN4 OBJs. Equality = not actually
#     re-rendered = honest stop.
#   - staging integrity: staged copy md5 == current source md5
#   - 8.3 audit, dup-case audit, per-OBJ FAIL gates live in the BAT
#   - 126-col audit for every RSP line
# Boot: sh decomp/skel27/RUNCMPWIN5.SH
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
APP=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/app
mkdir -p "$W/CMPWIN5/OBJ" "$W/CMPWIN5/PROBE" "$W/CMPWIN5/SRC"
rm -rf "$W/CMPWIN5/SRC"/* 2>/dev/null || true
# name + the CMPWIN4-census md5 (STAGEWIN4.SH heredoc, the bytes the
# prior OBJs were compiled from) — proven stale by the re-render pass
cat > /tmp/cmpwin5-expected.txt <<'EOF'
ee9b28ec45503c80550dde7cd7a4ca26 LE0280
6c9315bf068431a26a08c7e19a99ce86 LF06C5
9df4b8e43d8cad16e0ec46fb9aab4e66 LG0A16
aea799c174dd15b1e3c14d9b0054043e LJ0D84
dd15622d49d1984baaeed454f249bcda LK1120
796202d6720c4042d89a9fa353213fe7 LP1E0F
9f7bdd241ddaad8e9cd00ca02a919781 NX133D
cba23de3f21962fcde26eb2e9175bd6e OH02EA
e68877fce744fbbccc1f323548c3008c OK1417
c378e4aa5e78bfd44461d685db24c979 OM22E2
a591f68a9b4871c78bf763aeb076ca9f OO2F79
641389d2ed7ab6c5d809802722599640 OP39BE
52dcf708c5f5bdb12f2d2917edbb60a5 PM0280
b2ff3563f4967244a8c0357e29b8937d PQ0E6E
EOF
bad=0
stale=0
while read -r census_md name; do
  if [ ! -f "$APP/$name.CPP" ]; then echo "MISSING SOURCE: $name"; bad=1
  else
    cur=$(md5 -q "$APP/$name.CPP")
    if [ "$cur" = "$census_md" ]; then
      echo "NOT-STALE (still the CMPWIN4-census bytes): $name"; bad=1
    else
      echo "stale-proven: $name census=$census_md current=$cur"; stale=$((stale+1))
    fi
    cp "$APP/$name.CPP" "$W/CMPWIN5/SRC/"
    if [ "$(md5 -q "$W/CMPWIN5/SRC/$name.CPP")" != "$cur" ]; then
      echo "STAGE INTEGRITY FAIL: $name"; bad=1
    fi
  fi
done < /tmp/cmpwin5-expected.txt
[ "$bad" -eq 0 ] || { echo "STAGE GATE: staleness/integrity verification FAILED"; exit 9; }
echo "staleness gate: $stale/14 proven stale vs the CMPWIN4 census, staged, integrity verified"
cp "$SDIR"/CMPW5E1.RSP "$SDIR"/CMPW5A1.RSP "$SDIR"/M3PROBE.ASM "$SDIR"/M3PDEF.ASM "$W/CMPWIN5/"
awk '{printf "%s\r\n", $0}' "$SDIR/CMPWIN5.BAT" > "$W/CMPWIN5.BAT"
# 8.3 audit: every staged base <=8 chars, unique case-folded
echo "--- 8.3 audit ---"
bad=0
for f in "$W/CMPWIN5"/SRC/* "$W/CMPWIN5"/*.RSP "$W/CMPWIN5"/M3PROBE.ASM "$W/CMPWIN5"/M3PDEF.ASM "$W"/CMPWIN5.BAT; do
  b=$(basename "$f"); base="${b%%.*}"
  if [ "${#base}" -gt 8 ]; then echo "8.3 VIOLATION: $b (base ${#base})"; bad=1; fi
done
dups=$(ls "$W/CMPWIN5"/SRC "$W/CMPWIN5"/*.RSP "$W/CMPWIN5"/M3PROBE.ASM "$W/CMPWIN5"/M3PDEF.ASM 2>/dev/null | tr 'A-Z' 'a-z' | sort | uniq -d)
[ -n "$dups" ] && { echo "8.3 COLLISION: $dups"; bad=1; }
[ "$bad" -eq 0 ] && echo "8.3 audit: all staged bases legal"
# line-length audit: no RSP line may exceed 126 chars
echo "--- 126-col audit ---"
if awk 'length($0) > 126 { print "LONG LINE: " FILENAME ":" FNR " (" length($0) ")"; exit 1 }' "$W/CMPWIN5"/*.RSP; then
  echo "126-col audit: clean"
else
  echo "126-col audit: VIOLATION"; exit 9
fi
# staging manifest (md5)
echo "--- staged manifest (md5) ---"
( cd "$W/CMPWIN5" && find . -type f \( -name "*.CPP" -o -name "*.RSP" -o -name "*.ASM" \) ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$W/CMPWIN5/$f")" "$f"
  done | tee /tmp/cmpwin5-staged-manifest.txt
printf "%s  CMPWIN5.BAT\n" "$(md5 -q "$W/CMPWIN5.BAT")"
echo "staged: $(ls "$W/CMPWIN5/SRC" | wc -l | tr -d ' ') CPP (expect 14 = 8 re-renders + 6 ord37)"
echo "staged: $(ls "$W/CMPWIN5"/*.RSP | wc -l | tr -d ' ') RSP (expect 2) + M3PROBE.ASM + M3PDEF.ASM + CMPWIN5.BAT"
echo "--- next: sh decomp/skel27/RUNCMPWIN5.SH ; then score + the M3 census ---"
