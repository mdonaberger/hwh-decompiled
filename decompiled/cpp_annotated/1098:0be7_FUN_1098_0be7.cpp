//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0be7_FUN_1098_0be7.c
// Function: 1098:0be7_FUN_1098_0be7
// Address: 1098:0be7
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

/* Function: FUN_1098_0be7 at 1098:0be7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_0be7(long param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 != 0) {
    FUN_1098_090d((undefined2)param_1,param_1._2_2_);
    FUN_1098_00e1((undefined2)param_1,param_1._2_2_);
    FUN_1120_0833((undefined2)param_1,param_1._2_2_);
    if (param_1 == *(long *)0x1498) {
      *(undefined4 *)0x1498 = 0;
    }
  }
  return;
}



