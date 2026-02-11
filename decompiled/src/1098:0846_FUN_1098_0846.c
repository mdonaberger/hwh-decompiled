/* Function: FUN_1098_0846 at 1098:0846 */

undefined2 __cdecl16far
FUN_1098_0846(undefined2 param_1,undefined2 param_2,int *param_3,undefined2 param_4,
             undefined2 param_5,int param_6)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int unaff_BP;
  undefined2 uVar6;
  int iVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = GETDC(0x1000,0);
  uVar6 = (undefined2)((ulong)param_3 >> 0x10);
  piVar5 = (int *)param_3;
  iVar2 = piVar5[3] - piVar5[1];
  iVar3 = piVar5[2] - *param_3;
  iVar4 = CREATECOMPATIBLEDC((char *)s_AppEventMessage_1150_11da + 6,iVar1,iVar3,iVar2);
  FUN_1098_0740(param_1,param_2,1,piVar5,uVar6,param_4,param_5,0,iVar4);
  if (param_6 == 1) {
    iVar3 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,0,1,1,iVar3);
    iVar7 = iVar2;
  }
  else {
    iVar7 = iVar1;
    iVar3 = CREATECOMPATIBLEBITMAP((char *)s_AppEventMessage_1150_11da + 6,iVar3,iVar2);
  }
  FUN_1098_06f9(param_1,param_2,iVar3,iVar7);
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,iVar1);
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar6 = 0;
  }
  else {
    uVar6 = 1;
  }
  return uVar6;
}


