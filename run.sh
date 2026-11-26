#!/bin/bash
cd /Users/mitch/Developer/forge.mitch.science/hwh-decompiled
export RECOMP_TICK_FIX=1
export RECOMP_BAND_COMPOSITE=1
export RECOMP_KICK_PUMP=1
export RECOMP_SEND_CREATE=1
exec ./work/arm64build/hwh16
