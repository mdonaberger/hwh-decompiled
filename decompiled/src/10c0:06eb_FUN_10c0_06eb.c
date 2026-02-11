/* Function: FUN_10c0_06eb at 10c0:06eb */

void __cdecl16far FUN_10c0_06eb(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x10c) == '\0') {
    FUN_10c0_068d(iVar1,uVar2);
  }
  else {
    FUN_10c0_0657(iVar1,uVar2);
  }
  return;
}


