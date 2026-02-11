//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:0be0_FUN_1110_0be0.c
// Function: 1110:0be0_FUN_1110_0be0
// Address: 1110:0be0
// Segment: 1110 - Secondary code segment - System initialization and window management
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

/* Function: FUN_1110_0be0 at 1110:0be0 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_0be0(undefined2 *param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  FUN_1088_148b(*param_1,((undefined2 *)param_1)[1]);
  FUN_1090_003a((undefined2 *)param_1 + 2,uVar1);
  return;
}



