//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:3788_FUN_1098_3788.c
// Function: 1098:3788_FUN_1098_3788
// Address: 1098:3788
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

/* Function: FUN_1098_3788 at 1098:3788 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_3788(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int iVar1;
  long in_stack_00000016;
  double in_stack_0000001c;
  undefined2 local_2e;
  undefined2 local_2c;
  undefined2 local_2a;
  undefined2 local_28;
  undefined8 local_26;
  double local_1e;
  undefined2 local_c;
  
  FUN_1000_41cb();
  iVar1 = GETDEVICECAPS();
  _local_c = (double)CONCAT62(CONCAT42((long)((qword)(double)iVar1 >> 0x20),param_1),0x5a);
  iVar1 = GETDEVICECAPS();
  local_1e = _local_c / in_stack_0000001c;
  local_26 = (double)iVar1 / in_stack_0000001c;
  local_2c = FUN_1000_11dd();
  local_28 = FUN_1000_11dd();
  local_2e = FUN_1000_11dd();
  local_2a = FUN_1000_11dd();
  if (in_stack_00000016 != 0) {
    FUN_1000_11dd();
    FUN_1000_11dd();
    FUN_1000_11dd();
    FUN_1000_11dd();
  }
  local_1e = (double)CONCAT62(CONCAT42(CONCAT22(&local_2e,param_5),param_4),param_3);
  local_26 = (double)CONCAT44(CONCAT22(param_2,param_1),0x10000000);
  local_26 = (double)CONCAT62(local_26._2_6_,(char *)s_CDERR_REGISTERMSGFAIL_1150_38d6 + 0xe);
  // String constant reference
  FUN_1098_361a();
  return;
}



