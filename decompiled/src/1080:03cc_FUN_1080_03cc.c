/* Function: FUN_1080_03cc at 1080:03cc */

void __cdecl16far FUN_1080_03cc(undefined4 param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x1938 == 0) {
    ((char *)s_Call_to_null_engine_api__1150_1355)[0x19] = '\x01';
    *(undefined4 *)0x6164 = param_1;
  }
  else if (*(long *)((int)*(undefined4 *)0x1938 + 0x50) != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)0x1938 + 0x50);
    (*(code *)*puVar1)(0x1000,(undefined2)param_1,param_1._2_2_);
  }
  return;
}


