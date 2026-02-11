/* Function: FUN_1118_0de0 at 1118:0de0 */

undefined2 __cdecl16far FUN_1118_0de0(int *param_1,int *param_2,int *param_3)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  int unaff_BP;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int *)param_2;
  if (piVar3[1] < piVar2[1]) {
    iVar1 = piVar2[1];
  }
  else {
    iVar1 = piVar3[1];
  }
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  piVar4 = (int *)param_3;
  piVar4[1] = iVar1;
  if (piVar2[3] < piVar3[3]) {
    iVar1 = piVar2[3];
  }
  else {
    iVar1 = piVar3[3];
  }
  piVar4[3] = iVar1;
  if (*param_2 < *param_1) {
    iVar1 = *param_1;
  }
  else {
    iVar1 = *param_2;
  }
  *param_3 = iVar1;
  if (piVar2[2] < piVar3[2]) {
    iVar1 = piVar2[2];
  }
  else {
    iVar1 = piVar3[2];
  }
  piVar4[2] = iVar1;
  if ((piVar4[1] < piVar4[3]) && (*param_3 < piVar4[2])) {
    return CONCAT11((char)((uint)piVar4[2] >> 8),1);
  }
  *param_3 = 0;
  piVar4[2] = 0;
  piVar4[3] = 0;
  piVar4[1] = 0;
  return 0;
}


