//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1130:0079_FUN_1130_0079.c
// Function: 1130:0079_FUN_1130_0079
// Address: 1130:0079
// Segment: 1130 - Unknown segment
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

/* Function: FUN_1130_0079 at 1130:0079 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1130_0079(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((*(int *)0x3c54 != 0) && (*(int *)0x3c48 == 0)) {
    *(undefined2 *)0x3c48 = 1;
    (*(code *)*(undefined2 *)0x8dc8)(0x1000,*(undefined2 *)0x3c54);
  }
  return;
}



