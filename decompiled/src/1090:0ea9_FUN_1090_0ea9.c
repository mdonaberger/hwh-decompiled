/* Function: FUN_1090_0ea9 at 1090:0ea9 */

uint __cdecl16far
FUN_1090_0ea9(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 *****param_4,
             undefined2 param_5,undefined2 param_6,uint param_7,long param_8,int param_9)

{
  long lVar1;
  undefined2 *****pppppuVar2;
  undefined2 *****pppppuVar3;
  undefined2 *****pppppuVar4;
  long lVar5;
  uint uVar6;
  undefined2 uVar7;
  uint uVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  undefined2 ****local_c;
  
  FUN_1000_41cb();
  local_c = &local_c;
  uVar6 = (uint)param_8;
  uVar7 = (undefined2)((ulong)param_8 >> 0x10);
  FUN_1090_0860(param_1,param_2,param_3,param_4,param_5,param_6,param_7,uVar6,uVar7,1);
  if ((int)local_c <= param_9) {
    return uVar6;
  }
  if (param_8 == 1) {
    return (uint)((int)local_c <= param_9 * 2);
  }
  uVar8 = 0;
  uVar9 = 0;
  pppppuVar2 = (undefined2 *****)0x0;
  do {
    lVar1 = (CONCAT22(uVar7,uVar6) + CONCAT22(uVar9,uVar8)) / 2;
    local_c = &local_c;
    uVar10 = 0;
    lVar5 = CONCAT22(param_6,param_5);
    pppppuVar4 = param_4;
    uVar6 = param_7;
    FUN_1090_0860(param_1,param_2,param_3);
    uVar7 = (undefined2)lVar1;
    uVar8 = (uint)lVar5;
    uVar9 = (undefined2)((ulong)lVar5 >> 0x10);
    pppppuVar3 = (undefined2 *****)local_c;
    if (param_9 < (int)local_c) {
      pppppuVar3 = pppppuVar2;
      pppppuVar4 = (undefined2 *****)local_c;
      uVar6 = uVar8;
      uVar7 = uVar9;
      uVar8 = (uint)((ulong)lVar1 >> 0x10);
      uVar9 = uVar10;
    }
  } while ((CONCAT22(uVar9,uVar8) + 1 != CONCAT22(uVar7,uVar6)) &&
          (pppppuVar2 = pppppuVar3, lVar5 != 0));
  if (param_9 * 2 < (int)pppppuVar3 + (int)pppppuVar4) {
    return uVar8;
  }
  return uVar6;
}


