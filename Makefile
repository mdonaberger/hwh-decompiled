# Stage-1 runtime skeleton (PLAN §4) — one Makefile, plain clang, CLT only.
# -O2 is mandatory for lifted code (at -O0 guest intra-segment jumps become
# host recursion and blow the stack); the skeleton keeps it for the HAL too.
CC      = clang
BASE    = -std=c17 -mmacosx-version-min=11.0 -O2 -Wall -Wextra
MMFLAGS = -x objective-c++ -std=c++17 -mmacosx-version-min=11.0 -O2 -Wall
FRAMEWORKS = -framework Metal -framework AppKit -framework Foundation \
             -framework QuartzCore -framework ImageIO -framework CoreGraphics \
             -framework AudioToolbox -framework CoreAudio
SIGN    = codesign -s - --force

R = recomp
BUILD = $(R)/build
BIN = hwh16

OBJS = $(BUILD)/main.o $(BUILD)/win16.o $(BUILD)/audio.o $(BUILD)/app_shell.o $(BUILD)/metal_present.o

all: $(BIN)

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/%.o: $(R)/app/%.c $(R)/hal/win16.h
	$(CC) $(BASE) -I$(R)/hal -I$(R)/present -c $< -o $@

$(BUILD)/%.o: $(R)/hal/%.c $(R)/hal/win16.h
	$(CC) $(BASE) -c $< -o $@

$(BUILD)/audio.o: $(R)/hal/audio.c $(R)/hal/audio.h
	$(CC) $(BASE) -c $< -o $@

$(BUILD)/%.o: $(R)/app/%.mm $(R)/app/app_shell.h
	$(CC) $(MMFLAGS) -c $< -o $@

$(BUILD)/%.o: $(R)/present/%.mm $(R)/present/metal_present.h
	$(CC) $(MMFLAGS) -I$(R)/present -c $< -o $@

$(BIN): $(BUILD) $(OBJS)
	$(CC) $(BASE) -o $@ $(OBJS) $(FRAMEWORKS)
	$(SIGN) --force $@

.PHONY: run-selftest verify-captures run-golden-selftest clean

# goldendiff's identity/flip/truncation self-test on the stored golden
# session (auto-crop both sides; no --crop-candidate).
run-golden-selftest:
	python3 tools/goldendiff.py --self-test \
	  golden/macos9/sessions/user-corpus-captures/jjfood

# Pixel-exact: recompute the expected frame per tick in Python and assert
# every pixel of every capture matches (catches flips/channel swaps/stride).
verify-captures:
	python3 tools/verify_captures.py $(R)/build/cap 30

run-selftest: $(BIN)
	mkdir -p $(R)/build/cap
	./$(BIN) --headless --present-frames 30 --capture $(R)/build/cap
	@ls $(R)/build/cap/t*.png | head -3
	@echo "captured $$(ls $(R)/build/cap/t*.png | wc -l | tr -d ' ') frames"
	$(MAKE) verify-captures

# ---- Stage-2 stock-host boot (PLAN §4 Stage 2 item 2, go-before-HAL) ----
# Cross-compiles the lifted tree + pcrecomp's Win16-on-Win32 host into a
# Windows x64 exe and runs it under CrossOver. Validates the lift end to end
# before any macOS HAL work. Requires: x86_64-w64-mingw32-gcc, CrossOver.
# The lift itself (one ne_link run + patch_borland_eh) is NOT a Makefile step.
# PCRECOMP_WIN16_IMPORTS pins the ordinal-name map: _find_map() checks work/
# before analysis/, so a partial regeneration in scratch would silently shadow
# the committed 2,494-ordinal map (that exact failure produced USER.Ord177
# stubs once already).
#   PCRECOMP_WIN16_IMPORTS=$PWD/analysis/win16_imports.json \
#   python3 ../pcrecomp/tools/ne/ne_link.py --work work/recomp \
#     --seeds tools/entry_seeds.json \
#     --shims ../pcrecomp/runtime/win16/host --shims recomp/shims \
#     iso_extract/UNMAIN16.DLL iso_extract/MAIN16.DLL iso_extract/HH16.EXE
#   python3 ../pcrecomp/tools/ne/patch_borland_eh.py --work work/recomp \
#     iso_extract/UNMAIN16.DLL iso_extract/MAIN16.DLL iso_extract/HH16.EXE
PC      = ../pcrecomp
MINGW   = x86_64-w64-mingw32-gcc
HOSTSRC = $(PC)/runtime/win16/host/main.c $(PC)/runtime/win16/host/win16_impl.c \
          $(PC)/runtime/win16/host/win32_backend.c $(PC)/runtime/win16/host/mmsystem.c \
          $(PC)/runtime/win16/host/ne_resources.c $(PC)/runtime/win16/host/screensaver.c
