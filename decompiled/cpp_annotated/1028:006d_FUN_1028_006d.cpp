//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1028:006d_FUN_1028_006d.c
// Function: 1028:006d_FUN_1028_006d
// Address: 1028:006d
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

/* Function: FUN_1028_006d at 1028:006d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1028_006d(undefined2 param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  switch(param_1) {
  case 0:
    FUN_10b0_0c15(0x570e);
    break;
  case 2:
    FUN_10b0_0c3b();
    break;
  case 3:
    break;
  case 4:
    FUN_10b0_0d1a();
  }
  return;
}



