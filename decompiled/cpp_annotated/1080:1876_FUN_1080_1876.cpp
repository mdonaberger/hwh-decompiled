//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:1876_FUN_1080_1876.c
// Function: 1080:1876_FUN_1080_1876
// Address: 1080:1876
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_1876 at 1080:1876 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_1876(int param_1)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((((-1 < param_1) && (param_1 < 8)) &&
      (*(int *)(param_1 * 7 + 0x6286) != 0 || *(int *)(param_1 * 7 + 0x6288) != 0)) &&
     (*(char *)(param_1 * 7 + 0x628a) == '\0')) {
    if (*(char *)(param_1 * 7 + 0x628c) == '\0') {
      FUN_1080_1708(param_1);
    }
    else {
      FUN_1080_16ae(param_1);
    }
  }
  return;
}



