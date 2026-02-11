/* Function: FUN_10a0_0225 at 10a0:0225 */

undefined2 __cdecl16far FUN_10a0_0225(int param_1,undefined2 param_2)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(char *)0x1554 != '\0') {
    FUN_1090_0000(param_1,param_2,*(undefined2 *)0x62d2,*(undefined2 *)0x62d4);
    FUN_10a0_0025(param_1 + 5,param_2);
    return 1;
  }
  return 0;
}


