/* Function: FUN_1000_4533 at 1000:4533 */

void __cdecl16far FUN_1000_4533(void)

{
  undefined2 in_AX;
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  undefined2 unaff_CS;
  char *unaff_SS;
  
  uVar1 = 2;
  if (unaff_SS != (char *)s_AnimateIdle_____a_>things__1150_114b + 5) {
    uVar1 = 0x2002;
  }
  iVar2 = GLOBALALLOC(unaff_CS,in_AX,in_DX);
  if (iVar2 != 0) {
    GLOBALLOCK((char *)s_AppEventMessage_1150_11da + 6,iVar2,uVar1);
  }
  return;
}


