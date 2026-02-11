//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:080c_FUN_10f0_080c.c
// Function: 10f0:080c_FUN_10f0_080c
// Address: 10f0:080c
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_080c at 10f0:080c */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_080c(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((*(int *)0x8894 == unaff_SS) && (*(int *)0x8892 == -0x77b2)) {
    return 0;
  }
  FUN_10f0_05ae(*(undefined2 *)0x8892,*(undefined2 *)0x8894);
  return 1;
}



