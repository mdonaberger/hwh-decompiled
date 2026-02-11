//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:1c90_FUN_1120_1c90.c
// Function: 1120:1c90_FUN_1120_1c90
// Address: 1120:1c90
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_1c90 at 1120:1c90 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_1c90(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1120_1a24();
  _local_8 = CONCAT22(in_DX,uVar1);
  if (_local_8 != 0) {
    uVar2 = FUN_1120_1bae();
    *param_1 = uVar2;
  }
  return uVar1;
}



