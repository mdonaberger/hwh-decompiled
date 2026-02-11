//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0ffa_FUN_1128_0ffa.c
// Function: 1128:0ffa_FUN_1128_0ffa
// Address: 1128:0ffa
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

/* Function: FUN_1128_0ffa at 1128:0ffa */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0ffa(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined1 local_104 [244];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined2 uStack_c;
  undefined1 *puStack_a;
  
  FUN_1000_41cb();
  puStack_a = (undefined1 *)param_3._2_2_;
  uStack_c = (undefined2)param_3;
  uStack_e = 0x1000;
  uStack_10 = 0x101d;
  FUN_10c0_0e35();
  puStack_a = local_104;
  uStack_c = 0x10c0;
  uStack_e = 0x1034;
  FUN_10c8_01b8();
  puStack_a = local_104;
  uStack_c = 0x10c8;
  uStack_e = 0x1049;
  SETWINDOWTEXT();
  // Set window text - Changes window title or control text
  return;
}



