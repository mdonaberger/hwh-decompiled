//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:15c9_FUN_1080_15c9.c
// Function: 1080:15c9_FUN_1080_15c9
// Address: 1080:15c9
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

/* Function: FUN_1080_15c9 at 1080:15c9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_15c9(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (iVar1 = 0; iVar1 < 8; iVar1 = iVar1 + 1) {
    FUN_1080_1525(iVar1);
  }
  return;
}



