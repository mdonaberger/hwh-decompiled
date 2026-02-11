/* Function: FUN_1068_1980 at 1068:1980 */

void __cdecl16far FUN_1068_1980(undefined4 param_1,undefined4 *param_2,char param_3)

{
  undefined2 *puVar1;
  undefined4 *puVar2;
  undefined1 extraout_AH;
  undefined2 uVar3;
  int iVar4;
  undefined2 in_DX;
  int iVar5;
  int unaff_BP;
  undefined2 *puVar6;
  undefined4 *puVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar5 = (int)param_1;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  if ((param_3 == '\0') || (*(long *)(iVar5 + 8) == 0)) {
    puVar6 = (undefined2 *)0x6144;
    puVar7 = (undefined4 *)param_2;
    for (iVar4 = 0xc; iVar4 != 0; iVar4 = iVar4 + -1) {
      puVar2 = puVar7;
      puVar7 = (undefined4 *)((int)puVar7 + 2);
      puVar1 = puVar6;
      puVar6 = puVar6 + 1;
      *(undefined2 *)puVar2 = *puVar1;
    }
  }
  else {
    uVar3 = FUN_1068_0bad(iVar5,uVar8,(undefined4 *)param_2,param_2._2_2_,
                          CONCAT11(extraout_AH,param_3));
    FUN_1068_1980(uVar3,in_DX);
  }
  if (*(long *)(iVar5 + 0x31) != 0) {
    if (*(long *)*(undefined4 *)(iVar5 + 0x31) != -10000) {
      *param_2 = *(undefined4 *)*(undefined4 *)(iVar5 + 0x31);
    }
    if (*(long *)((int)*(undefined4 *)(iVar5 + 0x31) + 4) != -10000) {
      ((undefined4 *)param_2)[1] = *(undefined4 *)((int)*(undefined4 *)(iVar5 + 0x31) + 4);
    }
    if (*(long *)((int)*(undefined4 *)(iVar5 + 0x31) + 8) != -10000) {
      ((undefined4 *)param_2)[2] = *(undefined4 *)((int)*(undefined4 *)(iVar5 + 0x31) + 8);
    }
    if (*(long *)((int)*(undefined4 *)(iVar5 + 0x31) + 0xc) != -10000) {
      ((undefined4 *)param_2)[3] = *(undefined4 *)((int)*(undefined4 *)(iVar5 + 0x31) + 0xc);
    }
    if (*(long *)((int)*(undefined4 *)(iVar5 + 0x31) + 0x10) != -10000) {
      ((undefined4 *)param_2)[4] = *(undefined4 *)((int)*(undefined4 *)(iVar5 + 0x31) + 0x10);
    }
    if (*(long *)((int)*(undefined4 *)(iVar5 + 0x31) + 0x14) != -10000) {
      ((undefined4 *)param_2)[5] = *(undefined4 *)((int)*(undefined4 *)(iVar5 + 0x31) + 0x14);
    }
  }
  return;
}


