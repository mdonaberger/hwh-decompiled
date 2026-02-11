//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:04d4_FUN_1128_04d4.c
// Function: 1128:04d4_FUN_1128_04d4
// Address: 1128:04d4
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_04d4 at 1128:04d4 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1128_04d4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1128_01a7(param_1,param_2,param_3,param_4,param_5,param_6,1);
  return;
}



