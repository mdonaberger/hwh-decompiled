/* Function: FUN_10e0_08ae at 10e0:08ae */

undefined2 __cdecl16far FUN_10e0_08ae(void)

{
  char cVar1;
  undefined2 uVar2;
  int unaff_BP;
  int iVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_10e0_002a();
  uVar2 = REGISTERWINDOWMESSAGE(0x1000,(char *)s_qwave_Next_Message_1150_21a8);
  *(undefined2 *)((char *)s__scrollbar_1150_200b + 0xb) = uVar2;
  for (iVar3 = 0; iVar3 < 5; iVar3 = iVar3 + 1) {
    *(undefined2 *)(iVar3 * 4 + 0x7594) = 0;
    *(undefined2 *)(iVar3 * 4 + 0x7592) = 0;
    *(undefined2 *)(iVar3 * 2 + 0x75a6) = 0;
  }
  for (iVar3 = 0; iVar3 < 6; iVar3 = iVar3 + 1) {
    *(undefined1 *)(iVar3 + 0x7724) = 0x44;
  }
  *(undefined2 *)0x203a = 0;
  FUN_10e0_05d6(0);
  cVar1 = FUN_10e0_237f(0x56ee,0x10,1);
  if (cVar1 == '\0') {
    return 0;
  }
  return *(undefined2 *)((char *)s__scrollbar_1150_200b + 0xb);
}


