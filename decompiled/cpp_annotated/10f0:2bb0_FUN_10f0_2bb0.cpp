//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:2bb0_FUN_10f0_2bb0.c
// Function: 10f0:2bb0_FUN_10f0_2bb0
// Address: 10f0:2bb0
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

/* Function: FUN_10f0_2bb0 at 10f0:2bb0 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_2bb0(undefined4 *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *param_1 = 0;
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined2 *)((undefined4 *)param_1 + 1) = 0x100;
  *(undefined1 *)((int)(undefined4 *)param_1 + 6) = 2;
  return;
}



