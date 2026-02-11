/* Function: FUN_10b0_001b at 10b0:001b */

int __cdecl16far FUN_10b0_001b(undefined2 param_1,undefined2 param_2)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_10a0_16cf();
  iVar2 = FUN_1080_0a15(param_1,param_2,2,1,uVar1);
  FUN_10a0_1745(uVar1);
  if (iVar2 == -1) {
    FUN_1050_19ba((char *)s_OpenActivityResFile__OpenResFile_1150_1954);
  }
  return iVar2;
}


