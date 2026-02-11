/* Function: FUN_1110_052f at 1110:052f */

void __cdecl16far FUN_1110_052f(void)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  char acStack_108 [242];
  undefined2 uStack_16;
  undefined2 uStack_14;
  char *pcStack_12;
  
  FUN_1000_41cb();
  pcStack_12 = (char *)0x553;
  iVar1 = GETMODULEFILENAME();
  pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
  uStack_14 = 0x569;
  iVar2 = FUN_1000_1598();
  if (iVar2 == 0) {
    acStack_108[iVar1] = '\0';
    iVar1 = iVar1 + -5;
    while ((0 < iVar1 && ((*(byte *)(acStack_108[iVar1 + 3] + 0x4a73) & 0xe) != 0))) {
      iVar1 = iVar1 + -1;
    }
    iVar1 = FUN_1000_15dc();
    if (iVar1 != 0) {
      pcStack_12 = (char *)s_Mac_Window_1150_3c1e;
      uStack_14 = 0x1000;
      uStack_16 = 0x5b3;
      FUN_1000_1600();
    }
  }
  return;
}


