//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:183d_FUN_1098_183d.c
// Function: 1098:183d_FUN_1098_183d
// Address: 1098:183d
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_183d at 1098:183d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_183d(int *param_1)

{
  int *piVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)param_1;
  if ((piVar1[1] < piVar1[3]) && (*param_1 < piVar1[2])) {
    FUN_1098_17c2();
    FUN_1098_17c2();
    FUN_1000_480f();
    FUN_1118_0cc8();
    FUN_1098_17c2();
    FUN_1098_17c2();
  }
  return;
}



