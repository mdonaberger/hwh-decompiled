/* Function: FUN_10f0_08c3 at 10f0:08c3 */

undefined2 __cdecl16far FUN_10f0_08c3(ulong param_1)

{
  undefined2 uVar1;
  uint uVar2;
  undefined2 uVar3;
  long in_EDX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((long)param_1 < *(long *)0x2b3c) {
    while ((*(char *)0x2b50 != '\0' || ((long)param_1 < *(long *)0x2b4c))) {
      FUN_10f0_07c8();
    }
  }
  uVar3 = (undefined2)in_EDX;
  if (*(long *)0x2b38 == 0) {
    uVar1 = FUN_10a8_03dd(param_1);
    *(undefined2 *)0x2b3a = uVar3;
    *(undefined2 *)0x2b38 = uVar1;
  }
  else {
    FUN_1120_0fe6(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
    FUN_1120_0e6c(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a,param_1);
    if (0 < *(long *)0x2b44) {
      FUN_1120_0fd1(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
    }
    uVar2 = FUN_1120_0e33(*(undefined2 *)0x2b38,*(undefined2 *)0x2b3a);
    param_1 = (ulong)uVar2 | in_EDX << 0x10;
  }
  if (*(long *)0x2b38 == 0) {
    *(undefined4 *)0x2b3c = 0;
  }
  else {
    *(ulong *)0x2b3c = param_1;
  }
  return *(undefined2 *)0x2b3c;
}


