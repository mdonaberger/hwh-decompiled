//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:13f9_FUN_1138_13f9.c
// Function: 1138:13f9_FUN_1138_13f9
// Address: 1138:13f9
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   IO operations - Runtime input/output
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

/* Function: FUN_1138_13f9 at 1138:13f9 */

void __cdecl16near  // Near call - same segment (16-bit)
FUN_1138_13f9(undefined2 param_1,undefined2 param_2,code *param_3,undefined2 param_4,uint param_5)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  uint local_6;
  
  iVar2 = FUN_1000_1b2b();
  uVar1 = *(undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar2 + 8) + 6);
  local_6 = param_5 & 1;
  if ((param_5 & 4) != 0) {
    local_6 = local_6 | 2;
  }
  if ((param_5 & 2) != 0) {
    local_6 = local_6 | 4;
  }
  if ((param_5 & 0x20) != 0) {
    local_6 = local_6 | 8;
  }
  switch(local_6) {
  case 0:
    (*param_3)(param_1);
    break;
  case 1:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1);
    // String constant reference
    break;
  case 2:
    (*param_3)(param_1,param_2);
    break;
  case 3:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1,param_2);
    // String constant reference
    break;
  case 4:
    (*param_3)(param_1);
    break;
  case 5:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1);
    // String constant reference
    break;
  case 6:
  case 10:
    (*param_3)(param_1,param_2);
    break;
  case 7:
    (*param_3)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,param_1,param_2);
    // String constant reference
    break;
  case 8:
    (*param_3)((char *)s_AnimateIdle_____a_>things__1150_114b + 5);
  }
  return;
}



