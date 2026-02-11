/* Function: FUN_10f0_2870 at 10f0:2870 */

int __cdecl16far FUN_10f0_2870(int param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((param_1 < 1) || (30999 < param_1)) {
    FUN_1050_19ba((char *)s_sprite_id_invalid_1150_2e0b);
  }
  else {
    param_1 = FUN_1000_3a24();
    param_1 = param_1 + *(int *)0x884a;
  }
  return param_1;
}


