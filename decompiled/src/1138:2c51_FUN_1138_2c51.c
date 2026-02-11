/* Function: FUN_1138_2c51 at 1138:2c51 */

void __cdecl16far
FUN_1138_2c51(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 local_20;
  
  FUN_1138_3cdd();
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  iVar1 = (int)param_3;
  FUN_1138_124c(param_1,param_2,iVar1,uVar2,*(undefined2 *)(iVar1 + 0x1e),
                *(undefined2 *)(iVar1 + 0x20),*(undefined2 *)(iVar1 + 0x22),param_4);
  FUN_1138_3d4e(local_20);
  return;
}


