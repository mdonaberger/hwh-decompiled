#!/bin/sh
# STAGEWIN.SH - host-side staging for the 76-TU compile window
# (compile-prep 2026-10-21). Mirrors STAGECUT.SH:
#   - stages the 4 monster re-renders (TT025C/RP0667/PL0FF3 stale-proven
#     vs O2425/CC24 staged md5s) + MC3A0 R5 + P1Roll3's 22 + P1Roll4's 50
#   - NO VM use here; boot with RUNCMPWIN.SH (ConvergeLoop owns the boot)
#   - D:\CMPWIN.BAT written CRLF (repo copy stays LF; COMMAND.COM law)
# Touches ONLY work/CMPWIN/** and work/CMPWIN.BAT.
set -e
SDIR="$(cd "$(dirname "$0")" && pwd)"
W=~/Developer/forge.mitch.science/hwh-decompiled/.vm/work
APP=/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/decomp/app
mkdir -p "$W/CMPWIN/OBJ" "$W/CMPWIN/SRC"
# EH tuple (-Vf): 42 TUs
for f in ZH0048 DZ05C4 EB0B10 ZI1124 EC1354 ED1814 EF1AB7 EG1CA2 \
         FA0039 FC0396 ZJ05A6 FD07BA ZK0D82 FF0F96 \
         ZL0048 FK0D39 FL0F0A FO13C4 \
         ZM0048 FT03F9 FV07F8 FX0A1E FY0B4C ZN05E4 HB11AA HC13D5 HD1542 \
         ZO0F96 ZP18BA \
         ZC0048 WD05F9 WS0995 \
         WA0039 WB0AC5 ZD053A ZE0FF8 SF0772 VE120C \
         ZF0048 SO05A8 RP0667 PL0FF3; do
  cp "$APP/$f.CPP" "$W/CMPWIN/SRC/"
done
# app tuple (-Vs): 33 TUs incl. TT025C
for f in DX025C DY0432 EA06C5 EE19C1 FB02E2 FE0B9B \
         FG025C FH06E3 FI0928 FJ0A51 FM10EC FP15CC FQ18D0 FR19E3 \
         GY025C FU0527 FZ0C3A HA0DB1 HE1629 HF1ACE HG1C24 \
         SC025C SD03B7 SI04C1 SC14F6 LI1586 LA166F \
         ST025C SB0360 SX0454 SD06CD EC0703 TT025C; do
  cp "$APP/$f.CPP" "$W/CMPWIN/SRC/"
done
# MC3A0 R5 (-WS)
cp "$APP/MC3A0.CPP" "$W/CMPWIN/SRC/"
# RSPs + batch (CRLF for COMMAND.COM; repo copies stay LF)
cp "$SDIR"/CMPWINE1.RSP "$SDIR"/CMPWINE2.RSP "$SDIR"/CMPWINA1.RSP \
  "$SDIR"/CMPWINA2.RSP "$SDIR"/CMPWINW.RSP "$W/CMPWIN/"
awk '{printf "%s\r\n", $0}' "$SDIR/CMPWIN.BAT" > "$W/CMPWIN.BAT"
# staging md5 verify (compare against the report manifest)
echo "--- staged manifest (md5) ---"
( cd "$W/CMPWIN" && find . -type f \( -name "*.CPP" -o -name "*.RSP" \) ) \
  | sort | while read -r f; do
    printf "%s  %s\n" "$(md5 -q "$W/CMPWIN/$f")" "$f"
  done
printf "%s  CMPWIN.BAT\n" "$(md5 -q "$W/CMPWIN.BAT")"
echo "staged: $(ls "$W/CMPWIN/SRC" | wc -l | tr -d ' ') CPP (expect 76)"
echo "--- next: sh decomp/skel27/RUNCMPWIN.SH (ConvergeLoop lane); then ---"
echo "--- mkdir -p /tmp/cmpout && cp $W/CMPWIN/OBJ/*.OBJ /tmp/cmpout/ ---"
