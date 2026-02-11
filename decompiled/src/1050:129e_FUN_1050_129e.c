/* Function: FUN_1050_129e at 1050:129e */

int __cdecl16far
FUN_1050_129e(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined4 param_4,
             undefined2 param_5,undefined2 param_6,undefined1 *param_7)

{
  int iVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_1050_136f(param_1,param_2,param_5,param_6);
  *param_7 = 0;
  if (iVar1 != 0) {
    if ((iVar1 == -199) || (iVar1 == -0x27)) {
      iVar1 = FUN_1050_134c(param_1,param_2);
    }
    if ((iVar1 == -0x2b) || (iVar1 == 0)) {
      iVar1 = FUN_1050_1335(param_1,param_2,param_3,param_4);
      if (iVar1 == 0) {
        *param_7 = 1;
        iVar1 = FUN_1050_136f(param_1,param_2,param_5,param_6);
      }
    }
  }
  return iVar1;
}


