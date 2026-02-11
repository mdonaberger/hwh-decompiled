//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1038:00d0_FUN_1038_00d0.c
// Function: 1038:00d0_FUN_1038_00d0
// Address: 1038:00d0
// Segment: 1038 - Unknown segment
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

/* Function: FUN_1038_00d0 at 1038:00d0 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1038_00d0(undefined4 param_1,undefined1 param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined4 *)((int)param_1 + 0x18) = *(undefined4 *)0x11f6;
  *(undefined1 *)((int)param_1 + 0x1c) = param_2;
  *(undefined4 *)0x11f6 = param_1;
  return (int)CONCAT31((int3)((ulong)param_1 >> 8),param_2);
}



