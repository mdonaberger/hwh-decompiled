/* Function: FUN_10f0_3621 at 10f0:3621 */

void __cdecl16far FUN_10f0_3621(undefined4 param_1,char param_2,long param_3)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 2) == '\x01') {
    FUN_10f0_3498(iVar1,uVar2);
  }
  else if (*(char *)(iVar1 + 2) == '\x02') {
    FUN_10f0_3524(iVar1,uVar2);
  }
  if (param_2 != '\0') {
    FUN_10f0_35f2(iVar1,uVar2);
  }
  *(long *)(iVar1 + 0x28) = param_3 + -0x40000000;
  return;
}


