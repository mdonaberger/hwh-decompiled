//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:07ed_FUN_1110_07ed.c
// Function: 1110:07ed_FUN_1110_07ed
// Address: 1110:07ed
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Window management - Manages window state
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

/* Function: FUN_1110_07ed at 1110:07ed */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_07ed(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1110_0789(0);
  FATALAPPEXIT(0x1000,(char *)s_Quitting_1150_3775,unaff_SS);
  // Fatal app exit - Displays error message and exits application
  // String constant reference
  // Register variable - x86 register passed by caller
  return;
}



