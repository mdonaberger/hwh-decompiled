//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1118:0cfe_FUN_1118_0cfe.c
// Function: 1118:0cfe_FUN_1118_0cfe
// Address: 1118:0cfe
// Segment: 1118 - Unknown segment
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1118_0cfe at 1118:0cfe */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1118_0cfe(int *param_1,int param_2,int param_3)

{
  int *piVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  piVar1 = (int *)param_1;
  piVar1[1] = piVar1[1] + param_2;
  piVar1[3] = piVar1[3] + param_2;
  *param_1 = *param_1 + param_3;
  piVar1[2] = piVar1[2] + param_3;
  return;
}



