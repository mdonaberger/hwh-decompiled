/* Function: FUN_1110_02fe at 1110:02fe */

void __cdecl16far FUN_1110_02fe(void)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x8a44 != 0) {
    iVar1 = Ordinal_22();
    if (iVar1 == 0) {
      return;
    }
  }
  uVar4 = *(undefined4 *)0x8a40;
  uVar3 = *(undefined2 *)0x8a4a;
  uVar2 = *(undefined2 *)0x8a48;
  iVar1 = Ordinal_22();
  if (iVar1 == 0) {
    return;
  }
  Ordinal_3((char *)s_AppEventMessage_1150_11da + 6,*(undefined4 *)0x8a40,uVar2,uVar3,uVar4);
  *(undefined4 *)0x8a40 = 0;
  return;
}


