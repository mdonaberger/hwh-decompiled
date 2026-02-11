/* Function: FUN_10a8_0080 at 10a8:0080 */

void __cdecl16far FUN_10a8_0080(undefined2 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_10a8_0000();
  for (iVar1 = GETMODULEFILENAME(0x1000,0x100,0x15cd,unaff_SS);
      (0 < iVar1 && (*(char *)(iVar1 + 0x15cc) != '\\')); iVar1 = iVar1 + -1) {
  }
  *(undefined1 *)(iVar1 + 0x15cd) = 0;
  if (*(char *)0x15ce == ':') {
    iVar1 = FUN_1000_392a((int)*(char *)0x15cd,param_1);
    FUN_1000_1c76(iVar1 + -0x40);
  }
  FUN_1000_1e7c(0x15cd);
  uVar2 = 0;
  GETTEMPFILENAME(0x1000,0x16ce,unaff_SS,0x7b,0x18d2,unaff_SS);
  for (iVar1 = FUN_1000_15dc(0x16ce); (0 < iVar1 && (*(char *)(iVar1 + 0x16ce) != '\\'));
      iVar1 = iVar1 + -1) {
  }
  *(undefined1 *)(iVar1 + 0x16ce) = 0;
  FUN_10a8_004f(0x15cd);
  FUN_1000_156c(0x17cf);
  FUN_1080_0d2e(uVar2);
  return;
}


