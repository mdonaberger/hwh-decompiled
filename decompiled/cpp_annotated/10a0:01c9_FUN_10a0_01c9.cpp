//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:01c9_FUN_10a0_01c9.c
// Function: 10a0:01c9_FUN_10a0_01c9
// Address: 10a0:01c9
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_01c9 at 10a0:01c9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_01c9(undefined2 param_1,undefined2 param_2)

{
  char cVar1;
  char *pcVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_c;
  char *pcStack_a;
  undefined2 *puStack_8;
  
  puStack_8 = (undefined2 *)0x1db;
  FUN_1000_41cb();
  pcVar2 = (char *)0x10e0;
  puStack_8 = (undefined2 *)0x1e0;
  FUN_10e0_0cc1();
  if (*(char *)0x1554 != '\0') {
    puStack_8 = &local_c;
    pcStack_a = (char *)param_2;
    local_c = param_1;
    pcVar2 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
    // String constant reference
    cVar1 = FUN_1118_0de0(0x6c58);
    if (cVar1 == '\0') {
      puStack_8 = (undefined2 *)0x207;
      FUN_10a0_0330();
    }
  }
  puStack_8 = (undefined2 *)param_1;
  local_c = 0x211;
  pcStack_a = pcVar2;
  FUN_10a0_017a();
  puStack_8 = (undefined2 *)0x219;
  FUN_10a0_030f();
  puStack_8 = (undefined2 *)0x21e;
  FUN_10e0_0cc1();
  return;
}



