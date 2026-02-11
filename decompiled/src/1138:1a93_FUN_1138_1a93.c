/* Function: FUN_1138_1a93 at 1138:1a93 */

void __cdecl16far FUN_1138_1a93(undefined2 param_1,undefined2 *param_2)

{
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 local_4e;
  undefined2 local_4c;
  undefined2 local_4a;
  undefined2 local_48;
  undefined2 local_40;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  if (param_2 == (undefined2 *)0x0) {
    local_4c = 0;
    local_4e = 0x26;
    local_48 = 0;
    local_4a = 2;
    local_40 = 0;
    param_2 = &local_4e;
  }
  param_2[2] = param_2[2] | 2;
  FUN_1138_19db(param_2,0,0,param_1);
  return;
}


