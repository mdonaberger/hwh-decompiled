/* Function: FUN_1098_06f9 at 1098:06f9 */

void __cdecl16far FUN_1098_06f9(undefined4 param_1,int param_2)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(int *)(iVar2 + 4) = param_2;
  if ((*(int *)(iVar2 + 2) == 0) || (param_2 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = SELECTOBJECT(0x1000,param_2);
  }
  *(undefined2 *)(iVar2 + 0x16) = uVar1;
  return;
}


