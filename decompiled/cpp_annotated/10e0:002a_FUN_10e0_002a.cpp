//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:002a_FUN_10e0_002a.c
// Function: 10e0:002a_FUN_10e0_002a
// Address: 10e0:002a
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

/* Function: FUN_10e0_002a at 10e0:002a */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_002a(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (iVar1 = 0; iVar1 < 0x800; iVar1 = iVar1 + 1) {
    *(undefined2 *)(iVar1 * 2 + 0x7834) = 0;
  }
  return;
}



