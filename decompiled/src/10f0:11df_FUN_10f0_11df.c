/* Function: FUN_10f0_11df at 10f0:11df */

void __cdecl16far
FUN_10f0_11df(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
             undefined2 param_5,byte param_6,undefined2 param_7,int param_8,undefined2 param_9)

{
  undefined2 uVar1;
  int local_8;
  
  local_8 = 0x11f1;
  FUN_1000_41cb();
  local_8 = 0;
  FUN_10f0_0f44((int)param_3,param_3._2_2_,&local_8);
  if (CONCAT22(1,local_8) != 0) {
    local_8 = param_8;
    if (((*(byte *)((int)param_3 + 0x53) & 4) == 0) || ((param_6 & 1) != 0)) {
      uVar1 = 0;
    }
    else {
      uVar1 = 1;
    }
    FUN_1098_2358(param_1,param_2,param_8,param_9,*(undefined2 *)((int)param_3 + 0x50),uVar1,
                  *(undefined2 *)((int)param_3 + 0x10),*(undefined2 *)((int)param_3 + 0xc),param_4,
                  param_5);
  }
  local_8 = (int)param_3;
  FUN_10f0_110d();
  return;
}


