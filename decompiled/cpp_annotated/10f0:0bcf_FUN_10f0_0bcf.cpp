//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0bcf_FUN_10f0_0bcf.c
// Function: 10f0:0bcf_FUN_10f0_0bcf
// Address: 10f0:0bcf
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

/* Function: FUN_10f0_0bcf at 10f0:0bcf */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_0bcf(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *(long *)0x2b44 = *(long *)0x2b44 + -1;
  if ((*(long *)0x2b38 != 0) && (*(long *)0x2b44 == 0)) {
    FUN_1120_0fe6(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
  }
  if (*(long *)0x2b44 == 0) {
    FUN_10f0_0a10();
  }
  return;
}



