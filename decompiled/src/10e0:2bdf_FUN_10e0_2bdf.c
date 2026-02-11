/* Function: FUN_10e0_2bdf at 10e0:2bdf */

void __cdecl16far
FUN_10e0_2bdf(undefined2 param_1,undefined1 param_2,undefined2 param_3,undefined2 param_4,
             int param_5,char param_6)

{
  int in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  char local_9;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x2022 != 0) {
    return;
  }
  if (param_5 < 1) {
    local_9 = '\x10';
    param_5 = FUN_10e0_2b6d(param_5,0);
  }
  else {
    local_9 = param_6 == '\0';
    in_DX = param_5 >> 0xf;
  }
  if (CONCAT22(in_DX,param_5) != 0) {
    if (local_9 == '\0') {
      FUN_10e0_0db1((char)param_5,in_DX);
    }
    FUN_10e0_2c76(0xffff,param_1,param_4,CONCAT22(in_DX,param_3),param_2);
  }
  return;
}