HOSTINC = -Iwork/recomp/runtime -I$(PC)/runtime/win16 -I$(PC)/runtime/win16/host
HB      = work/hostbuild
HOSTOBJS = $(HB)/obj/main.o $(HB)/obj/win16_impl.o $(HB)/obj/win32_backend.o \
           $(HB)/obj/mmsystem.o $(HB)/obj/ne_resources.o $(HB)/obj/screensaver.o \
           $(HB)/obj/game.o $(HB)/obj/wave16.o $(HB)/obj/kernel16.o

stock-host: $(HB)/hwh16.exe

$(HB)/obj:
	mkdir -p $(HB)/obj

$(HB)/obj/%.o: work/recomp/src/%.c | $(HB)/obj
	$(MINGW) -c -O2 -Wall -Wno-unused-variable -Wno-unused-but-set-variable \
	  $(HOSTINC) $< -o $@

$(HB)/obj/game.o: recomp/game.c | $(HB)/obj
	$(MINGW) -c -O2 $(HOSTINC) $< -o $@

$(HB)/obj/wave16.o: recomp/shims/wave16.c | $(HB)/obj
	$(MINGW) -c -O2 -Wall -Wno-unused-function $(HOSTINC) $< -o $@

$(HB)/obj/kernel16.o: recomp/shims/kernel16.c | $(HB)/obj
	$(MINGW) -c -O2 -Wall -Wno-unused-function $(HOSTINC) $< -o $@

$(HB)/obj/main.o: $(PC)/runtime/win16/host/main.c | $(HB)/obj
	$(MINGW) -c -O2 $(HOSTINC) $< -o $@

$(HB)/obj/win16_impl.o: $(PC)/runtime/win16/host/win16_impl.c | $(HB)/obj
	$(MINGW) -c -O2 -Wno-unused-variable $(HOSTINC) $< -o $@

$(HB)/obj/win32_backend.o: $(PC)/runtime/win16/host/win32_backend.c | $(HB)/obj
	$(MINGW) -c -O2 $(HOSTINC) $< -o $@

$(HB)/obj/mmsystem.o: $(PC)/runtime/win16/host/mmsystem.c | $(HB)/obj
	$(MINGW) -c -O2 $(HOSTINC) $< -o $@

$(HB)/obj/ne_resources.o: $(PC)/runtime/win16/host/ne_resources.c | $(HB)/obj
	$(MINGW) -c -O2 $(HOSTINC) $< -o $@

$(HB)/obj/screensaver.o: $(PC)/runtime/win16/host/screensaver.c | $(HB)/obj
	$(MINGW) -c -O2 $(HOSTINC) $< -o $@

# Object lists derived from the sources: pattern rules above build every one
# under make -j, failures stop the build, and the exe is a plain link.
LIFTOBJS = $(patsubst work/recomp/src/%.c,$(HB)/obj/%.o,$(wildcard work/recomp/src/*.c))
$(HB)/hwh16.exe: work/recomp/mem_image.bin $(LIFTOBJS) $(HOSTOBJS) $(HOSTSRC)
	$(MINGW) -O2 -o $@ $(LIFTOBJS) $(HOSTOBJS) -lgdi32 -luser32 -lkernel32 -lwinmm
	@echo "built $@ ($$(du -h $@ | cut -f1))"

# Stage the game data dir (RF containers + NE files + INIs) next to the exe.
# PHONY: a bare directory target is "up to date" forever, so a repo-root
# prefs.ini edit would silently run against the stale staged copy. Re-staging
# is a sub-second local copy.
.PHONY: stage-game
stage-game:
	mkdir -p $(HB)/game
	cp iso_extract/*.RF $(HB)/game/
	cp iso_extract/HH16.EXE iso_extract/MAIN16.DLL iso_extract/UNMAIN16.DLL $(HB)/game/
	cp prefs.ini $(HB)/game/prefs.ini

# Run under CrossOver (bottle: squingus). RECOMP_STUB_HITS counts
# unimplemented-Win16-shim hits; the watchdog dumps the call ring on a hang.
run-host: $(HB)/hwh16.exe stage-game
	@BOTTLE="$${BOTTLE:-squingus}"; \
	"$${CX:-/Applications/CrossOver.app/Contents/SharedSupport/CrossOver}/bin/wine" \
	  --bottle "$$BOTTLE" ./work/hostbuild/hwh16.exe work/recomp/mem_image.bin \
	  2>&1 | tee work/hostboot.log | tail -40
