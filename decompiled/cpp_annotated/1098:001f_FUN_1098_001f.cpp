//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:001f_FUN_1098_001f.c
// Function: 1098:001f_FUN_1098_001f
// Address: 1098:001f
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_001f at 1098:001f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_001f(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  while (*(long *)0x149c != 0) {
    FUN_1098_0be7(*(undefined2 *)0x149c,*(undefined2 *)0x149e);
  }
  if (*(long *)0x14a2 != 0) {
    FUN_1120_162f(*(undefined2 *)0x14a2,*(undefined2 *)0x14a4);
  }
  return;
}



