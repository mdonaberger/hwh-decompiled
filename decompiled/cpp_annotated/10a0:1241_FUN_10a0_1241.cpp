//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:1241_FUN_10a0_1241.c
// Function: 10a0:1241_FUN_10a0_1241
// Address: 10a0:1241
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_1241 at 10a0:1241 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_1241(void)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)0x1570 == 0) {
    uVar1 = FINDWINDOW(0x1000,0,(char *)s_Mac_Window_1150_3c1e);
    // Find window - Searches for window by class name/title
    // String constant reference
    *(undefined2 *)0x1570 = uVar1;
  }
  return *(undefined2 *)0x1570;
}



