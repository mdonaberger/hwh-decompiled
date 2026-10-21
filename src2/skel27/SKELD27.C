/* SKELD27.C - DLL entry stub for the seg-27 gate link.
 * Content = src2/skel/SKELD.C verbatim (proven phase-C shape), copied
 * here so skel27 is self-contained against skel/ drift.
 * SCAFFOLD: retired module-by-module in Phase D.
 * WEP is NOT defined here: BC45's DLL startup (C0DL + CRTLDLL.LIB) ships
 * WEP; TLINK auto-exports it for /Twd links (phase-C verdict).
 */
#include <windows.h>

/* SCAFFOLD: c0d.asm references __LockDLL; absent from all shipped libs
 * (CWL/CRTLDLL/MATHWL/IMPORT - phase-C scan). This definition closes
 * the documented "Undefined symbol: __LockDLL" class for this link. */
void far __LockDLL(void) { }

int FAR PASCAL LibMain(HANDLE hInstance, WORD wDataSeg,
                       WORD cbHeapSize, LPSTR lpszCmdLine)
{
    return 1;
}
