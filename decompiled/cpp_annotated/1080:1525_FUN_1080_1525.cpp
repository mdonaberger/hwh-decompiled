//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:1525_FUN_1080_1525.c
// Function: 1080:1525_FUN_1080_1525
// Address: 1080:1525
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

/* Function: FUN_1080_1525 at 1080:1525 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_1525(int param_1)

{
  undefined2 *puVar1;
  uint uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_26;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  if (((-1 < param_1) && (param_1 < 8)) &&
     (*(int *)(param_1 * 7 + 0x6286) != 0 || *(int *)(param_1 * 7 + 0x6288) != 0)) {
    uVar3 = *(undefined2 *)(param_1 * 7 + 0x6288);
    if (CONCAT22(uVar3,*(undefined2 *)(param_1 * 7 + 0x6286)) != 0) {
      uVar2 = FUN_1138_030b(0,uVar3);
      *(long *)0x10 = *(long *)0x10 + (ulong)uVar2;
      puVar1 = (undefined2 *)*(undefined2 **)CONCAT22(uVar3,(undefined4 *)0x3);
      (*(code *)*puVar1)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,3,uVar3);
      // String constant reference
    }
    FUN_1080_118b(param_1);
  }
  *(undefined2 *)0x14 = local_26;
  return;
}



