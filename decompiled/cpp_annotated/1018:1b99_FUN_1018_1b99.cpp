//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1018:1b99_FUN_1018_1b99.c
// Function: 1018:1b99_FUN_1018_1b99
// Address: 1018:1b99
// Segment: 1018 - Unknown segment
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

/* Function: FUN_1018_1b99 at 1018:1b99 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1018_1b99(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x55f0 != 0) {
    FUN_10f8_0324(*(undefined2 *)0x55f0,*(undefined2 *)0x55f2);
    *(undefined4 *)0x55f0 = 0;
  }
  if (*(long *)0x55ec != 0) {
    FUN_10f8_0324(*(undefined2 *)0x55ec,*(undefined2 *)0x55ee);
    *(undefined4 *)0x55ec = 0;
  }
  return;
}



