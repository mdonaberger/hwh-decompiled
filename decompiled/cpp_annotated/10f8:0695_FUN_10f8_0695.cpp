//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:0695_FUN_10f8_0695.c
// Function: 10f8:0695_FUN_10f8_0695
// Address: 10f8:0695
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_0695 at 10f8:0695 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f8_0695(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10f8_0553(param_1,param_2,param_3,param_4);
  return;
}



