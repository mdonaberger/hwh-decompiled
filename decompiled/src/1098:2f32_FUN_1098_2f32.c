/* Function: FUN_1098_2f32 at 1098:2f32 */

void __cdecl16far
FUN_1098_2f32(undefined4 param_1,undefined4 param_2,undefined4 param_3,undefined4 *param_4)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  undefined4 local_e;
  
  FUN_1000_41cb();
  iVar1 = *(int *)((int)*param_4 + 6);
  local_e = param_3;
  FUN_1098_2e9d((int)param_1,param_1._2_2_,param_2);
  for (iVar2 = 0; iVar2 < iVar1 + 1; iVar2 = iVar2 + 1) {
    local_e._2_2_ = &local_e;
    local_e._0_2_ = *(uint *)((int)(undefined4 *)param_4 + 2);
    FUN_1000_480f();
    *(undefined4 *)((int)param_1 + iVar2 * 4 + 0x28) =
         CONCAT31(CONCAT21((uint)local_e >> 8,(char)((uint)local_e._2_2_ >> 8)),
                  (char)((uint)unaff_SS >> 8));
  }
  return;
}


