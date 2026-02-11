//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:09da_FUN_1128_09da.c
// Function: 1128:09da_FUN_1128_09da
// Address: 1128:09da
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_09da at 1128:09da */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_09da(undefined2 param_1,undefined4 *param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = (undefined2)((ulong)*param_2 >> 0x10);
  *(undefined2 *)((int)*param_2 + 5) = param_1;
  FUN_1128_0f1d(param_1,uVar1);
  return;
}



