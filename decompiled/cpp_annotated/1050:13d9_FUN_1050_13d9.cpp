//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:13d9_FUN_1050_13d9.c
// Function: 1050:13d9_FUN_1050_13d9
// Address: 1050:13d9
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_13d9 at 1050:13d9 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1050_13d9(int param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (((-1 < param_1) && (param_1 < 10)) && (*(char *)(param_1 * 0x101 + 0x5830) != '\0')) {
    *(undefined1 *)(param_1 * 0x101 + 0x5830) = 0;
    return 0;
  }
  return 0xffda;
}



