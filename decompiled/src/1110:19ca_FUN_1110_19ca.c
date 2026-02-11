/* Function: FUN_1110_19ca at 1110:19ca */

uint __cdecl16far FUN_1110_19ca(int param_1,char param_2,char param_3)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = GETASYNCKEYSTATE(0x1000,param_1);
  if ((param_3 != '\0') && ((param_1 == 1 || (param_1 == 2)))) {
    iVar2 = SWAPMOUSEBUTTON((char *)s_AppEventMessage_1150_11da + 6,0);
    if (iVar2 != 0) {
      SWAPMOUSEBUTTON((char *)s_AppEventMessage_1150_11da + 6,1);
      if (param_1 == 1) {
        param_1 = 2;
      }
      else if (param_1 == 2) {
        param_1 = 1;
      }
    }
  }
  if ((-1 < param_1) && (param_1 < 0x100)) {
    if ((*(byte *)(param_1 + -0x73a9) & 2) == 0) {
      uVar3 = GETKEYSTATE((char *)s_AppEventMessage_1150_11da + 6,param_1);
      *(byte *)(param_1 + -0x73a9) = (byte)uVar3 | 2;
    }
    else {
      if ((uVar1 & 1) != 0) {
        *(byte *)(param_1 + -0x73a9) = *(byte *)(param_1 + -0x73a9) ^ 1;
      }
      uVar3 = *(byte *)(param_1 + -0x73a9) & 1;
      if ((uVar1 & 0x8080) != 0) {
        uVar3 = uVar3 | 0x8000;
      }
    }
    if (param_2 != '\0') {
      uVar1 = uVar3;
    }
  }
  return uVar1;
}


