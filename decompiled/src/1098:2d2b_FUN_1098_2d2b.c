/* Function: FUN_1098_2d2b at 1098:2d2b */

int __cdecl16far
FUN_1098_2d2b(int param_1,int param_2,undefined2 param_3,undefined2 param_4,undefined2 param_5,
             undefined2 param_6,int param_7)

{
  char cVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined2 unaff_SS;
  undefined1 local_24 [2];
  int local_22;
  char *pcStack_1a;
  char *pcStack_18;
  int iStack_16;
  undefined2 uStack_14;
  char *pcStack_12;
  undefined4 uStack_10;
  
  FUN_1000_41cb();
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) == 0) {
    return param_1;
  }
  iVar2 = (int)(((long)param_1 * (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2b)) / 0x48);
  iVar3 = *(int *)((int)*(undefined4 *)0x1498 + 0x2d);
  uStack_10 = &UNK_1000_2d9a;
  FUN_1098_2a02();
  uStack_10 = (char *)CONCAT22(local_24,0x1000);
  pcStack_12 = (char *)s_Attempt_to_load_sprite_image_id_e_1150_2d7c + 0x33;
  GETTEXTMETRICS();
  pcStack_18 = (char *)s_AppEventMessage_1150_11da + 6;
  if (((char *)s_END_HIDE_1150_148b)[0xb] != '\0') {
    pcVar4 = (char *)0x1018;
    uStack_10 = (char *)CONCAT22((char *)s_LoadSpriteImage_1150_2dba + 1,(undefined2)uStack_10);
    cVar1 = FUN_1018_06ff();
    pcStack_18 = pcVar4;
    if (cVar1 == '\0') goto LAB_1098_2ddc;
  }
  uStack_10 = (char *)CONCAT22(iVar2,(int)(((long)param_2 * (long)iVar3) / 0x48) - local_22);
  pcStack_12 = (char *)param_6;
  uStack_14 = param_5;
  iStack_16 = param_7;
  pcVar4 = (char *)s_AppEventMessage_1150_11da + 6;
  pcStack_1a = (char *)s_sprite_id__hd_ResError_on_load_1150_2dca + 0x12;
  TEXTOUT();
LAB_1098_2ddc:
  uStack_10 = (char *)(long)param_7;
  pcStack_12 = (char *)param_6;
  uStack_14 = param_5;
  iStack_16 = *(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
  pcStack_1a = (char *)s_MakeSpriteRec_returning_nil_1150_2de9 + 0xc;
  pcStack_18 = pcVar4;
  iVar3 = FUN_1098_2b69();
  uStack_10 = (char *)CONCAT22(pcVar4,(char *)s_MakeSpriteRec_returning_nil_1150_2de9 + 0x15);
  FUN_1098_2b26();
  return (int)(((long)(iVar2 + iVar3) * 0x48 + (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2b) +
               -1) / (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2b));
}


