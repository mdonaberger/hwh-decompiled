//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:1302_FUN_10c0_1302.c
// Function: 10c0:1302_FUN_10c0_1302
// Address: 10c0:1302
// Segment: 10c0 - Code segment - Additional application functions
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

/* Function: FUN_10c0_1302 at 10c0:1302 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_1302(undefined4 param_1,undefined2 param_2)

{
  undefined1 extraout_AH;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10a0_1d2d(CONCAT11(extraout_AH,*(undefined1 *)0x1eb4));
  FUN_10a0_1a82(param_1,param_2);
  uVar1 = 0x10a0;
  FUN_10a0_1d2d(1);
  return uVar1;
}



