//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:22aa_FUN_1020_22aa.c
// Function: 1020:22aa_FUN_1020_22aa
// Address: 1020:22aa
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

/* Function: FUN_1020_22aa at 1020:22aa */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1020_22aa(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 local_c;
  undefined2 uStack_a;
  char *pcStack_8;
  
  pcStack_8 = (char *)s_qwaveStop_p____d_chan____ld_1150_22b4 + 8;
  // String constant reference
  FUN_1000_41cb();
  pcStack_8 = (char *)&local_c;
  uStack_a = param_2;
  local_c = param_1;
  FUN_1020_01b0();
  pcStack_8 = (char *)&local_c;
  uStack_a = param_4;
  local_c = param_3;
  FUN_1020_03da();
  return;
}



