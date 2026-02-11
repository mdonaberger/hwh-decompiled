/* Function: FUN_1098_292c at 1098:292c */

void __cdecl16far FUN_1098_292c(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  char *pcVar3;
  undefined2 unaff_SS;
  char *pcVar4;
  
  pcVar3 = (char *)0x1000;
  pcVar4 = (char *)s_Unable_to_load_sound__d__d_1150_2922 + 0x1c;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    if ((*(int *)(iVar1 + 0xc) == 0) && (*(int *)(iVar1 + 0xe) == 0xc)) {
      iVar1 = 0;
    }
    else {
      pcVar4 = (char *)*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x2d);
      iVar1 = FUN_1098_283b(iVar1,uVar2,*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x2b),pcVar4);
    }
    if (iVar1 == 0) {
      if (*(int *)((int)*(undefined4 *)0x1498 + 0x1c) != 0) {
        pcVar4 = (char *)*(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
        pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
        SELECTOBJECT(0x1000,*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1c));
        *(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1c) = 0;
      }
    }
    else {
      pcVar4 = (char *)*(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
      pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
      uVar2 = SELECTOBJECT(0x1000,iVar1);
      if (*(int *)((int)*(undefined4 *)0x1498 + 0x1c) == 0) {
        *(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1c) = uVar2;
      }
    }
    if (*(int *)((int)*(undefined4 *)0x1498 + 0x1a) != 0) {
      DELETEOBJECT(pcVar3,*(undefined2 *)((int)*(undefined4 *)0x1498 + 0x1a),pcVar4);
    }
    *(int *)((int)*(undefined4 *)0x1498 + 0x1a) = iVar1;
  }
  return;
}


