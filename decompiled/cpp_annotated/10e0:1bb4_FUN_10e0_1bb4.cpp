//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:1bb4_FUN_10e0_1bb4.c
// Function: 10e0:1bb4_FUN_10e0_1bb4
// Address: 10e0:1bb4
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_1bb4 at 10e0:1bb4 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_1bb4(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_1aaf();
  FUN_1000_1410(*(undefined2 *)0x2032,*(undefined2 *)0x2034,0,0x800);
  *(undefined4 *)0x7584 = *(undefined4 *)0x2032;
  FUN_10e0_1b30(0x800);
  return;
}



