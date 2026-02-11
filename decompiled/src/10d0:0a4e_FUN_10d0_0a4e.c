/* Function: FUN_10d0_0a4e at 10d0:0a4e */

uint __cdecl16far FUN_10d0_0a4e(long *param_1,int param_2)

{
  uint uVar1;
  int iVar2;
  byte extraout_AH;
  ulong uVar3;
  long *plVar4;
  int unaff_BP;
  undefined2 uVar5;
  long lVar6;
  long lVar7;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*param_1 == 0) {
    return uVar1 & 0xff00;
  }
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  plVar4 = (long *)param_1;
  uVar3 = CONCAT22(-(uint)(*(uint *)(plVar4 + 3) < *(uint *)(plVar4 + 2)),
                   *(uint *)(plVar4 + 3) - *(uint *)(plVar4 + 2)) + (ulong)(uint)(param_2 * 2);
  if (plVar4[1] < (long)uVar3) {
    lVar7 = CONCAT22(*(undefined2 *)((int)plVar4 + 2),(int)*param_1);
    lVar6 = 0x10000ace;
    FUN_1120_0fe6();
    plVar4[1] = lVar7 + lVar6;
    FUN_1120_0e6c((int)*param_1,*(undefined2 *)((int)plVar4 + 2),plVar4[1]);
    iVar2 = FUN_1120_029c();
    if (iVar2 != 0) {
      FUN_1120_0ddd((int)*param_1,*(undefined2 *)((int)plVar4 + 2));
      *param_1 = 0;
      return (uint)extraout_AH << 8;
    }
    iVar2 = (int)*param_1;
    FUN_1120_0fd1();
    plVar4[2] = *(long *)*param_1;
    uVar3 = (ulong)*(uint *)((int)plVar4 + 10);
    lVar6 = plVar4[2];
    *(uint *)((int)plVar4 + 0xe) = *(uint *)((int)plVar4 + 10);
    *(int *)(plVar4 + 3) = (int)lVar6 + iVar2;
  }
  return (uint)CONCAT31((int3)(uVar3 >> 8),1);
}


