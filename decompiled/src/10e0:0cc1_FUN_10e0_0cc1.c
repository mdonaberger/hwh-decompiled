/* Function: FUN_10e0_0cc1 at 10e0:0cc1 */

void __cdecl16far FUN_10e0_0cc1(void)

{
  uint uVar1;
  long lVar2;
  long in_EDX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(char *)0x2044 == '\0') {
    *(undefined1 *)0x2044 = 1;
    uVar1 = TIMEGETTIME();
    lVar2 = ((ulong)uVar1 | in_EDX << 0x10) - *(long *)0x2040;
    if ((100 < lVar2) || (lVar2 < 0)) {
      uVar3 = 0x11e00d10;
      FUN_10e0_0a76();
      if (*(int *)0x2022 == 0) {
        uVar3 = 0x11e00d1b;
        FUN_10e0_0bb5();
      }
      *(undefined4 *)0x2040 = uVar3;
    }
    *(undefined1 *)0x2044 = 0;
  }
  return;
}


