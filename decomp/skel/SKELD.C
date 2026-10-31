/* SKELD.C — phase-C skeleton LibMain stub (MAIN16.DLL)
 * SCAFFOLD: retired module-by-module in Phase D.
 * WEP is NOT defined here: BC45's DLL startup (C0DL + CRTLDLL.LIB) ships
 * WEP; the DEF just exports it. If TLINK reports "symbol not found: WEP",
 * the window falls back to SKELD2.C (LibMain + WEP) via MAIN16B.RSP.
 */
#include <windows.h>

/* SCAFFOLD: c0d.asm references __LockDLL; absent from all shipped libs
 * (CWL/CRTLDLL/MATHWL/IMPORT). Retires with the real CRT band in Phase D. */
void far __LockDLL(void) { }

int FAR PASCAL LibMain(HANDLE hInstance, WORD wDataSeg,
                       WORD cbHeapSize, LPSTR lpszCmdLine)
{
    return 1;
}
