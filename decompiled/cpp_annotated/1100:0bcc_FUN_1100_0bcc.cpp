//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1100:0bcc_FUN_1100_0bcc.c
// Function: 1100:0bcc_FUN_1100_0bcc
// Address: 1100:0bcc
// Segment: 1100 - Unknown segment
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

/* Function: FUN_1100_0bcc at 1100:0bcc */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1100_0bcc(void)

{
  undefined2 local_14;
  undefined2 uStack_12;
  undefined2 **ppuStack_10;
  undefined2 *local_c;
  
  FUN_1000_41cb();
  local_c = (undefined2 *)0xc06;
  FUN_1098_04fb();
  local_c = &local_14;
  ppuStack_10 = &local_c;
  uStack_12 = 0x1098;
  local_14 = 0xc1d;
  FUN_1118_0de0();
  return;
}



