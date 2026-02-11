//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:0789_FUN_1110_0789.c
// Function: 1110:0789_FUN_1110_0789
// Address: 1110:0789
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Cleanup handler - Handles cleanup operations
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

/* Function: FUN_1110_0789 at 1110:0789 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_0789(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1110_139c(0);
  FUN_10e0_0db1(0,0);
  FUN_10e0_0938();
  FUN_10a0_1ce1();
  FUN_1018_177a();
  FUN_1110_0774(0,0,0);
  FUN_1110_0774((char *)s_Allocation_before_CleanUpMemoryM_1150_3728);
  // String constant reference
  FUN_1120_012f();
  FUN_1110_0774((char *)s_Allocation_after_CleanUpMemoryMa_1150_374f);
  // String constant reference
  return;
}



