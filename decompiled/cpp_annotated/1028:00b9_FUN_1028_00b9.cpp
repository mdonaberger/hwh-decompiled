//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1028:00b9_FUN_1028_00b9.c
// Function: 1028:00b9_FUN_1028_00b9
// Address: 1028:00b9
// Segment: 1028 - Unknown segment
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

/* Function: FUN_1028_00b9 at 1028:00b9 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1028_00b9(undefined4 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((*(int *)0x11d8 != 0) &&
     (uVar1 = (undefined2)((ulong)param_1 >> 0x10), *(int *)((int)param_1 + 2) == *(int *)0x11d8)) {
    FUN_1028_006d(*(undefined2 *)((int)param_1 + 4));
    return 1;
  }
  return 0;
}



