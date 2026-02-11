//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:1c0d_FUN_1110_1c0d.c
// Function: 1110:1c0d_FUN_1110_1c0d
// Address: 1110:1c0d
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1110_1c0d at 1110:1c0d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_1c0d(undefined1 param_1)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1110_1a7d(CONCAT11(extraout_AH,param_1));
  FUN_1110_1bc3(uVar1);
  return;
}



