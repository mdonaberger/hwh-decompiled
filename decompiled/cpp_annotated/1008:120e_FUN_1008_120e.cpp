//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1008:120e_FUN_1008_120e.c
// Function: 1008:120e_FUN_1008_120e
// Address: 1008:120e
// Segment: 1008 - Unknown segment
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

/* Function: FUN_1008_120e at 1008:120e */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1008_120e(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long lVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  lVar1 = FUN_1008_11a4();
  if (lVar1 != 0) {
    return *(undefined2 *)((int)lVar1 + 2);
  }
  return 0;
}



