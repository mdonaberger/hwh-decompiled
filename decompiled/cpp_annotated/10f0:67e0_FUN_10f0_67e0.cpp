//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:67e0_FUN_10f0_67e0.c
// Function: 10f0:67e0_FUN_10f0_67e0
// Address: 10f0:67e0
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_67e0 at 10f0:67e0 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f0_67e0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             char param_5)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = param_3;
  uVar2 = param_4;
  if (param_5 != '\0') {
    uVar1 = 0;
    uVar2 = 0;
  }
  FUN_10f0_66f0(param_1,param_2,uVar1,uVar2);
  FUN_1020_0c15(param_3,param_4);
  return;
}



