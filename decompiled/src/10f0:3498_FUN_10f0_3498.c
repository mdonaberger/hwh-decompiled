/* Function: FUN_10f0_3498 at 10f0:3498 */

void __cdecl16far FUN_10f0_3498(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 0x40) != 0) {
    if ((*(byte *)(iVar1 + 0x53) & 1) == 0) {
      FUN_10c0_1450(*(undefined2 *)(iVar1 + 0x40),*(undefined2 *)(iVar1 + 0x42));
    }
    else {
      FUN_1120_0ddd(*(undefined2 *)(iVar1 + 0x40),*(undefined2 *)(iVar1 + 0x42));
    }
    *(undefined4 *)(iVar1 + 0x40) = 0;
  }
  FUN_10f0_0848(iVar1,uVar2);
  return;
}


