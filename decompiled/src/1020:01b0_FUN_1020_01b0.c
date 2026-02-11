/* Function: FUN_1020_01b0 at 1020:01b0 */

void __cdecl16far FUN_1020_01b0(undefined4 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  FUN_10f0_3e52(*(undefined2 *)(iVar1 + 0x14),*(undefined2 *)(iVar1 + 0x16),
                *(undefined4 *)(iVar1 + 0x18),param_2,param_3);
  if (*(char *)(iVar1 + 0x2c) != '\0') {
    FUN_1118_0de0(param_2,param_3,iVar1 + 0x24,uVar2,param_2,param_3);
  }
  return;
}


