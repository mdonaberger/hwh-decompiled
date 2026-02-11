//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:0225_FUN_10a0_0225.c
// Function: 10a0:0225_FUN_10a0_0225
// Address: 10a0:0225
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_0225 at 10a0:0225 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_0225(int param_1,undefined2 param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(char *)0x1554 != '\0') {
    FUN_1090_0000(param_1,param_2,*(undefined2 *)0x62d2,*(undefined2 *)0x62d4);
    FUN_10a0_0025(param_1 + 5,param_2);
    return 1;
  }
  return 0;
}



