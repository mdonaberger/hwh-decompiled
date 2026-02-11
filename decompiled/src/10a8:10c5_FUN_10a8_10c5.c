/* Function: FUN_10a8_10c5 at 10a8:10c5 */

void __cdecl16far FUN_10a8_10c5(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x1c) != '\0') {
    if (*(long *)(iVar1 + 0x1f) == 0) {
      FUN_10a8_0fff();
    }
    else {
      FUN_10a8_0faf(*(undefined4 *)(iVar1 + 0x1f));
    }
  }
  return;
}


