/* Function: FUN_1088_13ff at 1088:13ff */

void __cdecl16far FUN_1088_13ff(void)

{
  int iVar1;
  int in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1138_0000();
  *(undefined4 *)0x634c = 0;
  iVar1 = FUN_1000_415e(0x18);
  if (iVar1 != 0 || in_DX != 0) {
    *(undefined2 *)(iVar1 + 3) = 0x1088;
    *(undefined2 *)(iVar1 + 1) = (char *)s_OpenActivityResFile__OpenResFile_1150_1954 + 0x2c;
  }
  *(int *)0x6356 = in_DX;
  *(int *)0x6354 = iVar1;
  FUN_1088_12f7(*(undefined2 *)0x6354,*(undefined2 *)0x6356,0,0,0);
  *(undefined4 *)0x6350 = *(undefined4 *)0x6354;
  *(undefined2 *)0x14 = local_26;
  return;
}


