/* Function: FUN_1098_21f7 at 1098:21f7 */

void __cdecl16far
FUN_1098_21f7(int *param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,char param_5,
             undefined2 param_6,undefined2 param_7,int *param_8,undefined2 param_9,
             undefined2 param_10,undefined2 param_11,undefined2 param_12)

{
  int *piVar1;
  int *piVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_8 >> 0x10);
  piVar1 = (int *)param_8;
  if ((piVar1[1] < piVar1[3]) && (*param_8 < piVar1[2])) {
    piVar2 = (int *)param_1;
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    if (param_5 == '\0') {
      FUN_1098_31ac(piVar2[1],piVar2[3],piVar2[4],piVar2[5],piVar1,uVar3,param_2,param_3,0x20,0xcc,
                    param_9,param_10,param_11,param_12);
    }
    else if (*param_1 == 2) {
      FUN_1098_39f4(piVar2[1],piVar2[3],piVar2[4],param_6,param_7,piVar1,uVar3,param_2,param_3,
                    param_9,param_10);
    }
    else {
      FUN_1098_3a75(piVar2[1],piVar2[3],piVar2[4],piVar2[5],piVar1,uVar3,param_2,param_3,0,0,
                    *param_1 == 0,param_9,param_10,param_11,param_12);
    }
  }
  return;
}


