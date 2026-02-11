/* Function: FUN_1110_0265 at 1110:0265 */

void __cdecl16far FUN_1110_0265(void)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 uVar2;
  undefined2 uVar3;
  char *pcVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  *(undefined4 *)0x8a40 = 0;
  iVar1 = Ordinal_2();
  if (iVar1 != 0) {
    return;
  }
  uVar2 = Ordinal_21();
  *(undefined2 *)0x8a46 = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x8a44 = (int)uVar2;
  pcVar4 = (char *)s_System_1150_3459;
  uVar3 = 0x3ec;
  uVar2 = Ordinal_21();
  *(undefined2 *)0x8a4a = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x8a48 = (int)uVar2;
  Ordinal_27((char *)s_AppEventMessage_1150_11da + 6,1,0,*(undefined2 *)0x8a44,*(undefined2 *)0x8a46
             ,*(undefined4 *)0x8a40,uVar3,pcVar4);
  return;
}


