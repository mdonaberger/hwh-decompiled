/* DGMAIN.C — the SKELW/HELLO WinMain fix shape for the twin skeleton links
   (dgroup-s1-boot 2026-10-21; precedent DGPROBE.C, cutover-boot 2026-10-21
   2.4: without a WinMain the CWL winmain module demands `_main` and every
   link dies with `Error: Undefined symbol _main`). Pure entry: NO data
   segments, ZERO DGROUP contribution — the OBJ may ride anywhere in the
   stream; it is placed directly after C0WL so the app-data band opens with
   DGDDE (S1 matrix rows 0-1, the block-1 position). */
int far pascal WinMain(void far *hInst, void far *hPrev,
                       char far *lpCmd, int nCmdShow)
{
    return 0;
}
