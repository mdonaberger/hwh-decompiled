/* Function: FUN_1080_0eaf at 1080:0eaf */

void __cdecl16far FUN_1080_0eaf(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_10c0_053c(param_1,param_2);
  if (((iVar1 < 0) || (0x13 < iVar1)) ||
     (*(int *)(iVar1 * 8 + 0x61e6) == 0 && *(int *)(iVar1 * 8 + 0x61e8) == 0)) {
    FUN_1050_19ba((char *)s_GetPopupId_returned_invalid_id_1150_13a0);
  }
  else {
    FUN_1080_0dac(param_1,param_2);
    FUN_10c0_04d7(param_1,param_2);
    *(undefined2 *)(iVar1 * 8 + 0x61e8) = 0;
    *(undefined2 *)(iVar1 * 8 + 0x61e6) = 0;
  }
  return;
}


