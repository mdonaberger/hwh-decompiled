/* SKELD2.C — RETIRED AXIS (proven unnecessary 2026-10-20): C0DL ships WEP
 * and TLINK auto-exports it for /Twd links (MAIN16.DLL resident names came
 * out ['MAIN16','WEP'] with a CODE-only DEF). Kept as provenance only;
 * the gate link (MAIN16S.RSP) does not reference SKELD216.OBJ.
 */
#include <windows.h>

int FAR PASCAL LibMain(HANDLE hInstance, WORD wDataSeg,
                       WORD cbHeapSize, LPSTR lpszCmdLine)
{
    return 1;
}

int FAR PASCAL WEP(int nParam)
{
    return 1;
}
