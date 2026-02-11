//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0470_FUN_1128_0470.c
// Function: 1128:0470_FUN_1128_0470
// Address: 1128:0470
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

/* Function: FUN_1128_0470 at 1128:0470 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0470(int *param_1,undefined2 param_2,undefined2 param_3)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (**(int **)param_1 == 0x7fff) {
    uVar1 = *(undefined2 *)((int)*(undefined4 *)param_1 + 10);
    OFFSETRGN(0x1000,param_3,param_2);
    FUN_1118_0cfe(*param_1 + 2,((int *)param_1)[1],param_2,param_3,uVar1);
  }
  else {
    FUN_10d0_0772((int *)param_1,param_1._2_2_,param_2,param_3);
  }
  return;
}



