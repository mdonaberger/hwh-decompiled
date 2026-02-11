/* Function: FUN_10f0_1c55 at 10f0:1c55 */

undefined2 __cdecl16far FUN_10f0_1c55(int param_1)

{
  undefined2 uVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 < 30000) {
    uVar1 = FUN_10a0_03ab(param_1);
  }
  else {
    FUN_1050_19ba((char *)s_Attempt_to_load_sprite_image_id_e_1150_2d7c);
    uVar1 = 0;
  }
  return uVar1;
}


