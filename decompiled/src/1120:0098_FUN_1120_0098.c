/* Function: FUN_1120_0098 at 1120:0098 */

void __cdecl16far FUN_1120_0098(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = *(undefined4 *)0x8dac;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined4 *)(iVar2 + 0xc) = uVar1;
  *(undefined2 *)(iVar2 + 10) = unaff_SS;
  *(undefined2 *)(iVar2 + 8) = 0x8da0;
  *(undefined4 *)((int)uVar1 + 8) = param_1;
  *(undefined4 *)0x8dac = param_1;
  return;
}


