/* Function: FUN_1068_0a46 at 1068:0a46 */

void __cdecl16far FUN_1068_0a46(undefined *param_1,undefined4 param_2,char param_3)

{
  int iVar1;
  int in_DX;
  int iVar2;
  undefined *puVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined *local_10;
  undefined *puVar6;
  undefined *puVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar2 = (int)param_2;
  uVar4 = (undefined2)((ulong)param_2 >> 0x10);
  if ((param_3 == '\0') && (*(long *)(iVar2 + 0x14) != 0)) {
    puVar6 = (undefined *)*(undefined4 *)(iVar2 + 0x14);
    while( true ) {
      uVar5 = (undefined2)((ulong)puVar6 >> 0x10);
      puVar3 = (undefined *)puVar6;
      if (*(long *)(puVar3 + 0x10) == 0) {
        puVar7 = (undefined *)0x10000ade;
        iVar1 = FUN_1068_0c92();
        param_1 = puVar6;
      }
      else {
        in_DX = *(int *)(puVar3 + 0x12);
        iVar1 = *(int *)(puVar3 + 0x10);
        puVar7 = puVar6;
      }
      if (iVar1 == 0 && in_DX == 0) break;
      uVar5 = (undefined2)((ulong)puVar7 >> 0x10);
      puVar3 = (undefined *)puVar7;
      if (*(long *)(puVar3 + 0x10) == 0) {
        puVar3 = (undefined *)FUN_1068_0c92();
      }
      else {
        in_DX = *(int *)(puVar3 + 0x12);
        puVar3 = *(undefined **)(puVar3 + 0x10);
        puVar7 = param_1;
      }
      puVar6 = (undefined *)CONCAT22(in_DX,puVar3);
      param_1 = puVar7;
    }
  }
  while (param_1 != (undefined *)0x0) {
    if (*(long *)((undefined *)param_1 + 0x10) == 0) {
      FUN_1068_0c92((undefined *)param_1);
    }
    puVar3 = (undefined *)param_1;
    puVar6 = &UNK_1000_0b1e;
    FUN_1068_123d(puVar3);
    if (puVar6 == (undefined *)0x0) {
      local_10 = &UNK_1000_0b39;
      FUN_1068_1180(iVar2,uVar4,puVar3);
      param_1 = local_10;
    }
    else {
      local_10 = &UNK_1000_0b4c;
      FUN_1068_0f9a((undefined *)puVar6,(int)((ulong)puVar6 >> 0x10),puVar3);
      param_1 = local_10;
    }
  }
  return;
}


