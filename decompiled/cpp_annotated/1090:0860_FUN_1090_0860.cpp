//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1090:0860_FUN_1090_0860.c
// Function: 1090:0860_FUN_1090_0860
// Address: 1090:0860
// Segment: 1090 - Code segment - Additional application functions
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

/* Function: FUN_1090_0860 at 1090:0860 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1090_0860(int param_1,undefined2 param_2,long param_3,undefined2 *param_4,int param_5,
             undefined2 param_6,undefined2 param_7,undefined2 param_8,char param_9,int *param_10)

{
  long lVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 ****ppppuVar4;
  int iVar5;
  undefined4 *puVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 *in_DX;
  // Register variable - x86 register passed by caller
  undefined2 *extraout_DX;
  int *piVar9;
  undefined2 *puVar10;
  int unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 *puVar11;
  int unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 *puVar12;
  undefined2 uVar13;
  undefined2 *unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_52;
  undefined2 local_50;
  undefined2 local_4e;
  undefined2 local_4c;
  undefined2 local_4a;
  undefined2 local_48;
  undefined2 local_46;
  undefined2 local_44;
  undefined2 local_42;
  undefined2 local_40;
  undefined2 local_3e;
  undefined2 local_3c;
  undefined2 local_3a;
  undefined2 local_38;
  undefined2 local_36;
  undefined2 local_34;
  undefined2 local_32;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined2 *local_20;
  undefined2 *puStack_1e;
  int local_1c;
  undefined2 *puStack_1a;
  undefined4 local_18;
  int local_14;
  undefined2 *puStack_12;
  undefined4 *local_10;
  int iStack_e;
  undefined2 ***local_c;
  
  FUN_1000_41cb();
  uVar13 = (undefined2)((ulong)param_10 >> 0x10);
  piVar9 = (int *)param_10;
  piVar9[3] = 0;
  piVar9[2] = 0;
  piVar9[1] = 0;
  *param_10 = 0;
  lVar1 = CONCAT22(param_8,param_7);
  if ((lVar1 < param_3) || (*(char *)0x1328 != '\0')) {
    param_4 = (undefined2 *)0x0;
  }
  do {
    if ((param_3 == -1) || (lVar1 < param_3)) {
      param_3 = lVar1;
    }
    if ((*(char *)0x1328 == '\0') && (param_4 != (undefined2 *)0x0)) {
      iStack_e = (int)((ulong)param_4 >> 0x10);
      local_10 = (undefined4 *)param_4;
      if (*(char *)((int)local_10 + 8) == '\0') goto LAB_1090_08f1;
      _local_c = (undefined2 ****)CONCAT22(unaff_SS,&local_c);
      puStack_12 = (undefined2 *)0x1000;
      local_14 = 0x8ee;
      FUN_1000_480f();
      in_DX = extraout_DX;
    }
    else {
LAB_1090_08f1:
      if (*(int *)(param_1 + 0x10) == 1) {
        local_14 = (int)*(undefined4 *)(param_1 + 0x48);
        puStack_12 = (undefined2 *)((ulong)*(undefined4 *)(param_1 + 0x48) >> 0x10);
        local_18 = (undefined4 *)*(long *)(param_1 + 0x4c);
        if (*(long *)(param_1 + 0x44) == 0) {
          _local_c = (undefined2 ****)
                     CONCAT22(*(undefined2 *)(param_1 + 0x3e),*(undefined2 *)(param_1 + 0x3c));
          iStack_e = 0x1000;
          local_10 = (undefined4 *)0x93a;
          local_14 = FUN_1070_09d6();
          _local_c = (undefined2 ****)
                     CONCAT22(*(undefined2 *)(param_1 + 0x3e),*(undefined2 *)(param_1 + 0x3c));
          iStack_e = 0x1070;
          local_10 = (undefined4 *)0x953;
          puStack_12 = in_DX;
          local_1c = FUN_1070_099e();
          _local_c = (undefined2 ****)CONCAT22(local_14 + 1,0x1070);
          iStack_e = 0x966;
          puStack_1a = in_DX;
          local_10 = (undefined4 *)FUN_1000_41b4();
          iVar5 = local_1c;
          if (CONCAT22(puStack_1a,local_1c) == 0) {
            iVar5 = 1;
          }
          _local_c = (undefined2 ****)CONCAT22(iVar5 * 0x22,0x1000);
          iStack_e = 0x987;
          local_20 = (undefined2 *)FUN_1000_41b4();
          iVar5 = local_1c;
          if (CONCAT22(puStack_1a,local_1c) == 0) {
            iVar5 = 1;
          }
          _local_c = (undefined2 ****)CONCAT22(iVar5 << 2,0x1000);
          iStack_e = 0x9a8;
          puStack_1e = in_DX;
          puVar6 = (undefined4 *)FUN_1000_41b4();
          local_24 = (undefined4 *)CONCAT22(in_DX,puVar6);
          local_28 = *(long *)(param_1 + 0xc);
          while( true ) {
            if ((local_28 == 0) || (*(int *)((int)local_28 + 0x10) != 1)) break;
            local_28 = *(long *)((int)local_28 + 0xc);
          }
          if (local_28 == 0) {
            local_52 = 0;
            local_50 = 0;
            local_4e = 0;
            local_4c = 0xffff;
            local_4a = 0xffff;
            local_48 = 0xffff;
            local_46 = 0;
            local_44 = 9;
            local_42 = 0;
            local_40 = 0;
            local_3e = 0;
            local_3c = 0;
            local_36 = 0xffff;
            local_32 = 1;
            local_38 = 0xffff;
            local_34 = 1;
            local_3a = 0;
          }
          else {
            _local_c = (undefined2 ****)CONCAT22(unaff_SS,&local_52);
            local_10 = (undefined4 *)((int)local_28 + 0x1a);
            iStack_e = local_28._2_2_;
            puStack_12 = (undefined2 *)0x1000;
            local_14 = 0x9fa;
            FUN_1000_480f();
          }
          _local_c = (undefined2 ****)CONCAT22(puStack_1a,local_1c);
          iStack_e = local_24._2_2_;
          local_10 = (undefined4 *)local_24;
          puStack_12 = puStack_1e;
          local_14 = (int)local_20;
          local_18 = local_24;
          puStack_1a = (undefined2 *)0x1000;
          local_1c = 0xa74;
          in_DX = unaff_SS;
          FUN_1000_4831();
          puStack_1a = (undefined2 *)*(int *)(param_1 + 0x3e);
          local_1c = *(undefined2 *)(param_1 + 0x3c);
          puStack_1e = (undefined2 *)0x1000;
          local_20 = (undefined2 *)0xa84;
          FUN_1070_0a0e();
          puVar10 = local_20;
          local_2c = 0;
          local_30 = 0;
          if (CONCAT22(puStack_1a,local_1c) == 0) {
            local_1c = 1;
            puStack_1a = (undefined2 *)0x0;
            puVar11 = &local_52;
            puVar12 = local_20;
            for (iVar8 = 0x11; iVar8 != 0; iVar8 = iVar8 + -1) {
              puVar3 = puVar12;
              puVar12 = puVar12 + 1;
              puVar2 = puVar11;
              puVar11 = puVar11 + 1;
              *puVar3 = *puVar2;
            }
            *local_24 = CONCAT22(puStack_12,local_14);
          }
          puVar11 = puStack_1a;
          param_1 = (int)puStack_1a;
          uVar7 = FUN_1030_0a34();
          local_18 = (undefined4 *)CONCAT22(in_DX,uVar7);
          param_5 = iStack_e;
          param_4 = (undefined2 *)CONCAT22(local_10,puVar10);
          param_3 = CONCAT22(puVar11,0x1030);
          param_2 = 0xb0a;
          FUN_1030_1e95();
          FUN_1000_40be();
          param_9 = (char)((ulong)local_24 >> 0x10);
          lVar1 = CONCAT22((undefined4 *)local_24,0x1000);
          param_6 = 0xb26;
          FUN_1000_40be();
        }
        local_10 = (undefined4 *)puStack_12;
        if (local_18 == (undefined4 *)0x0) {
          _local_c = (undefined2 ****)0x0;
          unaff_DI = 0;
          unaff_SI = 0;
        }
        else {
          _local_c = (undefined2 ****)CONCAT22(unaff_SS,&local_c);
          iStack_e = 1;
          puStack_12 = (undefined2 *)local_14;
          local_14 = 1;
          puStack_1a = (undefined2 *)((int)local_18 + 0x50);
          local_18 = (undefined4 *)CONCAT22(local_10,local_10);
          puStack_1e = (undefined2 *)*(undefined4 *)((int)local_10 + 0x40);
          local_1c = (int)((ulong)*(undefined4 *)((int)local_10 + 0x40) >> 0x10);
          local_20 = (undefined2 *)local_10;
          local_24 = (undefined4 *)CONCAT22(local_10,(undefined4 *)0x1000);
          local_28 = CONCAT22(0xb5d,(int)local_28);
          FUN_1090_0860();
        }
      }
      else {
        _local_c = (undefined2 ****)CONCAT22(unaff_SS,&local_c);
        local_10 = (undefined4 *)param_3;
        iStack_e = (int)((ulong)param_3 >> 0x10);
        puStack_12 = (undefined2 *)param_6;
        local_14 = param_5;
        local_18 = (undefined4 *)CONCAT22(param_2,param_1 + 0x1a);
        puStack_1a = (undefined2 *)0x1000;
        local_1c = 0xb95;
        FUN_1090_0622();
      }
      ppppuVar4 = _local_c;
      _local_c = ppppuVar4;
      if (param_4 != (undefined2 *)0x0) {
        *param_4 = local_c;
        uVar7 = (undefined2)((ulong)param_4 >> 0x10);
        puVar10 = (undefined2 *)param_4;
        iVar5 = (int)((ulong)_local_c >> 0x10);
        puVar10[1] = iVar5;
        puVar10[2] = unaff_DI;
        puVar10[3] = unaff_SI;
        *(undefined1 *)(puVar10 + 4) = 1;
      }
    }
    *param_10 = *param_10 + (int)local_c;
    iVar5 = (int)((ulong)_local_c >> 0x10);
    if (piVar9[1] < iVar5) {
      piVar9[1] = iVar5;
    }
    if (piVar9[2] < unaff_DI) {
    // Register variable - x86 register passed by caller
      piVar9[2] = unaff_DI;
    }
    if (piVar9[3] < unaff_SI) {
    // Register variable - x86 register passed by caller
      piVar9[3] = unaff_SI;
    }
    lVar1 = lVar1 - param_3;
    if (lVar1 < 1) {
      return;
    }
    param_5 = param_5 + (int)param_3;
    puVar6 = (undefined4 *)(param_1 + 8);
    param_1 = (int)*puVar6;
    param_2 = (undefined2)((ulong)*puVar6 >> 0x10);
    param_3 = *(long *)(param_1 + 0x40);
    if ((lVar1 < param_3) && (param_9 == '\0')) {
      param_4 = (undefined2 *)0x0;
    }
    else {
      in_DX = (undefined2 *)(param_1 + 0x50);
      param_4 = (undefined2 *)CONCAT22(param_2,in_DX);
    }
  } while( true );
}



