/* Function: FUN_1008_0f82 at 1008:0f82 */

undefined4 __cdecl16near FUN_1008_0f82(undefined2 param_1,undefined2 param_2,int param_3)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  long lVar4;
  int local_a;
  int local_8;
  
  FUN_1000_41cb();
  lVar4 = FUN_1008_11a4(param_1);
  local_8 = (int)((ulong)lVar4 >> 0x10);
  if (lVar4 != 0) {
    local_a = (int)lVar4 + 299;
    for (iVar2 = 0; uVar3 = (undefined2)((ulong)lVar4 >> 0x10), iVar2 < *(int *)((int)lVar4 + 0x129)
        ; iVar2 = iVar2 + 1) {
      lVar4 = CONCAT22(uVar3,local_8);
      local_8 = local_a;
      iVar1 = FUN_1000_1598(param_2);
      if (iVar1 == 0) {
        return CONCAT22(local_a,param_3);
      }
      local_a = param_3 + 0x121;
    }
  }
  return 0;
}


