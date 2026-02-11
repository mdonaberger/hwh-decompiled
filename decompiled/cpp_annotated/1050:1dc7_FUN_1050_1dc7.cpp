//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:1dc7_FUN_1050_1dc7.c
// Function: 1050:1dc7_FUN_1050_1dc7
// Address: 1050:1dc7
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_1dc7 at 1050:1dc7 */

bool __cdecl16far  // Far call - cross-segment (16-bit) FUN_1050_1dc7(undefined2 param_1,undefined2 param_2,int *param_3)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_10a8_0185(param_1,param_2);
  *param_3 = iVar1;
  return *param_3 != 0;
}



