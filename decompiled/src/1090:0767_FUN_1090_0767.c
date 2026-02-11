/* Function: FUN_1090_0767 at 1090:0767 */

undefined2 __cdecl16far FUN_1090_0767(int param_1,int param_2,undefined1 *param_3)

{
  int iVar1;
  int iVar2;
  undefined1 *puVar3;
  undefined2 uVar4;
  undefined1 local_28 [14];
  undefined2 uStack_1a;
  undefined2 uStack_18;
  int iStack_16;
  int iStack_14;
  undefined1 *puStack_12;
  
  FUN_1000_41cb();
  uVar4 = (undefined2)((ulong)param_3 >> 0x10);
  puVar3 = (undefined1 *)param_3;
  puStack_12 = puVar3;
  if ((puVar3[0x18] & 2) != 0) {
    puStack_12 = (undefined1 *)0x1000;
    iStack_14 = 0x79a;
    FUN_1000_480f();
    puStack_12 = (undefined1 *)0x1000;
    iStack_14 = 0x7b1;
    FUN_1000_480f();
    for (iVar1 = *(int *)(puVar3 + 0x1c) + param_1; iVar1 <= *(int *)(puVar3 + 0x20) + param_1;
        iVar1 = iVar1 + 1) {
      for (iVar2 = *(int *)(puVar3 + 0x1a) + param_2; iVar2 <= *(int *)(puVar3 + 0x1e) + param_2;
          iVar2 = iVar2 + 1) {
        if ((iVar1 != param_1) || (iVar2 != param_2)) {
          puStack_12 = local_28;
          uStack_18 = 0x1000;
          uStack_1a = 0x7ef;
          iStack_16 = iVar1;
          iStack_14 = iVar2;
          FUN_1090_06d7();
        }
      }
    }
    puStack_12 = (undefined1 *)0x1000;
    iStack_14 = 0x823;
    FUN_1000_480f();
    puStack_12 = local_28;
  }
  iStack_14 = param_2;
  iStack_16 = param_1;
  uStack_18 = 0x1000;
  uStack_1a = 0x84e;
  uVar4 = FUN_1090_06d7();
  return uVar4;
}


