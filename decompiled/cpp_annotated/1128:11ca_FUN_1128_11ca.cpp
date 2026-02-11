//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:11ca_FUN_1128_11ca.c
// Function: 1128:11ca_FUN_1128_11ca
// Address: 1128:11ca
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

/* Function: FUN_1128_11ca at 1128:11ca */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1128_11ca(undefined4 param_1,undefined2 param_2,undefined2 param_3,char param_4,
             undefined1 param_5)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 local_c;
  undefined2 *local_a;
  
  FUN_1000_41cb();
  uVar1 = *(undefined2 *)((int)param_1 + 5);
  local_a = &local_c;
  local_c = CONCAT11((char)((uint)local_a >> 8),param_5);
  FUN_1128_10d7(uVar1);
  local_a = (undefined2 *)0x0;
  local_c = 0;
  if (param_4 == '\0') {
    uVar2 = 8;
  }
  else {
    uVar2 = 0;
  }
  SETWINDOWPOS(0x1000,uVar2 | 0x16,uVar1,param_2,0);
  // Set window position - Changes window size, position, and Z-order
  return;
}



