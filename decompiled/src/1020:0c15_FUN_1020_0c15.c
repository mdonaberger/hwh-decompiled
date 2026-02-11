/* Function: FUN_1020_0c15 at 1020:0c15 */

void __cdecl16far FUN_1020_0c15(long param_1)

{
  char cVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == 0) {
    FUN_1098_0e39(*(undefined2 *)0x6316,*(undefined2 *)0x6318,0xfe6);
  }
  else {
    cVar1 = FUN_1118_0ed5(0xfe6);
    if (cVar1 == '\0') {
      FUN_1118_0d34(0xfe6);
    }
    else {
      FUN_1000_480f((undefined2)param_1,param_1._2_2_,0xfe6,unaff_SS);
    }
  }
  *(undefined1 *)0xfee = 1;
  return;
}


