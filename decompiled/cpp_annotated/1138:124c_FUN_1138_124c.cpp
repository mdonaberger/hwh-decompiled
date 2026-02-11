//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:124c_FUN_1138_124c.c
// Function: 1138:124c_FUN_1138_124c
// Address: 1138:124c
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Math functions - Runtime mathematical operations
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

/* Function: FUN_1138_124c at 1138:124c */

void __cdecl16near  // Near call - same segment (16-bit)
FUN_1138_124c(undefined4 param_1,undefined2 param_2,undefined2 param_3,code *param_4,
             undefined2 param_5,uint param_6,int param_7)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  int iVar4;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  uint local_8;
  
  if (param_7 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = 2;
  }
  iVar4 = FUN_1000_1b2b();
  uVar1 = *(undefined2 *)((int)*(undefined4 *)*(undefined4 *)(iVar4 + 8) + 6);
  local_8 = param_6 & 1;
  if ((param_6 & 4) != 0) {
    local_8 = local_8 | 2;
  }
  uVar2 = local_8;
  if (((param_6 & 2) != 0) && (uVar2 = local_8 | 4, (param_6 & 0x100) == 0)) {
    uVar2 = local_8 | 0x24;
  }
  local_8 = uVar2;
  if ((param_6 & 0x20) != 0) {
    local_8 = local_8 | 8;
  }
  if ((param_6 & 0x80) != 0) {
    local_8 = local_8 | 0x10;
  }
  switch(local_8) {
  case 0:
    (*param_4)((undefined2)param_1,uVar3);
    break;
  case 1:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,uVar3
    // String constant reference
              );
    break;
  case 2:
    (*param_4)((undefined2)param_1,param_1._2_2_,uVar3);
    break;
  case 3:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
    // String constant reference
               param_1._2_2_,uVar3);
    break;
  case 4:
    (*param_4)((undefined2)param_1,uVar3);
    break;
  case 5:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,uVar3
    // String constant reference
              );
    break;
  case 6:
    (*param_4)((undefined2)param_1,param_1._2_2_,uVar3);
    break;
  case 7:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,(undefined2)param_1,
    // String constant reference
               param_1._2_2_,uVar3);
    break;
  case 8:
    (*param_4)();
    break;
  case 10:
    (*param_4)((undefined2)param_1,param_1._2_2_);
    break;
  case 0x10:
    (*param_4)(uVar3);
    break;
  case 0x11:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,uVar3);
    // String constant reference
    break;
  case 0x12:
    (*param_4)(uVar3,uVar1);
    break;
  case 0x13:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,uVar3,uVar1);
    // String constant reference
    break;
  case 0x14:
    (*param_4)(uVar3);
    break;
  case 0x15:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,uVar3);
    // String constant reference
    break;
  case 0x16:
    (*param_4)(uVar3,uVar1);
    break;
  case 0x17:
    (*param_4)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20,uVar3,uVar1,
    // String constant reference
               (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
  }
  return;
}



