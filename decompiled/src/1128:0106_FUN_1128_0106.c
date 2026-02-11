/* Function: FUN_1128_0106 at 1128:0106 */

void __cdecl16far FUN_1128_0106(undefined4 *param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 unaff_SI;
  undefined2 unaff_SS;
  undefined2 ****local_c;
  
  FUN_1000_41cb();
  local_c = &local_c;
  iVar1 = GETRGNBOX(0x1000);
  *(int *)((int)*param_1 + 4) = (int)local_c;
  *(undefined2 *)((int)*param_1 + 8) = param_2;
  *(undefined2 *)((int)*param_1 + 2) = unaff_SS;
  *(undefined2 *)((int)*param_1 + 6) = unaff_SI;
  if (iVar1 == 3) {
    _local_c = (char *)0xc;
    FUN_1120_0e6c((undefined4 *)param_1,param_1._2_2_);
    *(undefined2 *)((int)*param_1 + 10) = param_2;
    *(undefined2 *)*param_1 = 0x7fff;
  }
  else {
    _local_c = (char *)param_1;
    FUN_1128_00ac();
    _local_c = (char *)CONCAT22(param_2,(char *)s_AppEventMessage_1150_11da + 6);
    DELETEOBJECT();
  }
  return;
}


