//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1118:00d6_FUN_1118_00d6.c
// Function: 1118:00d6_FUN_1118_00d6
// Address: 1118:00d6
// Segment: 1118 - Unknown segment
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

/* Function: FUN_1118_00d6 at 1118:00d6 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1118_00d6(undefined2 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 *param_5)

{
  int iVar1;
  undefined2 *puVar2;
  undefined1 local_18e [380];
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined2 *puStack_c;
  
  FUN_1000_41cb();
  *param_5 = param_1;
  puVar2 = (undefined2 *)param_5;
  *(undefined4 *)(puVar2 + 1) = param_2;
  puStack_c = puVar2 + 3;
  uStack_e = 0x1000;
  uStack_10 = 0x112;
  FUN_10c0_0d2e();
  uStack_e = 0x10c0;
  uStack_10 = 0x125;
  puStack_c = puVar2;
  FUN_1118_009e();
  puStack_c = (undefined2 *)local_18e;
  uStack_e = 0x4000;
  uStack_10 = 0x10c0;
  uStack_12 = 0x13c;
  iVar1 = OPENFILE();
  if (iVar1 == -1) {
    return 0xffd5;
  }
  return 0;
}



