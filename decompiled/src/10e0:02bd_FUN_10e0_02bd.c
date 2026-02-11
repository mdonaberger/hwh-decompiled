/* Function: FUN_10e0_02bd at 10e0:02bd */

void __cdecl16far FUN_10e0_02bd(undefined4 param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar4 = *(undefined2 *)0x2024;
  iVar2 = (int)((ulong)param_1 >> 0x10);
  uVar3 = (undefined2)param_1;
  iVar1 = 0x20;
  WAVEOUTUNPREPAREHEADER(0x1000,0x20,uVar3,iVar2);
  *(int *)0x201c = *(int *)0x201c + -1;
  *(int *)(iVar2 + 8) = *(int *)(iVar2 + 8) + 1;
  *(undefined2 *)(iVar1 + 0x24) = 0;
  return;
}


