//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1060:49b5_FUN_1060_49b5.c
// Function: 1060:49b5_FUN_1060_49b5
// Address: 1060:49b5
// Segment: 1060 - Code segment - Additional application functions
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

/* Function: FUN_1060_49b5 at 1060:49b5 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1060_49b5(undefined4 param_1,int *param_2,int *param_3)

{
  ulong uVar1;
  undefined2 *****pppppuVar2;
  int *piVar3;
  int iVar4;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_3c;
  long local_38;
  undefined4 local_34;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  long local_24;
  undefined4 local_20;
  undefined2 ****local_1c;
  int local_18 [2];
  undefined4 local_14;
  undefined4 local_10;
  undefined2 ****local_c;
  
  FUN_1000_41cb();
  _local_c = (undefined2 *****)param_2;
  local_10 = (char *)0x100049da;
  FUN_1000_480f();
  if (param_3 == (int *)0x0) {
    iVar6 = *param_2;
  }
  else if (*param_2 < *param_3) {
    iVar6 = *param_3;
  }
  else {
    iVar6 = *param_2;
  }
  local_10 = (char *)(long)iVar6;
  piVar3 = local_18;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  _local_c = (undefined2 *****)((long)local_10 - *(long *)(iVar6 + 0xb));
  local_10 = (char *)CONCAT22(*(undefined2 *)(iVar6 + 8),(undefined *)*(undefined2 *)(iVar6 + 6));
  uVar9 = 0x1068;
  local_14 = 0x10004a6d;
  pppppuVar2 = (undefined2 *****)FUN_1068_15f6();
  local_1c = (undefined2 ****)CONCAT22(in_DX,pppppuVar2);
  if ((undefined2 *****)local_1c != (undefined2 *****)0x0) {
    uVar1 = (ulong)_local_c >> 0x10;
    _local_c = (undefined2 *****)CONCAT22((int)uVar1,(undefined *)local_10 + -local_18[0]);
  }
  if (*(int *)(iVar6 + 0x1f) != *param_2) {
    if ((undefined2 *****)local_1c == (undefined2 *****)0x0) {
      piVar3 = (int *)(int *)*(undefined4 *)((int)*(undefined4 *)(iVar6 + 6) + 0x1d);
    }
    else {
      _local_c = (undefined2 *****)&UNK_1068_4aa7;
      piVar3 = (int *)FUN_1068_138a();
    }
    _local_c = (undefined2 *****)
               CONCAT22(*(undefined2 *)(iVar6 + 0x89),
                        (undefined2 *****)*(undefined2 *)(iVar6 + 0x87));
    uVar9 = 0x1070;
    local_10 = &UNK_1068_4ad5;
    FUN_1070_0c8a();
  }
  uVar10 = uVar9;
  if (local_14 < (int)piVar3) {
    _local_c = (undefined2 *****)((local_14 - *(long *)(iVar6 + 0xb)) + -1);
    local_10 = (char *)CONCAT22(*(undefined2 *)(iVar6 + 8),(undefined *)*(undefined2 *)(iVar6 + 6));
    uVar10 = 0x1068;
    local_14 = CONCAT22(uVar9,0x4b08);
    uVar9 = FUN_1068_15f6();
    local_20 = CONCAT22(in_DX,uVar9);
    if (local_20 != 0) {
      _local_c = (undefined2 *****)&UNK_1068_4b25;
      iVar4 = FUN_1068_141c();
      uVar9 = (undefined2)((ulong)local_20 >> 0x10);
      iVar7 = (int)local_20;
      iVar5 = (int)*(undefined4 *)(iVar7 + 0x21);
      local_24 = (long)(iVar4 + *(int *)(iVar6 + 0xb) + iVar5);
      if (*(long *)(iVar7 + 0x10) == 0) {
        _local_c = (undefined2 *****)&UNK_1068_4b62;
        iVar4 = FUN_1068_0c92();
      }
      else {
        iVar5 = *(int *)(iVar7 + 0x12);
        iVar4 = *(int *)(iVar7 + 0x10);
      }
      if (iVar4 == 0 && iVar5 == 0) {
        local_38 = -10000;
        local_3c = 0xffffd8f0;
        local_30 = 0xffffd8f0;
        local_34 = 0xffffd8f0;
        local_2c = 0xffffd8f0;
        local_28 = 0xffffd8f0;
        _local_c = (undefined2 *****)CONCAT22(&local_3c,local_20._2_2_);
        local_10 = (char *)CONCAT22((int)local_20,(undefined *)0x1068);
        local_14 = CONCAT22((char *)s_print_scanf___floating_point_for_1150_4b78 + 0x2f,
        // String constant reference
                            (undefined2)local_14);
        FUN_1068_1980();
        if (local_38 != -10000) {
          local_24 = local_24 + (int)local_38;
        }
      }
      uVar10 = 0x1068;
    }
  }
  if ((*(byte *)((int)*(undefined4 *)(iVar6 + 0x4b) + 0x32) & 0x10) == 0) {
    _local_c = (undefined2 *****)
               CONCAT22(*(undefined2 *)(iVar6 + 0x4d),*(int *)(iVar6 + 0x4b) + 0x20);
    local_10 = (char *)CONCAT22(uVar10,(char *)s_Pure_virtual_function_called_1150_4c01 + 9);
    // String constant reference
    FUN_1000_480f();
    _local_c = (undefined2 *****)CONCAT22(unaff_SS,&local_c);
    local_10 = &UNK_1000_4c19;
    FUN_1098_1a01();
  }
  if ((undefined2 *****)local_1c != (undefined2 *****)0x0) {
    FUN_1000_4831();
    _local_c = (undefined2 *****)local_1c;
    local_10 = &UNK_1000_4c41;
    FUN_1068_4e4e();
  }
  FUN_1000_480f();
  return;
}



