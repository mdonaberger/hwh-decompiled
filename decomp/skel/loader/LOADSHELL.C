/* LOADSHELL.C — Phase E MAIN16 loader-shell (the DLL load gate's shell EXE).
 * WinMain: LoadLibrary("MAIN16.DLL") -> GetProcAddress("_SCRIPTMAIN") ->
 * FreeLibrary -> return rc. Its own clean link + load under the loadgate
 * shell-swap proves the DLL maps and its WEP runs at teardown
 * (qemu-loadgate-2026-10-21 §6: "shell a tiny EXE that LoadLibrary
 * ("MAIN16.DLL")s and returns — the same markers then prove the DLL maps").
 * rc: 0 = DLL mapped (and _SCRIPTMAIN resolved), 1 = LoadLibrary failed,
 * 2 = DLL mapped but _SCRIPTMAIN not in the resident name table.
 * _SCRIPTMAIN is resolved, NEVER CALLED: signature and init side effects
 * are unknown (target export 2 -> seg2+7680).
 * Proven tuple (SKELW.C / HELLO precedent): BCC -ml -W -c, TLINK
 * C0WL + IMPORT.LIB + CWL.LIB + MATHWL.LIB.
 */
#include <windows.h>

#define HINSTANCE_ERROR 32  /* Win16: LoadLibrary returns < 32 on failure */

int PASCAL WinMain(HINSTANCE hInst, HINSTANCE hPrev, LPSTR lpCmd, int nCmd)
{
    HINSTANCE hDll;
    FARPROC proc;
    int rc = 0;

    hDll = LoadLibrary("MAIN16.DLL");
    if (hDll < (HINSTANCE)HINSTANCE_ERROR)
        return 1;
    proc = GetProcAddress(hDll, "_SCRIPTMAIN");
    if (!proc)
        rc = 2;
    FreeLibrary(hDll);  /* refcount 0 -> MAIN16's WEP (CRT-supplied, seg 1) */
    return rc;
}
