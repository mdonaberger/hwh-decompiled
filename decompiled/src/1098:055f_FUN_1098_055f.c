/* Function: FUN_1098_055f at 1098:055f */

void __cdecl16far FUN_1098_055f(undefined4 param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  char *pcVar4;
  
  pcVar4 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  iVar1 = *(int *)(iVar2 + 10);
  *(int *)(iVar2 + 10) = param_2;
  if (param_2 == 0) {
    if (*(int *)(iVar2 + 0x18) != 0) {
      pcVar4 = (char *)s_AppEventMessage_1150_11da + 6;
      SELECTPALETTE(0x1000,0,*(undefined2 *)(iVar2 + 0x18));
      *(undefined2 *)(iVar2 + 0x18) = 0;
    }
  }
  else {
    FUN_1098_05cf(iVar2,uVar3);
  }
  if (iVar1 != 0) {
    DELETEOBJECT(pcVar4,iVar1);
  }
  return;
}


