/* Function: FUN_10a8_021a at 10a8:021a */

undefined2 __cdecl16far FUN_10a8_021a(int param_1,undefined1 *param_2)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  switch(param_1) {
  case 1:
    *param_2 = 0;
    return 1;
  case 2:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x18db);
    return 1;
  case 3:
  case 4:
  case 5:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x15cd);
    return 1;
  case 6:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x16ce);
    return 1;
  case 7:
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,0x17cf);
    return 1;
  }
  param_1 = param_1 + -8;
  if ((-1 < param_1) && (param_1 < *(int *)0x18d0)) {
    FUN_1000_156c((undefined1 *)param_2,param_2._2_2_,param_1 * 0x100 + 0x6c68);
    return 1;
  }
  return 0;
}


