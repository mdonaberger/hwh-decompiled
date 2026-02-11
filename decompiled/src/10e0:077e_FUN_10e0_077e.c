/* Function: FUN_10e0_077e at 10e0:077e */

void __cdecl16far FUN_10e0_077e(undefined2 param_1,long param_2,undefined2 param_3)

{
  int unaff_BP;
  int iVar1;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_2 != 0) {
    for (iVar1 = 0; iVar1 < 0x1e; iVar1 = iVar1 + 1) {
      if (*(int *)(iVar1 * 8 + 0x7744) == 0 && *(int *)(iVar1 * 8 + 0x7746) == 0) {
        *(undefined2 *)(iVar1 * 8 + 0x7746) = param_2._2_2_;
        *(undefined2 *)(iVar1 * 8 + 0x7744) = (undefined2)param_2;
        *(undefined2 *)(iVar1 * 8 + 0x7748) = param_3;
        *(undefined2 *)(iVar1 * 8 + 0x774a) = param_1;
        return;
      }
    }
    FUN_1050_19ba((char *)s_MAXCALLBACKS_Exceeded__1150_2128);
  }
  return;
}


