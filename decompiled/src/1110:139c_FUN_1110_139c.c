/* Function: FUN_1110_139c at 1110:139c */

void __cdecl16far FUN_1110_139c(int param_1)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = GETDC(0x1000,0);
  if (param_1 != 0) {
    iVar2 = GETSYSTEMPALETTEUSE((char *)s_AppEventMessage_1150_11da + 6,uVar1);
    if (iVar2 == 1) {
      SETSYSTEMPALETTEUSE((char *)s_AppEventMessage_1150_11da + 6,2);
      *(undefined1 *)0x3424 = 1;
      goto LAB_1110_13f1;
    }
  }
  if ((param_1 == 0) && (*(char *)0x3424 != '\0')) {
    SETSYSTEMPALETTEUSE((char *)s_AppEventMessage_1150_11da + 6,1);
    *(undefined1 *)0x3424 = 0;
  }
LAB_1110_13f1:
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,uVar1);
  return;
}


