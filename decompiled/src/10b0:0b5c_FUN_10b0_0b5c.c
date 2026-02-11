/* Function: FUN_10b0_0b5c at 10b0:0b5c */

undefined2 __cdecl16far
FUN_10b0_0b5c(undefined2 param_1,undefined2 param_2,undefined1 param_3,undefined1 param_4)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_10b0_08ab(param_1,param_2,CONCAT11(extraout_AH,param_3),CONCAT11(extraout_AH,param_4))
  ;
  if (((*(long *)0x193c == 0) || (*(int *)((int)*(undefined4 *)0x193c + 0x20) == 0)) ||
     (*(long *)((int)*(undefined4 *)0x193c + 0x36) == 0)) {
    FUN_10a8_0e38((char *)s_Engine_has_no_active_script__Qui_1150_1b9b);
    uVar1 = 0xbb9;
    FUN_10c0_0fbb();
  }
  return uVar1;
}


