#!/bin/sh
# BC5M1.SH - the M1 window (eh-td-decision 2026-10-21 section 6, cell M1):
# BC 5.02 codegen form-match probe. THE BC5M1 KIT — touches ONLY
# work/BC5M1/** and work/BC5M1.BAT (never SKEL27, never CMPWIN*).
# RUNCMPWIN4 discipline: host-stage here, kill zombies, boot headless
# from PLAIN DOS (no WIN.COM — the bc502 BCC.EXE is a 32rtm DOS-extender
# exe needing the dosbox-x DPMI host), poll BC5M1.LOG for BC5M1-DONE,
# kill, report FAIL/NO-BC5 lines + OBJ inventory. Serial boots only.
set -u
SDIR="$(cd "$(dirname "$0")" && pwd)"
WORK="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/work"
APP="/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/app"
W31="$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/win31/Win/BORLAND/include"

# ---- staging ----
rm -rf "$WORK/BC5M1"
mkdir -p "$WORK/BC5M1/OBJ" "$WORK/BC5M1/SRC" "$WORK/BC5M1/INC"
# probe sources: GA0048 + GA04C4 and GA04C4's #include payload MNE075A
# (staged beside it, the L1 include law)
for f in GA0048 GA04C4 MNE075A; do
  cp "$APP/$f.CPP" "$WORK/BC5M1/SRC/" || { echo "STAGE FAILED: $f"; exit 9; }
done
# needed RTL includes (the tuple's proven BC4.52 header set; closure:
# dos.h -> _defs.h, stddef.h -> _null.h — the only four the three
# sources pull)
for h in dos.h stddef.h _defs.h _null.h; do
  cp "$W31/$h" "$WORK/BC5M1/INC/" || { echo "STAGE FAILED: $h"; exit 9; }
done
# the 32rtm extender pair the bc502 BIN lacks (boot-1 finding verbatim:
# "ERROR: can't find 32RTM.EXE. It must be on the path to run this
# program.") — staged from the TASM 5.0 BIN, the same 1995-96 Borland
# set as the band's proven TLNK71; 32rtm loads DPMI32VM.OVL from PATH
cp "$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/tasm50/tasm/BIN/32RTM.EXE" "$WORK/BC5M1/"
cp "$HOME/Developer/forge.mitch.science/hwh-decompiled/.vm/tasm50/tasm/BIN/DPMI32VM.OVL" "$WORK/BC5M1/"
cp "$SDIR"/BC5M1A.RSP "$SDIR"/BC5M1B.RSP "$WORK/BC5M1/"
awk '{printf "%s\r\n", $0}' "$SDIR/BC5M1.BAT" > "$WORK/BC5M1.BAT"

# 8.3 audit: every staged base <=8 chars, unique case-folded
echo "--- 8.3 audit ---"
bad=0
for f in "$WORK/BC5M1"/SRC/* "$WORK/BC5M1"/INC/* "$WORK/BC5M1"/*.RSP "$WORK"/BC5M1.BAT; do
  b=$(basename "$f"); base="${b%%.*}"
  if [ "${#base}" -gt 8 ]; then echo "8.3 VIOLATION: $b (base ${#base})"; bad=1; fi
done
dups=$(ls "$WORK/BC5M1"/SRC "$WORK/BC5M1"/INC "$WORK/BC5M1"/*.RSP 2>/dev/null | tr 'A-Z' 'a-z' | sort | uniq -d)
[ -n "$dups" ] && { echo "8.3 COLLISION: $dups"; bad=1; }
[ "$bad" -eq 0 ] && echo "8.3 audit: all staged bases legal"

# 126-col audit: no RSP line may exceed 126 chars
echo "--- 126-col audit ---"
if awk 'length($0) > 126 { print "LONG LINE: " FILENAME ":" FNR " (" length($0) ")"; exit 1 }' "$WORK/BC5M1"/*.RSP; then
  echo "126-col audit: clean"
else
  echo "126-col audit: VIOLATION"; exit 9
fi

# staging manifest (md5)
echo "--- staged manifest (md5) ---"
( cd "$WORK/BC5M1" && find . -type f \( -name "*.CPP" -o -name "*.RSP" -o -name "*.h" \) ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$WORK/BC5M1/$f")" "$f"
  done
printf "%s  BC5M1.BAT\n" "$(md5 -q "$WORK/BC5M1.BAT")"

# ---- boot (serial, the CMPWIN discipline) ----
pkill -9 -f dosbox-x 2>/dev/null || true
i=0; while pgrep -f dosbox-x >/dev/null 2>&1; do i=$((i+1))
  [ $i -gt 50 ] && { echo "FATAL: dosbox-x will not die"; exit 9; }
  sleep 0.2
done
sleep 5
rm -f "$WORK/BC5M1.LOG"
SDL_AUDIODRIVER=dummy /opt/homebrew/bin/dosbox-x \
  --conf "$SDIR/dosbox-x-bc5m1.conf" > /tmp/dbx-bc5m1.log 2>&1 &
DB=$!
TMO=1500; n=0
while [ $n -lt $((TMO / 3)) ]; do
  if ! kill -0 $DB 2>/dev/null; then echo "NOTE: dosbox exited at ${n}x3s"; break; fi
  if [ -f "$WORK/BC5M1.LOG" ] && grep -q "BC5M1-DONE" "$WORK/BC5M1.LOG" 2>/dev/null
  then echo "BC5M1-DONE ~$((n*3))s"; break; fi
  sleep 3; n=$((n+1))
done
sleep 3
kill -9 $DB 2>/dev/null
pkill -9 -f dosbox-x 2>/dev/null
grep -E "FAIL|Fatal|Error|BC5M1-DONE|NO-STAGE|NO-BC5" "$WORK/BC5M1.LOG" 2>/dev/null || echo "NO BC5M1.LOG"
echo "--- OBJ inventory ---"
ls -la "$WORK/BC5M1/OBJ/"*.OBJ 2>/dev/null | awk '{print $5, $9}'
echo "--- copy out ---"
echo "  mkdir -p /tmp/bc5m1out && cp $WORK/BC5M1/OBJ/*.OBJ /tmp/bc5m1out/"
echo "  python3 $WORK/ehblock.py /tmp/bc5m1out/GA0048.OBJ /tmp/bc5m1out/GA04C4.OBJ"
