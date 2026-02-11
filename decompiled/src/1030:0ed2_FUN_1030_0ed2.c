/* Function: FUN_1030_0ed2 at 1030:0ed2 */

int __cdecl16far FUN_1030_0ed2(undefined4 param_1)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  if (*(long *)(iVar2 + 0x12) == 0) {
    return 0;
  }
  iVar1 = FUN_1068_138a(*(undefined2 *)(iVar2 + 0x12),*(undefined2 *)(iVar2 + 0x14));
  return iVar1 + *(int *)(iVar2 + 0x16);
}


