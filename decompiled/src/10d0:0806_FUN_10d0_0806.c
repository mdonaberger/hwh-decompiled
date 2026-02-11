/* Function: FUN_10d0_0806 at 10d0:0806 */

void __cdecl16far FUN_10d0_0806(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(undefined2 *)(iVar1 + 0x19) = 0;
  *(undefined2 *)(iVar1 + 0x15) = 0;
  *(undefined2 *)(iVar1 + 0x17) = 0;
  *(undefined2 *)(iVar1 + 0x13) = 0;
  *(undefined1 *)(iVar1 + 0x12) = 0;
  return;
}


