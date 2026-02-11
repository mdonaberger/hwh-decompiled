//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:14d0_FUN_1098_14d0.c
// Function: 1098:14d0_FUN_1098_14d0
// Address: 1098:14d0
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_14d0 at 1098:14d0 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_14d0(undefined4 param_1)

{
  char *pcVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *local_c;
  char **local_a;
  
  pcVar1 = (char *)0x1000;
  FUN_1000_41cb();
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    if (*(long *)((int)*(undefined4 *)0x1498 + 0x1f) != 0) {
      local_a = (char **)*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1f);
      local_c = (char *)0x1000;
      pcVar1 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      // String constant reference
      FUN_1128_0060();
    }
    *(undefined4 *)((int)*(undefined4 *)0x1498 + 0x1f) = param_1;
    local_a = (char **)(undefined2)param_1;
    local_c = pcVar1;
    local_a = (char **)FUN_1128_078b();
    if (local_a == (char **)0x0) {
      local_a = &local_c;
      local_c = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      // String constant reference
      pcVar1 = (char *)CREATERECTRGNINDIRECT();
      local_a = (char **)*(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
      local_c = pcVar1;
      SELECTCLIPRGN((char *)s_AppEventMessage_1150_11da + 6);
      // String constant reference
      local_c = pcVar1;
      DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6);
      // String constant reference
    }
    else {
      local_c = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      // String constant reference
      SELECTCLIPRGN();
    }
  }
  return;
}



