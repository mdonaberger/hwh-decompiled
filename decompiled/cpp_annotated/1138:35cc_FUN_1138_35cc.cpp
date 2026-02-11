//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:35cc_FUN_1138_35cc.c
// Function: 1138:35cc_FUN_1138_35cc
// Address: 1138:35cc
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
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

/* Function: FUN_1138_35cc at 1138:35cc */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_35cc(int param_1)

{
  int iVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  if ((param_1 != -1) &&
     (iVar1 = FUN_1000_1398(*(int *)(param_1 + 2) + -8,*(undefined2 *)(param_1 + 4),0x40ff,
                            (char *)s_AnimateIdle_____a_>things__1150_114b + 5,8), iVar1 == 0)) {
    return *(undefined2 *)(param_1 + 0xc);
  }
  return 0xffff;
}



