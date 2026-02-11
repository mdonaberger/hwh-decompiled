//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1068:15f6_FUN_1068_15f6.c
// Function: 1068:15f6_FUN_1068_15f6
// Address: 1068:15f6
// Segment: 1068 - Unknown segment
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

/* Function: FUN_1068_15f6 at 1068:15f6 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1068_15f6(undefined4 param_1,long param_2,long *param_3)

{
  int iVar1;
  long lVar2;
  int in_DX;
  // Register variable - x86 register passed by caller
  int iVar3;
  undefined2 uVar4;
  undefined4 local_28;
  long local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  FUN_1000_41cb();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(long *)(iVar3 + 0x14) == 0) {
    if (*(long *)(iVar3 + 0x21) <= param_2) {
      if (*(long *)(iVar3 + 0x10) == 0) {
        local_c = 0x10001647;
        iVar1 = FUN_1068_0c92();
      }
      else {
        in_DX = *(int *)(iVar3 + 0x12);
        iVar1 = *(int *)(iVar3 + 0x10);
      }
      if (iVar1 == 0 && in_DX == 0) {
        local_24 = -10000;
        local_28 = 0xffffd8f0;
        local_1c = 0xffffd8f0;
        local_20 = 0xffffd8f0;
        local_18 = 0xffffd8f0;
        local_c = CONCAT22(&local_28,uVar4);
        local_10 = CONCAT22(iVar3,0x1000);
        local_14 = 0x168cd8f0;
        FUN_1068_1980();
        if ((local_24 != -10000) && (*(long *)(iVar3 + 0x21) + local_24 <= param_2)) {
          return 0;
        }
      }
    }
    if (param_3 != (long *)0x0) {
      if (*(long *)(iVar3 + 0xc) == 0) {
        local_c = 0x100016df;
        iVar1 = FUN_1068_0d30();
      }
      else {
        in_DX = *(int *)(iVar3 + 0xe);
        iVar1 = *(int *)(iVar3 + 0xc);
      }
      if (iVar1 == 0 && in_DX == 0) {
        local_c = 0x100016f0;
        iVar1 = FUN_1068_0bad();
        lVar2 = *(long *)(iVar1 + 0x25);
      }
      else {
        lVar2 = 0;
      }
      *param_3 = lVar2 + param_2;
    }
    return iVar3;
  }
  local_10 = *(long *)(iVar3 + 0x25);
  for (local_c = *(long *)(iVar3 + 0x14); local_c != 0; local_c = *(long *)((int)local_c + 0x10)) {
    uVar4 = (undefined2)((ulong)local_c >> 0x10);
    iVar3 = (int)local_c;
    if (param_2 < *(long *)(iVar3 + 0x21) + local_10) break;
    if (*(long *)(iVar3 + 0x10) == 0) {
      local_c = 0x1000175a;
      iVar3 = FUN_1068_0c92();
    }
    else {
      in_DX = *(int *)(iVar3 + 0x12);
      iVar3 = *(int *)(iVar3 + 0x10);
    }
    if (iVar3 == 0 && in_DX == 0) break;
    uVar4 = (undefined2)((ulong)local_c >> 0x10);
    local_10 = local_10 + *(long *)((int)local_c + 0x21);
  }
  local_10 = param_2 - local_10;
  local_14 = 0x100017ae;
  local_c = local_10;
  iVar3 = FUN_1068_15f6();
  return iVar3;
}



