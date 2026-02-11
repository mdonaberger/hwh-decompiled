/* Function: FUN_1098_2e31 at 1098:2e31 */

void __cdecl16far FUN_1098_2e31(void)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int unaff_BP;
  int iVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FUN_1120_1f11(0x100);
  if (iVar1 != 0) {
    iVar2 = GETDC((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8,0);
    if (iVar2 != 0) {
      iVar4 = iVar2;
      uVar3 = SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0,iVar1);
      REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,iVar2,iVar4);
      iVar4 = iVar2;
      SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0,uVar3);
      REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,iVar2,iVar4);
      DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,iVar1);
      RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,iVar2);
    }
  }
  return;
}


