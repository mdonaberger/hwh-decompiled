/* Function: FUN_1068_18e0 at 1068:18e0 */

void __cdecl16far FUN_1068_18e0(undefined4 param_1,long param_2)

{
  long lVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  lVar1 = *(long *)(iVar2 + 0x25);
  *(long *)(iVar2 + 0x25) = param_2;
  FUN_1068_1818(iVar2,uVar3,*(long *)(iVar2 + 0x21) + (param_2 - lVar1));
  return;
}


