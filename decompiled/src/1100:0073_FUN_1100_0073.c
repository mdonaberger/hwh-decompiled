/* Function: FUN_1100_0073 at 1100:0073 */

void __cdecl16far FUN_1100_0073(int *param_1,int *param_2,int *param_3)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  int unaff_BP;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  bool bVar8;
  bool bVar9;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  bVar8 = piVar2[1] + piVar2[3] + *param_1 + piVar2[2] == 0;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int *)param_2;
  bVar9 = piVar3[1] + piVar3[3] + *param_2 + piVar3[2] != 0;
  piVar4 = (int *)param_3;
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  if ((bVar8) || (!bVar9)) {
    if (bVar8) {
      if (bVar9) {
        FUN_1000_480f(piVar3,uVar6,piVar4,uVar7);
      }
    }
    else {
      FUN_1000_480f(piVar2,uVar5,piVar4,uVar7);
    }
  }
  else {
    if (piVar2[1] < piVar3[1]) {
      iVar1 = piVar2[1];
    }
    else {
      iVar1 = piVar3[1];
    }
    piVar4[1] = iVar1;
    if (*param_1 < *param_2) {
      iVar1 = *param_1;
    }
    else {
      iVar1 = *param_2;
    }
    *param_3 = iVar1;
    if (piVar3[3] < piVar2[3]) {
      iVar1 = piVar2[3];
    }
    else {
      iVar1 = piVar3[3];
    }
    piVar4[3] = iVar1;
    if (piVar3[2] < piVar2[2]) {
      iVar1 = piVar2[2];
    }
    else {
      iVar1 = piVar3[2];
    }
    piVar4[2] = iVar1;
  }
  return;
}


