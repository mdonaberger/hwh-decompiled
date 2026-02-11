//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:159d_FUN_1098_159d.c
// Function: 1098:159d_FUN_1098_159d
// Address: 1098:159d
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

/* Function: FUN_1098_159d at 1098:159d */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_159d(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_c;
  undefined2 *local_a;
  
  FUN_1000_41cb();
  puVar2 = (undefined2 *)param_1;
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(long *)((int)*(undefined4 *)0x1498 + 0x1f) == 0) {
    *(undefined4 *)(puVar2 + 1) = 0;
    uVar1 = *(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
    local_a = &local_c;
    local_c = 0x1000;
    iVar3 = GETCLIPBOX();
    if (iVar3 != 0) {
      puVar2[4] = local_c;
      puVar2[6] = unaff_SS;
      puVar2[3] = local_a;
      puVar2[5] = uVar1;
      *param_1 = 1;
      return 1;
    }
  }
  else {
    uVar1 = FUN_1128_0000();
    puVar2[2] = in_DX;
    puVar2[1] = uVar1;
    if (*(long *)(puVar2 + 1) != 0) {
      uVar4 = (undefined2)((ulong)*(undefined4 *)0x1498 >> 0x10);
      iVar3 = (int)*(undefined4 *)0x1498;
      local_a = (undefined2 *)*(undefined2 *)(iVar3 + 0x21);
      local_c = *(undefined2 *)(iVar3 + 0x1f);
      FUN_1128_0393();
      *param_1 = 2;
      return 1;
    }
  }
  *param_1 = 0;
  return 0;
}



