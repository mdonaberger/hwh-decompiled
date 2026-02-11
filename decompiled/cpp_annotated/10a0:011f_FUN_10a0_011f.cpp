//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:011f_FUN_10a0_011f.c
// Function: 10a0:011f_FUN_10a0_011f
// Address: 10a0:011f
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

/* Function: FUN_10a0_011f at 10a0:011f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_011f(undefined2 param_1,undefined2 param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10a0_00e9(*(undefined2 *)0x6316,*(undefined2 *)0x6318,param_1,param_2,param_1,param_2);
  FUN_10a0_004f(*(undefined2 *)0x62d2,*(undefined2 *)0x62d4,param_1,param_2);
  FUN_1098_10bd(*(undefined2 *)0x62d2,*(undefined2 *)0x62d4,param_1,param_2);
  return;
}



