//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:206c_FUN_1020_206c.c
// Function: 1020:206c_FUN_1020_206c
// Address: 1020:206c
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_206c at 1020:206c */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_206c(undefined2 param_1,undefined2 param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)*(undefined4 *)0x5648 == *(long *)0x5648) {
    *(undefined4 *)0x5648 = 0;
  }
  else {
    FUN_1020_21e9(param_1,param_2,0x5648);
  }
  FUN_1020_201e(param_1,param_2);
  return;
}



