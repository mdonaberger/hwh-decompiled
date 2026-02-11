/* Function: FUN_1120_00e6 at 1120:00e6 */

void __cdecl16far FUN_1120_00e6(undefined4 param_1)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  uVar1 = *(undefined4 *)((int)param_1 + 8);
  uVar2 = *(undefined4 *)((int)param_1 + 0xc);
  *(undefined4 *)((int)uVar2 + 8) = uVar1;
  *(undefined4 *)((int)uVar1 + 0xc) = uVar2;
  return;
}


