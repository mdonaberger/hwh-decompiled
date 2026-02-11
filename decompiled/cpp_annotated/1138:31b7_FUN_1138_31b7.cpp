//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:31b7_FUN_1138_31b7.c
// Function: 1138:31b7_FUN_1138_31b7
// Address: 1138:31b7
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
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

/* Function: FUN_1138_31b7 at 1138:31b7 */

undefined2 __cdecl16near  // Near call - same segment (16-bit)
FUN_1138_31b7(int *param_1,uint param_2,int param_3,int param_4,int param_5)

{
  undefined4 uVar1;
  uint *puVar2;
  uint uVar3;
  int *piVar4;
  int iVar5;
  int iVar6;
  char *pcVar7;
  int *piVar8;
  undefined2 uVar9;
  char *unaff_SS;
  // Register variable - x86 register passed by caller
  bool bVar10;
  undefined2 uVar11;
  undefined2 uVar12;
  undefined4 local_22;
  int *local_1e;
  char *pcVar13;
  int *local_1a;
  char *local_18;
  uint uStack_16;
  int local_14;
  int iStack_12;
  int local_10;
  undefined4 local_e;
  uint local_a;
  int local_8;
  uint local_6;
  int local_4;
  
  local_10 = 0;
  if ((int *)param_1 != (int *)0xffff) {
    iVar5 = *(int *)(param_4 + 0x1c);
    local_6 = *(uint *)(param_4 + 0x1a);
    local_4 = iVar5;
    puVar2 = (uint *)FUN_1138_3cb6();
    uVar3 = *puVar2 - local_6;
    local_a = uVar3 - param_2;
    local_8 = (((puVar2[1] - local_4) - (uint)(*puVar2 < local_6)) - param_3) -
              (uint)(uVar3 < param_2);
    uVar9 = (undefined2)((ulong)param_1 >> 0x10);
    if ((*(byte *)((int *)param_1 + 2) & 0x20) != 0) {
      uVar1 = *(undefined4 *)((int)*(undefined4 *)param_1 + 6);
      local_a = *(uint *)((int)uVar1 + 0x1a);
      local_8 = 0;
    }
    if ((*(byte *)((int)(int *)param_1 + 5) & 1) != 0) {
      return *(undefined2 *)((int)*(undefined4 *)param_1 + 0x1c);
    }
    if ((local_8 < 1) && ((local_8 != 0 || (local_a == 0)))) {
      if ((((int *)param_1)[2] & 3U) != 3) {
        return 0;
      }
      local_e = param_1;
      local_10 = local_10 + 1;
    }
    else {
      local_e = param_1;
      while( true ) {
        uVar9 = (undefined2)((ulong)local_e >> 0x10);
        piVar8 = (int *)local_e;
        if (*local_e == 0 && piVar8[1] == 0) break;
        uStack_16 = piVar8[1];
        local_14 = *local_e;
        local_1a = (int *)0x1;
        if ((*(byte *)(local_14 + 2) & 0x10) != 0) {
          iStack_12 = *(int *)(local_14 + 8);
          local_14 = *(int *)(local_14 + 6);
          uStack_16 = iStack_12;
          if ((((*(byte *)(local_14 + 2) & 2) != 0) && ((*(byte *)(local_14 + 8) & 0x20) != 0)) &&
             ((*(byte *)(piVar8 + 2) & 8) != 0)) {
            if ((*(byte *)(piVar8 + 2) & 4) == 0) {
              pcVar13 = (char *)piVar8[4];
              piVar4 = (int *)piVar8[3];
            }
            else {
              piVar4 = (int *)(piVar8[3] + param_5);
              pcVar13 = unaff_SS;
            }
            local_22 = (int *)CONCAT22(pcVar13,piVar4);
            if ((*(byte *)(piVar8 + 2) & 0x80) == 0) {
              iVar5 = *local_22;
              pcVar13 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
            }
            else {
              pcVar13 = (char *)piVar4[1];
              iVar5 = *local_22;
            }
            if ((*(byte *)(piVar8 + 2) & 0x40) != 0) {
              iVar5 = iVar5 + 4;
            }
            FUN_1138_3106(iVar5,pcVar13,&local_14);
            uStack_16 = iStack_12;
          }
        }
        pcVar7 = (char *)local_14;
        if ((*(byte *)(local_14 + 3) & 4) != 0) {
          local_1a = (int *)*(int *)(local_14 + 10);
          pcVar7 = (char *)*(int *)(local_14 + 6);
          uStack_16 = *(int *)(local_14 + 8);
        }
        uVar3 = *(int *)((int)pcVar7 + 0x1a) * (int)local_1a;
        if ((local_8 == 0) && (local_a <= uVar3)) goto LAB_1138_33d4;
        bVar10 = local_a < uVar3;
        local_a = local_a - uVar3;
        local_8 = local_8 - (uint)bVar10;
        local_e = (int *)CONCAT22(local_e._2_2_,(int *)local_e + 5);
      }
      local_e = (int *)CONCAT22(uVar9,piVar8 + -5);
    }
LAB_1138_33d4:
    do {
      uVar9 = (undefined2)((ulong)local_e >> 0x10);
      piVar8 = (int *)local_e;
      iStack_12 = piVar8[1];
      local_14 = *local_e;
      uVar3 = piVar8[2];
      if ((uVar3 & 4) == 0) {
        pcVar13 = (char *)piVar8[4];
        local_1a = (int *)piVar8[3];
      }
      else {
        local_1a = (int *)(piVar8[3] + param_5);
        pcVar13 = unaff_SS;
      }
      local_18 = (char *)CONCAT22(uVar3,pcVar13);
      if ((uVar3 & 0x11) != 0) {
        iVar5 = *(int *)(local_14 + 8);
        local_14 = *(int *)(local_14 + 6);
        _local_1e = (int *)CONCAT22(pcVar13,local_1a);
        if ((uVar3 & 0x80) == 0) {
          local_1a = (int *)*_local_1e;
          pcVar7 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
        }
        else {
          pcVar7 = (char *)local_1a[1];
          local_1a = (int *)*_local_1e;
        }
        local_18 = (char *)CONCAT22(uVar3,pcVar7);
        local_22 = (int *)CONCAT22(pcVar7,local_1a);
        if ((uVar3 & 0x48) == 0x40) {
          if ((uVar3 & 0x80) == 0) {
            iVar6 = 2;
          }
          else {
            iVar6 = 4;
          }
          local_1a = (int *)((int)local_1a + iVar6);
        }
        iStack_12 = iVar5;
        if ((((*(byte *)(local_14 + 2) & 2) != 0) && ((*(byte *)(local_14 + 8) & 0x20) != 0)) &&
           ((uVar3 & 8) != 0)) {
          local_1a = (int *)FUN_1138_3106(local_1a,pcVar7,&local_14);
          local_18 = (char *)CONCAT22(uVar3,pcVar7);
        }
      }
      if (local_10 == 0) {
        if ((*(byte *)(local_14 + 3) & 4) == 0) {
          FUN_1138_2d42(local_1a,pcVar7,local_14,iStack_12,local_a,local_8,1,param_5);
        }
        else {
          FUN_1138_3000(local_1a,pcVar7,local_14,iStack_12,local_a,local_8,param_5);
        }
      }
      if ((uStack_16 & 3) == 3) {
        if ((uStack_16 & 0x48) == 0x48) {
          local_22 = (int *)CONCAT22(local_22._2_2_,(int *)local_22 + -2);
        }
        if ((*(byte *)(local_14 + 3) & 4) == 0) {
          if (*(int *)(local_14 + 0xe) != 0 || *(int *)(local_14 + 0x10) != 0) {
            uVar9 = *(undefined2 *)(local_14 + 0x12);
            uVar12 = *(undefined2 *)(local_14 + 0x10);
            uVar11 = *(undefined2 *)(local_14 + 0xe);
            goto LAB_1138_358b;
          }
          if (((ulong)local_18 & 0x800000) != 0) {
            FUN_1000_40be((int *)local_22,local_22._2_2_);
          }
        }
        else {
          iVar5 = *(int *)(local_14 + 8);
          local_14 = *(int *)(local_14 + 6);
          iStack_12 = iVar5;
          if (*(int *)(local_14 + 0x16) == 0 && *(int *)(local_14 + 0x18) == 0) {
            if (((ulong)local_18 & 0x800000) != 0) {
              FUN_1000_40d8((int *)local_22,local_22._2_2_);
            }
          }
          else {
            uVar9 = *(undefined2 *)(local_14 + 0x14);
            uVar12 = *(undefined2 *)(local_14 + 0x18);
            uVar11 = *(undefined2 *)(local_14 + 0x16);
LAB_1138_358b:
            FUN_1138_13f9((int *)local_22,local_22._2_2_,uVar11,uVar12,uVar9);
          }
        }
      }
      local_8 = 0;
      local_a = 0;
      piVar8 = (int *)local_e;
      local_e = (int *)CONCAT22(local_e._2_2_,(int *)local_e + -5);
    } while ((int *)param_1 < piVar8);
  }
  return 0;
}



