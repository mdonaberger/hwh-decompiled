/* Function: FUN_1110_04e9 at 1110:04e9 */

bool __cdecl16far FUN_1110_04e9(void)

{
  int iVar1;
  int unaff_BP;
  int iVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = FINDWINDOW(0x1000,0,(char *)s_Mac_Window_1150_3c1e);
  if (iVar1 != 0) {
    iVar2 = iVar1;
    SHOWWINDOW((char *)s_AppEventMessage_1150_11da + 6,9);
    BRINGWINDOWTOTOP((char *)s_AppEventMessage_1150_11da + 6,iVar1,iVar2);
    SETACTIVEWINDOW((char *)s_AppEventMessage_1150_11da + 6,iVar1);
  }
  return iVar1 != 0;
}


