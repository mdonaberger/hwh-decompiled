/* Function: FUN_1030_1ee7 at 1030:1ee7 */

void __cdecl16far FUN_1030_1ee7(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 0x44) != 0) {
    FUN_1000_40d8(*(undefined2 *)(iVar1 + 0x44),*(undefined2 *)(iVar1 + 0x46));
  }
  if (*(long *)(iVar1 + 0x4c) != 0) {
    FUN_1030_094a(*(undefined2 *)(iVar1 + 0x4c),*(undefined2 *)(iVar1 + 0x4e));
  }
  *(undefined4 *)(iVar1 + 0x44) = 0;
  *(undefined4 *)(iVar1 + 0x4c) = 0;
  return;
}


