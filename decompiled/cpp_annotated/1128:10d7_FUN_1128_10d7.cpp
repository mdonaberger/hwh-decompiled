//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:10d7_FUN_1128_10d7.c
// Function: 1128:10d7_FUN_1128_10d7
// Address: 1128:10d7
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

/* Function: FUN_1128_10d7 at 1128:10d7 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1128_10d7(undefined2 param_1,undefined1 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined4 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = CONCAT11(extraout_AH,param_2);
  uVar2 = GETWINDOWLONG(0x1000,0xfff0);
  // Get window long - Retrieves 32-bit window property
  FUN_1128_0841(uVar2,param_1,uVar1,param_3,param_4);
  return;
}



