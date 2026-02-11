//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:1f10_FUN_1020_1f10.c
// Function: 1020:1f10_FUN_1020_1f10
// Address: 1020:1f10
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_1f10 at 1020:1f10 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1020_1f10(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 *param_5)

{
  char cVar1;
  char cVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_1c;
  undefined2 local_1a;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  char *local_12;
  undefined2 *local_10;
  undefined2 **local_c;
  
  FUN_1000_41cb();
  local_c = (undefined2 **)*(undefined2 *)0x62d2;
  local_10 = (undefined2 *)0x1f34;
  FUN_1098_0e39();
  local_c = &local_c;
  local_10 = (undefined2 *)param_1;
  local_12 = (char *)0x1098;
  local_14 = 0x1f4c;
  cVar1 = FUN_1118_0de0();
  local_c = &local_c;
  local_10 = (undefined2 *)param_3;
  local_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
  // String constant reference
  local_14 = 0x1f67;
  cVar2 = FUN_1118_0de0();
  if ((cVar1 == '\0') || (cVar2 == '\0')) {
    if (cVar1 == '\0') {
      if (cVar2 == '\0') {
        local_c = (undefined2 **)0x0;
        local_10 = (undefined2 *)param_5;
        local_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
        // String constant reference
        local_14 = 0x2001;
        FUN_1118_0c32();
      }
      else {
        *param_5 = local_1c;
        ((undefined2 *)param_5)[1] = local_1a;
        ((undefined2 *)param_5)[2] = local_18;
        ((undefined2 *)param_5)[3] = local_16;
      }
    }
    else {
      *param_5 = local_14;
      ((undefined2 *)param_5)[1] = local_12;
      ((undefined2 *)param_5)[2] = local_10;
      ((undefined2 *)param_5)[3] = param_4;
    }
  }
  else {
    local_c = (undefined2 **)&local_1c;
    local_10 = &local_14;
    local_12 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    local_14 = 0x1f8e;
    FUN_1100_0073();
  }
  if ((cVar1 == '\0') && (cVar2 == '\0')) {
    uVar3 = 0;
  }
  else {
    uVar3 = 1;
  }
  return uVar3;
}



