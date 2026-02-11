//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0c99_FUN_10b0_0c99.c
// Function: 10b0:0c99_FUN_10b0_0c99
// Address: 10b0:0c99
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_0c99 at 10b0:0c99 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0c99(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_0107();
  FUN_10e0_0cc1();
  FUN_1020_217f();
  FUN_10e0_0cc1();
  FUN_10f0_68c7();
  FUN_10e0_0cc1();
  FUN_1088_0799();
  FUN_10e0_0cc1();
  FUN_10f0_3748();
  FUN_10e0_0cc1();
  FUN_1080_15c9();
  FUN_1080_0f2d();
  if (*(long *)0x631a != 0) {
    FUN_10e8_0715(*(undefined2 *)0x631a,*(undefined2 *)0x631c);
    *(undefined4 *)0x631a = 0;
  }
  FUN_10e0_0cc1();
  FUN_1018_1bf0();
  FUN_10e0_0cc1();
  return;
}



