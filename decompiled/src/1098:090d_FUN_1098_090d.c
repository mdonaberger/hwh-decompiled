/* Function: FUN_1098_090d at 1098:090d */

void __cdecl16far FUN_1098_090d(int *param_1)

{
  int unaff_BP;
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  
  pcVar1 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar3 = 0;
  FUN_1098_055f((int *)param_1,param_1._2_2_,0);
  if ((((int *)param_1)[1] != 0) && (((int *)param_1)[0xb] != 0)) {
    iVar3 = ((int *)param_1)[1];
    pcVar1 = (char *)s_AppEventMessage_1150_11da + 6;
    SELECTOBJECT(0x1000,((int *)param_1)[0xb]);
  }
  pcVar2 = pcVar1;
  if (((int *)param_1)[2] != 0) {
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    DELETEOBJECT(pcVar1,((int *)param_1)[2],iVar3);
  }
  pcVar1 = pcVar2;
  if ((((int *)param_1)[1] != 0) && (((int *)param_1)[0xe] != 0)) {
    pcVar1 = (char *)s_AppEventMessage_1150_11da + 6;
    SELECTOBJECT(pcVar2,((int *)param_1)[0xe]);
  }
  pcVar2 = pcVar1;
  if (((int *)param_1)[0xd] != 0) {
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    DELETEOBJECT(pcVar1,((int *)param_1)[0xd],iVar3);
  }
  if ((*param_1 == 1) && (((int *)param_1)[1] != 0)) {
    DELETEOBJECT(pcVar2,((int *)param_1)[1]);
  }
  if (*(long *)((int)(int *)param_1 + 0x1f) != 0) {
    FUN_1128_0060(*(undefined2 *)((int)(int *)param_1 + 0x1f),
                  *(undefined2 *)((int)(int *)param_1 + 0x21));
  }
  if (*(long *)((int *)param_1 + 3) != 0) {
    FUN_1120_0ddd(((int *)param_1)[3],((int *)param_1)[4]);
  }
  if (((int *)param_1)[10] != 0) {
    iVar3 = ((int *)param_1)[10];
    FUN_1098_0c5b((int *)param_1,param_1._2_2_);
    FUN_1128_0f5f(iVar3,0);
    FUN_1128_0e85();
  }
  return;
}


