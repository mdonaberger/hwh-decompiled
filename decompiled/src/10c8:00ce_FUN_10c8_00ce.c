/* Function: FUN_10c8_00ce at 10c8:00ce */

void __cdecl16far FUN_10c8_00ce(byte *param_1,int param_2,char param_3)

{
  int unaff_BP;
  undefined2 unaff_SS;
  byte *local_8;
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  _local_8 = param_1;
  if (param_3 == '\0') {
    while (0 < param_2) {
      *_local_8 = *(byte *)(*_local_8 + 0x1f08);
      uVar1 = (undefined2)((ulong)_local_8 >> 0x10);
      _local_8 = (byte *)CONCAT22(uVar1,local_8 + 1);
      param_2 = param_2 + -1;
    }
  }
  else {
    while (0 < param_2) {
      switch(*_local_8) {
      case 0xca:
        *_local_8 = 0x20;
        break;
      default:
        *_local_8 = *(byte *)(*_local_8 + 0x1f08);
        break;
      case 0xd2:
        *_local_8 = 0x22;
        break;
      case 0xd3:
        *_local_8 = 0x22;
        break;
      case 0xd5:
        *_local_8 = 0x27;
      }
      uVar1 = (undefined2)((ulong)_local_8 >> 0x10);
      _local_8 = (byte *)CONCAT22(uVar1,local_8 + 1);
      param_2 = param_2 + -1;
    }
  }
  return;
}


