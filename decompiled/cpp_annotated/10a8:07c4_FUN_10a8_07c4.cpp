//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:07c4_FUN_10a8_07c4.c
// Function: 10a8:07c4_FUN_10a8_07c4
// Address: 10a8:07c4
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_07c4 at 10a8:07c4 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_07c4(undefined2 param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_10a8_0ac1(param_1,param_2,param_3);
  for (iVar2 = 1; iVar2 <= iVar1; iVar2 = iVar2 + 1) {
    FUN_10a8_0bdb(param_1,param_2,(long)param_3 * 100 + (long)iVar2);
  }
  return;
}



