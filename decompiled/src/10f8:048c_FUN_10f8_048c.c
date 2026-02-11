/* Function: FUN_10f8_048c at 10f8:048c */

void __cdecl16far
FUN_10f8_048c(undefined2 param_1,undefined2 param_2,undefined4 param_3,int param_4)

{
  undefined1 uVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  
  FUN_1000_41cb();
  if (param_4 < 10) {
    pcVar2 = (char *)s_Too_many_backgrounds__Increase_k_1150_31c4 + 0x32 + param_4 * 3;
  }
  else {
    pcVar2 = (char *)s_ActivateSprite__non_text_sprite_1150_2f18 + 0x1a + param_4 * 3;
  }
  FUN_1000_480f(pcVar2,unaff_SS,&stack0xfff8,unaff_SS);
  iVar3 = FUN_10f8_03f4(param_1,param_2,&stack0xfff8);
  if ((iVar3 != -1) && (iVar3 != param_4)) {
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    uVar1 = *(undefined1 *)(iVar4 + param_4);
    *(undefined1 *)(iVar4 + param_4) = *(undefined1 *)(iVar4 + iVar3);
    *(undefined1 *)(iVar4 + iVar3) = uVar1;
  }
  return;
}


