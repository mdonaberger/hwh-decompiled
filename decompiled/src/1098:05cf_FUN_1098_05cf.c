/* Function: FUN_1098_05cf at 1098:05cf */

void __cdecl16far FUN_1098_05cf(long param_1)

{
  int iVar1;
  undefined2 uVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 != 0) {
    iVar1 = GETACTIVEWINDOW(0x1000);
    if ((iVar1 != 0) &&
       (uVar3 = (undefined2)((ulong)param_1 >> 0x10), iVar1 = (int)param_1,
       *(int *)(iVar1 + 10) != 0)) {
      UNREALIZEOBJECT((char *)s_AppEventMessage_1150_11da + 6,*(undefined2 *)(iVar1 + 10));
      uVar4 = *(undefined2 *)(iVar1 + 2);
      uVar2 = SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0,*(undefined2 *)(iVar1 + 10));
      if (*(int *)(iVar1 + 0x18) == 0) {
        *(undefined2 *)(iVar1 + 0x18) = uVar2;
      }
      REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,*(undefined2 *)(iVar1 + 2),uVar4);
    }
  }
  return;
}


