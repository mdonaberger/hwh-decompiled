/* Function: FUN_1048_1d3a at 1048:1d3a */

uint __cdecl16far FUN_1048_1d3a(undefined2 param_1)

{
  uint uVar1;
  int iVar2;
  undefined1 extraout_AH;
  undefined1 uVar3;
  int unaff_BP;
  undefined2 unaff_SS;
  int iVar4;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  switch(param_1) {
  case 2:
    iVar4 = 0;
    iVar2 = LOADCURSOR(0x1048,0x7f00);
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    break;
  case 3:
    iVar4 = 0;
    iVar2 = LOADCURSOR(0x1048,0x7f01);
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    break;
  case 4:
    iVar2 = LOADCURSOR(0x1048,(char *)s_rotateCursor_1150_1238,unaff_SS);
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    iVar4 = iVar2;
    break;
  case 5:
    iVar4 = 0;
    iVar2 = LOADCURSOR(0x1048,0x7f02);
    uVar3 = (undefined1)((uint)iVar2 >> 8);
    break;
  default:
    return uVar1 & 0xff00;
  case 7:
    iVar4 = *(int *)0x341c;
    iVar2 = LOADCURSOR(0x1048,(char *)s_dragCursor_1150_1245,unaff_SS);
    uVar3 = (undefined1)((uint)iVar2 >> 8);
  }
  if (iVar2 != 0) {
    SETCURSOR((char *)s_AppEventMessage_1150_11da + 6,iVar2,iVar4);
    uVar3 = extraout_AH;
  }
  return CONCAT11(uVar3,1);
}


