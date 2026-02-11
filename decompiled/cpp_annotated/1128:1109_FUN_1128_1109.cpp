//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:1109_FUN_1128_1109.c
// Function: 1128:1109_FUN_1128_1109
// Address: 1128:1109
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

/* Function: FUN_1128_1109 at 1128:1109 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_1109(int param_1,undefined1 param_2,int *param_3)

{
  int *piVar1;
  undefined2 uVar2;
  int unaff_SS;
  // Register variable - x86 register passed by caller
  int local_c;
  int local_a;
  int *local_8;
  
  local_8 = (int *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 3);
  // String constant reference
  FUN_1000_41cb();
  local_8 = &local_c;
  local_a = CONCAT11((char)((uint)local_8 >> 8),param_2);
  local_c = param_1;
  FUN_1128_10d7();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  piVar1 = (int *)param_3;
  piVar1[1] = piVar1[1] - local_a;
  *param_3 = *param_3 - local_c;
  piVar1[3] = piVar1[3] - unaff_SS;
  piVar1[2] = piVar1[2] - (int)local_8;
  return;
}



