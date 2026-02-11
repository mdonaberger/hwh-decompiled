//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0856_FUN_1080_0856.c
// Function: 1080:0856_FUN_1080_0856
// Address: 1080:0856
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_0856 at 1080:0856 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0856(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_1000_15dc((int)param_1,param_1._2_2_);
  iVar2 = FUN_1000_15dc(param_2,param_3);
  if (8 < iVar1 + iVar2) {
    *(undefined1 *)((int)param_1 + (8 - iVar2)) = 0;
  }
  FUN_1000_14b6((int)param_1,param_1._2_2_,param_2,param_3);
  return;
}



