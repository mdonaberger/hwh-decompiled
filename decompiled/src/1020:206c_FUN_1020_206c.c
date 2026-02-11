/* Function: FUN_1020_206c at 1020:206c */

void __cdecl16far FUN_1020_206c(undefined2 param_1,undefined2 param_2)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)*(undefined4 *)0x5648 == *(long *)0x5648) {
    *(undefined4 *)0x5648 = 0;
  }
  else {
    FUN_1020_21e9(param_1,param_2,0x5648);
  }
  FUN_1020_201e(param_1,param_2);
  return;
}


