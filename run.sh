#!/bin/bash
cd /Users/mitch/Developer/forge.mitch.science/hwh-decompiled
export RECOMP_TICK_FIX=1
export RECOMP_BAND_COMPOSITE=1
export RECOMP_SEND_CREATE=1

# No RECOMP_KICK_PUMP: the stock route plays a whole play without it, and
# the kick — guest code run from the host pump at whatever stack depth it
# finds — overflowed the engine's stack 97 s into one drive (2026-11-27).
exec ./work/arm64build/hwh16
