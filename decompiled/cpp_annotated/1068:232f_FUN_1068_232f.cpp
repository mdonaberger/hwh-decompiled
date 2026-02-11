//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:232f_FUN_1068_232f.c
// Function: 1068:232f_FUN_1068_232f
// Address: 1068:232f
// Segment: 1068 - Unknown segment
//
// Description:
//   Segment function - Function in secondary code segment
//
// Architecture Notes:
//   - 16-bit Windows 3.10 NE format (New Executable)
//   - Protected mode with segment:offset addressing
//   - Windows 3.1 API (WINPROCS near/far calling conventions)
//   - DAT_<seg>_<off> = Global data variables
//   - s_<name>_<seg>_<off> = String constants
//
// Refinement:
//   - Added Windows API documentation
//   - Added inline comments for data references
//   - Preserved original logic and structure
//   - Annotated calling conventions
//
// ========================================================================
//

/* Function: FUN_1068_232f at 1068:232f */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_232f(undefined4 param_1,long param_2,long param_3)

{
  char cVar1;
  bool bVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (0 < param_3) {
    cVar1 = *(char *)((int)param_3 + (int)param_1 + -1);
    if (((cVar1 == ' ') || (cVar1 == '\t')) || (cVar1 == '\r')) {
      bVar2 = true;
    }
    else {
      bVar2 = false;
    }
    if (bVar2) {
      for (; param_3 < param_2; param_3 = param_3 + 1) {
        cVar1 = *(char *)((int)param_1 + (int)param_3);
        if (((cVar1 == ' ') || (cVar1 == '\t')) || (cVar1 == '\r')) {
          bVar2 = true;
        }
        else {
          bVar2 = false;
        }
        if (!bVar2) break;
      }
      goto LAB_1068_242c;
    }
  }
  if ((param_3 < 1) || (*(char *)((int)param_1 + (int)param_3) != -6)) {
    while ((0 < param_3 && (*(char *)((int)param_3 + (int)param_1 + -1) != -6))) {
      cVar1 = *(char *)((int)param_3 + (int)param_1 + -1);
      if (((cVar1 == ' ') || (cVar1 == '\t')) || (cVar1 == '\r')) {
        bVar2 = true;
      }
      else {
        bVar2 = false;
      }
      if (bVar2) break;
      param_3 = param_3 + -1;
    }
  }
LAB_1068_242c:
  return (int)param_3;
}



