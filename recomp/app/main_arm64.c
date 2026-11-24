/* main_arm64.c — Stage-3 native arm64 entry: boots the lifted engine on macOS.
 *
 * Links the 103 lifted code objects (compiled with Apple clang) with the
 * Metal presenter and AppKit shell from Stage 1. The Win16 API surface is
 * provided by the HAL (recomp/hal/) — the macOS-native equivalent of the
 * stock Win32 host. This file replaces the CrossOver host's main.c for
 * the native arm64 target. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#include "../hal/win16.h"
#include "../present/metal_present.h"
#include "app_shell.h"

/* The lifted engine's entry: the host dispatches into RECOMP_MODULES'
 * last entry (the EXE's startup code). For now, declare the extern —
 * the linker resolves it against the segNNN.o objects. */
extern void seg095_078D(void *);

int main(int argc, char *argv[]) {
    fprintf(stderr, "Hollywood High arm64 native — Stage 3\n");
    fprintf(stderr, "  %d lifted objects linked\n", 103);

    /* TODO: the actual boot sequence — CPU state init, memory image load,
     * module entry dispatch, message loop with Metal presentation. The
     * Win16 API surface (recomp/hal/win16.c) needs to grow from 13 lines
     * to the 249-import surface first. */
    fprintf(stderr, "  HAL: not yet implemented — see recomp/hal/win16.h\n");
    return 0;
}
